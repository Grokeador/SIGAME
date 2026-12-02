# SI LITE - Donkey Kong Bananza, dkb-pc-recomp native PC port 0.5.5 (Lucas-blip-png/dkb-pc-recomp, GPL-3.0) - by SI NEWS, MIT.
# For cards with 4 GB of video memory and gaming laptops (RTX 3050 Ti Laptop, GTX 1650, GTX 1050 Ti). The values are the
# "Suggested settings" of the port's own guide (docs/4gb-vram-optimization.md); keys, ranges and defaults from runtime/cfg.c:
#   output_res = 1920x1080   the game's display: Bananza's own is 2880x1620 and "Above 1920x1080 the game's texture
#                            heap and memory pool grow with it"; "1920x1080 with upscaler = fsr is the better trade"
#   upscaler = fsr, sharpness = 40, scene_res = auto   the game's own upscaler (sharpness default 80); scene_res full
#                            "costs more VRAM: leave it at auto on 4 GB cards"
#   tex_vram_pressure = 75   cached textures released from 75 % of VRAM (default 90): "it may stop the freezes" the
#                            guide reports on a 4 GB card ("not been measured on 4 GB cards yet", its own words)
#   split_draws = 16, split_us = 100   the GPU work handed over in smaller parts (defaults 64 and 1000)
#   fps_limit = 60, vk_present = mailbox, window_mode = borderless, assume_focus = 1, perf_overlay = fps
# replay_threads is left to the port: unset it is already 6 from 12 logical processors (the guide's 6).
# dkb.ini sits beside dkb.exe (cfg.c find_ini); with no dkb.ini the port copies an older totk.ini there, so that one is
# the start. Read like cfg_load: key = value, both trimmed, any case, DKB_ optional, #, ; and [ lines skipped, the last
# line of a key wins. Each key changes only on its own last line or goes at the end of its section (made when
# missing, cfg.c sections[]); every other line stays. Backup first (dkb.ini.sigame.bak, or dkb.ini.sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-DkbDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'dkb.exe'))
}
function Find-DkbDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-DkbDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'dkb.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_DKB_DIR) { $env:SIGAME_DKB_DIR } else { Find-DkbDir }
if (-not (Test-DkbDir $Dir)) {
    Write-Output '[FAIL] Donkey Kong Bananza recompiled not found (dkb.exe). Build it with the port''s launcher first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'dkb.ini'
$Old = Join-Path $Dir 'totk.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   dkb.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   dkb.ini removed: the port is back on its own defaults.'
        exit 0
    }
    Write-Output '[FAIL] No backup dkb.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'dkb' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Donkey Kong Bananza is running: close it first (the port saves its menu values to dkb.ini as it runs).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force } else { [IO.File]::WriteAllText($New, '') }
}

$lines = New-Object System.Collections.Generic.List[string]
$src = if ($had) { $Ini } elseif (Test-Path -LiteralPath $Old) { $Old } else { $null }
if ($src) {
    $text = [IO.File]::ReadAllText($src)
    if ($text.Length) {
        $parts = $text -split "`n"
        if ($text.EndsWith("`n")) { $parts = $parts[0..($parts.Count - 2)] }
        foreach ($l in $parts) { $lines.Add($l.TrimEnd("`r")) }
    }
}
function Get-KeyIndex([string]$k) {
    $at = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim().TrimStart([char]0xFEFF)
        if (-not $t -or $t -match '^[#;\[]') { continue }
        $eq = $t.IndexOf('=')
        if ($eq -lt 0) { continue }
        $n = $t.Substring(0, $eq).Trim().ToUpperInvariant()
        if ($n.StartsWith('DKB_')) { $n = $n.Substring(4) }
        if ($n -ceq $k.ToUpperInvariant()) { $at = $i }
    }
    return $at
}
function Set-Key([string]$k, [string]$v, [string]$sec) {
    $i = Get-KeyIndex $k
    if ($i -ge 0) { $lines[$i] = "$k = $v"; return }
    $g = -1
    for ($j = 0; $j -lt $lines.Count; $j++) { if ($lines[$j].Trim() -ieq "[$sec]") { $g = $j; break } }
    if ($g -lt 0) { $lines.Add("[$sec]"); $g = $lines.Count - 1 }
    $e = $g + 1
    while ($e -lt $lines.Count -and $lines[$e].Trim() -notmatch '^\[') { $e++ }
    while ($e -gt $g + 1 -and -not $lines[$e - 1].Trim()) { $e-- }
    $lines.Insert($e, "$k = $v")
}

$set = @(
    @('fps_limit', '60', 'frame rate'),
    @('tex_vram_pressure', '75', 'performance'), @('split_draws', '16', 'performance'), @('split_us', '100', 'performance'),
    @('vk_present', 'mailbox', 'display'), @('window_mode', 'borderless', 'display'), @('assume_focus', '1', 'display'),
    @('perf_overlay', 'fps', 'display'), @('output_res', '1920x1080', 'display'), @('scene_res', 'auto', 'display'),
    @('upscaler', 'fsr', 'display'), @('sharpness', '40', 'display')
)
foreach ($s in $set) { Set-Key $s[0] $s[1] $s[2] }

$sb = New-Object System.Text.StringBuilder
foreach ($l in $lines) { [void]$sb.Append("$l`n") }
[IO.File]::WriteAllText($Ini, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  output_res = 1920x1080, upscaler = fsr, sharpness = 40, scene_res = auto'
Write-Output '[SET]  tex_vram_pressure = 75, split_draws = 16, split_us = 100'
Write-Output '[SET]  fps_limit = 60, vk_present = mailbox, window_mode = borderless, perf_overlay = fps'
Write-Output '[OK]   SI LITE applied. Start Donkey Kong Bananza: the port''s own 4 GB VRAM settings, frame rate top right.'
exit 0
