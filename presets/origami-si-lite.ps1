# SI LITE - Paper Mario: The Origami King, OrigamiRecomp 0.1.1 (gminustwo/origamirecomp, MIT, your own game files)
# - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in user\origamirecomp.ini (runtime/paths.c:
# the user folder next to origamirecomp.exe on Windows) the graphics values of the port's own Steam Deck Performance
# preset (runtime/settings.c settings_steam_deck_preset):
#   switch_mode = handheld   Handheld mode: the 3D at 1152 x 648 instead of 1600 x 900, the picture at 1280 x 720
#   antialias = off          no SMAA pass
#   aniso = 2                Anisotropic filtering 2x (the port's default is 16x)
# The authors' note: Handheld mode halves the tiled lighting pass (14 -> 7.4 ms on Overlook Tower 2F) and the Deck's
# Performance preset turns texture filtering down because its GPU shares memory bandwidth with the CPU. Frame rate,
# resolution, upscaler, window, controls, mods and every other line stay. Backup first (origamirecomp.ini.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'origamirecomp.exe'
function Test-OrDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-OrDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'OrigamiRecomp', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-OrDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_ORIGAMI_DIR) { $env:SIGAME_ORIGAMI_DIR } else { Find-OrDir }
if (-not (Test-OrDir $Dir)) {
    Write-Output '[FAIL] OrigamiRecomp not found (origamirecomp.exe). Extract the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'user\origamirecomp.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   origamirecomp.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup origamirecomp.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] user\origamirecomp.ini is missing: start origamirecomp.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'origamirecomp' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] OrigamiRecomp is running: close it first (it writes origamirecomp.ini).'
    exit 4
}

$bytes = [IO.File]::ReadAllBytes($Cfg)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# A flat "key = value" file (settings.c: sscanf " %63[^= ] = %4199[^\n]"), no sections.
$rows = [ordered]@{ 'switch_mode' = 'handheld'; 'antialias' = 'off'; 'aniso' = '2' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Handheld mode (3D at 1152 x 648), SMAA off, Anisotropic filtering 2x (the port''s own Steam Deck Performance preset)'
Write-Output '[OK]   SI LITE applied. Start origamirecomp.exe: F1 menu > Video shows Handheld mode on.'
exit 0
