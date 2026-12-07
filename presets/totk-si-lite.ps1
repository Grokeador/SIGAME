# SI LITE - Zelda: Tears of the Kingdom (totk-pc-recomp native PC port, valentderah, MIT) - by SI NEWS, MIT.
# For weak PCs: integrated graphics, entry cards, 8 GB of RAM or less. Every key and range below is the port's own
# (totk.ini.example of github.com/valentderah/totk-pc-recomp):
#   output_res      at most 1920x1080: "Above 1920x1080 the game's texture heap and memory pool grow with it"
#   scene_upscaler  fsr3 = AMD FSR 3.1 "on any GPU"; "FSR below native pays where the GPU limits the frame rate:
#                   integrated GPUs, weak cards" (an engine that cannot run leaves the game's own scaling in place)
#   dlss            the FSR mode: performance (scene at 50 % of the output) on integrated graphics, balanced (58 %) on
#                   entry cards, quality (67 %) on other cards; render_scale gets the same percentage, used if FSR is off
#   fps_limit       30 on integrated graphics (the rate the game is tuned for), else 60 (30 under a 60 Hz monitor)
#   frame_queue = 1 "Far fewer dropped frames at the limit for up to one frame more input delay"
#   shadow_res      256 on integrated graphics: "256 ... is for integrated GPUs short of memory bandwidth"; else game
#   shadow_scale = 1, contact_shadows = 0, pcss = 0   the game's own shadows, none of the extra passes
#   grass_range     50 on integrated graphics and entry cards ("Lower draws less grass", range 50..400), 75 on others
#   lod_steady = 0  "Leave it off on weak PCs, where that drop keeps the frame rate up"
#   fullscreen = 1, perf_overlay = fps
# From port 0.5.1 (release notes, github.com/valentderah/totk-pc-recomp/releases/tag/v0.5.1), off by default there:
#   heap_lazy = 1     with 8 GB of RAM or less: '"Memory commit" crashes with 8 GB of RAM and a small page file ...
#                     The game's heap is taken as the game uses it: 600-800 MiB less in our runs'
#   replay_async = 1  on integrated graphics: 'Helps where the game waits for the GPU; adds up to a frame of latency'
#   null_attach       only named (TIP) on Intel HD/UHD: the port's workaround for a crash right after the Nintendo logo
# Backup first (totk.ini.sigame.bak, shared with SI ULTRA and SI ULTRAWIDE: SIGAME undoes one before applying another);
# -Undo puts your own totk.ini back.
param(
    [switch]$Undo
)
$ExeName = 'totk.exe'
# The games the player added to SIGAME by hand (SI-GAME-boost.json, next to the presets folder).
function Get-ListedExes {
    $file = Join-Path (Split-Path -Parent $PSScriptRoot) 'SI-GAME-boost.json'
    if (-not (Test-Path -LiteralPath $file)) { return @() }
    try { $state = [IO.File]::ReadAllText($file) | ConvertFrom-Json } catch { return @() }
    return @(foreach ($g in @($state.Games)) {
        $exe = if ($g -is [string]) { $g } else { [string]$g.Exe }
        if ($exe -and (Test-Path -LiteralPath $exe -PathType Leaf)) { $exe }
    })
}
function Find-TotkRoot {
    foreach ($exe in (Get-ListedExes)) { if ((Split-Path -Leaf $exe) -ieq $ExeName) { return (Split-Path -Parent $exe) } }
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos', 'TotK', 'totk-pc') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Path -LiteralPath (Join-Path $r[0] 'totk-install.json')) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'totk-install.json' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName $ExeName) } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}
$Root = if ($env:SIGAME_TOTK_ROOT) { $env:SIGAME_TOTK_ROOT } else { Find-TotkRoot }
if (-not $Root -or -not (Test-Path -LiteralPath (Join-Path $Root $ExeName))) {
    Write-Output "[FAIL] totk-pc-recomp install folder not found ($ExeName + totk-install.json). Set SIGAME_TOTK_ROOT to it, then apply again."
    exit 2
}
$Ini = Join-Path $Root 'totk.ini'
$Bak = "$Ini.sigame.bak"
$Block = "$Ini.sigame-lite"
$Keys = 'output_res|fullscreen|render_scale|fps_limit|fps60|frame_queue|scene_upscaler|dlaa|dlss|shadow_res|shadow_scale|contact_shadows|pcss|grass_range|lod_steady|perf_overlay|heap_lazy|replay_async'
$Utf8 = New-Object System.Text.UTF8Encoding($false)
# Laptops and PCs with 2 GPUs: Windows may start totk.exe on the Intel/AMD chip. GpuPreference=2 is the value of
# Windows Settings > System > Display > Graphics > High performance (HKCU\Software\Microsoft\DirectX\UserGpuPreferences).
# The old value is saved once (totk.gpu.sigame.bak.json, shared by the 3 presets) and -Undo puts it back.
$GpuReg = if ($env:SIGAME_TOTK_GPUREG) { $env:SIGAME_TOTK_GPUREG } else { 'HKCU:\Software\Microsoft\DirectX\UserGpuPreferences' }
$GpuSub = $GpuReg -replace '^(?i)HKCU:\\?', ''
$GpuBak = Join-Path $Root 'totk.gpu.sigame.bak.json'
$TotkExe = Join-Path $Root $ExeName
function Restore-TotkGpu {
    if (-not (Test-Path -LiteralPath $GpuBak)) { return }
    $o = $null
    try { $o = [IO.File]::ReadAllText($GpuBak) | ConvertFrom-Json } catch { }
    if ($o) {
        $k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($GpuSub)
        try { if ($o.Absent) { $k.DeleteValue($TotkExe, $false) } else { $k.SetValue($TotkExe, [string]$o.Value, 'String') } } finally { $k.Close() }
    }
    Remove-Item -LiteralPath $GpuBak -Force
    Write-Output '[OK]   Windows graphics setting of totk.exe put back.'
}
function Set-TotkGpu([string[]]$List) {
    $chip = @($List | Where-Object { $_ -match '(?i)Intel.*(HD|UHD|Iris|Arc\(TM\)) Graphics|Radeon\(TM\)( Vega \d+| \d{3}M)? Graphics' }).Count
    $card = @($List | Where-Object { $_ -match '(?i)NVIDIA|GeForce|Quadro|Radeon\s*(\(TM\)\s*)?(RX\s*\d{3,4}|R[579]\s|Pro\s|HD\s)|Arc.*\b[AB]\d{3}\b' }).Count
    if (-not $chip -or -not $card) { return }
    if ($env:SIGAME_TEST_GPU -and -not $env:SIGAME_TOTK_GPUREG) { return }   # tests never touch the real registry
    $k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($GpuSub)
    try {
        if (-not (Test-Path -LiteralPath $GpuBak)) {
            $old = $k.GetValue($TotkExe, $null)
            $json = ConvertTo-Json -Compress -InputObject ([pscustomobject]@{ Absent = ($null -eq $old); Value = [string]$old })
            [IO.File]::WriteAllText($GpuBak, $json, $Utf8)
        }
        $k.SetValue($TotkExe, 'GpuPreference=2;', 'String')
    } finally { $k.Close() }
    Write-Output '[SET]  Windows runs totk.exe on the high performance GPU (2 GPUs: Settings, Graphics, High performance)'
}
# keys are read wherever they are ([sections] only group lines): ours go first, the rest of the file stays as it was
function Write-Block([string[]]$Lines) {
    $old = @(if (Test-Path -LiteralPath $Ini) { [IO.File]::ReadAllLines($Ini) } else { @() })
    $kept = foreach ($line in $old) {
        if ($line -match "^\s*($Keys)\s*=" -or $line -match '^# SI (LITE|ULTRA|ULTRAWIDE) by SI NEWS') { continue }
        $line
    }
    $kept = @($kept); $i = 0
    while ($i -lt $kept.Count -and $kept[$i] -eq '') { $i++ }   # the blank line after our block: APPLY again must not add one more
    $kept = @($kept | Select-Object -Skip $i)
    [IO.File]::WriteAllText($Ini, (($Lines + @('') + @($kept)) -join "`r`n") + "`r`n", $Utf8)
}
if ($Undo) {
    Restore-TotkGpu
    Remove-Item -LiteralPath $Block -Force -ErrorAction SilentlyContinue
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[OK]   Nothing to undo: this preset is not in totk.ini.'; exit 0 }
    if ((Get-Item -LiteralPath $Bak).Length -eq 0) { Remove-Item -LiteralPath $Ini -Force -ErrorAction SilentlyContinue; Remove-Item -LiteralPath $Bak -Force }
    else { Move-Item -LiteralPath $Bak -Destination $Ini -Force }
    Write-Output '[OK]   totk.ini restored from the backup.'
    exit 0
}
if (Get-Process -Name 'totk' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] totk.exe is running: close the game first (resolution and upscaler are read at start).'
    exit 4
}
$vc = Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue |
    Where-Object { $_.CurrentVerticalResolution -gt 0 } | Select-Object -First 1
