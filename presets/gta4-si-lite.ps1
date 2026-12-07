# SI LITE - Grand Theft Auto IV (Xbox 360), reliberty 0.9.0 (azhvibes/reliberty, GPL-3.0, your own game disc) - by
# SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in config.toml (src/user/paths.cpp:
# %APPDATA%\reliberty, or beside reliberty.exe when portable.txt is there) three PC settings to their lighter choice
# (src/user/config_def.h, src/ui/settings_menu.cpp):
#   [Video]    AnisotropicFiltering = 0   "the filtering the game asks for" instead of the port's default 16x
#   [Graphics] ShadowFiltering = false    sun shadows read one shadow map texel per tap instead of four (bilinear PCF)
#   [Graphics] EdgeAntiAliasing = false   no edge blend pass in the final composite
# Render resolution (the default is already the console's 1280 x 720), frame rate, V-Sync, window, controls and every
# other line stay. Backup first (config.toml.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'reliberty.exe'
function Find-RlPortable {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 4) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'reliberty', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 4) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.DirectoryName 'portable.txt') } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

# The settings folder as paths.cpp picks it: %APPDATA%\reliberty, or the game's folder in portable mode.
$Dir = if ($env:SIGAME_GTA4_DIR) { $env:SIGAME_GTA4_DIR } else { Join-Path $env:APPDATA 'reliberty' }
if (-not $env:SIGAME_GTA4_DIR -and -not (Test-Path -LiteralPath (Join-Path $Dir 'config.toml'))) {
    $p = Find-RlPortable
    if ($p) { $Dir = $p }
}
$Cfg = Join-Path $Dir 'config.toml'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   config.toml restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup config.toml.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] reliberty config.toml not found: start reliberty.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'reliberty' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] GTA IV (reliberty) is running: close it first (it saves config.toml when a setting changes).'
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

# TOML tables as config.cpp writes them: "[Section]" then "Name = value" lines.
$rows = @(
    @('Video', 'AnisotropicFiltering', '0'),
    @('Graphics', 'ShadowFiltering', 'false'),
    @('Graphics', 'EdgeAntiAliasing', 'false')
)
foreach ($row in $rows) {
    $sec, $k, $v = $row
    $cur = ''; $hit = $false; $last = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*\[([^\]]+)\]\s*$') { $cur = $Matches[1].Trim(); continue }
        if ($cur -ne $sec) { continue }
        if ($lines[$i].Trim()) { $last = $i }
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $v"; $hit = $true }
    }
    if ($hit) { continue }
    if ($last -lt 0) {
        $h = -1
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match "^\s*\[\s*$sec\s*\]\s*$") { $h = $i } }
        if ($h -ge 0) { $last = $h }
    }
    if ($last -ge 0) { $lines.Insert($last + 1, "$k = $v") }
    else {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $lines.Add("$k = $v")
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Anisotropic filtering Off (the game''s own), Shadow filtering off (1 texel per tap instead of 4), Anti-aliasing edge blend off'
Write-Output '[OK]   SI LITE applied. Start reliberty.exe: PC settings > Graphics shows Shadow filtering off.'
exit 0
