# SI LITE - Tom Clancy's Splinter Cell: Blacklist (Xbox 360), Project Blacklist 360 recompilation v0.1.1
# (760hdz-creator/Project-Blacklist-360, GPL-3.0, your own discs) - by SI NEWS, MIT. For integrated graphics, laptops and
# weak cards. Sets in settings.ini (runtime/src/settings.cpp SettingsPath: %LOCALAPPDATA%\BlacklistRecomp), section
# [Display], the lines of the recomp's own F1 Graphics preset Low (runtime/src/overlay.cpp Preset: "Low drops the costly
# ones (shadow map resolution, haze)") with a fixed internal resolution instead of the preset's window-based upscaling:
#   Scale=1  Upscaling=Off     internal resolution 1280 x 720 (settings.h: 1280x720 * Scale)
#   ShadowQuality=Low          the console's 880 x 880 shadow map (High follows the internal resolution)
#   Haze=0                     the atmospheric fog / haze layer off
#   AntiAliasing=Off  Anisotropy=1  Sharpening=0
# Frame rate, window mode, V-Sync, field of view, bloom, depth of field, HDR, controls and every other line stay. Backup
# first (settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Dir = if ($env:SIGAME_BLACKLIST_DIR) { $env:SIGAME_BLACKLIST_DIR } else { Join-Path $env:LOCALAPPDATA 'BlacklistRecomp' }
$Cfg = Join-Path $Dir 'settings.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] settings.ini not found: start the game once and change any setting in the F1 menu (it writes settings.ini), close it, then apply again.'
    exit 2
}
if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -match '^(blacklist|BlacklistRecomp)' }) {
    Write-Output '[FAIL] Splinter Cell: Blacklist (the game or its launcher) is running: close it first (the F1 menu saves settings.ini).'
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

# INI as SaveSetting writes it: "[Display]" then "Key=Value" lines with no spaces (the reader does not trim the key).
$sec = 'Display'
$rows = [ordered]@{ 'Scale' = '1'; 'Upscaling' = 'Off'; 'ShadowQuality' = 'Low'; 'Haze' = '0'; 'AntiAliasing' = 'Off'; 'Anisotropy' = '1'; 'Sharpening' = '0' }
foreach ($k in $rows.Keys) {
    $v = $rows[$k]
    $cur = ''; $hit = $false; $last = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*\[([^\]]+)\]\s*$') { $cur = $Matches[1].Trim(); continue }
        if ($cur -ne $sec) { continue }
        if ($lines[$i].Trim()) { $last = $i }
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k=$v"; $hit = $true }
    }
    if ($hit) { continue }
    if ($last -lt 0) {
        $h = -1
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match "^\s*\[\s*$sec\s*\]\s*$") { $h = $i } }
        if ($h -ge 0) { $last = $h }
    }
    if ($last -ge 0) { $lines.Insert($last + 1, "$k=$v") }
    else {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $lines.Add("$k=$v")
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  F1 preset Low with a fixed 1280 x 720 internal resolution: console shadow map, haze off, anti-aliasing, anisotropic filtering and sharpening off'
Write-Output '[OK]   SI LITE applied. Start the game: it reads settings.ini at start.'
exit 0
