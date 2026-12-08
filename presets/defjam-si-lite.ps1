# SI LITE - Def Jam Vendetta (PS2, USA), Def Jam Vendetta Remix native port 0.2.5-test (mechplaysgames/Def-Jam-Vendetta-
# Remix-Public, GPL-3.0, your own disc) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in
# launcher.cfg, the launcher's own settings file in the game folder beside DefJamLauncher.exe (tools/launcher/launcher.cpp
# load/save: key=value lines, the last line of a key wins), the two render lines of the launcher's own HANDHELD SETTINGS
# (applyHandheld, "720p detail fitted to the screen ... medium sharpening") instead of the defaults:
#   scale=3   720p detail (PS2X_GPU_SCALE: 512 x 448 times 3) instead of 10, "4K + smoother edges" (5120 x 4480)
#   sharp=2   medium texture sharpening instead of 3, strong
# The picture is still fitted to your screen. Display mode, aspect, renderer, hi-res images and movies, controls, sound
# and every other line stay. Backup first (launcher.cfg.sigame.bak); -Undo puts it back. The scale only counts with the
# GPU renderer (renderer=0, the default): the script says so when the software renderer is chosen.
param(
    [switch]$Undo
)

function Test-DjDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'DefJamLauncher.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'ps2EntryRunner.exe'))
}
function Find-DjDir {
    $roots = @()
    foreach ($d in 'Desktop', 'Documents', 'Downloads', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-DjDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'DefJamLauncher.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-DjDir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_DEFJAM_DIR) { $env:SIGAME_DEFJAM_DIR } else { Find-DjDir }
if (-not (Test-DjDir $Dir)) {
    Write-Output '[FAIL] Def Jam Vendetta Remix not found (DefJamLauncher.exe with ps2EntryRunner.exe): unzip the port''s Windows build, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'launcher.cfg'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   launcher.cfg restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup launcher.cfg.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] launcher.cfg not found: open DefJamLauncher.exe once and finish the disc setup (it saves your choices), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'DefJamLauncher', 'ps2EntryRunner' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Def Jam Vendetta (the launcher or the game) is running: close it first (the launcher saves launcher.cfg).'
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

$rows = [ordered]@{ 'scale' = '3'; 'sharp' = '2' }
$was = @{}
$renderer = ''
for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match '^\s*renderer=\s*(-?\d+)') { $renderer = $Matches[1] } }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -notmatch "^\s*$k=(.*)$") { continue }
        $was[$k] = $Matches[1].Trim()
        $lines[$i] = "$k=$($rows[$k])"; $hit = $true
    }
    if (-not $hit) { $was[$k] = ''; $lines.Add("$k=$($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$s = if ($was['scale']) { $was['scale'] } else { '10' }
Write-Output "[SET]  Resolution 720p detail (scale 3, was $s), texture sharpening medium (sharp 2)"
if ($renderer -and $renderer -ne '0') { Write-Output '[NOTE] The renderer is Software: the scale only counts with the GPU renderer (RENDERER row in the launcher).' }
Write-Output '[OK]   SI LITE applied. Open DefJamLauncher.exe and choose PLAY: it reads launcher.cfg at start.'
exit 0
