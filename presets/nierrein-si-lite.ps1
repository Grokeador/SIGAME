# SI LITE - NieR Re[in]carnation, NieR Reincarnation PC 1.4 (AllenWalkerED/nier-reincarnation-pc, AGPL-3.0, your own
# game files) - by SI NEWS, MIT. For weak graphics cards. Sets in settings.json next to NieR.exe (launcher/src/main.cpp:
# "settings.json next to this program") the graphics quality to the game's own Low level (launcher/ui/app.js QUALITY,
# Dark.Component.PerformanceSetting):
#   "quality": "4"   Low: "540p, no effects: the lightest on the GPU"
# On its first start the launcher picks Best (1080p, every effect) at 60 fps for any NVIDIA card or AMD/Intel card with 2 GB,
# and Medium at 30 fps only for integrated graphics (app.js autoForGpu): a weak card keeps Best. The frame rate, the
# renderer, the GPU choice, the custom graphics and every other setting stay. The launcher writes settings.json at its
# first start, so it must exist. Backup first (settings.json.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'NieR.exe'
function Test-NrDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-NrDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'NieR-Reincarnation-PC', 'NieR Reincarnation', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        # NieR.exe beside runtime\bin\winapk-runtime.exe: this port's launcher, not another NieR game's exe.
        $hits = @(if (Test-NrDir $r[0]) { Get-Item -LiteralPath (Join-Path $r[0] $Exe) }) + @(Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)
        foreach ($h in $hits) {
            if (Test-Path -LiteralPath (Join-Path $h.DirectoryName 'runtime\bin\winapk-runtime.exe')) { return $h.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_NIERREIN_DIR) { $env:SIGAME_NIERREIN_DIR } else { Find-NrDir }
if (-not (Test-NrDir $Dir)) {
    Write-Output '[FAIL] NieR Reincarnation PC not found (NieR.exe with runtime\bin). Extract the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'settings.json'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.json restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.json.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg)) {
    Write-Output '[FAIL] settings.json is missing: start NieR.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
$running = foreach ($p in 'NieR', 'winapk-runtime') {
    Get-Process -Name $p -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }
}
if ($running) {
    Write-Output '[FAIL] The launcher or the game is running: close both first (the launcher writes settings.json).'
    exit 4
}

$text = [IO.File]::ReadAllText($Cfg)
# "quality" of the "graphics" object (flat: no object inside it), as the launcher writes it (JSON.stringify).
$rx = [regex]'("graphics"\s*:\s*\{[^{}]*?"quality"\s*:\s*")([^"\\]*)(")'
if (-not $rx.IsMatch($text)) {
    Write-Output '[FAIL] settings.json has no graphics quality: start NieR.exe once with this release, close it, then apply again.'
    exit 5
}
if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
$out = $rx.Replace($text, '${1}4${3}', 1)
if ($out -cne $text) { [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false))) }

Write-Output '[SET]  Graphics quality Low: 540p, no effects (the game''s lightest level on the GPU)'
Write-Output '[OK]   SI LITE applied. Start NieR.exe: Settings > Graphics shows Low.'
exit 0
