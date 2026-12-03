# SI LITE - 50 Cent: Bulletproof, 50Cent-Bulletproof-PC-Port 0.8.4 (Atecep/50Cent-Bulletproof-PC-Port, MIT) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Writes to userdata\settings.toml (beside Bulletproof.exe:
# sdk/linux/runtime/app/userdata.cpp UserdataDir = exe folder \ userdata, src/common/game_info.cpp .settings) the port's
# own lighter values (sdk/linux/runtime/app/app.h defaults, src/game/graphics_menu.cpp choices):
#   render_percent = 75          one step under the default 100 (3D render scale, menu presets 50/75/100/125/150/200)
#   anti_aliasing = "off"        SMAA off (the default; "smaa" turns it on)
#   anisotropic_filtering = 0    as the game asks (the default; 2/4/8/16 force it)
#   sharpening_percent = 0       FidelityFX CAS off (the default)
# Top-level keys as sdk/linux/runtime/app/settings.cpp reads them (toml); every other line stays (resolution, frame
# rate cap, V-Sync, HDR, controls). Backup first (settings.toml.sigame.bak, or .sigame.new when there was no file);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'Bulletproof.exe'
function Test-FcDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-FcDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Bulletproof', '50Cent', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-FcDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_50CENT_DIR) { $env:SIGAME_50CENT_DIR } else { Find-FcDir }
if (-not (Test-FcDir $Dir)) {
    Write-Output '[FAIL] 50 Cent: Bulletproof PC Port not found (Bulletproof.exe). Extract the release zip first, then apply again.'
    exit 2
}
$Ud = Join-Path $Dir 'userdata'
$Toml = Join-Path $Ud 'settings.toml'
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

if (Get-Process -Name 'Bulletproof' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] 50 Cent: Bulletproof is running: close it first (its PC Port Settings menu writes settings.toml).'
    exit 4
}

if (-not (Test-Path -LiteralPath $Ud)) { New-Item -ItemType Directory -Path $Ud -Force | Out-Null }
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
$rows = [ordered]@{ 'render_percent' = '75'; 'anti_aliasing' = '"off"'; 'anisotropic_filtering' = '0'; 'sharpening_percent' = '0' }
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

Write-Output '[SET]  3D render scale 75%, SMAA off, anisotropic filtering as the game asks, CAS sharpening off'
Write-Output '[OK]   SI LITE applied. Start Bulletproof.exe: Options > PC Port Settings > Graphics shows 3D Render Scale 75%.'
exit 0
