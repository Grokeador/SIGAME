# SI LITE - GoldenEye 007, GoldenEye Uplink native PC port (Joshspeakman/goldeneye-uplink, MIT, your own ROM) - by
# SI NEWS, MIT. For integrated graphics, laptops and old cards. Sets in data\ge007.ini, the port's own settings file in
# the game folder (docs/user-guide.md; the installer's default folder is %LOCALAPPDATA%\Programs\GoldenEye 007), four
# rows of its [Video] section:
#   FpsCap = 60          a 60 fps cap instead of -1 Auto (the display's rate, up to 240 with frame interpolation)
#   DrawDistance = 100   the authored far clip instead of 200 percent
#   LodDistance = 100    the authored detail distance instead of 200 percent ("the perf lever", port/src/video.c)
#   MSAA = 1             no multisampling instead of 2x
# The last three are the port's own lighter values: port/src/video.c (D482) writes 100/100/1 by itself only on Intel
# HD 400-605 class and Atom/Celeron GPUs; SI LITE gives them to every other weak card too.
# Read like the port (port/src/config.c): lines trimmed, ; or # lines skipped, [Section] and Key = value with capitals
# ignored, a dotted key (Video.FpsCap) counts in any section, the last line of a key wins. The keys change on their own
# lines or go at the end of [Video] (made when missing); every other line stays, line ends as they were. Backup first
# (ge007.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'ge007.x86_64.exe'
function Test-GeDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe)) -and (Test-Path -LiteralPath (Join-Path $d 'data\ge007.ini'))
}
function Find-GeDir {
    $roots = @()
    if ($env:LOCALAPPDATA) { $roots += , @((Join-Path $env:LOCALAPPDATA 'Programs'), 2) }
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-GeDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-GeDir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_GE007_DIR) { $env:SIGAME_GE007_DIR } else { Find-GeDir }
if (-not (Test-GeDir $Dir)) {
    Write-Output '[FAIL] GoldenEye Uplink not found (ge007.x86_64.exe with data\ge007.ini): start the game once (it writes data\ge007.ini), close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'data\ge007.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   ge007.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup ge007.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'ge007.x86_64', 'GoldenEye Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] GoldenEye 007 is running: close the game and its launcher first (it rewrites ge007.ini on exit).'
    exit 4
}

$bytes = [IO.File]::ReadAllBytes($Cfg)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$text = [IO.File]::ReadAllText($Cfg)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
if ($lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq '') { $lines.RemoveAt($lines.Count - 1) }

$sec = 'Video'
$rows = [ordered]@{ 'FpsCap' = '60'; 'DrawDistance' = '100'; 'LodDistance' = '100'; 'MSAA' = '1' }
$was = @{}
foreach ($k in $rows.Keys) {
    $cur = ''; $hit = $false; $last = -1; $head = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if (-not $t -or $t.StartsWith(';') -or $t.StartsWith('#')) { continue }
        if ($t.StartsWith('[')) {
            $c = $t.IndexOf(']'); if ($c -gt 0) { $cur = $t.Substring(1, $c - 1).Trim() }
            if ($cur -eq $sec) { $head = $i }
            continue
        }
        if ($cur -eq $sec) { $last = $i }
        $eq = $t.IndexOf('=')
        if ($eq -lt 0) { continue }
        $key = $t.Substring(0, $eq).Trim()
        $dotted = if ($key.Contains('.') -or -not $cur) { $key } else { "$cur.$key" }
        if ($dotted -ne "$sec.$k") { continue }
        $was[$k] = $t.Substring($eq + 1).Trim()
        $lines[$i] = "$key = $($rows[$k])"; $hit = $true
    }
    if (-not $hit) {
        if ($last -lt 0) { $last = $head }
        if ($last -ge 0) { $lines.Insert($last + 1, "$k = $($rows[$k])") }
        else {
            if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
            $lines.Add("[$sec]"); $lines.Add("$k = $($rows[$k])")
        }
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$f = if ($was['FpsCap']) { $was['FpsCap'] } else { '-1' }
Write-Output "[SET]  FPS cap 60 (was $f), draw and detail distance 100 percent, MSAA off"
Write-Output '[OK]   SI LITE applied. Start GoldenEye 007: it reads data\ge007.ini at start.'
exit 0