$W = if ($env:SIGAME_TEST_W) { [int]$env:SIGAME_TEST_W } elseif ($vc) { [int]$vc.CurrentHorizontalResolution } else { 1920 }
$H = if ($env:SIGAME_TEST_H) { [int]$env:SIGAME_TEST_H } elseif ($vc) { [int]$vc.CurrentVerticalResolution } else { 1080 }
$Hz = if ($env:SIGAME_TEST_HZ) { [int]$env:SIGAME_TEST_HZ } elseif ($vc -and $vc.CurrentRefreshRate -gt 0) { [int]$vc.CurrentRefreshRate } else { 60 }
# every adapter counts (a laptop lists its Intel chip first)
$Gpus = if ($env:SIGAME_TEST_GPU) { @($env:SIGAME_TEST_GPU -split ';') } else { @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue | ForEach-Object { [string]$_.Name }) }
$Tier = if (-not $Gpus) { 'mid' } else { 'integrated' }
foreach ($g in $Gpus) {
    if ($g -match '(?i)RTX\s*[2-9]0[6-9]0|RX\s*\d[6-9]\d\d|Arc.*\b[AB]\d{3}\b') { $Tier = 'mid'; break }
    if ($g -match '(?i)NVIDIA|GeForce|Quadro|Radeon\s*(\(TM\)\s*)?(RX\s*\d{3,4}|R[579]\s|Pro\s|HD\s)|RX\s*Vega\s*(56|64)') { $Tier = 'entry' }
}
$Mode = @{ integrated = 'performance'; entry = 'balanced'; mid = 'quality' }[$Tier]
$Pct = @{ performance = 50; balanced = 58; quality = 67 }[$Mode]
# output: the largest exact 16:9 size that fits the monitor: 1920x1080, 1600x900 or 1280x720 (the port's minimum)
$OW = 1280
foreach ($s in 1920, 1600) { if ($W -ge $s -and $H -ge ($s * 9 / 16)) { $OW = $s; break } }
$OH = [int]($OW * 9 / 16)
$SW = [int][Math]::Round($OW * $Pct / 100.0); $SH = [int][Math]::Round($OH * $Pct / 100.0)
$Fps = if ($Tier -eq 'integrated' -or $Hz -lt 60) { 30 } else { 60 }
$Shadow = if ($Tier -eq 'integrated') { '256' } else { 'game' }
$Grass = if ($Tier -eq 'mid') { 75 } else { 50 }
$RamGB = if ($env:SIGAME_TEST_RAMGB) { [int]$env:SIGAME_TEST_RAMGB } else { try { [int][Math]::Round((Get-CimInstance Win32_ComputerSystem -ErrorAction Stop).TotalPhysicalMemory / 1GB) } catch { 16 } }
Write-Output "[INFO] GPU class $Tier ($($Gpus -join ', ')). Monitor $W x $H @ $Hz Hz -> game $OW x $OH, FSR 3 $Mode = scene $SW x $SH, limit $Fps fps"
foreach ($e in 'TOTK_OUTPUT_RES', 'TOTK_RENDER_SCALE', 'TOTK_FPS_LIMIT', 'TOTK_SCENE_UPSCALER', 'TOTK_DLSS', 'TOTK_SHADOW_RES', 'TOTK_GRASS_RANGE') {
    if ([Environment]::GetEnvironmentVariable($e, 'User') -or [Environment]::GetEnvironmentVariable($e, 'Machine')) {
        Write-Output "[WARN] $e is set in Windows and overrides totk.ini: remove it to use this preset."
    }
}
if (-not (Test-Path -LiteralPath $Bak)) {
    if (Test-Path -LiteralPath $Ini) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($Bak, '') }
}
$Order = @(
    'output_res', 'fullscreen', 'scene_upscaler', 'dlss', 'render_scale', 'fps_limit', 'frame_queue',
    'shadow_res', 'shadow_scale', 'contact_shadows', 'pcss', 'grass_range', 'lod_steady', 'perf_overlay'
)
if ($RamGB -le 8) { $Order += 'heap_lazy' }
if ($Tier -eq 'integrated') { $Order += 'replay_async' }
$Ours = @{
    'output_res'      = "${OW}x${OH}"
    'fullscreen'      = '1'
    'scene_upscaler'  = 'fsr3'
    'dlss'            = $Mode
    'render_scale'    = "$Pct"
    'fps_limit'       = "$Fps"
    'frame_queue'     = '1'
    'shadow_res'      = $Shadow
    'shadow_scale'    = '1'
    'contact_shadows' = '0'
    'pcss'            = '0'
    'grass_range'     = "$Grass"
    'lod_steady'      = '0'
    'perf_overlay'    = 'fps'
    'heap_lazy'       = '1'
    'replay_async'    = '1'
}
$Why = @{
    'output_res'     = 'at most 1920x1080: smaller texture heap and memory pool'
    'scene_upscaler' = 'AMD FSR 3.1, on any GPU'
    'dlss'           = "FSR mode for your GPU ($Tier): scene at $Pct %"
    'render_scale'   = 'same scene size if FSR cannot run'
    'fps_limit'      = $(if ($Fps -eq 30) { 'steady 30, the rate the game is tuned for' } else { 'steady 60' })
    'frame_queue'    = 'fewer dropped frames at the limit'
    'shadow_res'     = $(if ($Shadow -eq '256') { 'the port''s value for integrated graphics' } else { 'the game''s own' })
    'grass_range'    = 'less grass around you'
    'lod_steady'     = 'the game may lower detail to keep the frame rate'
    'heap_lazy'      = "$RamGB GB of RAM: 600-800 MiB less, no 'Memory commit' crash (port 0.5.1)"
    'replay_async'   = 'helps where the game waits for the GPU (port 0.5.1)'
}
$new = @('# SI LITE by SI NEWS (SIGAME): weak PCs, FSR 3 for your GPU, at most 1080p, lighter shadows and grass')
foreach ($k in $Order) {
    $new += "$k = $($Ours[$k])"
    Write-Output ('[SET]  {0,-16} {1,-12} {2}' -f $k, $Ours[$k], $Why[$k])
}
[IO.File]::WriteAllLines($Block, [string[]]$new, $Utf8)
Write-Block $new
Set-TotkGpu $Gpus
if (@($Gpus | Where-Object { $_ -match '(?i)Intel.*\b(HD|UHD)\b' }).Count -gt 0 -and $Tier -eq 'integrated') {
    Write-Output '[TIP]  Game closes right after the Nintendo logo on Intel HD/UHD? The port''s workaround: null_attach = 1 in totk.ini (#1343).'
}
Write-Output '[INFO] FSR 3 helps where the graphics card limits the frame rate; on a PC where the CPU limits it, UNDO puts your settings back.'
Write-Output "[OK]   SI LITE applied, free. Start totk.exe: $SW x $SH scene upscaled to $OW x $OH, up to $Fps fps. APPLY again and Yes = Undo."
exit 0
