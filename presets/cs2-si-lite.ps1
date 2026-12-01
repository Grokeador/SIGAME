# SI LITE - Cities: Skylines II (PC) - by SI NEWS, MIT.
# Turns off the settings that Paradox's own helpdesk guide "Cities: Skylines 2 - Our Guide to Optimizing Performance"
# (support.paradoxplaza.com/hc/en-us/articles/14648080779538) tells players to change:
#   "Disable Depth of Field"
#   "Disable Volumetrics; this lowers the quality of the volumetric clouds."
#   Motion Blur: the same guide says it "can cause low FPS to feel worse".
# The game keeps these in %USERPROFILE%\AppData\LocalLow\Colossal Order\Cities Skylines II\Settings.coc, one block per
# setting ("@type": "Game.Settings.DepthOfFieldQualitySettings" / VolumetricsQualitySettings / MotionBlurQualitySettings)
# with an "enabled" key. This preset sets ONLY those three "enabled" keys to false, and only where they already exist:
# every other byte of the file stays. Resolution, dynamic resolution and the rest are yours to choose.
# Backup first (Settings.coc.sigame.bak); -Undo puts your exact file back. Measure with your own FPS counter.
param(
    [switch]$Undo,
    [string]$Root = ''        # test only: a folder with Settings.coc
)

if (Get-Process -Name 'Cities2' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Cities: Skylines II is running: quit it completely first, then APPLY.'
    exit 4
}
$Dir = if ($Root) { $Root } else { Join-Path $env:USERPROFILE 'AppData\LocalLow\Colossal Order\Cities Skylines II' }
$Cfg = Join-Path $Dir 'Settings.coc'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Move-Item -LiteralPath $Bak -Destination $Cfg -Force
        Write-Output '[OK]   Settings.coc restored from the backup.'
    } else { Write-Output '[KEEP] nothing to undo' }
    exit 0
}
if (-not (Test-Path -LiteralPath $Cfg)) {
    Write-Output '[FAIL] Cities: Skylines II Settings.coc not found: start the game once, open Options, quit it, then APPLY.'
    exit 2
}
$Text = [IO.File]::ReadAllText($Cfg)
$Names = @{ DepthOfFieldQualitySettings = 'Depth of Field'; VolumetricsQualitySettings = 'Volumetrics'; MotionBlurQualitySettings = 'Motion Blur' }
$New = $Text
$found = 0
foreach ($t in $Names.Keys) {
    $m = [regex]::Match($New, '\{[^{}]*"@type"\s*:\s*"Game\.Settings\.' + $t + '"[^{}]*\}')
    if (-not $m.Success) { Write-Output "[SKIP] $($Names[$t]): not in your file"; continue }
    $k = [regex]::Match($m.Value, '("enabled"\s*:\s*)(true|false)')
    if (-not $k.Success) { Write-Output "[SKIP] $($Names[$t]): no enabled key"; continue }
    $found++
    if ($k.Groups[2].Value -eq 'false') { Write-Output "[KEEP] $($Names[$t]): already off"; continue }
    $at = $m.Index + $k.Groups[2].Index
    $New = $New.Substring(0, $at) + 'false' + $New.Substring($at + 4)
    Write-Output "[SET]  $($Names[$t]): on -> off"
}
if (-not $found) {
    Write-Output '[FAIL] none of the three settings is in your Settings.coc, nothing changed.'
    exit 5
}
if ($New -eq $Text) { Write-Output '[OK]   SI LITE: all three were already off, nothing changed.'; exit 0 }
if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak }
$b = [IO.File]::ReadAllBytes($Cfg)
$bom = $b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF
[IO.File]::WriteAllText($Cfg, $New, (New-Object System.Text.UTF8Encoding($bom)))
Write-Output '[OK]   SI LITE applied: Depth of Field, Volumetrics and Motion Blur off. Start the game. Undo = APPLY, Yes.'
exit 0
