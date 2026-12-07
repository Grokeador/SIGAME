# SI LITE - Dynasty Warriors 8: Xtreme Legends (PS4), DW8XL PC Port v0.1.11 (worrycloud23/dw8xl-pc-port, GPL-2.0, your
# own dumped game) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in UserData\dw8xl.ini (beside
# DW8XL.exe, README "Settings are stored in UserData\dw8xl.ini"; the in-game menu edits the same file) two lines as the
# runtime writes them (gpu/shim/sanctuary_settings.cpp Save):
#   engine_fps=60       the game engine at 60 FPS instead of the default 120 (scripts/graphics_options.py DEFAULTS,
#                       gpu/shim/sanctuary_graphics.h EngineFps 60 / 100 / 120 / 240): half the frames to draw
#   depth_of_field=0    the game's depth of field (distant and near blur) off; README: "depth_of_field=0 turns it off"
# Render resolution stays: run.py applies only 1080-line sizes to DW8XL. Display mode, V-Sync, frame limit, upscaler,
# controls, camera, DLC and every other line stay. Backup first (dw8xl.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'DW8XL.exe'
function Find-Dw8Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'DW8XL', 'Dynasty Warriors 8', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName 'UserData\dw8xl.ini') } | Select-Object -First 1
        if ($hit) { return (Join-Path $hit.DirectoryName 'UserData') }
    }
    return $null
}

$Dir = if ($env:SIGAME_DW8XL_DIR) { $env:SIGAME_DW8XL_DIR } else { Find-Dw8Dir }
$Cfg = if ($Dir) { Join-Path $Dir 'dw8xl.ini' } else { $null }
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if ($Cfg -and (Test-Path -LiteralPath $Bak)) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   dw8xl.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup dw8xl.ini.sigame.bak to restore.'
    exit 3
}

if (-not $Cfg -or -not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] UserData\dw8xl.ini not found: start the game once from DW8XL.exe (it writes dw8xl.ini), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'DW8XL', 'dw8xl-runtime' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] DW8XL (the launcher or the game) is running: close it first (the game saves dw8xl.ini).'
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
# "key=value" lines, "#" comments (sanctuary_settings.cpp Load reads every line, the last one of a key wins): every
# line of the key gets the value, a missing key is added.
$rows = [ordered]@{ 'engine_fps' = '60'; 'depth_of_field' = '0' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match "^$k=") { $lines[$i] = "$k=$($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k=$($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Engine 60 FPS instead of 120, depth of field off'
Write-Output '[OK]   SI LITE applied. Start the game from DW8XL.exe: engine_fps and depth of field are read at game start.'
exit 0
