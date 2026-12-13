# SI LITE - Sunset Riders, Sunset Riders 1.0.4 native Windows port (cheviman/sunset-port, BSD-3-Clause, your own
# arcade ROM set) - by SI NEWS, MIT. For integrated graphics, laptops and old PCs. Sets the port's lightest picture in
# ssriders.ini, its settings file beside ssriders.exe (ports/sdl/main.c saves_folder: the executable's folder on
# Windows; RecompLauncher's folder when it starts the game), which the game reads at start (console/settings.c):
#   pixels=sharp   the picture's pixels as they are: no CRT overlay drawn over each frame, no smoothing (the port's
#                  choices sharp, smooth, bilinear, crt; sharp is its default)
#   wide=off       the picture 288 columns wide like the board: WIDE draws the extra columns of the stage's map and
#                  its sprites on each side every frame (console/wide.c); default auto
# Window size, full screen, vsync, sound, difficulty, controls and every other line stay.
# Read like the port (console_settings_open): lines starting with # or ; skipped, "name=value" with no spaces, the
# last line of a name wins. Every pixels/wide line gets the new value, a missing one goes at the end; line ends and BOM
# stay. Backup first (ssriders.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-SunsetDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'ssriders.ini')) -and (Test-Path -LiteralPath (Join-Path $d 'ssriders.exe'))
}
function Find-SunsetDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-SunsetDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'ssriders.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-SunsetDir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_SUNSET_DIR) { $env:SIGAME_SUNSET_DIR } else { Find-SunsetDir }
if (-not (Test-SunsetDir $Dir)) {
    Write-Output '[FAIL] Sunset Riders port not found (ssriders.ini beside ssriders.exe): start the game once, open OPTIONS and leave it, close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'ssriders.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   ssriders.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup ssriders.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'ssriders' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Sunset Riders is running: close it first (its OPTIONS write ssriders.ini).'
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
if ($lines.Count -eq 1 -and $lines[0] -eq '') { $lines.RemoveAt(0) }

$want = [ordered]@{ 'pixels' = 'sharp'; 'wide' = 'off' }
$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $l = $lines[$i]
    $eq = $l.IndexOf('=')
    if ($l -eq '' -or $l[0] -eq '#' -or $l[0] -eq ';' -or $eq -lt 0) { continue }
    # the port's sscanf("pixels=%31s"): the name from the line's first character, no spaces
    $k = $l.Substring(0, $eq)
    if (-not $want.Contains($k)) { continue }
    $was[$k] = ($l.Substring($eq + 1) -split '\s', 2)[0]
    $lines[$i] = "$k=$($want[$k])"
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k=$($want[$k])") } }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

function Get-Was([string]$k, [string]$def) { if ($was.ContainsKey($k) -and $was[$k]) { return $was[$k] } return $def }
Write-Output "[SET]  Pixels sharp, no CRT overlay or smoothing (was $(Get-Was 'pixels' 'sharp'))"
Write-Output "[SET]  WIDE off, the board's own 288 columns (was $(Get-Was 'wide' 'auto'))"
Write-Output '[OK]   SI LITE applied. Start ssriders.exe: the game reads ssriders.ini at start (OPTIONS > VIDEO shows it).'
exit 0
