# SI LITE - The Legend of Zelda: Tears of the Kingdom, Weeping of the Empire native PC port (daniel-madrid-07/
# weeping-of-the-empire, MIT, your own game dump) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards.
# The port's own Graphics preset "Low" (F10 > Graphics; SETTINGS.md: "Low and Medium draw less than the Switch does"),
# written the way F10 saves it, so it is on before the first frame and F10 shows "Low". Its rows, from the port's code:
#   engine/runtime/pc_settings.cpp k_presets (low column): render_scale 0.8, dynres 1, shadow_scale 1, anisotropy 0,
#   antialiasing off ("");  games/totk/runtime/totk_patches.c k_low: min_resolution 0, shadow_resolution 1,
#   lod_distance 1, actor_detail_distance 1, terrain_detail_distance 1, texture_cache 1, grass_density 1,
#   shadow_distance 1;  and graphics.preset = low.
# settings.ini is in %APPDATA%\nxrecomp\TotK-engine (SETTINGS.md; the launcher copies the build's defaults there),
# "key = value" lines (pc_settings.cpp parse / save). Every other line (window, frame rate, controls, mods, language)
# stays, line ends and BOM too. Close the game first (it saves settings.ini). Backup first (settings.ini.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Dir = if ($env:SIGAME_WOE_DIR) { $env:SIGAME_WOE_DIR } else { Join-Path $env:APPDATA 'nxrecomp\TotK-engine' }
$Ini = Join-Path $Dir 'settings.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Ini -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   settings.ini restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] settings.ini not found in %APPDATA%\nxrecomp\TotK-engine: start the game once with TotK Launcher, close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'totk', 'TotK Launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Tears of the Kingdom (Weeping of the Empire) is running: close it first (it saves settings.ini).'
    exit 4
}

$want = [ordered]@{
    'graphics.preset'                  = 'low'
    'graphics.render_scale'            = '0.8'
    'graphics.dynres'                  = '1'
    'graphics.shadow_scale'            = '1'
    'graphics.anisotropy'              = '0'
    'graphics.antialiasing'            = ''
    'graphics.min_resolution'          = '0'
    'graphics.shadow_resolution'       = '1'
    'graphics.lod_distance'            = '1'
    'graphics.actor_detail_distance'   = '1'
    'graphics.terrain_detail_distance' = '1'
    'graphics.texture_cache'           = '1'
    'graphics.grass_density'           = '1'
    'graphics.shadow_distance'         = '1'
}

$text = [IO.File]::ReadAllText($Ini)
$bytes = [IO.File]::ReadAllBytes($Ini)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    # the port's parser: text before '#', key and value trimmed around the first '='
    $s = ($lines[$i] -split '#', 2)[0]
    $eq = $s.IndexOf('=')
    if ($eq -lt 0) { continue }
    $k = $s.Substring(0, $eq).Trim()
    if (-not $want.Contains($k)) { continue }
    if (-not $was.ContainsKey($k)) { $was[$k] = $s.Substring($eq + 1).Trim() }
    $lines[$i] = "$k = $($want[$k])"
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k = $($want[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or $text -eq '') { $nl } else { '' })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$wp = if ($was['graphics.preset']) { $was['graphics.preset'] } else { 'not set' }
Write-Output "[SET]  Graphics preset Low, the port's own: 14 rows (was $wp)"
Write-Output '[SET]  Render resolution 0.8 with dynamic resolution, shadows, draw distances, grass and textures at their lowest, anisotropic filtering and anti-aliasing off'
Write-Output '[OK]   SI LITE applied. Start the game with TotK Launcher: F10 > Graphics shows the preset Low.'
exit 0
