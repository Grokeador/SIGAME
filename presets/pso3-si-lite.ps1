# SI LITE - Phantasy Star Online Episode III: C.A.R.D. Revolution (GameCube), Caelum native PC port 1.0.4
# (theanine3D/Caelum, GPL-3.0, your own disc image) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards.
# Sets in caelum.ini, the port's own settings file next to Caelum.exe (caelum/runtime/pso_config.h, launcher_boot.h),
# table [video], two rows of the port's own Options (caelum/gfx/pso_launcher.cpp OptDef list):
#   internal_scale=1   Internal resolution 1x of the GameCube frame buffer instead of Auto (0), which follows the window
#                      size (about 2.25x in a 1080p window); 1x is what the port itself picks for Auto on a low-power GPU
#                      ("so a 1080p window does not render at ~2.25x there")
#   unlock_fps=2       Unlock framerate 60 fps instead of Unlimited (1): the frames are interpolated, the game's own
#                      simulation stays at 30 Hz (caelum/launcher/README.md)
# Effects (per-pixel light, AO, shadows, HDR, bloom, depth of field) are already off by default and stay as you chose.
# Read like the port: [section] and key=value, both trimmed, ; and # lines skipped, the last line of a key wins. The key
# changes on its own lines in its section or goes at the end of that section (made when missing); every other line stays,
# line ends as they were. Backup first (caelum.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-CaeDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'Caelum.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'caelum.ini'))
}
function Find-CaeDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-CaeDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'Caelum.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-CaeDir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_PSO3_DIR) { $env:SIGAME_PSO3_DIR } else { Find-CaeDir }
if (-not (Test-CaeDir $Dir)) {
    Write-Output '[FAIL] Caelum (PSO Episode III) not found (Caelum.exe with caelum.ini beside it): start Caelum.exe once and pick your disc image (it writes caelum.ini), close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'caelum.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   caelum.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup caelum.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'Caelum' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Caelum is running: close it first (it saves caelum.ini).'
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

$sec = 'video'
$rows = [ordered]@{ 'internal_scale' = '1'; 'unlock_fps' = '2' }
$was = @{}
foreach ($k in $rows.Keys) {
    $v = $rows[$k]
    $cur = ''; $hit = $false; $last = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if ($t.StartsWith(';') -or $t.StartsWith('#')) { continue }
        if ($t.StartsWith('[')) { $c = $t.IndexOf(']'); if ($c -gt 0) { $cur = $t.Substring(1, $c - 1) }; continue }
        if ($cur -ne $sec) { continue }
        if ($t) { $last = $i }
        $eq = $t.IndexOf('=')
        if ($eq -lt 0 -or $t.Substring(0, $eq).Trim() -cne $k) { continue }
        $was[$k] = $t.Substring($eq + 1).Trim()
        $lines[$i] = "$k=$v"; $hit = $true
    }
    if ($hit) { continue }
    if ($last -lt 0) {
        $h = -1
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i].Trim() -ceq "[$sec]") { $h = $i } }
        if ($h -ge 0) { $last = $h }
    }
    if ($last -ge 0) { $lines.Insert($last + 1, "$k=$v") }
    else {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $lines.Add("$k=$v")
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$names = @{ '0' = 'Auto'; '1' = '1x' }
$s = if ($was['internal_scale']) { $was['internal_scale'] } else { '0' }
$sn = if ($names.ContainsKey($s)) { $names[$s] } else { "${s}x" }
Write-Output "[SET]  Internal resolution 1x (was $sn), frame rate 60 fps instead of Unlimited"
Write-Output '[OK]   SI LITE applied. Start Caelum.exe: it reads caelum.ini at start.'
exit 0
