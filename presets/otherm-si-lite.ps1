# SI LITE - Metroid: Other M, Other M Recompiled 1.0.3 (gminustwo/otherm-recomp, GPL-3.0, your own USA disc) - by
# SI NEWS, MIT. For integrated graphics, laptops and weak cards. Writes to UserData\Config.toml beside
# MetroidOtherM.exe (runtime/include/runtime_config.h: "Always portable on Windows and Linux ... UserData beside the
# program") the values of the port's own Steam Deck preset (runtime/src/settings_overlay.cpp ApplySteamDeckPreset,
# "60 FPS first"), without its Dynamic resolution, which needs a GPU load the port reads only on Linux with an AMD GPU
# (runtime/include/dynamic_resolution.h):
#   frame_interpolation_fps = 0   no inserted frames: "they cost the GPU frames of its own" (the default is 120)
#   anti_aliasing = "off"         no SMAA
#   upscaler = "fsr"              FSR scales the picture up to the window
#   resolution_multiplier = 1.5   "render height = 480 x resolution_multiplier: 1.5 = 720p" (the default 2.25 = 1080p)
# Every other line stays (window, aspect, V-Sync, textures, controls). Keys in [video] as runtime_config.h reads them.
# The game writes Config.toml at its first start, so it must exist. Backup first (Config.toml.sigame.bak); -Undo puts
# it back.
param(
    [switch]$Undo
)

$Exe = 'MetroidOtherM.exe'
function Test-OmDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-OmDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'OtherMRecompiled', 'OtherM', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-OmDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_OTHERM_DIR) { $env:SIGAME_OTHERM_DIR } else { Find-OmDir }
if (-not (Test-OmDir $Dir)) {
    Write-Output '[FAIL] Other M Recompiled not found (MetroidOtherM.exe). Extract the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'UserData\Config.toml'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   Config.toml restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup Config.toml.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg)) {
    Write-Output '[FAIL] UserData\Config.toml is missing: start MetroidOtherM.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'MetroidOtherM' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Other M is running: close it first (its Options write Config.toml).'
    exit 4
}

if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# The [video] table: from its header to the next [table] header.
$s = -1
for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i].Trim() -ceq '[video]') { $s = $i; break } }
if ($s -lt 0) {
    if ($lines.Count -and $lines[$lines.Count - 1]) { $lines.Add('') }
    $lines.Add('[video]'); $s = $lines.Count - 1
}
$rows = [ordered]@{ 'frame_interpolation_fps' = '0'; 'anti_aliasing' = '"off"'; 'upscaler' = '"fsr"'; 'resolution_multiplier' = '1.5' }
foreach ($k in $rows.Keys) {
    $end = $lines.Count
    for ($i = $s + 1; $i -lt $lines.Count; $i++) { if ($lines[$i].TrimStart().StartsWith('[')) { $end = $i; break } }
    $hit = $false
    for ($i = $s + 1; $i -lt $end; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([A-Za-z0-9_-]+)[ \t]*=')
        if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) {
        $ins = $end
        while ($ins -gt $s + 1 -and -not $lines[$ins - 1].Trim()) { $ins-- }
        $lines.Insert($ins, "$k = $($rows[$k])")
    }
}
$out = ($lines -join $nl) + $(if ($endNl) { $nl } else { '' })
[IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  Frame interpolation off (60 FPS), SMAA off, FSR on, render height 720 lines (resolution 1.5x)'
Write-Output '[OK]   SI LITE applied. Start MetroidOtherM.exe: Options > Display shows the new values.'
exit 0
