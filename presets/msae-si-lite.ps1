# SI LITE - MotorStorm: Arctic Edge (PS2), MotorStorm AE PS2 Recomp v0.6.0HF (KushagraSingh78/MotorStormAEPS2Recomp,
# GPL-3.0, your own disc image) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in
# launcher_config.json (beside MotorStormLauncher.exe: launcher/Models/LauncherConfig.cs ConfigFilePath) four values
# of the launcher's own settings page (launcher/MainWindow.xaml):
#   resScale = 1          Resolution "1x (Native)" instead of the default "2x (HD)"
#   anisoEnabled = false  Anisotropic Filtering off instead of the default 16x
#   gfxEnhance = false    Visual Enhancements off ("1.1x FOV, 1.5x draw distance, exposure/bloom tuning, radial blur off")
#   hqReflections = false High-Quality Reflections off ("Per-pixel vehicle clear-coat Fresnel, bicubic envmap
#                         filtering & live sun glints")
# FPS cap, aspect ratio, window mode, backend, V-Sync, AA, FSR, textures, music, the ISO path and every other value
# stay. Backup first (launcher_config.json.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'MotorStormLauncher.exe'
function Find-MsaeDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'MSAE', 'MotorStorm', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName 'launcher_config.json') } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_MSAE_DIR) { $env:SIGAME_MSAE_DIR } else { Find-MsaeDir }
$Cfg = if ($Dir) { Join-Path $Dir 'launcher_config.json' } else { $null }
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if ($Cfg -and (Test-Path -LiteralPath $Bak)) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   launcher_config.json restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup launcher_config.json.sigame.bak to restore.'
    exit 3
}

if (-not $Cfg -or -not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] launcher_config.json not found: start MotorStormLauncher.exe once (it saves its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'MotorStormLauncher', 'msae_recomp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] MotorStorm (the launcher or msae_recomp.exe) is running: close it first (the launcher saves launcher_config.json).'
    exit 4
}

$bytes = [IO.File]::ReadAllBytes($Cfg)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
# Indented camelCase JSON as System.Text.Json writes it ("resScale": 2,): the value is changed in place; a missing
# property is added as the first one (the launcher reads it by name).
$rows = [ordered]@{ 'resScale' = '1'; 'anisoEnabled' = 'false'; 'gfxEnhance' = 'false'; 'hqReflections' = 'false' }
$out = $text
foreach ($k in $rows.Keys) {
    $re = '("' + $k + '"\s*:\s*)[^,\r\n}]+'
    if ([regex]::IsMatch($out, $re)) { $out = [regex]::Replace($out, $re, { param($m) $m.Groups[1].Value + $rows[$k] }) }
    else {
        $i = $out.IndexOf('{')
        if ($i -lt 0) { Write-Output '[FAIL] launcher_config.json is not a JSON object: start the launcher once to rewrite it.'; exit 2 }
        $out = $out.Substring(0, $i + 1) + "$nl  `"$k`": $($rows[$k])," + $out.Substring($i + 1)
    }
}
$out = [regex]::Replace($out, ',(\s*)\}\s*$', { param($m) $m.Groups[1].Value + '}' + $(if ($text -match '\r?\n$') { $nl } else { '' }) })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Resolution 1x (Native) instead of 2x (HD), anisotropic filtering off instead of 16x, Visual Enhancements and High-Quality Reflections off'
Write-Output '[OK]   SI LITE applied. Start MotorStormLauncher.exe and press Play: the launcher reads launcher_config.json at start.'
exit 0
