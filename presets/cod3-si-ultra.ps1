# SI ULTRA - Call of Duty 3, CoD3Recomp native PC port 0.5.0 (FrankHUN88453/CoD3Recomp) - by SI NEWS, MIT.
# The port keeps its F11/VIDEO menu values in CoD3Recomp.ini beside CoD3SP_s.exe and reads it at every start; a key
# left out is the port's default (CoD3Host/settings.cpp Load, settings.h Values). Keys, values and limits from there:
#   window_mode = 1     borderless full screen; default 0 = windowed
#   aspect_ratio = 1    the picture takes the window's shape: "more is seen to the sides, and the HUD keeps its shape in
#                       the middle" (0.5.0 release notes); default 0 = the console's 16:9. 2 (21:9) or 3 (32:9) you chose is kept
#   shadow_quality = 3  2048 shadow maps; default 0 = the console's 512 times the frame's scale. 4 (4096) you chose is kept
# The port's own defaults are already its highest for the rest (MSAA 4x, anisotropic 16x, high textures, the most
# detailed models, frame rate unlocked in levels), so nothing else is written and every other line stays in its place.
# No CoD3Recomp.ini yet (the port writes it only when a menu value changes): it is made with these three keys.
# Backup first (CoD3Recomp.ini.sigame.bak, or CoD3Recomp.ini.sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-Cod3Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'CoD3SP_s.exe'))
}
function Find-Cod3Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Cod3Dir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'CoD3SP_s.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_COD3_DIR) { $env:SIGAME_COD3_DIR } else { Find-Cod3Dir }
if (-not (Test-Cod3Dir $Dir)) {
    Write-Output '[FAIL] Call of Duty 3 recompiled not found (CoD3SP_s.exe). Install it with the port first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'CoD3Recomp.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   CoD3Recomp.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   CoD3Recomp.ini removed: the port is back on its own defaults.'
        exit 0
    }
    Write-Output '[FAIL] No backup CoD3Recomp.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'CoD3SP_s' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Call of Duty 3 is running: close it first (the port reads CoD3Recomp.ini as it starts).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force } else { [IO.File]::WriteAllText($New, '') }
}

# Read like Settings::Load: one key = value per line, both trimmed; #, ; and [ lines skipped; the last one counts.
$lines = New-Object System.Collections.Generic.List[string]
if ($had) {
    $text = [IO.File]::ReadAllText($Ini)
    if ($text.Length) {
        $parts = $text -split "`n"
        if ($text.EndsWith("`n")) { $parts = $parts[0..($parts.Count - 2)] }
        foreach ($l in $parts) { $lines.Add($l.TrimEnd("`r")) }
    }
}
function Get-KeyIndex([string]$k) {
    $at = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if ($t -match '^[#;\[]') { continue }
        $eq = $t.IndexOf('=')
        if ($eq -gt 0 -and $t.Substring(0, $eq).Trim() -ceq $k) { $at = $i }
    }
    return $at
}
function Get-Key([string]$k) {
    $i = Get-KeyIndex $k
    if ($i -lt 0) { return $null }
    $t = $lines[$i].Trim()
    return $t.Substring($t.IndexOf('=') + 1).Trim()
}
function Set-Key([string]$k, [string]$v) {
    $i = Get-KeyIndex $k
    if ($i -ge 0) { $lines[$i] = "$k = $v"; return }
    $g = -1
    for ($j = 0; $j -lt $lines.Count; $j++) { if ($lines[$j].Trim() -ieq '[graphics]') { $g = $j; break } }
    if ($g -lt 0) { $lines.Insert(0, '[graphics]'); $g = 0 }
    $lines.Insert($g + 1, "$k = $v")
}
function Get-Int([string]$k, [int]$def) {
    $v = Get-Key $k
    $n = 0
    if ($null -ne $v -and [int]::TryParse($v, [ref]$n)) { return $n }
    return $def
}

Set-Key 'window_mode' '1'
$ar = Get-Int 'aspect_ratio' 0
if ($ar -lt 1 -or $ar -gt 3) { Set-Key 'aspect_ratio' '1'; $ar = 1 }
$sq = Get-Int 'shadow_quality' 0
if ($sq -lt 3 -or $sq -gt 4) { Set-Key 'shadow_quality' '3'; $sq = 3 }

$sb = New-Object System.Text.StringBuilder
foreach ($l in $lines) { [void]$sb.Append("$l`n") }
[IO.File]::WriteAllText($Ini, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

$arT = @{ 1 = "the window's shape"; 2 = '21:9'; 3 = '32:9' }[$ar]
$sqT = @{ 3 = '2048'; 4 = '4096' }[$sq]
Write-Output '[SET]  window_mode = 1 (borderless full screen)'
Write-Output "[SET]  aspect_ratio = $ar ($arT), shadow_quality = $sq ($sqT shadow maps)"
Write-Output '[OK]   SI ULTRA applied. Start Call of Duty 3: borderless, your screen''s shape, sharper shadows.'
exit 0
