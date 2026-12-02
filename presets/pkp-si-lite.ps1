# SI LITE - Pokopia, Recompia native PC port 0.22.4 (Dittobyte/Recompia, GPL-3.0) - by SI NEWS, MIT.
# For integrated graphics and entry laptops. Writes to controls.ini the same rows the game's F1 Graphics page writes when you
# pick its own "Laptop" preset ("integrated / entry graphics: fewer pixels, 60 fps", runtime/games/pkp/render/pkp_quality.cpp):
#   [display] quality_preset = laptop, render_scale = 75 (percent of the window), fps_limit = 60, anisotropy = 4,
#             lod_bias = 0, shadow_quality = default          [upscale] aa = off
# plus the README's own fixes for "Low frame rate, or a blurry picture":
#   [display] window_mode = borderless   the picture size is fixed at start: "Start Windowed (1280x720 by default) and press
#                                        Alt+Enter, and the picture stays 720p, scaled up"
#   [upscale] mode = off, only when it was fsr3, dlss or dlaa: "FSR 3 and DLSS / DLAA are there but don't look good yet ...
#                                        Leave them off for now" (FSR 1, NIS and the others you chose are kept)
# Keys, values and sections from runtime/docs/controls_schema.json. controls.ini sits in the game folder (README "Where your
# saves, logs and settings are"): the launcher's game_dir (launcher.json), else the folder with pkp.exe. Read like
# play_config.cpp parse_onto: [section] and key = value, both trimmed, any case, # and ; lines skipped, a # or ; after a space
# ends the value, the last line of a key wins. Each key changes on its own lines in its section or goes at the end of that
# section (made when missing); every other line stays, line ends as they were. Backup first (controls.ini.sigame.bak, or
# controls.ini.sigame.new when there was no file); -Undo puts it back. A [pkp] quality_preset in pkp.ini wins over the
# texture, shadow and anti-aliasing rows (pkp_quality.cpp apply): the script says so and leaves pkp.ini as it is.
param(
    [switch]$Undo
)

function Test-PkpDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'pkp.exe'))
}
function Find-PkpDir {
    $lj = Join-Path $env:APPDATA 'org.pkp-recomp.launcher\launcher.json'
    if (Test-Path -LiteralPath $lj) {
        try { $g = (Get-Content -LiteralPath $lj -Raw | ConvertFrom-Json).game_dir } catch { $g = $null }
        if (Test-PkpDir $g) { return $g }
    }
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Recompia', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-PkpDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'pkp.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_PKP_DIR) { $env:SIGAME_PKP_DIR } else { Find-PkpDir }
if (-not (Test-PkpDir $Dir)) {
    Write-Output '[FAIL] Pokopia recompiled not found (pkp.exe). Set the game up with the Recompia launcher first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'controls.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   controls.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   controls.ini removed: the game is back on its own defaults.'
        exit 0
    }
    Write-Output '[FAIL] No backup controls.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'pkp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Pokopia is running: close it first (F1 in the game writes controls.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force } else { [IO.File]::WriteAllText($New, '') }
}

$lines = New-Object System.Collections.Generic.List[string]
$nl = "`n"
if ($had) {
    $text = [IO.File]::ReadAllText($Ini)
    if ($text.Contains("`r`n")) { $nl = "`r`n" }
    if ($text.Length) {
        $parts = $text -split "`n"
        if ($text.EndsWith("`n")) { $parts = $parts[0..($parts.Count - 2)] }
        foreach ($l in $parts) { $lines.Add($l.TrimEnd("`r")) }
    }
}
function Get-Sec([int]$i) {
    $t = $lines[$i].Trim().TrimStart([char]0xFEFF)
    if ($t -match '^\[(.*)\]$') { return $Matches[1].Trim().ToLowerInvariant() }
    return $null
}
# Line numbers of the key (or its older name) inside [sec]
function Get-KeyLines([string]$sec, [string[]]$names) {
    $at = @()
    $cur = ''
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $s = Get-Sec $i
        if ($null -ne $s) { $cur = $s; continue }
        if ($cur -ne $sec) { continue }
        $t = $lines[$i].Trim()
        if (-not $t -or $t -match '^[#;]') { continue }
        $eq = $t.IndexOf('=')
        if ($eq -lt 0) { continue }
        if ($names -contains $t.Substring(0, $eq).Trim().ToLowerInvariant()) { $at += $i }
    }
    return , $at
}
function Get-Val([string]$sec, [string]$k) {
    $at = Get-KeyLines $sec @($k)
    if (-not $at.Count) { return '' }
    $t = $lines[$at[-1]].Trim()
    $v = $t.Substring($t.IndexOf('=') + 1)
    if ($v -match '^(.*?)[ \t][#;]') { $v = $Matches[1] }
    return $v.Trim().ToLowerInvariant()
}
function Set-Key([string]$sec, [string]$k, [string]$v, [string[]]$old = @()) {
    $at = Get-KeyLines $sec (@($k) + $old)
    if ($at.Count) {
        foreach ($i in $at) { $lines[$i] = "$k = $v" }
        return
    }
    $g = -1
    for ($j = 0; $j -lt $lines.Count; $j++) { if ((Get-Sec $j) -eq $sec) { $g = $j } }
    if ($g -lt 0) {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $g = $lines.Count - 1
    }
    $e = $g + 1
    while ($e -lt $lines.Count -and $null -eq (Get-Sec $e)) { $e++ }
    while ($e -gt $g + 1 -and -not $lines[$e - 1].Trim()) { $e-- }
    $lines.Insert($e, "$k = $v")
}

Set-Key 'display' 'quality_preset' 'laptop'
Set-Key 'display' 'render_scale' '75'
Set-Key 'display' 'fps_limit' '60' @('fps_cap')
Set-Key 'display' 'anisotropy' '4'
Set-Key 'display' 'lod_bias' '0'
Set-Key 'display' 'shadow_quality' 'default'
Set-Key 'display' 'window_mode' 'borderless'
Set-Key 'upscale' 'aa' 'off'
$up = Get-Val 'upscale' 'mode'
if ($up -in 'fsr3', 'dlss', 'dlaa') { Set-Key 'upscale' 'mode' 'off' }

$sb = New-Object System.Text.StringBuilder
foreach ($l in $lines) { [void]$sb.Append("$l$nl") }
[IO.File]::WriteAllText($Ini, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  quality_preset = laptop: render_scale = 75, fps_limit = 60, anisotropy = 4, shadows default, aa off'
Write-Output '[SET]  window_mode = borderless (the picture follows your screen, not a 720p window scaled up)'
if ($up -in 'fsr3', 'dlss', 'dlaa') { Write-Output "[SET]  upscaler $up -> off (the port's README: it does not look good yet)" }
$pk = Join-Path $Dir 'pkp.ini'
if (Test-Path -LiteralPath $pk) {
    $q = ''; $cur = ''
    foreach ($l in [IO.File]::ReadAllLines($pk)) {
        $t = $l.Trim()
        if ($t -match '^\[(.*)\]$') { $cur = $Matches[1].Trim().ToLowerInvariant(); continue }
        if ($cur -eq 'pkp' -and $t -match '^quality_preset\s*=\s*([^\s#;]*)') { $q = $Matches[1] }
    }
    if ($q) { Write-Output "[INFO] pkp.ini sets [pkp] quality_preset = ${q}: it wins over the texture, shadow and anti-aliasing rows. Remove that line to use Laptop." }
}
Write-Output '[OK]   SI LITE applied. Start Pokopia from the launcher: the port''s Laptop preset, borderless at your screen''s size.'
exit 0
