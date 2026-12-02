# SI LITE - Shining Force Neo, Shining Force Neo PC port (Recomp) 1.01 (Anyelou/ShiningForceNeo-Recomp, GPL-3.0) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Writes to options.ini the port README's own list "If the game runs
# slowly, in this order: lower the Resolution (x3 -> x2 -> Native), set Frame rate to 30, turn Contact shading off,
# keep Scene glow at Full resolution":
#   resolution=x1          Native, "main setting for weak cards" (README Settings guide, Cost High)
#   frame_rate=30          the original 30; 60 adds interpolated in-between images (Cost Medium)
#   contact_shading=off    the ambient occlusion off (Cost Medium)
#   glow=full              the glow redone at the internal resolution, "cleaner and faster" (Original is the slower one)
# Keys and values as ps2xRuntime/src/lib/sfn_options.cpp campos() reads them; a line with an older Spanish key
# (resolucion, fotogramas, sombreado, brillo) is the same setting and is rewritten in English. Every other line stays.
# options.ini sits next to ShiningForceNeo.exe (the game sets its folder as the working folder, sfn_gamedata.cpp). With
# no options.ini yet the game picks a profile from your graphics card at its first start: start it once, then apply.
# Backup first (options.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'ShiningForceNeo.exe'
function Test-SfnDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-SfnDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'ShiningForceNeo', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-SfnDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_SFN_DIR) { $env:SIGAME_SFN_DIR } else { Find-SfnDir }
if (-not (Test-SfnDir $Dir)) {
    Write-Output '[FAIL] Shining Force Neo PC port not found (ShiningForceNeo.exe). Unzip the release first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'options.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   options.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup options.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'ShiningForceNeo' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Shining Force Neo is running: close it first (its settings window and F1 menu write options.ini).'
    exit 4
}
if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] No options.ini yet: start Shining Force Neo once (it picks a profile from your graphics card), close it, then apply again.'
    exit 2
}

if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }

$text = [IO.File]::ReadAllText($Ini)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# key, older Spanish key, value (sfn_options.cpp campos())
$rows = @(
    @('resolution', 'resolucion', 'x1'),
    @('frame_rate', 'fotogramas', '30'),
    @('contact_shading', 'sombreado', 'off'),
    @('glow', 'brillo', 'full')
)
foreach ($r in $rows) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^=;#]*?)[ \t]*=')
        if ($m.Success -and ($m.Groups[1].Value -ceq $r[0] -or $m.Groups[1].Value -ceq $r[1])) { $lines[$i] = "$($r[0])=$($r[2])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$($r[0])=$($r[2])") }
}
$out = ($lines -join $nl) + $(if ($endNl) { $nl } else { '' })
[IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  resolution=x1 (Native), frame_rate=30, contact_shading=off, glow=full: the README order for a slow game'
Write-Output '[OK]   SI LITE applied. Start Shining Force Neo: the settings window shows Resolution Native and Frame rate 30.'
exit 0
