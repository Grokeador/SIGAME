# SI LITE - Tom Clancy's Ghost Recon 2, GR2-XBERecomp 0.9 (PepperBelly01/GR2-XBERecomp, MIT) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Writes to settings.toml (beside GhostRecon2.exe, game_info.cpp
# .settings) the port's own lighter values (runtime/app/app.h defaults, runtime/app/menu.cpp choices):
#   render_percent = 75        the step under the default 100 ("Draws the game at this share of the output resolution";
#                              choices 50% to 200%)
#   msaa = 0                   MSAA off (the default; 2x, 4x, 8x "samples a pixel of the scene")
#   smaa = false               SMAA off (the default)
#   ambient_occlusion = 0      ambient occlusion off (the default; 1 SSAO, 2 GTAO)
#   grass_distance = 100       the game's own grass fade distance (the default: "More costs a few frames on grassy maps")
# Top-level keys as runtime/app/settings.cpp reads them (toml); every other line stays (resolution, frame rate cap,
# V-Sync, mouse, [keys]). Backup first (settings.toml.sigame.bak, or .sigame.new when there was no file); -Undo puts it
# back.
param(
    [switch]$Undo
)

$Exe = 'GhostRecon2.exe'
function Test-GrDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-GrDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'GhostRecon2', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-GrDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_GR2_DIR) { $env:SIGAME_GR2_DIR } else { Find-GrDir }
if (-not (Test-GrDir $Dir)) {
    Write-Output '[FAIL] GR2-XBERecomp not found (GhostRecon2.exe). Extract the release zip first, then apply again.'
    exit 2
}
$Toml = Join-Path $Dir 'settings.toml'
$Bak = "$Toml.sigame.bak"
$New = "$Toml.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Toml -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.toml restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Toml) { Remove-Item -LiteralPath $Toml -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   settings.toml removed: the port uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.toml.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'GhostRecon2' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Ghost Recon 2 is running: close it first (its F10 overlay writes settings.toml).'
    exit 4
}

$had = Test-Path -LiteralPath $Toml
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Toml -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$text = if ($had) { [IO.File]::ReadAllText($Toml) } else { '' }
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Only the top-level keys count: they stand before the first [table] header (TOML).
$rows = [ordered]@{ 'render_percent' = '75'; 'msaa' = '0'; 'smaa' = 'false'; 'ambient_occlusion' = '0'; 'grass_distance' = '100' }
foreach ($k in $rows.Keys) {
    $hit = $false
    $head = $lines.Count
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^[ \t]*\[') { $head = $i; break }
        $m = [regex]::Match($lines[$i], '^[ \t]*([A-Za-z0-9_\-]+)[ \t]*=')
        if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Insert($head, "$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
[IO.File]::WriteAllText($Toml, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  render_percent 75%, MSAA off, SMAA off, ambient occlusion off, grass distance 1x (the game''s own)'
Write-Output '[OK]   SI LITE applied. Start GhostRecon2.exe: F10 > Render Resolution shows 75%.'
exit 0
