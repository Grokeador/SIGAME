# SI LITE - Gran Turismo 4 ReGPU 0.3.0 beta, native Windows port by zer0ducksgiven (MIT, your own disc image) - by SI NEWS,
# MIT. For integrated graphics, laptops and weak CPUs. Sets in gt4.ini (beside gt4pc.exe, src/host/settings.cpp; the
# launcher's Graphics page writes the same keys, launcher/GT4Launcher/Install.cs) the author's lighter choices:
#   physics_hz = 60            the PS2's own car physics rate instead of 360 Hz: higher rates cost CPU time and run races
#                              uncapped (the launcher's Physics rate note; docs/PHYSICS-360HZ.md: 6 ticks 0.31-0.39 ms a
#                              frame on the game thread, 0.9 ms at worst)
#   render_scale = 1           1x (PS2, 640 x 448): each step up needs much more video memory (the launcher's note)
#   frame_interpolation = false  no extra in-between race pictures (the launcher: costs GPU time)
#   ui_upscale = off           no menu, font and HUD art redrawn 3x or 4x on the GPU
#   settings_version = 2       only when missing or older: the game turns physics_hz 60 of an older file into 360
# Read like the game: '#' ends a line, "key = value" trimmed, names in any case, the last line wins. Every line of
# these keys gets the new value or it goes at the end; resolution, fullscreen, vsync, frame cap, wheel, camera, disc,
# memory card and every other line stay, line ends as they were. Backup first (gt4.ini.sigame.bak, or .sigame.new when
# there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-Gt4Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'gt4pc.exe'))
}
function Find-Gt4Dir {
    $roots = @(, @((Join-Path $env:LOCALAPPDATA 'GT4 ReGPU'), 1))
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Gt4Dir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'gt4pc.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_GT4_DIR) { $env:SIGAME_GT4_DIR } else { Find-Gt4Dir }
if (-not (Test-Gt4Dir $Dir)) {
    Write-Output '[FAIL] Gran Turismo 4 ReGPU not found (gt4pc.exe). Run GT4-ReGPU-Setup first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'gt4.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   gt4.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   gt4.ini removed: the game uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup gt4.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'gt4pc', 'GT4Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Gran Turismo 4 or its launcher is running: close both first (the launcher writes gt4.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { '' }
$bytes = if ($had) { [IO.File]::ReadAllBytes($Ini) } else { @() }
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or -not $had) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

function Get-Key([string]$l) {
    $h = $l.IndexOf('#'); if ($h -ge 0) { $l = $l.Substring(0, $h) }
    $eq = $l.IndexOf('=')
    if ($eq -lt 0) { return $null }
    return @($l.Substring(0, $eq).Trim().ToLowerInvariant(), $l.Substring($eq + 1).Trim())
}
$ver = 0; $hz = 360
foreach ($l in $lines) {
    $kv = Get-Key $l
    if ($null -eq $kv) { continue }
    if ($kv[0] -eq 'settings_version') { $ver = 0; [void][int]::TryParse(($kv[1] -replace '[^0-9].*$', ''), [ref]$ver) }
    if ($kv[0] -eq 'physics_hz') { $n = 0; $hz = if ([int]::TryParse(($kv[1] -replace '[^0-9].*$', ''), [ref]$n)) { [Math]::Min([Math]::Max([int][Math]::Floor(($n + 30) / 60), 1), 16) * 60 } else { 60 } }
}
# as the game reads it: the nearest multiple of 60 (60-960); an older file's 60 Hz is taken as 360
if ($ver -lt 2 -and $hz -eq 60) { $hz = 360 }
$set = [ordered]@{ physics_hz = '60'; render_scale = '1'; frame_interpolation = 'false'; ui_upscale = 'off' }
if ($ver -lt 2) { $set['settings_version'] = '2' }
$hit = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $kv = Get-Key $lines[$i]
    if ($null -eq $kv -or -not $set.Contains($kv[0])) { continue }
    $lines[$i] = "$($kv[0]) = $($set[$kv[0]])"; $hit[$kv[0]] = $true
}
foreach ($k in $set.Keys) { if (-not $hit[$k]) { $lines.Add("$k = $($set[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
if ($out -cne $text) { [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom))) }

Write-Output "[SET]  Physics rate 60 Hz (PS2) instead of $hz Hz, internal resolution 1x (640 x 448), no frame interpolation, sharp UI off"
Write-Output '[OK]   SI LITE applied. Open the launcher: Graphics shows Physics rate 60 Hz and Internal resolution 1x (PS2, 640 x 448).'
exit 0
