# SI ULTRA - Zelda: Tears of the Kingdom, UltraTears native PC port (kuraeow/ultratears, GPL-3.0) - by SI NEWS, MIT.
# The game reads its settings from ultratears.cfg beside UltraTears.exe, one key=value per line, at its start; a key
# left out is the game's default (src/launcher/ui.cpp, "Play: the game's settings"). Keys and values from the launcher's
# own option lists (src/launcher/ui.cpp WINDOW_OPTS, RES_16_9.., FPS_OPTS, UPSCALER_OPTS, SCALE_FSR3):
#   resolution=display  the screen's own size, whatever its shape (16:9, 16:10, 21:9, 32:9); unset = 1920x1080
#   fps=display         the frame limit = the screen's refresh rate; unset = 60
#   antialias=fsr3      FSR 3.1: temporal, "sharper and steadier in motion" than FSR 1 (README), anti-aliases by itself;
#                       it takes only scales below 100%, so a scale of 100/150/200 goes back to the game's own (5/6),
#                       as the launcher does; a lower scale you chose (50/59/67/77) is kept
#   window=borderless   the launcher's Borderless row (Alt+Tab without a mode switch); unset = a window on a PC
# Every other line (mods_order, mods_off, cheats_on, lang, vsync, sharpness, ...) is kept in its place, as the launcher's
# cfg_set() does. Backup first (ultratears.cfg.sigame.bak); -Undo restores it byte-for-byte.
param(
    [switch]$Undo
)

function Test-UtDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'UltraTears.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'ultratears.cfg'))
}
function Find-UtDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-UtDir $r[0]) { return $r[0] }
        $hits = Get-ChildItem -LiteralPath $r[0] -Include 'UltraTears.exe', 'ultratears-launcher.ini' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue
        foreach ($h in $hits) {
            if (Test-UtDir $h.DirectoryName) { return $h.DirectoryName }
            if ($h.Name -ieq 'ultratears-launcher.ini') {
                # The launcher keeps another install folder in its own ini (src/launcher/launcher.h: install=)
                $line = Get-Content -LiteralPath $h.FullName -ErrorAction SilentlyContinue | Where-Object { $_ -like 'install=*' } | Select-Object -First 1
                if ($line -and (Test-UtDir $line.Substring(8).TrimEnd())) { return $line.Substring(8).TrimEnd() }
            }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_UT_DIR) { $env:SIGAME_UT_DIR } else { Find-UtDir }
if (-not (Test-UtDir $Dir)) {
    Write-Output '[FAIL] UltraTears not found (UltraTears.exe + ultratears.cfg). Prepare the game once in UltraTears Launcher, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'ultratears.cfg'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup ultratears.cfg.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   ultratears.cfg restored from the backup.'
    exit 0
}

if (Get-Process -Name 'UltraTears', 'UltraTears Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] UltraTears or its launcher is running: close them first (the game reads ultratears.cfg as it starts).'
    exit 4
}

if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }

# Read like cfg_read(): split on LF, drop one trailing CR.
$text = [IO.File]::ReadAllText($Cfg)
$lines = New-Object System.Collections.Generic.List[string]
if ($text.Length) {
    $parts = $text -split "`n"
    if ($text.EndsWith("`n")) { $parts = $parts[0..($parts.Count - 2)] }
    foreach ($l in $parts) { $lines.Add($l.TrimEnd("`r")) }
}
function Get-Key([string]$k) {
    foreach ($l in $lines) { if ($l.StartsWith("$k=", [StringComparison]::Ordinal)) { return $l.Substring($k.Length + 1) } }
    return ''
}
# As cfg_set(): the first line of the key replaced in place, later ones dropped, appended when absent; '' removes it.
function Set-Key([string]$k, [string]$v) {
    $out = New-Object System.Collections.Generic.List[string]
    $done = $false
    foreach ($l in $lines) {
        if ($l.StartsWith("$k=", [StringComparison]::Ordinal)) {
            if (-not $done -and $v) { $out.Add("$k=$v") }
            $done = $true
            continue
        }
        $out.Add($l)
    }
    if (-not $done -and $v) { $out.Add("$k=$v") }
    $script:lines = $out
}

$scale = Get-Key 'scale'
Set-Key 'resolution' 'display'
Set-Key 'fps' 'display'
Set-Key 'antialias' 'fsr3'
if ($scale -in '100', '150', '200') { Set-Key 'scale' ''; $scale = '' }
Set-Key 'window' 'borderless'

$sb = New-Object System.Text.StringBuilder
foreach ($l in $lines) { [void]$sb.Append("$l`n") }
[IO.File]::WriteAllText($Cfg, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

$sc = if ($scale) { "$scale%" } else { "the game's own 5/6" }
Write-Output '[SET]  resolution=display fps=display window=borderless'
Write-Output "[SET]  antialias=fsr3 (FSR 3.1, scale $sc)"
Write-Output '[OK]   SI ULTRA applied. Start UltraTears: your screen''s resolution and refresh rate, FSR 3.1, borderless.'
exit 0
