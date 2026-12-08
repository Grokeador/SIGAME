# SI LITE - Warframe (PC) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Warframe keeps its
# settings in EE.cfg, in %LocalAppData%\Warframe (WARFRAME Wiki, Settings/Config: "Graphics and Other Settings Key",
# wiki.warframe.com/w/Settings/Config). This sets the wiki's own keys to the cheapest value the wiki lists:
#   Graphics.AutoDetectGraphicsSettings = 0   (so the game keeps these values instead of auto-detecting)
#   Graphics.EnableBloom, EnableDOF, EnableMotionBlur, EnableGrain, EnableVolumetricLighting, LocalReflections,
#   EnableContactShadows, SSGI = 0;  ShadowQuality = SQ_LOW;  ParticleSysQuality = PQ_LOW;  GPUParticlesQuality = GPQ_LOW
# Only lines the game already wrote are changed (the section headers stay the game's own); every other line, line
# ends and BOM stay. Resolution, textures, frame limit, keybindings and account data stay. Close Warframe first (it
# writes EE.cfg on exit). Backup first (EE.cfg.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Dir = if ($env:SIGAME_WF_DIR) { $env:SIGAME_WF_DIR } else { Join-Path $env:LOCALAPPDATA 'Warframe' }
$Cfg = Join-Path $Dir 'EE.cfg'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup EE.cfg.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   EE.cfg restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Cfg)) {
    Write-Output '[FAIL] EE.cfg not found in %LocalAppData%\Warframe: start Warframe once, close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'Warframe.x64', 'Warframe' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Warframe is running: close it first (it writes EE.cfg when it exits).'
    exit 4
}

$want = [ordered]@{
    'Graphics.AutoDetectGraphicsSettings' = '0'
    'Graphics.EnableBloom'                = '0'
    'Graphics.EnableDOF'                  = '0'
    'Graphics.EnableMotionBlur'           = '0'
    'Graphics.EnableGrain'                = '0'
    'Graphics.EnableVolumetricLighting'   = '0'
    'Graphics.LocalReflections'           = '0'
    'Graphics.EnableContactShadows'       = '0'
    'Graphics.SSGI'                       = '0'
    'Graphics.ShadowQuality'              = 'SQ_LOW'
    'Graphics.ParticleSysQuality'         = 'PQ_LOW'
    'Graphics.GPUParticlesQuality'        = 'GPQ_LOW'
}

$text = [IO.File]::ReadAllText($Cfg)
$bytes = [IO.File]::ReadAllBytes($Cfg)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = $text -split "`r?`n"
$found = @{}
$changed = 0
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '^(\s*)(Graphics\.[A-Za-z]+)(\s*=\s*)(.*?)\s*$' -and $want.Contains($Matches[2])) {
        $k = $Matches[2]
        $found[$k] = $true
        if ($Matches[4] -cne $want[$k]) { $lines[$i] = $Matches[1] + $k + $Matches[3] + $want[$k]; $changed++ }
    }
}
if (-not $found.Count) {
    Write-Output '[FAIL] EE.cfg has no Graphics lines yet: start Warframe once, open Options > Display, close it, then apply again.'
    exit 2
}
if ($changed) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, ($lines -join $nl), (New-Object System.Text.UTF8Encoding($bom)))
}

$miss = @($want.Keys | Where-Object { -not $found.ContainsKey($_) })
Write-Output "[SET]  $($found.Count) of $($want.Count) graphics lines at the cheapest value ($changed changed): bloom, depth of field, motion blur, grain, volumetric light, reflections off; shadows and particles low"
if ($miss.Count) { Write-Output "[SKIP] Not in this EE.cfg, left to the game: $($miss -join ', ')" }
Write-Output '[OK]   SI LITE applied. Start Warframe: Options > Display shows the new values.'
exit 0
