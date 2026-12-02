# SI ULTRAWIDE - Mario Kart World, mkw-recomp native PC port 0.1.21 (adriadam10/mkw-recomp, MIT) - by SI NEWS, MIT.
# The port reads its settings from mkw.ini, one key = value per line in sections, both trimmed, a key named with or
# without MKW_ in any case, #, ; and [ lines skipped, the last line of a key wins, "key =" = the default
# (runtime/core/base/cfg.c read_ini/add). Keys, values and defaults from its settings table (cfg.c rows[]):
#   FULLSCREEN = 1     "Fills the screen with the game; F11 toggles it." (the menu's own text); default 0 = a window
#   ASPECT = window    "Window takes the window's or monitor's shape" and "Wider than 16:9 shows more of the course at
#                      the sides" (the menu's own text); default 16:9 = the console's. 21:9, 32:9 or 48:9 you chose is kept
# Which mkw.ini: the one beside mkw.exe, or the folder its GAME_DIR names (Choose game folder); a game set up by
# RecompLauncher keeps it in the game folder's recompdata (RECOMPLAUNCHER_DATA, cfg.c cfg_init; RecompLauncher's
# docs/DEVELOPERS.md), so that one is written too. Each key changes only on its own last line or goes under [display],
# as cfg_save does; every other line stays. Backup first (mkw.ini.sigame.bak, or mkw.ini.sigame.new when there was no
# file); -Undo puts each back. ASPECT applies at the next start.
param(
    [switch]$Undo
)

function Test-MkwDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'mkw.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'mkwgame.id'))
}
function Find-MkwDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-MkwDir $r[0]) { return $r[0] }
        foreach ($h in (Get-ChildItem -LiteralPath $r[0] -Filter 'mkw.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-MkwDir $h.DirectoryName) { return $h.DirectoryName }
        }
    }
    return $null
}

# Read like read_ini: LF lines, one trailing CR dropped (a UTF-8 BOM is dropped: the port reads both)
function Read-Lines([string]$path) {
    $list = New-Object System.Collections.Generic.List[string]
    if (Test-Path -LiteralPath $path) {
        $text = [IO.File]::ReadAllText($path)
        if ($text.Length) {
            $parts = $text -split "`n"
            if ($text.EndsWith("`n")) { $parts = $parts[0..($parts.Count - 2)] }
            foreach ($l in $parts) { $list.Add($l.TrimEnd("`r")) }
        }
    }
    return , $list
}
function Get-KeyIndex($lines, [string]$k) {
    $at = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim().TrimStart([char]0xFEFF)
        if (-not $t -or $t -match '^[#;\[]') { continue }
        $eq = $t.IndexOf('=')
        if ($eq -lt 0) { continue }
        $n = $t.Substring(0, $eq).Trim().ToUpperInvariant()
        if ($n.StartsWith('MKW_')) { $n = $n.Substring(4) }
        if ($n -ceq $k) { $at = $i }
    }
    return $at
}
function Get-Key($lines, [string]$k) {
    $i = Get-KeyIndex $lines $k
    if ($i -lt 0) { return '' }
    $t = $lines[$i].Trim()
    $v = $t.Substring($t.IndexOf('=') + 1).Trim()
    if ($v.Length -ge 2 -and $v.StartsWith('"') -and $v.EndsWith('"')) { $v = $v.Substring(1, $v.Length - 2) }
    return $v
}
function Set-Key($lines, [string]$k, [string]$v) {
    $i = Get-KeyIndex $lines $k
    if ($i -ge 0) { $lines[$i] = "$k = $v"; return }
    $g = -1
    for ($j = 0; $j -lt $lines.Count; $j++) { if ($lines[$j].Trim() -ieq '[display]') { $g = $j; break } }
    if ($g -lt 0) { $lines.Add('[display]'); $g = $lines.Count - 1 }
    $lines.Insert($g + 1, "$k = $v")
}

$Dir = if ($env:SIGAME_MKW_DIR) { $env:SIGAME_MKW_DIR } else { Find-MkwDir }
if (-not (Test-MkwDir $Dir)) {
    Write-Output '[FAIL] Mario Kart World recompiled not found (mkw.exe + mkwgame.id). Unpack the port and set the game up first, then apply again.'
    exit 2
}

# The settings folders this install reads
$targets = @()
$sel = Get-Key (Read-Lines (Join-Path $Dir 'mkw.ini')) 'GAME_DIR'
if ($sel -and (Test-Path -LiteralPath $sel -PathType Container)) {
    $targets += (Resolve-Path -LiteralPath $sel).ProviderPath
} else {
    $targets += $Dir
    foreach ($rd in (Join-Path $Dir 'recompdata'), (Join-Path (Split-Path -Parent $Dir) 'recompdata')) {
        if ($rd -and (Test-Path -LiteralPath $rd -PathType Container)) { $targets += $rd }
    }
}
$targets = @($targets | Select-Object -Unique)

if ($Undo) {
    $done = 0
    foreach ($t in $targets) {
        $ini = Join-Path $t 'mkw.ini'
        if (Test-Path -LiteralPath "$ini.sigame.bak") {
            Copy-Item -LiteralPath "$ini.sigame.bak" -Destination $ini -Force
            Remove-Item -LiteralPath "$ini.sigame.bak" -Force
            Write-Output "[OK]   mkw.ini restored from the backup in $t"
            $done++
        } elseif (Test-Path -LiteralPath "$ini.sigame.new") {
            if (Test-Path -LiteralPath $ini) { Remove-Item -LiteralPath $ini -Force }
            Remove-Item -LiteralPath "$ini.sigame.new" -Force
            Write-Output "[OK]   mkw.ini removed from $t : the port is back on its own defaults."
            $done++
        }
    }
    if ($done) { exit 0 }
    Write-Output '[FAIL] No backup mkw.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'mkw' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Mario Kart World is running: close it first (the port saves its menu values to mkw.ini as it runs).'
    exit 4
}

foreach ($t in $targets) {
    $ini = Join-Path $t 'mkw.ini'
    $had = Test-Path -LiteralPath $ini
    if (-not (Test-Path -LiteralPath "$ini.sigame.bak") -and -not (Test-Path -LiteralPath "$ini.sigame.new")) {
        if ($had) { Copy-Item -LiteralPath $ini -Destination "$ini.sigame.bak" -Force } else { [IO.File]::WriteAllText("$ini.sigame.new", '') }
    }
    $lines = Read-Lines $ini
    Set-Key $lines 'FULLSCREEN' '1'
    $ar = (Get-Key $lines 'ASPECT').ToLowerInvariant()
    if ($ar -notin 'window', '21:9', '32:9', '48:9') { Set-Key $lines 'ASPECT' 'window'; $ar = 'window' }
    $sb = New-Object System.Text.StringBuilder
    foreach ($l in $lines) { [void]$sb.Append("$l`n") }
    [IO.File]::WriteAllText($ini, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
    $arT = if ($ar -eq 'window') { "the window's or monitor's shape" } else { $ar }
    Write-Output "[SET]  $ini : FULLSCREEN = 1, ASPECT = $ar ($arT)"
}
Write-Output '[OK]   SI ULTRAWIDE applied. Start Mario Kart World: full screen, the course in your screen''s shape.'
exit 0
