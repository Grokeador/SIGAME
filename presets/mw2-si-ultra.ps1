# SI ULTRA - Call of Duty: Modern Warfare 2 (2009) native PC recomp (PaulCombal/mw2-recompiled, GPL-3.0) - by SI NEWS, MIT.
# The port keeps its settings in a file named .env beside mw2-launcher.exe / mw2.exe, one NAME=value per line; the game
# reads it as it starts (launcher/src/settings.rs lines 1-6, README "Settings"). Keys and ranges from the port's own source:
#   MW2_RENDER=<w>x<h> + MW2_SCALE=<1-3>: the launcher's RESOLUTION rows (settings.rs WIDE/WIDER/STANDARD); output = frame x scale
#   MW2_FPS_LIMIT=<n>: 60 = console pacing, any other number takes the title off the blank (docs/switches.md, docs/rendering.md)
#   MW2_FOV 65-120 (CONSOLE_FOV / WIDEST_FOV), MW2_MSAA=<n> (the launcher offers 4x/8x), MW2_ANISOTROPY 2/4/8/16,
#   MW2_SHADOW_SCALE 2-4 (never below MW2_SCALE, docs/rendering.md), MW2_FULLSCREEN=1.
# This writes, for YOUR monitor (read from Windows): the RESOLUTION row whose output fits your screen height in your
# screen's shape (16:9, 16:10 or 4:3), FPS limit = your refresh rate (what the launcher writes itself when unset),
# FOV 90, MSAA 4x, 16x anisotropic, shadows 2x (or your scale), fullscreen. Every other line (mods, network, server,
# your own switches) is kept, in name order as the launcher writes them. Backup first (.env.sigame.bak); -Undo restores byte-for-byte.
param(
    [switch]$Undo
)

function Find-Mw2Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        foreach ($exe in 'mw2-launcher.exe', 'mw2.exe') {
            if (Test-Path -LiteralPath (Join-Path $r[0] $exe)) { return $r[0] }
            $hit = Get-ChildItem -LiteralPath $r[0] -Filter $exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
                Select-Object -First 1
            if ($hit) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_MW2_DIR) { $env:SIGAME_MW2_DIR } else { Find-Mw2Dir }
if (-not $Dir -or -not (Test-Path -LiteralPath $Dir)) {
    Write-Output '[FAIL] MW2 Recompiled not found (mw2-launcher.exe). Extract mw2-<version>-windows.zip into a writable folder, then apply again.'
    exit 2
}
$EnvPath = Join-Path $Dir '.env'
$EnvBak  = "$EnvPath.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $EnvBak)) { Write-Output '[FAIL] No backup .env.sigame.bak to restore.'; exit 3 }
    if ((Get-Item -LiteralPath $EnvBak).Length -eq 0) { Remove-Item -LiteralPath $EnvPath -Force -ErrorAction SilentlyContinue }
    else { Copy-Item -LiteralPath $EnvBak -Destination $EnvPath -Force }
    Remove-Item -LiteralPath $EnvBak -Force
    Write-Output '[OK]   .env restored from the backup.'
    exit 0
}

if (Get-Process -Name 'mw2', 'mw2-launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] MW2 or its launcher is running: close them first (the launcher rewrites .env).'
    exit 4
}

$vc = Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue |
    Where-Object { $_.CurrentVerticalResolution -gt 0 } | Select-Object -First 1
$W = if ($env:SIGAME_TEST_W) { [int]$env:SIGAME_TEST_W } elseif ($vc) { [int]$vc.CurrentHorizontalResolution } else { 1920 }
$H = if ($env:SIGAME_TEST_H) { [int]$env:SIGAME_TEST_H } elseif ($vc) { [int]$vc.CurrentVerticalResolution } else { 1080 }
$Hz = if ($env:SIGAME_TEST_HZ) { [int]$env:SIGAME_TEST_HZ } elseif ($vc -and $vc.CurrentRefreshRate -gt 0) { [int]$vc.CurrentRefreshRate } else { 60 }

