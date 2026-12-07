# SI LITE - Super Mario 3D World + Bowser's Fury, 3DNewWorld 1.3.2 (gminustwo/3dnew-world, MIT, your own game files)
# - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in 3dnewworld.ini (runtime/paths.c: the
# folder of 3dnewworld.exe on Windows; README: settings stay in its own folder) the graphics values of the port's own
# Steam Deck 60 fps preset (runtime/settings.c settings_steam_deck_preset):
#   resolution = 75%         75% of the window's resolution, only when it is on Match (50%, 25%, dynamic, fixed stay)
#   antialias = off          no SMAA pass
#   aniso = 2                Anisotropic filtering 2x (the port's default is 16x)
# The authors' note: the Deck's GPU shares memory bandwidth with the CPU, so texture filtering comes down and SMAA
# stays off. Frame rate (the game steps once a frame), upscaler, window, controls, mods and every other line stay.
# Backup first (3dnewworld.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = '3dnewworld.exe'
function Test-NwDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-NwDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in '3DNewWorld', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-NwDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_3DNEWWORLD_DIR) { $env:SIGAME_3DNEWWORLD_DIR } else { Find-NwDir }
if (-not (Test-NwDir $Dir)) {
    Write-Output '[FAIL] 3DNewWorld not found (3dnewworld.exe). Extract the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir '3dnewworld.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   3dnewworld.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup 3dnewworld.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] 3dnewworld.ini is missing: start 3dnewworld.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name '3dnewworld' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] 3DNewWorld is running: close it first (it writes 3dnewworld.ini).'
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
$rows = [ordered]@{ 'antialias' = 'off'; 'aniso' = '2' }
# 75% only over Match (the default): a lighter choice of the player's stays.
$res = @($lines | Where-Object { $_ -match '^\s*resolution\s*=' })
if (-not $res.Count -or ($res[-1] -replace '^\s*resolution\s*=\s*', '').Trim() -eq 'match') { $rows['resolution'] = '75%' }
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

Write-Output '[SET]  Resolution 75% (over Match), SMAA off, Anisotropic filtering 2x (the port''s own Steam Deck 60 fps preset)'
Write-Output '[OK]   SI LITE applied. Start 3dnewworld.exe: F1 menu > Video shows anti-aliasing off.'
exit 0
