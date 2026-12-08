# SI LITE - The Legend of Zelda: A Link Between Worlds, ALBW PC Recomp 0.9.2 by LinkFarore (GPL-3.0, your own 3DS dump)
# - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets two keys in the "graphics" block of
# albw-settings.json, the file the recomp keeps next to albw.exe (runtime/albw/albw_main.cpp, albw_settings.cpp):
#   auto_resolution false, resolution_scale 1   3D resolution 1x (400 x 240, "as on 3DS" in the game's own menu)
#                                               instead of "Match the screen", which picks the smallest whole multiple
#                                               of 400 x 240 at least as large as the picture on screen (the author: a
#                                               lower fixed multiple is for slower graphics cards, albw_menu.cpp)
# Applies to the Vulkan renderer (the software renderer ignores it, the author's menu note). Your display, window,
# vsync, texture packs, HUD, audio, controls and every other key stay. Backup first (albw-settings.json.sigame.bak,
# or .sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-AlbwDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'albw.exe'))
}
function Find-AlbwDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-AlbwDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'albw.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_ALBW_DIR) { $env:SIGAME_ALBW_DIR } else { Find-AlbwDir }
if (-not (Test-AlbwDir $Dir)) {
    Write-Output '[FAIL] ALBW PC Recomp not found (albw.exe). Unzip the release first, then apply again.'
    exit 2
}
$Json = Join-Path $Dir 'albw-settings.json'
$Bak = "$Json.sigame.bak"
$New = "$Json.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Json -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   albw-settings.json restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Json) { Remove-Item -LiteralPath $Json -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   albw-settings.json removed: the game uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup albw-settings.json.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'albw' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] A Link Between Worlds is running: close it first (it saves albw-settings.json on exit).'
    exit 4
}

$had = Test-Path -LiteralPath $Json
$text = if ($had) { [IO.File]::ReadAllText($Json) } else { '' }
$cfg = $null
if ($had -and $text.Trim() -ne '') {
    try { $cfg = $text | ConvertFrom-Json -ErrorAction Stop } catch { $cfg = $null }
    if ($null -eq $cfg -or $cfg -isnot [pscustomobject]) {
        Write-Output '[FAIL] albw-settings.json is not valid JSON: start the game once and close it, then apply again.'
        exit 5
    }
}
if ($null -eq $cfg) { $cfg = [pscustomobject]@{} }
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Json -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}

if (-not ($cfg.PSObject.Properties['graphics'] -and $cfg.graphics -is [pscustomobject])) {
    if ($cfg.PSObject.Properties['graphics']) { $cfg.graphics = [pscustomobject]@{} }
    else { $cfg | Add-Member -NotePropertyName 'graphics' -NotePropertyValue ([pscustomobject]@{}) }
}
$g = $cfg.graphics
$was = if ($g.PSObject.Properties['auto_resolution'] -and $g.auto_resolution -eq $false -and $g.PSObject.Properties['resolution_scale']) { "$($g.resolution_scale)x" } else { 'Match the screen' }
$set = [ordered]@{ auto_resolution = $false; resolution_scale = 1 }
foreach ($k in $set.Keys) {
    if ($g.PSObject.Properties[$k]) { $g.$k = $set[$k] } else { $g | Add-Member -NotePropertyName $k -NotePropertyValue $set[$k] }
}
$bytes = if ($had) { [IO.File]::ReadAllBytes($Json) } else { @() }
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$out = ($cfg | ConvertTo-Json -Depth 20) + "`n"
if ($out -cne $text) { [IO.File]::WriteAllText($Json, $out, (New-Object System.Text.UTF8Encoding($bom))) }

Write-Output "[SET]  3D resolution 1x (400 x 240, as on 3DS) instead of $was"
Write-Output '[OK]   SI LITE applied. Start albw.exe: Graphics, Rendering, 3D resolution shows 1x  (400 x 240).'
exit 0
