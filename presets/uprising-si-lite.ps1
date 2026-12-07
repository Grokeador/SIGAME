# SI LITE - Kid Icarus: Uprising, Uprising Recompiled 0.3.9 (Angle-Brackets/UprisingRecompiled, MIT, your own game dump)
# - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in settings.toml (zakuro/src/storage.rs: the
# portable folder beside uprising-recompiled.exe with portable.txt or that folder, else %APPDATA%\zakuro) the values the
# port itself picks at its first start for its lightest GPUs (lib.rs apply_hardware_kiu_defaults, mobile GPU tier):
#   resolution = 2              Internal resolution 2x (480p)
#   anisotropy = 4              Anisotropic filtering 4x
#   frame_interpolation = false no extra in-between 3D frames over the game's 30 fps
# At the first start the port gives integrated graphics 3x with 8x filtering and frame interpolation, and a card under
# 4 GB up to 4x with interpolation; its own note: older iGPUs pushed to high resolution and 16x filtering get
# "fillrate-bound". It keeps keys already in settings.toml (existing_top_level_keys). Renderer, FPS limit, window,
# layout, controls, HUD and every other line stay. Backup first (settings.toml.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'uprising-recompiled.exe'
function Test-KiDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-KiDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'UprisingRecompiled', 'Uprising Recompiled', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-KiDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_UPRISING_DIR) { $env:SIGAME_UPRISING_DIR } else { Find-KiDir }
if (-not (Test-KiDir $Dir)) {
    Write-Output '[FAIL] Uprising Recompiled not found (uprising-recompiled.exe). Extract the release first, then apply again.'
    exit 2
}
# The settings folder as storage.rs picks it: portable.txt or a portable folder beside the exe, else %APPDATA%\zakuro.
$Port = Join-Path $Dir 'portable'
$Data = if ((Test-Path -LiteralPath (Join-Path $Dir 'portable.txt')) -or (Test-Path -LiteralPath $Port -PathType Container)) { $Port }
        else { Join-Path $env:APPDATA 'zakuro' }
$Cfg = Join-Path $Data 'settings.toml'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.toml restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.toml.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] settings.toml is missing: start uprising-recompiled.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'uprising-recompiled' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Uprising Recompiled is running: close it first (it writes settings.toml).'
    exit 4
}

$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Top-level keys only: the lines before the first [table] header (toml to_string_pretty writes the tables last).
$top = $lines.Count
for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match '^\s*\[') { $top = $i; break } }
$rows = [ordered]@{ 'resolution' = '2'; 'anisotropy' = '4'; 'frame_interpolation' = 'false' }
$add = New-Object System.Collections.Generic.List[string]
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $top; $i++) {
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $add.Add("$k = $($rows[$k])") }
}
$ins = $top
while ($ins -gt 0 -and $lines[$ins - 1].Trim() -eq '') { $ins-- }
if ($add.Count) { $lines.InsertRange($ins, $add) }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false)))
}

Write-Output '[SET]  Internal resolution 2x (480p), Anisotropic filtering 4x, Frame interpolation off (the port''s own lightest GPU defaults)'
Write-Output '[OK]   SI LITE applied. Start uprising-recompiled.exe: Settings > Graphics shows Internal resolution 2x.'
exit 0
