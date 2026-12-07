# SI LITE - Dead or Alive 1 Ultimate / 2 Ultimate / 3 / Xtreme Beach Volleyball (Xbox), DOA PC native port 1.0.2
# (akirahayabusa/DOA123x-xbox-collection-pc-native-port, GPL-2.0, your own disc) - by SI NEWS, MIT. For integrated
# graphics, laptops and weak cards. Sets in hayabusa.ini (beside "Dead or Alive PC Launcher.exe": the port's folder,
# loader/src/settings.cpp ini_file) two lines as the loader writes them (settings.cpp write_all):
#   render = 720   PC SETTINGS > RESOLUTION 720P (loader/src/fe/pc_settings.cpp kRes) instead of the default
#                  3 X ORIGINAL (scale 3 x the Xbox's 480 lines = 1440 lines): a quarter of the pixels
#   shadow = 2     shadow maps at 2 times their Xbox size instead of the default 4 (loader/src/common.h shadow_scale)
# Anti-aliasing, frame rate, window, fullscreen, V-Sync, controls, saves and every other line stay. Backup first
# (hayabusa.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'Dead or Alive PC Launcher.exe'
function Find-DoaDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'doa-pc', 'DOA', 'Dead or Alive', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Path -LiteralPath (Join-Path $r[0] $Exe)) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_DOA_DIR) { $env:SIGAME_DOA_DIR } else { Find-DoaDir }
$Cfg = if ($Dir) { Join-Path $Dir 'hayabusa.ini' } else { $null }
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if ($Cfg -and (Test-Path -LiteralPath $Bak)) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   hayabusa.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup hayabusa.ini.sigame.bak to restore.'
    exit 3
}

if (-not $Cfg -or -not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] hayabusa.ini not found: install a game from "Dead or Alive PC Launcher.exe", play it once (it writes hayabusa.ini), close it, then apply again.'
    exit 2
}
if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -match '^Dead or Alive ' }) {
    Write-Output '[FAIL] Dead or Alive (a game or the launcher) is running: close it first (the game saves hayabusa.ini when it closes).'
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
# "key = value" lines as write_all writes them (settings.cpp reads each line, the last one of a key wins): every line of
# the key gets the value.
$rows = [ordered]@{ 'render' = '720'; 'shadow' = '2' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Resolution 720P instead of 3 X ORIGINAL (1440 lines), shadow maps 2x the Xbox size instead of 4x'
Write-Output '[OK]   SI LITE applied. Start the game from the launcher: it reads hayabusa.ini at start.'
exit 0
