# SI LITE - The Legend of Zelda: A Link Between Worlds, A Link Between Screens 0.0.3 native Windows port
# (gminustwo/albs, GPL-2.0, your own game's files) - by SI NEWS, MIT. For integrated graphics, laptops and old cards.
# Sets the author's own "Minimum" video preset (src/albw/overlay.h VideoPresets: resolution 2, filtering 1, no FSR,
# power saving on) in the [native] section of user\albw\settings.ini, the file the launcher reads when it starts the
# game (launcher.cpp StartGame) - in the port's folder when its user\ can be written, else in
# %LOCALAPPDATA%\alinkbetweenscreens (ALBW_NATIVE_HOME names another):
#   resolution=2        3D drawn at 2x the 3DS's 400x240 (default 4)
#   filter=linear       the picture brought to the window with plain linear filtering instead of FSR 1 (default fsr)
#   power_saving=true   the port's power-saving waits on
# Anisotropic filtering (aniso) stays as it is (1 = off, the launcher's default and Minimum's).
# Read like the port (native/runtime/albw/ini.cpp): [section] lines, lines before the first one in [General], ';' and
# '#' lines skipped, name and value trimmed, the first line of a name in its section wins. Every line of the three
# names in [native] gets the new value, a missing one goes at the end of [native] (a missing [native] at the end of the
# file); every other line stays, line ends and BOM too. Backup first (settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-AlbsHome([string]$d) { return $d -and (Test-Path -LiteralPath (Join-Path $d 'user\albw\settings.ini')) }
function Find-AlbsHome {
    if ($env:ALBW_NATIVE_HOME -and (Test-AlbsHome $env:ALBW_NATIVE_HOME)) { return $env:ALBW_NATIVE_HOME }
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'alinkbetweenscreens.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-AlbsHome $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    if ($env:LOCALAPPDATA) {
        $d = Join-Path $env:LOCALAPPDATA 'alinkbetweenscreens'
        if (Test-AlbsHome $d) { return $d }
    }
    return $null
}

$HomeDir = if ($env:SIGAME_ALBS_HOME) { $env:SIGAME_ALBS_HOME } else { Find-AlbsHome }
if (-not (Test-AlbsHome $HomeDir)) {
    Write-Output '[FAIL] A Link Between Screens not found (user\albw\settings.ini beside alinkbetweenscreens.exe or in %LOCALAPPDATA%\alinkbetweenscreens): start the launcher once, choose your game files, close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $HomeDir 'user\albw\settings.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'alinkbetweenscreens', 'albs-direct' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] A Link Between Screens is running: close it first (the launcher and the game''s menu write settings.ini).'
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

$section = 'native'
$want = [ordered]@{ 'resolution' = '2'; 'filter' = 'linear'; 'power_saving' = 'true' }
$was = @{}
$cur = 'General'; $last = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    $t = $lines[$i].Trim(" `t")
    if ($t.Length -ge 2 -and $t[0] -eq '[' -and $t[$t.Length - 1] -eq ']') {
        $cur = $t.Substring(1, $t.Length - 2).Trim(" `t")
        if ($cur -ceq $section) { $last = $i }
        continue
    }
    if ($cur -cne $section) { continue }
    if ($t -ne '') { $last = $i }
    $eq = $t.IndexOf('=')
    if ($t -eq '' -or $t[0] -eq ';' -or $t[0] -eq '#' -or $eq -lt 0) { continue }
    $k = $t.Substring(0, $eq).Trim(" `t")
    if (-not $want.Contains($k)) { continue }
    if (-not $was.ContainsKey($k)) { $was[$k] = $t.Substring($eq + 1).Trim(" `t") }
    $lines[$i] = "$k=$($want[$k])"
}
$add = [string[]]@($want.Keys | Where-Object { -not $was.ContainsKey($_) } | ForEach-Object { "$_=$($want[$_])" })
if ($add.Count) {
    if ($last -ge 0) { $lines.InsertRange($last + 1, $add) }
    else {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim() -ne '') { $lines.Add('') }
        $lines.Add("[$section]"); $lines.AddRange($add)
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

function Get-Was([string]$k, [string]$def) { if ($was.ContainsKey($k) -and $was[$k]) { return $was[$k] } return $def }
Write-Output "[SET]  3D resolution 2x, 800x480 (was $(Get-Was 'resolution' '4'))"
Write-Output "[SET]  Filter linear instead of FSR 1 (was $(Get-Was 'filter' 'fsr'))"
Write-Output "[SET]  Power saving on (was $(Get-Was 'power_saving' 'default'))"
Write-Output '[OK]   SI LITE applied. Start alinkbetweenscreens.exe: the launcher reads settings.ini when it starts the game (its video options show the values).'
exit 0
