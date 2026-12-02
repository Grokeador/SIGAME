# SI LITE - GunValkyrie, GunValkyrie Recomp native PC port 0.1.0 (wootbeer/gvrecomp, GPL-3.0) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Writes to gvrecomp.ini what the port's own sources say is lighter:
#   frame_rate=30      README "On a weak PC, a steady 30 fps (Display > Frame rate) with the game at full speed";
#                      src/gfx/renderer.c: "smoother on a weak GPU than a rate that swings between 30 and 60, and half
#                      its work. The game still runs at 60"
#   shadows=low        F1 > Display > Shadows help (src/gfx/overlay.c): "Low: lighter on the GPU" (shadow maps at the
#                      game's size, renderer.c)
#   lsfg_multiplier=1  Lossless Scaling frame generation off: the 30 fps cap works only without it (renderer.c cap30)
#   gpu_vertex=1, gpu_fixed=1  vertex programs and fixed function on the GPU, "GPU is faster" (overlay.c)
#   render_scale=1, msaa=1     the original resolution and no MSAA: the game's defaults, the lowest the menu offers
# Every other line stays. The settings folder is the one src/config.c gvr_data_dir picks: next to the game when
# portable.txt is there; else %APPDATA%\GunValkyrieRecomp\GunValkyrieRecomp when it holds settings, saves or game
# files or a gvrecomp.ini sits next to the game; else (a first start) the game folder, with the portable.txt the game
# itself writes. Lines as config.c reads them: key=value, no spaces. Backup first (gvrecomp.ini.sigame.bak, or
# .sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'GunValkyrieRecomp.exe'
function Test-GvDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-GvDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'GunValkyrieRecomp', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-GvDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_GV_DIR) { $env:SIGAME_GV_DIR } else { Find-GvDir }
if (-not (Test-GvDir $Dir)) {
    Write-Output '[FAIL] GunValkyrie Recomp not found (GunValkyrieRecomp.exe). Extract the release first, then apply again.'
    exit 2
}
$Pref = if ($env:SIGAME_GV_PREF) { $env:SIGAME_GV_PREF } else { Join-Path $env:APPDATA 'GunValkyrieRecomp\GunValkyrieRecomp' }
$Portable = Join-Path $Dir 'portable.txt'
$PortableText = "GunValkyrie Recomp keeps its settings, saves and game files in this folder.`nDelete this file to keep them in your user folder instead.`n"

# The data folder as gvr_data_dir picks it.
$makePortable = $false
if (Test-Path -LiteralPath $Portable) { $Data = $Dir }
else {
    $prefHas = $false
    foreach ($n in 'gvrecomp.ini', 'saves', 'game') { if (Test-Path -LiteralPath (Join-Path $Pref $n)) { $prefHas = $true } }
    if (-not (Test-Path -LiteralPath (Join-Path $Dir 'gvrecomp.ini')) -and -not $prefHas) { $Data = $Dir; $makePortable = $true }
    else { $Data = $Pref }
}
$Ini = Join-Path $Data 'gvrecomp.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"
if ($Undo) {
    # A backup may sit in either folder: the one gvr_data_dir picks now, or the game folder made portable by us.
    foreach ($d in @($Data, $Dir, $Pref) | Select-Object -Unique) {
        $i = Join-Path $d 'gvrecomp.ini'
        if (Test-Path -LiteralPath "$i.sigame.bak") {
            Copy-Item -LiteralPath "$i.sigame.bak" -Destination $i -Force
            Remove-Item -LiteralPath "$i.sigame.bak" -Force
            Write-Output '[OK]   gvrecomp.ini restored from the backup.'
            exit 0
        }
        if (Test-Path -LiteralPath "$i.sigame.new") {
            $made = [IO.File]::ReadAllText("$i.sigame.new") -eq 'portable'
            if (Test-Path -LiteralPath $i) { Remove-Item -LiteralPath $i -Force }
            Remove-Item -LiteralPath "$i.sigame.new" -Force
            if ($made -and (Test-Path -LiteralPath $Portable)) { Remove-Item -LiteralPath $Portable -Force }
            Write-Output '[OK]   gvrecomp.ini removed: the game writes a fresh one at its next start.'
            exit 0
        }
    }
    Write-Output '[FAIL] No backup gvrecomp.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'GunValkyrieRecomp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] GunValkyrie Recomp is running: close it first.'
    exit 4
}

if ($makePortable) {
    try { [IO.File]::WriteAllText($Portable, $PortableText, (New-Object System.Text.UTF8Encoding($false))) }
    catch {
        # The game folder cannot be written: the game uses the user folder then (config.c), so do we.
        $makePortable = $false; $Data = $Pref; $Ini = Join-Path $Data 'gvrecomp.ini'; $Bak = "$Ini.sigame.bak"; $New = "$Ini.sigame.new"
    }
}
if (-not (Test-Path -LiteralPath $Data)) { $null = New-Item -ItemType Directory -Path $Data -Force }

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, $(if ($makePortable) { 'portable' } else { '' })) }
}

$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { "# GunValkyrie Recomp settings`n" }
$crlf = $text.Contains("`r`n")
$nl = if ($crlf) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$rows = [ordered]@{
    'render_scale' = '1'; 'msaa' = '1'; 'gpu_vertex' = '1'; 'gpu_fixed' = '1'
    'lsfg_multiplier' = '1'; 'frame_rate' = '30'; 'shadows' = 'low'
}
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i].StartsWith("$k=", [StringComparison]::Ordinal)) { $lines[$i] = "$k=$($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k=$($rows[$k])") }
}
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
[IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  frame_rate=30: a steady 30 fps, the game at full speed (README: for a weak PC)'
Write-Output '[SET]  shadows=low (lighter on the GPU), Lossless Scaling frame gen off, vertex work on the GPU, 1x scale, MSAA off'
Write-Output "[INFO] Settings folder: $Data"
Write-Output '[OK]   SI LITE applied. Start GunValkyrie: F1 > Display shows Frame rate 30 and Shadows Low.'
exit 0
