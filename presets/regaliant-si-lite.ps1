# SI LITE - Demon's Souls, Regaliant 0.1.10 (SulphurS16/Regaliant, GPL-3.0, plays your own PS5 game dump) - by SI NEWS,
# MIT. For integrated graphics, laptops and weak cards. Writes to pcsettings.txt (crates/dsconfig/src/paths.rs: the
# settings in %APPDATA%\Regaliant, or in <exe folder>\user with portable.txt beside regaliant.exe, or in DSPORT_HOME)
# the port's own Low quality preset (crates/runtime/src/pcsettings/presets.rs, "Medium and Low trade detail for speed
# on modest GPUs (a lower render scale first: the largest saving on the GPU)"):
#   Setting_PC_RenderScale = 3        Render Scale 67%
#   Setting_PC_GeometryDetail = 1     the title's PS4 Pro tessellation (misc/renderconfig_ps4_neo.txt)
#   Setting_PC_ShadowDistance = 3     the sun's shadows to 25 m: "fewer draws into its cascades" (x1.11 at a heavy
#                                     Castlewall view, FINDINGS.md as quoted in pcsettings/mod.rs)
#   Setting_PC_TextureFiltering = 0   As Original
# Shadows stay on, as in the port's own presets. Every other line stays (window, resolution, upscaler, frame rate limit,
# controls). Lines as pcsettings/store.rs reads them: name = value, the name trimmed. The port writes only the settings
# changed in its menu, so a missing pcsettings.txt is created in the settings folder, which the game makes at its first
# start. Backup first (pcsettings.txt.sigame.bak, or a .sigame.new marker when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'regaliant.exe'
function Test-RgDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-RgDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Regaliant', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-RgDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_REGALIANT_DIR) { $env:SIGAME_REGALIANT_DIR } else { Find-RgDir }
if (-not (Test-RgDir $Dir)) {
    Write-Output '[FAIL] Regaliant not found (regaliant.exe). Extract the release first, then apply again.'
    exit 2
}
# The settings folder as paths.rs picks it: DSPORT_HOME, portable.txt beside the exe, else %APPDATA%\Regaliant.
$User = if ($env:DSPORT_HOME) { $env:DSPORT_HOME }
        elseif (Test-Path -LiteralPath (Join-Path $Dir 'portable.txt') -PathType Leaf) { Join-Path $Dir 'user' }
        else { Join-Path $env:APPDATA 'Regaliant' }
$Cfg = Join-Path $User 'pcsettings.txt'
$Bak = "$Cfg.sigame.bak"
$New = "$Cfg.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   pcsettings.txt restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Cfg) { Remove-Item -LiteralPath $Cfg -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   pcsettings.txt removed: the port is back to its own defaults.'
        exit 0
    }
    Write-Output '[FAIL] No backup pcsettings.txt.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $User -PathType Container)) {
    Write-Output "[FAIL] The settings folder is missing ($User): start regaliant.exe once, close it, then apply again."
    exit 2
}
if (Get-Process -Name 'regaliant' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Regaliant is running: close it first (its PC tab writes pcsettings.txt).'
    exit 4
}

$text = ''
if (Test-Path -LiteralPath $Cfg) {
    if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    $text = [IO.File]::ReadAllText($Cfg)
} else {
    [IO.File]::WriteAllText($New, '')
    $text = "# PC settings (the game's SETTINGS screen, PC tab); written by the port`n"
}
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Names as store.rs reads them: the text before the first '=', trimmed.
$rows = [ordered]@{ 'Setting_PC_RenderScale' = '3'; 'Setting_PC_GeometryDetail' = '1'; 'Setting_PC_ShadowDistance' = '3'; 'Setting_PC_TextureFiltering' = '0' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^=]*?)[ \t]*=')
        if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
[IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  Quality Preset Low: Render Scale 67%, Geometry Detail Low (PS4 Pro), Shadow Distance 25 m, Texture Filtering As Original'
Write-Output '[INFO] With DLSS, FSR or XeSS as Anti-Aliasing, the Upscaling mode sets the render size instead of Render Scale.'
Write-Output '[OK]   SI LITE applied. Start regaliant.exe: the PC tab''s Graphics list shows Quality Preset Low.'
exit 0
