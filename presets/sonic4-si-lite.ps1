# SI LITE - Sonic the Hedgehog 4: Episode I (PS3), Sonic 4 Episode 1 Definitive Edition Recompiled 0.1.0-alpha.5
# (GustavoCaruzoGoncalves/sonic-4-episode-1-definitive-edition-recompiled, MIT, your own game) - by SI NEWS, MIT. For
# integrated graphics, laptops and weak cards. Sets in launcher_config.toml (launcher/src/paths.rs:
# %LOCALAPPDATA%\Sonic4Recomp\Config), table [global_graphics], the one the launcher starts the game with
# (launcher/src/app.rs), the render lines of the launcher's own Performance preset (launcher/src/config.rs apply_preset,
# "1280x720") instead of the default Balanced (1920 x 1080, anisotropic 4x):
#   preset = "Performance"   ps3_video_res = "P720"   width = 1280   height = 720   anisotropic_filter = 0
# width and height are the game's render size and its window (PS3RECOMP_VK_WIDTH / HEIGHT). Display mode, present mode,
# backend, audio, controls, installed games and every other line stay. Backup first (launcher_config.toml.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Dir = if ($env:SIGAME_SONIC4_DIR) { $env:SIGAME_SONIC4_DIR } else { Join-Path $env:LOCALAPPDATA 'Sonic4Recomp\Config' }
$Cfg = Join-Path $Dir 'launcher_config.toml'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   launcher_config.toml restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup launcher_config.toml.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] launcher_config.toml not found: start Sonic4RecompLauncher.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'Sonic4RecompLauncher', 'ps3-native-module' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Sonic 4 (the launcher or the game) is running: close it first (the launcher saves launcher_config.toml).'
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

# TOML as the launcher writes it (toml::to_string_pretty): "[global_graphics]" then "name = value" lines.
$sec = 'global_graphics'
$rows = [ordered]@{ 'preset' = '"Performance"'; 'ps3_video_res' = '"P720"'; 'width' = '1280'; 'height' = '720'; 'anisotropic_filter' = '0' }
foreach ($k in $rows.Keys) {
    $v = $rows[$k]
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

Write-Output '[SET]  Graphics preset Performance: 1280 x 720 (PS3 video 720p) instead of 1920 x 1080, anisotropic filtering off instead of 4x'
Write-Output '[OK]   SI LITE applied. Start Sonic4RecompLauncher.exe: it reads launcher_config.toml at start.'
exit 0
