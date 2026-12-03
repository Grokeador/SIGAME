# SI LITE - Phantasy Star Nova, phantasy-star-nova-recomp 0.1.0 Beta 2 (aggc01/phantasy-star-nova-recomp, GPL-2.0) - by
# SI NEWS, MIT. For integrated graphics, laptops and weak cards. Writes to NovaData\Player\settings.ini (the release
# README "Saves, settings and logs"; Phantasy Star Nova.exe starts the game with RECOMP_SETTINGS=./settings.ini there,
# dev/psnova/release/engine/release/play_nova.c) the port's own lighter values (runtime/ui/overlay.cpp F10 menu):
#   render_scale = 1     Resolution 1x, the Vita's own 960 x 544 (the default; "4x and up want a fast GPU")
#   fsr = 0              FSR 3.1 off ("at a GPU cost"); FXAA, "a light pass on the finished frame", stays as it is
#   shadow_filter = 0    Shadow edges Original (the default is 1, Soft)
#   frame_rate = 30      the game's own 30 FPS (the default; 60 is experimental, runtime/gfx/display.c)
# Keys as runtime/core/settings.c reads them: key = value, the name with case. Every other line stays (fullscreen,
# widescreen, controls, language). Backup first (settings.ini.sigame.bak, or .sigame.new when there was no file);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'Phantasy Star Nova.exe'
function Test-NovaDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-NovaDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Phantasy Star Nova', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-NovaDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName 'NovaData\Player') } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_NOVA_DIR) { $env:SIGAME_NOVA_DIR } else { Find-NovaDir }
if (-not (Test-NovaDir $Dir)) {
    Write-Output '[FAIL] Phantasy Star Nova (PC recomp) not found (Phantasy Star Nova.exe). Extract the release first, then apply again.'
    exit 2
}
$Player = Join-Path $Dir 'NovaData\Player'
if (-not (Test-Path -LiteralPath $Player)) {
    Write-Output '[FAIL] NovaData\Player is missing: open Setup Phantasy Star Nova.exe and finish the setup first.'
    exit 2
}
$Ini = Join-Path $Player 'settings.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   settings.ini removed: the port uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'game_host' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Phantasy Star Nova is running: close it first (its F10 menu writes settings.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { '' }
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Keys as settings.c reads them: name = value, the name with case (strcmp).
$rows = [ordered]@{ 'render_scale' = '1'; 'fsr' = '0'; 'shadow_filter' = '0'; 'frame_rate' = '30' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^=#;\[]*?)[ \t]*=')
        if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
[IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  Resolution 1x (960 x 544), FSR 3.1 off, shadow edges Original, frame rate 30 (the game''s own)'
Write-Output '[OK]   SI LITE applied. Open Phantasy Star Nova.exe: F10 shows Resolution 1x.'
exit 0
