# SI LITE - Terraria (PC, Steam/GOG) - by SI NEWS, MIT.
# Writes 4 keys into Terraria's own config.json (Documents\My Games\Terraria). Key names, values and effects from the
# official Terraria Wiki page "Config.json settings" (terraria.wiki.gg/wiki/Config.json_settings):
#   FilterPriorityThreshold "High"  (default "VeryLow"): "Filters with a lower priority than the one set will not be rendered."
#   FilterLimit 4                   (default 16):        "The amount of filters that can be active at any time."
#   WaterfallDrawLimit 500          (default 1000):      "The height (in pixels) that a waterfall can draw."
#   ThrottleWhenInactive true       (default true):      the game updates once every 20 ms while its window is inactive.
# The values 4, 500 and "High" are our choice for low-end PCs, not the wiki's. The wiki says: quit Terraria completely,
# edit, save, start Terraria. Only these keys change, every other line of your file stays byte for byte.
# Backup first (config.json.sigame.bak); -Undo puts your exact file back. Measure with your own FPS counter.
param(
    [switch]$Undo,
    [string]$Root = ''        # test only: a folder with config.json
)

if (Get-Process -Name 'Terraria' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Terraria is running: quit it completely first, then APPLY.'
    exit 4
}
$Dir = if ($Root) { $Root } else { Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'My Games\Terraria' }
$Cfg = Join-Path $Dir 'config.json'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Move-Item -LiteralPath $Bak -Destination $Cfg -Force
        Write-Output '[OK]   config.json restored from the backup.'
    } else { Write-Output '[KEEP] nothing to undo' }
    exit 0
}
if (-not (Test-Path -LiteralPath $Cfg)) {
    Write-Output '[FAIL] Terraria config.json not found: start Terraria once (it creates the file), quit it, then APPLY.'
    exit 2
}
$Text = [IO.File]::ReadAllText($Cfg)
try { $null = $Text | ConvertFrom-Json } catch {
    Write-Output '[FAIL] your config.json is not valid JSON, nothing changed.'
    exit 5
}
$Keys = [ordered]@{ FilterPriorityThreshold = '"High"'; FilterLimit = '4'; WaterfallDrawLimit = '500'; ThrottleWhenInactive = 'true' }
$New = $Text
foreach ($k in $Keys.Keys) {
    $rx = '("' + $k + '"\s*:\s*)("[^"]*"|[^,\r\n}]+)'
    $m = [regex]::Match($New, $rx)
    if ($m.Success) {
        $New = $New.Substring(0, $m.Groups[2].Index) + $Keys[$k] + $New.Substring($m.Groups[2].Index + $m.Groups[2].Length)
        Write-Output "[SET]  $k`: $($m.Groups[2].Value.Trim()) -> $($Keys[$k])"
    } else {
        $i = $New.IndexOf('{')
        $nl = if ($New.Contains("`r`n")) { "`r`n" } else { "`n" }
        $New = $New.Substring(0, $i + 1) + "$nl  `"$k`": $($Keys[$k])," + $New.Substring($i + 1)
        Write-Output "[SET]  $k`: not set -> $($Keys[$k])"
    }
}
try { $null = $New | ConvertFrom-Json } catch {
    Write-Output '[FAIL] the new config.json would not be valid JSON, nothing changed.'
    exit 5
}
if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak }
[IO.File]::WriteAllText($Cfg, $New, (New-Object System.Text.UTF8Encoding($false)))
Write-Output '[OK]   SI LITE applied: fewer screen filters, shorter waterfalls, idle throttle on. Start Terraria. Undo = APPLY, Yes.'
exit 0
