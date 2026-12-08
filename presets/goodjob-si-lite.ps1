# SI LITE - Good Job!, Good Job Recomp 0.1 native Windows port (sumeriangod/goodjobrecomp, GPL-3.0, your own game's
# ExeFS and RomFS) - by SI NEWS, MIT. For integrated graphics, laptops and old cards. Sets one line in goodjob.ini, the
# port's settings file beside its goodjobrecomp.exe (runtime/paths.c: on Windows the data root is the exe's folder;
# runtime/game.h GAME_SETTINGS), which the port reads at start (runtime/settings.c):
#   resolution = 50%   Video > Internal resolution .50x: the game renders at half of the window's own pixel size and
#                      is scaled up to the window (AMD FSR 1, the port's default upscaler on Windows), instead of
#                      Match display (the window's full size, the default) - runtime/nvn/output_scale.c
# Read like the port: each line is "key = value", the key runs to the first space or '=', names are case-sensitive and
# the last line of a key wins. Every resolution line gets the new value or it goes at the end; frame rate (30 fps as on
# the Switch, the default), aspect, upscaler, controls and every other line stay, line ends as they were. Backup first
# (goodjob.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-GoodJobDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'goodjobrecomp.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'goodjob.ini'))
}
function Find-GoodJobDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-GoodJobDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'goodjobrecomp.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-GoodJobDir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_GOODJOB_DIR) { $env:SIGAME_GOODJOB_DIR } else { Find-GoodJobDir }
if (-not (Test-GoodJobDir $Dir)) {
    Write-Output '[FAIL] Good Job Recomp not found (goodjobrecomp.exe with goodjob.ini beside it): start goodjobrecomp.exe once, open the settings (F1), close the game, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'goodjob.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   goodjob.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup goodjob.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'goodjobrecomp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Good Job! is running: close it first (the port reads goodjob.ini at start and writes it from its menu).'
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

# the port's sscanf(" %63[^= ] = ..."): blanks skipped, then the key up to the first space or '='
$was = ''; $hit = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    $m = [regex]::Match($lines[$i], '^[ \t\v\f]*([^= ]{1,63})')
    if (-not $m.Success -or $m.Groups[1].Value -cne 'resolution') { continue }
    $eq = $lines[$i].IndexOf('=')
    if ($eq -ge 0) { $was = $lines[$i].Substring($eq + 1).Trim() }
    $lines[$i] = 'resolution = 50%'; $hit = $true
}
if (-not $hit) { $lines.Add('resolution = 50%') }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$w = if ($was) { $was } else { 'match' }
Write-Output "[SET]  Internal resolution .50x of the window, scaled up with the port's upscaler (was $w)"
Write-Output '[OK]   SI LITE applied. Start goodjobrecomp.exe: it reads goodjob.ini at start (F1 > Video shows the setting).'
exit 0
