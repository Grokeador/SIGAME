# Runs the file-based SI LITE presets on sample files in a temp folder (never on the real game files):
# apply sets only the documented keys, apply again changes nothing, UNDO gives back the exact same bytes, and a
# missing or unusable file stops with an error code and changes nothing.
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\test-presets.ps1
$repo = Split-Path -Parent $PSScriptRoot
$fail = 0
function Fail { param([string]$Text) $script:fail++; "FAIL  $Text" }
function Check { param([string]$Name, $Got, $Want) if ($Got -ne $Want) { Fail "$Name -> '$Got', expected '$Want'" } }
function Invoke-Preset {
    param([string]$Script, [string]$Root, [switch]$Undo)
    $a = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', (Join-Path $repo "presets\$Script"), '-Root', $Root)
    if ($Undo) { $a += '-Undo' }
    $out = & powershell @a
    return @{ Code = $LASTEXITCODE; Out = ($out -join "`n") }
}
function Get-Hash { param([string]$Path) (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash }

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("sigame-test-" + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $tmp

# --- Cities: Skylines II (Settings.coc) ---
$d = Join-Path $tmp 'cs2'; $null = New-Item -ItemType Directory -Path $d
$f = Join-Path $d 'Settings.coc'
$coc = "{`r`n  `"Graphics`": [`r`n    { `"@type`": `"Game.Settings.DepthOfFieldQualitySettings`", `"enabled`": true, `"nearDistance`": 0 },`r`n" +
       "    { `"@type`": `"Game.Settings.VolumetricsQualitySettings`", `"enabled`": true },`r`n" +
       "    { `"@type`": `"Game.Settings.MotionBlurQualitySettings`", `"enabled`": false },`r`n" +
       "    { `"@type`": `"Game.Settings.ShadowsQualitySettings`", `"enabled`": true }`r`n  ]`r`n}`r`n"
[IO.File]::WriteAllText($f, $coc, (New-Object System.Text.UTF8Encoding($true)))
$h0 = Get-Hash $f
$r = Invoke-Preset 'cs2-si-lite.ps1' $d
Check 'cs2 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'cs2 depth of field off' ($t -match 'DepthOfFieldQualitySettings", "enabled": false') $true
Check 'cs2 volumetrics off' ($t -match 'VolumetricsQualitySettings", "enabled": false') $true
Check 'cs2 shadows untouched' ($t -match 'ShadowsQualitySettings", "enabled": true') $true
Check 'cs2 BOM kept' ([IO.File]::ReadAllBytes($f)[0]) 0xEF
$h1 = Get-Hash $f
$r = Invoke-Preset 'cs2-si-lite.ps1' $d
Check 'cs2 apply again exit' $r.Code 0
Check 'cs2 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-Preset 'cs2-si-lite.ps1' $d -Undo
Check 'cs2 undo exit' $r.Code 0
Check 'cs2 undo gives the same bytes' (Get-Hash $f) $h0
[IO.File]::WriteAllText($f, '{ "Other": 1 }')
$h2 = Get-Hash $f
$r = Invoke-Preset 'cs2-si-lite.ps1' $d
Check 'cs2 no settings blocks exit' $r.Code 5
Check 'cs2 no settings blocks changes nothing' (Get-Hash $f) $h2
$r = Invoke-Preset 'cs2-si-lite.ps1' (Join-Path $tmp 'none')
Check 'cs2 missing file exit' $r.Code 2

# --- Terraria (config.json) ---
$d = Join-Path $tmp 'terraria'; $null = New-Item -ItemType Directory -Path $d
$f = Join-Path $d 'config.json'
$cfg = "{`r`n  `"FilterLimit`": 16,`r`n  `"WaterfallDrawLimit`": 1000,`r`n  `"Volume`": 0.75`r`n}"
[IO.File]::WriteAllText($f, $cfg, (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$r = Invoke-Preset 'terraria-si-lite.ps1' $d
Check 'terraria apply exit' $r.Code 0
$j = Get-Content -LiteralPath $f -Raw | ConvertFrom-Json
Check 'terraria FilterLimit' $j.FilterLimit 4
Check 'terraria WaterfallDrawLimit' $j.WaterfallDrawLimit 500
Check 'terraria FilterPriorityThreshold added' $j.FilterPriorityThreshold 'High'
Check 'terraria ThrottleWhenInactive added' $j.ThrottleWhenInactive $true
Check 'terraria Volume untouched' $j.Volume 0.75
$r = Invoke-Preset 'terraria-si-lite.ps1' $d -Undo
Check 'terraria undo exit' $r.Code 0
Check 'terraria undo gives the same bytes' (Get-Hash $f) $h0
[IO.File]::WriteAllText($f, '{ "FilterLimit": ')
$h2 = Get-Hash $f
$r = Invoke-Preset 'terraria-si-lite.ps1' $d
Check 'terraria broken JSON exit' $r.Code 5
Check 'terraria broken JSON changes nothing' (Get-Hash $f) $h2
$r = Invoke-Preset 'terraria-si-lite.ps1' (Join-Path $tmp 'none')
Check 'terraria missing file exit' $r.Code 2

Remove-Item -LiteralPath $tmp -Recurse -Force
"preset runs checked, $fail failed"
if ($fail) { exit 1 }
exit 0
