# SI LITE - Mega Man 8, Mega Man 8 Recomp 0.1.4 native Windows port of the Saturn game (desmou/MM8Recomp, GPL-3.0, a
# disc image of your own disc) - by SI NEWS, MIT. For integrated graphics, laptops and old cards. Turns off the
# launcher's DISPLAY switch High resolution in the [video] section of launcher.ini, the launcher's file in the game's
# folder (recomp-common launcher/src/app.cpp player_folder: %APPDATA%\Mega Man 8 from SDL_GetPrefPath; in portable
# mode, portable.txt beside the launcher, user\Mega Man 8 there; MEGAMAN8_HOME names another), which it reads when it
# starts megaman8.exe:
#   high_resolution=0   polygons drawn at the Saturn's own resolution instead of the window's (satrecomp
#                       launcher/src/description.cpp: "Polygons drawn at the window's resolution. Off: the
#                       original's."; on by default)
#   widescreen=0        16:9 needs high resolution (description.cpp: "Needs high resolution"), so it goes off with it
# Every other switch, your disc image and controllers stay.
# Read like the launcher (recomp-common settings.cpp Ini): [section] lines, ';' and '#' lines skipped, name and value
# trimmed, the first line of a name in its section wins; a switch is "1" or "0" (app.cpp toggle_state). Every line of
# the two names in [video] gets the new value, a missing one goes at the end of [video] (a missing [video] at the end
# of the file); every other line stays, line ends and BOM too. Backup first (launcher.ini.sigame.bak); -Undo puts it
# back.
param(
    [switch]$Undo
)

function Test-Mm8Folder([string]$d) { return $d -and (Test-Path -LiteralPath (Join-Path $d 'launcher.ini')) }
function Find-Mm8Folder {
    if ($env:MEGAMAN8_HOME -and (Test-Mm8Folder $env:MEGAMAN8_HOME)) { return $env:MEGAMAN8_HOME }
    # portable mode first, as the launcher does (recomp-common folders.h PortableFolder: portable.txt beside it)
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'megaman8.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            $p = Join-Path $hit.DirectoryName 'user\Mega Man 8'
            if ((Test-Path -LiteralPath (Join-Path $hit.DirectoryName 'portable.txt')) -and (Test-Mm8Folder $p)) { return $p }
        }
    }
    if ($env:APPDATA) {
        $d = Join-Path $env:APPDATA 'Mega Man 8'
        if (Test-Mm8Folder $d) { return $d }
    }
    return $null
}

$Folder = if ($env:SIGAME_MM8_HOME) { $env:SIGAME_MM8_HOME } else { Find-Mm8Folder }
if (-not (Test-Mm8Folder $Folder)) {
    Write-Output '[FAIL] Mega Man 8 Recomp not found (launcher.ini in %APPDATA%\Mega Man 8, or in user\Mega Man 8 beside the launcher in portable mode): start megaman8-launcher.exe once, choose your disc image, close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Folder 'launcher.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   launcher.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup launcher.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'megaman8', 'megaman8-launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Mega Man 8 or its launcher is running: close both first (the launcher writes launcher.ini).'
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

$section = 'video'
$want = [ordered]@{ 'high_resolution' = '0'; 'widescreen' = '0' }
$was = @{}
$cur = ''; $last = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    $t = $lines[$i].Trim()
    if ($t.Length -ge 2 -and $t[0] -eq '[' -and $t[$t.Length - 1] -eq ']') {
        $cur = $t.Substring(1, $t.Length - 2).Trim()
        if ($cur -ceq $section) { $last = $i }
        continue
    }
    if ($cur -cne $section) { continue }
    if ($t -ne '') { $last = $i }
    $eq = $t.IndexOf('=')
    if ($t -eq '' -or $t[0] -eq ';' -or $t[0] -eq '#' -or $eq -lt 0) { continue }
    $k = $t.Substring(0, $eq).Trim()
    if (-not $want.Contains($k)) { continue }
    if (-not $was.ContainsKey($k)) { $was[$k] = $t.Substring($eq + 1).Trim() }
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

function Get-OnOff([string]$k, [bool]$def) {
    if (-not $was.ContainsKey($k)) { return $(if ($def) { 'on' } else { 'off' }) }
    $on = if ($def) { $was[$k] -ne '0' } else { $was[$k] -eq '1' }
    return $(if ($on) { 'on' } else { 'off' })
}
Write-Output "[SET]  High resolution off, the Saturn's own polygons (was $(Get-OnOff 'high_resolution' $true))"
Write-Output "[SET]  Widescreen off, it needs high resolution (was $(Get-OnOff 'widescreen' $false))"
Write-Output '[OK]   SI LITE applied. Start megaman8-launcher.exe: it reads launcher.ini when it starts the game (DISPLAY shows the switches).'
exit 0
