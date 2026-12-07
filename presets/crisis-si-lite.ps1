# SI LITE - Time Crisis II, Time Crisis 3 and Crisis Zone, Crisis Launcher 1.3.0 (projectedan/CrisisLauncher, GPL-3.0,
# your own discs) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in each game's
# tc3_settings.ini (launcher/src/main.cpp: games\<id> beside CrisisLauncher.exe, or the folder launcher.ini names for it)
# the Quick Menu's lightest Display > RESOLUTION, ORIG (games/*/src/game/tc3_quick_menu.cpp, tc3_settings.h):
#   resolution = 0    the renderer at 1x the console's 640 x 448 instead of DESK, which the launcher writes at the first
#                     Play and which scales up to 8x to fill the screen (3x on a 1080p screen)
# Window mode, picture, V-Sync, crosshair, controls and every other line stay. Backup first
# (tc3_settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'CrisisLauncher.exe'
function Test-CrDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-CrDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'CrisisLauncher', 'Crisis Launcher', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-CrDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_CRISIS_DIR) { $env:SIGAME_CRISIS_DIR } else { Find-CrDir }
if (-not (Test-CrDir $Dir)) {
    Write-Output '[FAIL] Crisis Launcher not found (CrisisLauncher.exe). Extract the release first, then apply again.'
    exit 2
}
# Each game's folder as main.cpp finds it: <id>=<folder> in launcher.ini, else games\<id> beside the exe.
$named = @{}
$Ini = Join-Path $Dir 'launcher.ini'
if (Test-Path -LiteralPath $Ini -PathType Leaf) {
    foreach ($l in [IO.File]::ReadAllLines($Ini)) {
        $eq = $l.IndexOf('=')
        if ($eq -gt 0 -and $l[0] -ne '#') { $named[$l.Substring(0, $eq)] = $l.Substring($eq + 1) }
    }
}
$Folders = foreach ($id in 'tc2', 'tc3', 'cz') {
    if ($named.ContainsKey($id) -and $named[$id]) { $named[$id] } else { Join-Path $Dir "games\$id" }
}

if ($Undo) {
    $done = 0
    foreach ($f in $Folders) {
        $b = Join-Path $f 'tc3_settings.ini.sigame.bak'
        if (Test-Path -LiteralPath $b) {
            Copy-Item -LiteralPath $b -Destination (Join-Path $f 'tc3_settings.ini') -Force
            Remove-Item -LiteralPath $b -Force
            $done++
        }
    }
    if ($done) {
        Write-Output "[OK]   tc3_settings.ini restored from the backup ($done game(s))."
        exit 0
    }
    Write-Output '[FAIL] No backup tc3_settings.ini.sigame.bak to restore.'
    exit 3
}

$Cfgs = @($Folders | ForEach-Object { Join-Path $_ 'tc3_settings.ini' } | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf })
if (-not $Cfgs.Count) {
    Write-Output '[FAIL] No tc3_settings.ini yet: press Play on a game once (the launcher writes it), close it, then apply again.'
    exit 2
}
foreach ($f in $Folders) {
    if (Get-Process -Name 'ps2EntryRunner' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($f, [StringComparison]::OrdinalIgnoreCase) }) {
        Write-Output '[FAIL] A Time Crisis game is running: close it first (its Quick Menu writes tc3_settings.ini).'
        exit 4
    }
}

foreach ($Cfg in $Cfgs) {
    $Bak = "$Cfg.sigame.bak"
    $bytes = [IO.File]::ReadAllBytes($Cfg)
    $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $text = [IO.File]::ReadAllText($Cfg)
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
    $endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
    if ($endNl) { $lines.RemoveAt($lines.Count - 1) }
    # "key = value" lines (tc3_quick_menu.cpp: fscanf " %63[^= ] = %d", the last line of a key wins).
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*resolution\s*=') { $lines[$i] = 'resolution = 0'; $hit = $true }
    }
    if (-not $hit) { $lines.Add('resolution = 0') }
    $out = ($lines -join $nl) + $nl
    if ($out -cne $text) {
        if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
        [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
    }
}

Write-Output "[SET]  Resolution ORIG: the console's 640 x 448 (1x) instead of DESK ($($Cfgs.Count) game(s))"
Write-Output '[OK]   SI LITE applied. Press Play, then F1 > Display shows RESOLUTION on ORIG.'
exit 0
