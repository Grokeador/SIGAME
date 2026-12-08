# SI LITE - Recompful Joe 1.1 (Viewtiful Joe), GameCube static recompilation for Windows by IlluminaeX (MIT, your own
# disc) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in data\recompful.ini (beside
# "Recompful Joe.exe", or the folder in RECOMPLAUNCHER_DATA; the launcher's Resolution chips and the F1 menu write the
# same keys, vj/launcher/Launcher.cs and wiikit/runtime/overlay.inc) the lightest values the port offers:
#   scale = 1     1x (original), the GameCube's own 640 x 480, instead of Auto: Auto draws enough lines for the window,
#                 3x (1920 x 1440) on a 1080p or 1440p screen, 2x on 720p (wiikit/runtime/video.cpp)
#   aniso = 1     anisotropic filtering off (the F1 menu's Off; the port's own default)
# Read like the game (wiikit/runtime/wiiboot.cpp): "key = value" lines, names trimmed and exact, a line starting with
# '#' is skipped. Every line of these keys gets the new value or it goes at the end; aspect, fullscreen, VSync, frame
# limit, input, button prompts, pad binds and every other line stay, line ends as they were. A UTF-8 BOM is dropped
# (the game reads it as part of the first name). Backup first (recompful.ini.sigame.bak, or .sigame.new when there was
# no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-VjDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'Recompful Joe.exe'))
}
function Find-VjDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-VjDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'Recompful Joe.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_VJ_DIR) { $env:SIGAME_VJ_DIR } else { Find-VjDir }
if (-not (Test-VjDir $Dir)) {
    Write-Output '[FAIL] Recompful Joe not found ("Recompful Joe.exe"). Unzip the release and run "Recompful Joe Launcher.exe" once, then apply again.'
    exit 2
}
$Data = if ($env:RECOMPLAUNCHER_DATA) { $env:RECOMPLAUNCHER_DATA } else { Join-Path $Dir 'data' }
$Ini = Join-Path $Data 'recompful.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   recompful.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   recompful.ini removed: the game uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup recompful.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'Recompful Joe', 'Recompful Joe Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Recompful Joe or its launcher is running: close both first (the launcher writes recompful.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not $had -and -not (Test-Path -LiteralPath $Data)) { $null = New-Item -ItemType Directory -Path $Data -Force }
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
    $eq = $l.IndexOf('=')
    if ($eq -lt 0 -or $l.StartsWith('#')) { return $null }
    return @($l.Substring(0, $eq).Trim(), $l.Substring($eq + 1).Trim())
}
$was = 'Auto'
foreach ($l in $lines) {
    $kv = Get-Key $l
    if ($null -ne $kv -and $kv[0] -ceq 'scale') { $was = if ($kv[1] -eq 'auto' -or $kv[1] -eq '0') { 'Auto' } else { "$($kv[1])x" } }
}
$set = [ordered]@{ scale = '1'; aniso = '1' }
$hit = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $kv = Get-Key $lines[$i]
    if ($null -eq $kv -or -not ($set.Keys -ccontains $kv[0])) { continue }
    $lines[$i] = "$($kv[0]) = $($set[$kv[0]])"; $hit[$kv[0]] = $true
}
foreach ($k in $set.Keys) { if (-not $hit[$k]) { $lines.Add("$k = $($set[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
if ($out -cne $text -or $bom) { [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false))) }

Write-Output "[SET]  Resolution 1x (original, 640 x 480) instead of $was, anisotropic filtering off"
Write-Output '[OK]   SI LITE applied. Open "Recompful Joe Launcher.exe": Resolution shows 1X; in game F1 shows Resolution (next start) 1x.'
exit 0
