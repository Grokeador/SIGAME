# SI LITE - Mobile Suit Gundam Extreme VS. Maxi Boost ON, Robot vs exMBO 0.8 native Windows port (azlekayn/Robot-vs-exMBO,
# GPL-2.0, your own game's PS4 dump) - by SI NEWS, MIT. For integrated graphics, laptops and old cards. Sets one line in
# exmbo.ini, the port's settings file in its folder (beside exMBO-Launcher.exe, the game in bin\exmbo.exe:
# packaging/windows/package.sh), which the port reads at every start and turns into patches (run.py):
#   render_resolution=720p   Graphics > Render resolution 720p: the port's own "Resolution Patch - 720p"
#                            (patches/MBON.xml: "Renders at 1280x720: the 3D scene, menus and HUD, and the picture the
#                            game hands to the display") instead of native 1920x1080, the default
#                            (crates/port-core/src/steps/graphics_options.rs patch_names)
# Read like the port (graphics_options.rs read_ini): a line counts when it has '=' and does not start with '#', key and
# value trimmed, the last line of a key wins. Every render_resolution line gets the new value or it goes at the end, as
# the port's own write_keys does; frame rate, upscaler, V-Sync, controls and every other line stay, line ends as they
# were. Backup first (exmbo.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-ExmboDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'exmbo.ini')) -and
        ((Test-Path -LiteralPath (Join-Path $d 'bin\exmbo.exe')) -or (Test-Path -LiteralPath (Join-Path $d 'launcher\robot-vs-exmbo-port.png')))
}
function Find-ExmboDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-ExmboDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'exmbo.ini' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-ExmboDir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_EXMBO_DIR) { $env:SIGAME_EXMBO_DIR } else { Find-ExmboDir }
if (-not (Test-ExmboDir $Dir)) {
    Write-Output '[FAIL] Robot vs exMBO not found (exmbo.ini beside exMBO-Launcher.exe, the game in bin\exmbo.exe): start exMBO-Launcher.exe once, close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'exmbo.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   exmbo.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup exmbo.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'exmbo', 'exMBO-Launcher', 'Robot-vs-exMBO', 'Play Robot vs exMBO' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Robot vs exMBO or its launcher is running: close it first (the port reads exmbo.ini at start and writes it from its menus).'
    exit 4
}

$bytes = [IO.File]::ReadAllBytes($Cfg)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$was = ''; $hit = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    $l = $lines[$i]
    $eq = $l.IndexOf('=')
    if ($eq -lt 0 -or $l.TrimStart().StartsWith('#')) { continue }
    if ($l.Substring(0, $eq).Trim() -cne 'render_resolution') { continue }
    $was = $l.Substring($eq + 1).Trim()
    $lines[$i] = 'render_resolution=720p'; $hit = $true
}
if (-not $hit) { $lines.Add('render_resolution=720p') }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$w = if ($was) { $was } else { 'native' }
Write-Output "[SET]  Render resolution 720p, 1280x720 with the port's own resolution patch (was $w)"
Write-Output '[OK]   SI LITE applied. Start exMBO-Launcher.exe: the port reads exmbo.ini at start (Graphics > Render resolution shows it).'
exit 0
