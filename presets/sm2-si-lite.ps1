# SI LITE - Spider-Man 2 (Xbox), WebBug2 native Windows port 0.4.3 by w1284603830 (GPL-2.0, your own World disc) -
# by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in sm2.ini (beside sm2.exe and SM2Launcher.exe,
# the file the game, its pause menu, SM2Launcher.exe and RecompLauncher all read and write; recomplauncher.json,
# port/loader/src/sm2_ini.h) the exact rows RecompLauncher's own choices write:
#   render = scale, scale = 1.500   Resolution "720" (960 x 720, 1.5x the Xbox's 480 lines) instead of the default
#                                   3x, 1440 lines (1920 x 1440; port/loader/src/common.h, launcher.cpp)
#   anisotropy = 0                  Texture filtering "Off", the Xbox's own filtering, instead of 8x
# Anti-aliasing (SMAA), 60 fps, window, fullscreen, widescreen, camera, mouse, controls, language and every other line
# stay. Read like the game (port/loader/src/settings.cpp): a line starting with '#' is skipped, the name runs to the
# first space or '=', the value is the first word after '=', the last line of a name wins. Every line of these names
# gets the new value or it goes at the end, line ends as they were (CRLF for a new file); a UTF-8 BOM is dropped.
# Backup first (sm2.ini.sigame.bak, or .sigame.new when there was no file); -Undo puts it back. SM2Launcher in
# fullscreen with a chosen display mode renders at that mode's height when you click save (launcher.cpp).
param(
    [switch]$Undo
)

function Test-Sm2Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'sm2.exe')) -and
        (Test-Path -LiteralPath (Join-Path $d 'SM2Launcher.exe'))
}
function Find-Sm2Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Sm2Dir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'SM2Launcher.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Sm2Dir $_.DirectoryName } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_SM2_DIR) { $env:SIGAME_SM2_DIR } else { Find-Sm2Dir }
if (-not (Test-Sm2Dir $Dir)) {
    Write-Output '[FAIL] Spider-Man 2 WebBug2 not found (sm2.exe with SM2Launcher.exe). Unzip the release and run SM2Launcher.exe once, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'sm2.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   sm2.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   sm2.ini removed: the game uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup sm2.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'sm2', 'SM2Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Spider-Man 2 or SM2Launcher is running: close both first (they write sm2.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$bytes = if ($had) { [IO.File]::ReadAllBytes($Ini) } else { @() }
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { '' }
$nl = if ($text.Contains("`r`n") -or -not $had) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

function Get-Key([string]$l) {
    if ($l.StartsWith('#')) { return $null }
    $m = [regex]::Match($l, '^\s*([^=\s]+)\s*=\s*(\S+)')
    if (-not $m.Success) { return $null }
    return @($m.Groups[1].Value, $m.Groups[2].Value)
}
$render = 'scale'; $scale = 3.0
foreach ($l in $lines) {
    $kv = Get-Key $l
    if ($null -eq $kv) { continue }
    if ($kv[0] -ceq 'render') { $render = $kv[1] }
    elseif ($kv[0] -ceq 'scale') { $v = 0.0; if ([double]::TryParse($kv[1], [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$v)) { $scale = [math]::Min([math]::Max($v, 0.5), 8.0) } }
}
$n = 0
$was = if ($render -ceq 'native') { 'the window size' }
    elseif ([int]::TryParse($render, [ref]$n) -and $n -ge 240) { "$n lines" }
    else { "$([math]::Round(480 * $scale)) lines" }
$set = [ordered]@{ render = 'scale'; scale = '1.500'; anisotropy = '0' }
$hit = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $kv = Get-Key $lines[$i]
    if ($null -eq $kv -or -not ($set.Keys -ccontains $kv[0])) { continue }
    $lines[$i] = "$($kv[0]) = $($set[$kv[0]])"; $hit[$kv[0]] = $true
}
foreach ($k in $set.Keys) { if (-not $hit[$k]) { $lines.Add("$k = $($set[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
if ($out -cne $text -or $bom) { [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false))) }

Write-Output "[SET]  Resolution 720 (960 x 720, 1.5x the Xbox) instead of $was, texture filtering off"
Write-Output '[OK]   SI LITE applied. Open SM2Launcher.exe: Render resolution shows 1.5x; RecompLauncher shows Resolution 720 and Texture filtering Off.'
exit 0
