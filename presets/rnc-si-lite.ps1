# SI LITE - Ratchet & Clank (PS4), rnc-pc 1.0.2 (YAPhoa/rnc-pc, GPL-2.0, your own game dump) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Sets in settings.ini (setup/setup.cpp: paths.ini [paths] save= next to
# rnc-pc.exe; the game reads the save folder's settings.ini, else the one next to the exe, which it copies there) the
# two lighter values the port documents (settings.example.ini, gpu/shim/rnc_settings.cpp):
#   shadow_quality=low       largest shadow map 1024 instead of the game's own 1792
#   ambient_occlusion=0      ambient occlusion off: "off also skips its GPU pass"
# Resolution, upscaler, frame rate, the other effects, window, controls and every other line stay. Backup first
# (settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'rnc-pc.exe'
function Test-RcDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-RcDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'rnc-pc', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-RcDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_RNC_DIR) { $env:SIGAME_RNC_DIR } else { Find-RcDir }
if (-not (Test-RcDir $Dir)) {
    Write-Output '[FAIL] rnc-pc not found (rnc-pc.exe). Run rnc-pc-setup.exe first, then apply again.'
    exit 2
}
# The save folder as setup.cpp reads it: save= in paths.ini (relative to the game folder), default <game>\save.
$Save = Join-Path $Dir 'save'
$Paths = Join-Path $Dir 'paths.ini'
if (Test-Path -LiteralPath $Paths -PathType Leaf) {
    foreach ($l in [IO.File]::ReadAllLines($Paths)) {
        if ($l -match '^\s*save\s*=\s*"?([^"]*?)"?\s*$' -and $Matches[1]) {
            $v = $Matches[1]
            $Save = if ([IO.Path]::IsPathRooted($v)) { $v } else { Join-Path $Dir $v }
        }
    }
}
$Cfg = Join-Path $Save 'settings.ini'
if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) { $Cfg = Join-Path $Dir 'settings.ini' }
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    $baks = @((Join-Path $Save 'settings.ini.sigame.bak'), (Join-Path $Dir 'settings.ini.sigame.bak')) | Where-Object { Test-Path -LiteralPath $_ }
    if ($baks) {
        $b = @($baks)[0]
        Copy-Item -LiteralPath $b -Destination ($b -replace '\.sigame\.bak$', '') -Force
        Remove-Item -LiteralPath $b -Force
        Write-Output '[OK]   settings.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] settings.ini is missing: run rnc-pc-setup.exe (it writes it), then apply again.'
    exit 2
}
if (Get-Process -Name 'rnc-pc' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Ratchet & Clank is running: close it first (it reads settings.ini once at start and writes it from the menu).'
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

# key=value lines (rnc_settings.cpp; the last line that sets a key wins): every line of the key gets the value.
$rows = [ordered]@{ 'shadow_quality' = 'low'; 'ambient_occlusion' = '0' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k=$($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k=$($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Shadow quality low (1024 shadow map), Ambient occlusion off (its GPU pass skipped)'
Write-Output '[OK]   SI LITE applied. Start rnc-pc.exe: Pause > Options > GRAPHICS OPTIONS shows the shadows on low.'
exit 0
