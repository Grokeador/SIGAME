# SI LITE - Gran Turismo 6, GT6 Native PC port (F1NATIK/gt6-native, GPL-3.0, built from your own copy of the game) - by
# SI NEWS, MIT. For integrated graphics, laptops and weak cards. Written in gt6-launcher.ini next to GT6.exe, the file the
# GT6 Launcher writes and GT6.exe reads at start (launcher/gt6_launcher.cpp save_ini; runtime/core/settings.cpp parse:
# "key=value" lines, '#' ';' '[' lines skipped, exact key names, the last line wins). From the launcher's Graphics page:
#   spectators=0     ("Off leaves the grandstands empty for a higher frame rate"; the launcher's tip: "turn off
#                     Spectators on the Graphics page if the race start drops below 60 fps")
#   replay_60fps=0   (replays at the game's 30 fps: 60 "Needs more from your PC. Off matches the PS3")
#   res_height=0     (Internal resolution "Native (720p)", the game's own)
#   anti_aliasing=0  (Off: supersampling "costs the most"), aniso_filter=0 ("Off matches the PS3")
#   mirror_res=0, glare_res=0, shadow_res=0 (mirror, glare and shadow maps "as the game asks")
# A res_scale line (hand edits; res_height=0 leaves it in charge) is set to 1, the game's own size. Window, frame cap,
# bloom, blur, smoke, HUD, wheel, cheats and every other line stay, line ends and BOM too. The launcher reads the file
# when it starts, so its Graphics page shows these values. Close GT6 and GT6 Launcher first. Backup first
# (gt6-launcher.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-Gt6Dir([string]$d) { return $d -and (Test-Path -LiteralPath (Join-Path $d 'GT6.exe')) }
function Find-Gt6Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($p in $env:LOCALAPPDATA, $env:ProgramFiles, ${env:ProgramFiles(x86)}) { if ($p) { $roots += , @($p, 2) } }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 2)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Gt6Dir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'GT6.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_GT6_DIR) { $env:SIGAME_GT6_DIR } else { Find-Gt6Dir }
if (-not (Test-Gt6Dir $Dir)) {
    Write-Output '[FAIL] GT6 Native not found (GT6.exe). Build GT6.exe with GT6 Launcher first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'gt6-launcher.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup gt6-launcher.ini.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Ini -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   gt6-launcher.ini restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] gt6-launcher.ini not found next to GT6.exe: open GT6 Launcher, press Play once, close the game and the launcher, then apply again.'
    exit 2
}
if (Get-Process -Name 'GT6', 'GT6 Launcher', 'GT6.Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] GT6 or GT6 Launcher is running: close both first (the launcher writes gt6-launcher.ini).'
    exit 4
}

$want = [ordered]@{
    'spectators'    = '0'
    'replay_60fps'  = '0'
    'res_height'    = '0'
    'anti_aliasing' = '0'
    'aniso_filter'  = '0'
    'mirror_res'    = '0'
    'glare_res'     = '0'
    'shadow_res'    = '0'
}
$onlyIfThere = @{ 'res_scale' = '1' }

$text = [IO.File]::ReadAllText($Ini)
$bytes = [IO.File]::ReadAllBytes($Ini)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# the port's parser: trimmed line, '#' ';' '[' skipped, key and value trimmed around the first '=', exact names
$keys = @($want.Keys) + @($onlyIfThere.Keys)
$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $s = $lines[$i].Trim()
    if ($s -eq '' -or $s[0] -eq '#' -or $s[0] -eq ';' -or $s[0] -eq '[') { continue }
    $eq = $s.IndexOf('=')
    if ($eq -lt 0) { continue }
    $k = $s.Substring(0, $eq).Trim()
    if (-not ($keys -ccontains $k)) { continue }
    $was[$k] = $s.Substring($eq + 1).Trim()
    $v = if (@($want.Keys) -ccontains $k) { $want[$k] } else { $onlyIfThere[$k] }
    $lines[$i] = "$k=$v"
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k=$($want[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or $text -eq '') { $nl } else { '' })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$ws = if ($was.ContainsKey('spectators')) { $was['spectators'] } else { 'not set (on)' }
Write-Output "[SET]  Spectators off, for a higher frame rate (was $ws)"
Write-Output '[SET]  Internal resolution native 720p, no anti-aliasing or supersampling, mirror, glare and shadows as the game asks, replays at 30 fps'
Write-Output '[OK]   SI LITE applied. Open GT6 Launcher: the Graphics page shows these values. Press Play.'
exit 0
