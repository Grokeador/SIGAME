# SI LITE - Sega GT Online (Xbox), Sega GT Online PC recompilation v1.58 (PanosK92/sega_gt_online_recompilation, MIT,
# your own disc image) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in settings.ini (beside
# the executable: src/app/settings_parser.cpp), table [graphics], seven lines as settings.defaults.ini documents them:
#   resolution_multiplier = 2       1280 x 960 internal 3D resolution (2 x the original 640 x 480) instead of the default 5
#                                   (3200 x 2400, src/render/render_resolution.h)
#   hdr = false                     16-bit HDR rendering and Windows HDR output off
#   motion_blur = false             depth-aware camera, car and wheel motion blur off
#   depth_of_field = false          "Off restores original Xbox depth of field"
#   screen_space_lighting = false   ambient occlusion (CORTAO) with indirect light bounce off
#   volumetric_lighting = false     volumetric sun shafts off
#   ssr = false                     live car reflections and screen-space reflections off
# Upscaler, frame limit, V-Sync, window mode, shadows, materials, HD textures, wheel, online and every other line stay.
# Backup first (settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'sega_gt_online*.exe'
function Find-SegaGtDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Sega GT Online', 'sega_gt_online', 'SegaGT', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName 'settings.ini') } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_SEGAGT_DIR) { $env:SIGAME_SEGAGT_DIR } else { Find-SegaGtDir }
$Cfg = if ($Dir) { Join-Path $Dir 'settings.ini' } else { $null }
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if ($Cfg -and (Test-Path -LiteralPath $Bak)) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (-not $Cfg -or -not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] settings.ini not found: start sega_gt_online_windows.exe once (it creates settings.ini beside itself), close it, then apply again.'
    exit 2
}
if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -like 'sega_gt_online*' }) {
    Write-Output '[FAIL] Sega GT Online is running: close it first.'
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

# "[graphics]" then "key = value" lines, ";" comments (settings.defaults.ini). The parser rejects a key written twice, so
# an existing line is changed in place and a missing one is added once at the end of [graphics].
$sec = 'graphics'
$rows = [ordered]@{ 'resolution_multiplier' = '2'; 'hdr' = 'false'; 'motion_blur' = 'false'; 'depth_of_field' = 'false';
    'screen_space_lighting' = 'false'; 'volumetric_lighting' = 'false'; 'ssr' = 'false' }
foreach ($k in $rows.Keys) {
    $v = $rows[$k]
    $cur = ''; $hit = $false; $last = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*\[([^\]]+)\]\s*$') { $cur = $Matches[1].Trim().ToLower(); continue }
        if ($cur -ne $sec) { continue }
        if ($lines[$i].Trim()) { $last = $i }
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $v"; $hit = $true }
    }
    if ($hit) { continue }
    if ($last -lt 0) {
        $h = -1
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match "^\s*\[\s*$sec\s*\]\s*$") { $h = $i } }
        if ($h -ge 0) { $last = $h }
    }
    if ($last -ge 0) { $lines.Insert($last + 1, "$k = $v") }
    else {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $lines.Add("$k = $v")
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Render resolution 2x (1280 x 960) instead of 5x (3200 x 2400); HDR, motion blur, depth of field, ambient occlusion, volumetric light and screen-space reflections off'
Write-Output '[OK]   SI LITE applied. Start Sega GT Online: it reads settings.ini at start.'
exit 0
