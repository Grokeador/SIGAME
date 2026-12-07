# SI LITE - Silent Hill, Silent Hill PC 1.4.3 (keklick1337/silent-hill-pc, GPL-3.0, a from-scratch engine that plays
# your own NTSC USA disc image) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Writes to config.cfg
# next to SilentHillPC.exe (src/engine/app/pc_paths.h: "<exe>/config.cfg settings") the port's own lighter values
# (assets/config.cfg, the commented defaults and their notes):
#   render_scale = 0.5   "Below 1 renders fewer pixels and scales the picture up (weak PCs: 0.5)" (Options > Graphics >
#                        Render Scale 50%)
#   msaa = 0             MSAA off: "more = smoother but costlier"; the original preset's value (enhanced = 4)
#   renderer = gl        OpenGL 3.3, the default: "light enough for any machine" (README, Quick Setup)
# The graphics preset, resolution, fullscreen, vsync, frame limit, language and controls stay. Keys as
# src/engine/config/pc_config.cpp reads them: key = value, blanks trimmed, '#' and ';' lines are comments. The game
# writes config.cfg at its first start (Quick Setup), so it must exist. Backup first (config.cfg.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'SilentHillPC.exe'
function Test-ShDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-ShDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'SilentHillPC', 'Silent Hill PC', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-ShDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_SHPC_DIR) { $env:SIGAME_SHPC_DIR } else { Find-ShDir }
if (-not (Test-ShDir $Dir)) {
    Write-Output '[FAIL] Silent Hill PC not found (SilentHillPC.exe). Extract the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'config.cfg'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   config.cfg restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup config.cfg.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg)) {
    Write-Output '[FAIL] config.cfg is missing: start SilentHillPC.exe once (Quick Setup and the disc import), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'SilentHillPC' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Silent Hill PC is running: close it first (its Options write config.cfg).'
    exit 4
}

if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Keys as pc_config.cpp reads them: blanks skipped, '#' or ';' first = comment, the key trimmed before '='.
$rows = [ordered]@{ 'render_scale' = '0.5'; 'msaa' = '0'; 'renderer' = 'gl' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^=#;]*?)[ \t]*=')
        if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $(if ($endNl) { $nl } else { '' })
[IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  Render Scale 50% (the port''s own advice for weak PCs), MSAA off, renderer OpenGL'
Write-Output '[INFO] Choosing a Quality Preset in Options puts the preset''s own values back.'
Write-Output '[OK]   SI LITE applied. Start SilentHillPC.exe: Options > Graphics shows Render Scale 50%.'
exit 0
