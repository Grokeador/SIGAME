# SI LITE - Shadow Tower Abyss, STAR (Shadow Tower Abyss Recomp) 0.9.3 (crow15669/STAR-Shadow-Tower-Abyss-Recomp,
# GPL-3.0) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. A fresh STAR starts on its STAR preset
# (src/star/options.cpp: "a fresh install starts on it"): 3x resolution (1920x1344), FXAA, sharp shadows, shadows that
# stop at walls. This writes to "STAR settings.ini" the lighter values the port itself offers:
#   resolution = 2         2x, 1280x896 (the launcher's choices: 1x 640x448 to 6x; "3x suits a 1080p screen")
#   fxaa = off             the Original preset's value ("Smooths the jagged edges that are left")
#   sharp_shadows = off    the Original preset's value: the game's own 256x256 shadow buffer instead of shadows "drawn
#                          as fine as the picture itself" (STAR settings.ini)
#   shadow_walls = off     the Original and Remastered presets' value ("off = as the game draws them")
#   preset = custom        what the launcher writes when the values leave a preset; with a named preset an old file
#                          takes that preset's values instead of its lines (options.cpp withFallbacks)
# Unlocked framerate, widescreen, self-shadows, controls and the disc image stay as they are. "STAR settings.ini" sits
# next to STAR.exe (README). Backup first ("STAR settings.ini.sigame.bak", or .sigame.new when there was no file);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'STAR.exe'
function Test-StarDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-StarDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'STAR', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-StarDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName 'STAR settings.ini') } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_STAR_DIR) { $env:SIGAME_STAR_DIR } else { Find-StarDir }
if (-not (Test-StarDir $Dir)) {
    Write-Output '[FAIL] STAR (Shadow Tower Abyss Recomp) not found (STAR.exe). Extract the release zip first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'STAR settings.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   STAR settings.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   STAR settings.ini removed: STAR starts on its STAR preset again.'
        exit 0
    }
    Write-Output '[FAIL] No backup STAR settings.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'STAR' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] STAR is running: close it first (its launcher and F2 menu write STAR settings.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { "# STAR settings`n" }
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Keys as options.cpp reads them: name = value, the name without case.
$rows = [ordered]@{ 'resolution' = '2'; 'fxaa' = 'off'; 'sharp_shadows' = 'off'; 'shadow_walls' = 'off'; 'preset' = 'custom' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^=#;\[]*?)[ \t]*=')
        if ($m.Success -and $m.Groups[1].Value -ieq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
[IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  resolution 2x (1280x896), FXAA off, sharp shadows off, shadows through walls as the game draws them'
Write-Output '[OK]   SI LITE applied. Start STAR.exe: the launcher shows Custom with Resolution 2x.'
exit 0
