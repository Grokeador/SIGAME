# SI LITE - Tatsunoko vs. Capcom: Ultimate All-Stars, TvC Stars 0.4.3 (kensaiken/TvC-Stars, MIT, your own PAL disc)
# - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. The port renders at 2x the Wii resolution with
# 4x MSAA (runtime/config.c defaults cfg_scale=2, cfg_msaa=4; dist/tvc.ini). The README table "Configuración
# (tvc.ini)" documents both keys: scale = internal resolution (1 = Wii, 2, 3, 4...), msaa = antialiasing samples.
# This sets the port's own lightest values:
#   scale=1   (the Wii's own resolution)      msaa=1   (no multisampling; the file's comment: 1,2,4,8)
# tvc.ini sits next to tvc.exe (config.c cfg_load: GetModuleFileName + "tvc.ini"), plain key=value lines, which is how
# the port's own F1 menu writes them (cfg_set_str). Every other line (renderer, filter, controls, online name) stays,
# line ends too. Backup first (tvc.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-TvcDir([string]$d) { return $d -and (Test-Path -LiteralPath (Join-Path $d 'tvc.exe')) }
function Find-TvcDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($p in $env:LOCALAPPDATA, $env:ProgramFiles, ${env:ProgramFiles(x86)}) { if ($p) { $roots += , @($p, 2) } }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-TvcDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'tvc.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_TVC_DIR) { $env:SIGAME_TVC_DIR } else { Find-TvcDir }
if (-not (Test-TvcDir $Dir)) {
    Write-Output '[FAIL] TvC Stars not found (tvc.exe). Install or build the port first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'tvc.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup tvc.ini.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Ini -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   tvc.ini restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] tvc.ini not found: start the game once with Jugar.bat (the port writes tvc.ini), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'tvc' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] TvC Stars is running: close it first (its F1 menu writes tvc.ini).'
    exit 4
}

$text = [IO.File]::ReadAllText($Ini)
$bytes = [IO.File]::ReadAllBytes($Ini)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$want = [ordered]@{ 'scale' = '1'; 'msaa' = '1' }
$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    # the port reads "key=value" exactly (sscanf "%63[^=]=%63s"), so only lines in that form count
    if ($lines[$i] -match '^([a-z]+)=(\S*)' -and $want.Contains($Matches[1]) -and -not $was.ContainsKey($Matches[1])) {
        $was[$Matches[1]] = $Matches[2]
        $lines[$i] = "$($Matches[1])=$($want[$Matches[1]])"
    }
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k=$($want[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or $text -eq '') { $nl } else { '' })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$ws = if ($was['scale']) { $was['scale'] } else { '2, the default' }
$wm = if ($was['msaa']) { $was['msaa'] } else { '4, the default' }
Write-Output "[SET]  Internal resolution 1x, the Wii's own: scale=1 (was $ws)"
Write-Output "[SET]  Antialiasing off: msaa=1 (was $wm)"
Write-Output '[OK]   SI LITE applied. Start the game with Jugar.bat; the F1 menu shows the new values.'
exit 0
