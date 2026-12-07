# SI LITE - Xenoblade Chronicles: Definitive Edition (Switch 2 Edition), xc1de-ns2-recomp native PC port 0.0.1
# (MorpheusCode117/xc1de-ns2-recomp, GPL-3.0, your own dump) - by SI NEWS, MIT. For mid-range cards and laptops. Writes
# to nxrt.ini the row the F1 menu's render quality writes when you pick its own "Performance" mode
# (third_party/fefw-recomp/runtime/include/nxrt/render_quality.h, config/keys.tsv):
#   [upscale] render_quality = performance   the upscaler's input is half the output height (540p at 1920x1080, the
#                                            setup's own [am] resolution) and the render size is locked; the setup
#                                            writes native (the full output height, config/nxrt.ini.in)
# plus, only when it was set: [gfx] astc_quality = uncompressed -> high, the default ("4 times the video memory of BC7";
# high is "sharper for no frame cost"). The upscaler ([dlss] upscaler, built-in TAAU by default) stays as you chose it.
# nxrt.ini sits in the install folder beside xc1de_boot.exe (docs/SETTINGS.md, launcher/src-tauri/src/play.rs). Read
# like the runtime: [section] and key = value, both trimmed, a ; or # after a space ends the value, # and ; lines
# skipped, the last line of a key wins. The key changes on its own lines in its section or goes at the end of that
# section (made when missing); every other line stays, line ends as they were. Backup first (nxrt.ini.sigame.bak);
# -Undo puts it back. [xc1de] native_res 1 wins over render_quality (xc1de/src/xc1de_boot.cpp): the script says so.
param(
    [switch]$Undo
)

function Test-Xc1Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'xc1de_boot.exe'))
}
function Find-Xc1Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Xc1Dir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'xc1de_boot.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_XC1DE_DIR) { $env:SIGAME_XC1DE_DIR } else { Find-Xc1Dir }
if (-not (Test-Xc1Dir $Dir)) {
    Write-Output '[FAIL] Xenoblade Chronicles DE recompiled not found (xc1de_boot.exe). Run the port''s launcher setup first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'nxrt.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   nxrt.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup nxrt.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] No nxrt.ini yet: run xc1de-launcher.exe and finish its setup with your own dump, then apply again.'
    exit 2
}
if (Get-Process -Name 'xc1de_boot', 'xc1de-launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] The game or its launcher is running: close both first (they write nxrt.ini).'
    exit 4
}

if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }

$lines = New-Object System.Collections.Generic.List[string]
$nl = "`n"
$text = [IO.File]::ReadAllText($Ini)
if ($text.Contains("`r`n")) { $nl = "`r`n" }
if ($text.Length) {
    $parts = $text -split "`n"
    if ($text.EndsWith("`n")) { $parts = $parts[0..($parts.Count - 2)] }
    foreach ($l in $parts) { $lines.Add($l.TrimEnd("`r")) }
}
function Get-Sec([int]$i) {
    $t = $lines[$i].Trim().TrimStart([char]0xFEFF)
    if ($t -match '^\[(.*)\]$') { return $Matches[1].Trim().ToLowerInvariant() }
    return $null
}
# Line numbers of the key inside [sec]
function Get-KeyLines([string]$sec, [string]$k) {
    $at = @()
    $cur = ''
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $s = Get-Sec $i
        if ($null -ne $s) { $cur = $s; continue }
        if ($cur -ne $sec) { continue }
        $t = $lines[$i].Trim()
        if (-not $t -or $t -match '^[#;]') { continue }
        $eq = $t.IndexOf('=')
        if ($eq -lt 0) { continue }
        if ($t.Substring(0, $eq).Trim().ToLowerInvariant() -eq $k) { $at += $i }
    }
    return , $at
}
function Get-Val([string]$sec, [string]$k) {
    $at = Get-KeyLines $sec $k
    if (-not $at.Count) { return '' }
    $t = $lines[$at[-1]].Trim()
    $v = $t.Substring($t.IndexOf('=') + 1)
    if ($v -match '^(.*?)[ \t][#;]') { $v = $Matches[1] }
    return $v.Trim().Trim('"').ToLowerInvariant()
}
function Set-Key([string]$sec, [string]$k, [string]$v) {
    $at = Get-KeyLines $sec $k
    if ($at.Count) {
        foreach ($i in $at) { $lines[$i] = "$k = $v" }
        return
    }
    $g = -1
    for ($j = 0; $j -lt $lines.Count; $j++) { if ((Get-Sec $j) -eq $sec) { $g = $j } }
    if ($g -lt 0) {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $g = $lines.Count - 1
    }
    $e = $g + 1
    while ($e -lt $lines.Count -and $null -eq (Get-Sec $e)) { $e++ }
    while ($e -gt $g + 1 -and -not $lines[$e - 1].Trim()) { $e-- }
    $lines.Insert($e, "$k = $v")
}

$was = Get-Val 'upscale' 'render_quality'
Set-Key 'upscale' 'render_quality' 'performance'
$astc = Get-Val 'gfx' 'astc_quality'
if ($astc -eq 'uncompressed') { Set-Key 'gfx' 'astc_quality' 'high' }
$nres = Get-Val 'xc1de' 'native_res'

$sb = New-Object System.Text.StringBuilder
foreach ($l in $lines) { [void]$sb.Append("$l$nl") }
[IO.File]::WriteAllText($Ini, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

$from = if ($was) { $was } else { 'not set' }
Write-Output "[SET]  render_quality = performance (was $from): the 3D at half the output height, locked, upscaled by your upscaler"
if ($astc -eq 'uncompressed') { Write-Output '[SET]  astc_quality uncompressed -> high (BC7 textures: a quarter of the video memory)' }
if ($nres -and $nres -ne '0' -and $nres -ne '2') { Write-Output "[INFO] [xc1de] native_res = ${nres} wins over render_quality. Set it to 0 to use Performance." }
$ci = Join-Path $Dir 'controls.ini'
if (Test-Path -LiteralPath $ci) {
    $cur = ''; $cq = ''
    foreach ($l in [IO.File]::ReadAllLines($ci)) {
        $t = $l.Trim()
        if ($t -match '^\[(.*)\]$') { $cur = $Matches[1].Trim().ToLowerInvariant(); continue }
        if ($cur -eq 'display' -and $t -match '^astc_quality\s*=\s*([^\s#;]*)') { $cq = $Matches[1].ToLowerInvariant() }
    }
    if ($cq -eq 'uncompressed' -and -not $astc) { Write-Output '[INFO] F1 > Graphics > Texture compression quality is Uncompressed (4x the video memory of BC7): pick High there.' }
}
Write-Output '[OK]   SI LITE applied. Start Xenoblade Chronicles DE from xc1de-launcher.exe: the port''s Performance render quality.'
exit 0