# The launcher's own RESOLUTION rows (settings.rs): frame w, frame h, scale. Largest output that fits the screen height.
if ($W * 10 -eq $H * 16) {
    $Rows = @(@(1280, 800, 1), @(960, 600, 2), @(1280, 800, 2), @(1280, 800, 3))
} elseif ($W * 3 -eq $H * 4) {
    $Rows = @(@(640, 480, 1), @(800, 600, 1), @(1024, 768, 1), @(640, 480, 2), @(800, 600, 2), @(960, 720, 2), @(960, 720, 3))
} else {
    $Rows = @(@(1280, 720, 1), @(960, 540, 2), @(1280, 720, 2), @(1280, 720, 3))
}
$Pick = $Rows[0]
foreach ($row in $Rows) { if ($row[1] * $row[2] -le $H -and $row[1] * $row[2] -ge $Pick[1] * $Pick[2]) { $Pick = $row } }
$OutW = $Pick[0] * $Pick[2]; $OutH = $Pick[1] * $Pick[2]
$Fps = [Math]::Min(1000, [Math]::Max(60, $Hz))
$Shadow = [Math]::Max(2, $Pick[2])

Write-Output "[INFO] Monitor $W x $H @ $Hz Hz -> $OutW x $OutH ($($Pick[0])x$($Pick[1]) x$($Pick[2])), $Fps FPS limit"

if (-not (Test-Path -LiteralPath $EnvBak)) {
    if (Test-Path -LiteralPath $EnvPath) { Copy-Item -LiteralPath $EnvPath -Destination $EnvBak -Force }
    else { [IO.File]::WriteAllText($EnvBak, '') }
}

# Read like settings.rs load(): split on LF, drop trailing CR/spaces, NAME up to the first '='.
$Kept = New-Object 'System.Collections.Generic.SortedDictionary[string,string]' ([StringComparer]::Ordinal)
if (Test-Path -LiteralPath $EnvPath) {
    $text = [IO.File]::ReadAllText($EnvPath)
    $lines = $text -split "`n"
    if ($text.EndsWith("`n") -or $text.Length -eq 0) { $lines = $lines[0..($lines.Count - 2)] }
    foreach ($ln in $lines) {
        $ln = $ln.TrimEnd("`r", ' ')
        $eq = $ln.IndexOf('=')
        if ($eq -lt 0) { continue }
        $Kept[$ln.Substring(0, $eq)] = $ln.Substring($eq + 1)
    }
}

# As set_resolution(): the console's 1280x720 frame has no MW2_RENDER line.
if ($Pick[0] -eq 1280 -and $Pick[1] -eq 720) { [void]$Kept.Remove('MW2_RENDER') }
else { $Kept['MW2_RENDER'] = "$($Pick[0])x$($Pick[1])" }
$Kept['MW2_SCALE'] = "$($Pick[2])"
$Kept['MW2_FULLSCREEN'] = '1'
$Kept['MW2_FPS_LIMIT'] = "$Fps"
$Kept['MW2_FOV'] = '90'
[void]$Kept.Remove('MW2_NO_MSAA')
$Kept['MW2_MSAA'] = '4'
$Kept['MW2_ANISOTROPY'] = '16'
$Kept['MW2_SHADOW_SCALE'] = "$Shadow"

$sb = New-Object System.Text.StringBuilder
foreach ($k in $Kept.Keys) { [void]$sb.Append("$k=$($Kept[$k])`n") }
[IO.File]::WriteAllText($EnvPath, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

Write-Output "[SET]  MW2_RENDER=$($Pick[0])x$($Pick[1]) MW2_SCALE=$($Pick[2]) MW2_FULLSCREEN=1"
Write-Output "[SET]  MW2_FPS_LIMIT=$Fps MW2_FOV=90"
Write-Output "[SET]  MW2_MSAA=4 MW2_ANISOTROPY=16 MW2_SHADOW_SCALE=$Shadow"
Write-Output "[OK]   SI ULTRA applied. Start mw2-launcher.exe: $OutW x $OutH @ $Fps FPS, FOV 90, 4x MSAA, 16x anisotropic."
exit 0
