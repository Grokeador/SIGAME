# SI LITE - Orbitals, Orbitals PC Recomp 0.1.7.3 with its Liftoff launcher (Dimi-Sama/OrbitalsPCRecomp, AGPL-3.0, your
# own Switch 2 game) - by SI NEWS, MIT. For integrated graphics, handhelds and weak cards. Sets in launcher.json (the
# launcher's profiles: launcher/core.py data_home, %LOCALAPPDATA%\OrbitalsLauncher, or portable-data beside
# Orbitals-Launcher.bat with portable.txt) the graphics preset of the active profile to the port's own Performance
# preset, as its Settings > Graphics > Preset row writes it (launcher/page_settings.py set_preset, launcher/graphics.py):
#   "gfx_preset": "Performance"   "3D at 1280x720 (2 x 640x720 in co-op); HUD and final picture stay at the output size.
#   "mode": "1280x720"             Same effects as High, fewer pixels: faster on handhelds and smaller GPUs."
# The authors measured it on a Steam Deck in co-op: 19.0 / 18.7 -> 21.4 / 21.3 FPS, +13 % (GRAPHICS_SETTINGS.md). The
# default preset is High (3D at 1920x1080). Frame rate, window, output size, upscaling filter, V-Sync, controls, other
# profiles and saves stay. The launcher writes launcher.json at its first start, so it must exist. Backup first
# (launcher.json.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Bat = 'Orbitals-Launcher.bat'
function Test-ObDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Bat)) -and (Test-Path -LiteralPath (Join-Path $d 'bin\runtime_win64_win32.exe'))
}
function Find-ObDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'OrbitalsPCRecomp', 'Orbitals', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-ObDir $r[0]) { return $r[0] }
        foreach ($h in @(Get-ChildItem -LiteralPath $r[0] -Filter $Bat -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-ObDir $h.DirectoryName) { return $h.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_ORBITALS_DIR) { $env:SIGAME_ORBITALS_DIR } else { Find-ObDir }
if (-not (Test-ObDir $Dir)) {
    Write-Output '[FAIL] Orbitals PC Recomp not found (Orbitals-Launcher.bat with bin\runtime_win64_win32.exe). Extract the release first, then apply again.'
    exit 2
}
# The data folder as launcher/__main__.py picks it: portable-data beside the launcher with portable.txt, else data_home().
$Data = if (Test-Path -LiteralPath (Join-Path $Dir 'portable.txt') -PathType Leaf) { Join-Path $Dir 'portable-data' }
        else { Join-Path $env:LOCALAPPDATA 'OrbitalsLauncher' }
$Cfg = Join-Path $Data 'launcher.json'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   launcher.json restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup launcher.json.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] launcher.json is missing: start Orbitals-Launcher.bat once (it makes your profile), close it, then apply again.'
    exit 2
}
# The launcher holds a lock on .lock in its data folder while it is open (core.py instance_lock) and writes launcher.json
# from its own copy at every change: it must be closed.
$open = $false
$lk = Join-Path $Data '.lock'
if (Test-Path -LiteralPath $lk -PathType Leaf) {
    try {
        $fs = [IO.File]::Open($lk, 'Open', 'ReadWrite', 'ReadWrite')
        try { $fs.Lock(0, 1); $fs.Unlock(0, 1) } catch { $open = $true } finally { $fs.Dispose() }
    } catch { $open = $true }
}
if ($open -or (Get-Process -Name 'runtime_win64_win32' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) })) {
    Write-Output '[FAIL] The launcher or the game is open: close both first (the launcher writes launcher.json).'
    exit 4
}

$text = [IO.File]::ReadAllText($Cfg)
try { $j = $text | ConvertFrom-Json } catch { $j = $null }
$id = if ($j) { [string]$j.active } else { '' }
$prof = if ($id -and $j.profiles) { $j.profiles.$id } else { $null }
if (-not $prof -or -not ($prof.PSObject.Properties.Name -contains 'settings')) {
    Write-Output '[FAIL] launcher.json has no active profile: start Orbitals-Launcher.bat once, close it, then apply again.'
    exit 5
}
$set = $prof.settings
if ([string]$set.gfx_preset -cne 'Performance' -or [string]$set.mode -cne '1280x720') {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    $set | Add-Member -NotePropertyName 'gfx_preset' -NotePropertyValue 'Performance' -Force
    $set | Add-Member -NotePropertyName 'mode' -NotePropertyValue '1280x720' -Force
    $out = ($j | ConvertTo-Json -Depth 64) + "`n"
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false)))
}

Write-Output "[SET]  Profile '$($prof.name)': graphics preset Performance, 3D at 1280x720 (2 x 640x720 in co-op), HUD at the output size"
Write-Output '[OK]   SI LITE applied. Start Orbitals-Launcher.bat: Settings > Graphics > Preset shows Performance.'
exit 0
