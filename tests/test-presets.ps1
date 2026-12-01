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
function Invoke-PresetArgs {
    param([string]$Script, [string[]]$More)
    $out = & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $repo "presets\$Script") @More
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

# --- Minecraft SI FPS (options.txt: no BOM ever added, or the game resets every setting) ---
$d = Join-Path $tmp 'minecraft'; $null = New-Item -ItemType Directory -Path $d
$f = Join-Path $d 'options.txt'
[IO.File]::WriteAllText($f, "version:4189`nmaxFps:120`nenableVsync:true`nrenderDistance:12`npauseOnLostFocus:true`n", (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$r = Invoke-Preset 'minecraft-si-fps.ps1' $d
Check 'minecraft apply exit' $r.Code 0
Check 'minecraft no BOM added' ([IO.File]::ReadAllBytes($f)[0]) ([byte][char]'v')
$want = "version:4189`nmaxFps:260`nenableVsync:false`nrenderDistance:12`npauseOnLostFocus:false`n"
Check 'minecraft only the documented keys change' ([IO.File]::ReadAllText($f)) $want
$r = Invoke-Preset 'minecraft-si-fps.ps1' $d
Check 'minecraft apply again changes nothing' ([IO.File]::ReadAllText($f)) $want
$r = Invoke-Preset 'minecraft-si-fps.ps1' $d -Undo
Check 'minecraft undo gives the same bytes' (Get-Hash $f) $h0
$r = Invoke-Preset 'minecraft-si-fps.ps1' (Join-Path $tmp 'none')
Check 'minecraft missing options.txt exit' $r.Code 2
Check 'minecraft never makes an options.txt' (Test-Path -LiteralPath (Join-Path $tmp 'none\options.txt')) $false

# --- Roblox SI FLAGS (ClientAppSettings.json in every Versions\version-*) ---
$rb = Join-Path $tmp 'roblox'
$v1 = Join-Path $rb 'Versions\version-aaa'; $v2 = Join-Path $rb 'Versions\version-bbb'
foreach ($v in $v1, $v2) { $null = New-Item -ItemType Directory -Force -Path $v; [IO.File]::WriteAllText((Join-Path $v 'RobloxPlayerBeta.exe'), '') }
$null = New-Item -ItemType Directory -Force -Path (Join-Path $v1 'ClientSettings')
$f1 = Join-Path $v1 'ClientSettings\ClientAppSettings.json'
$f2 = Join-Path $v2 'ClientSettings\ClientAppSettings.json'
[IO.File]::WriteAllText($f1, '{"FFlagMine": "True", "FIntFRMMaxGrassDistance": "100"}')
$h0 = Get-Hash $f1
$r = Invoke-PresetArgs 'roblox-si-flags.ps1' @('-Root', $rb, '-MockGpu', 'NVIDIA GeForce RTX 3060')
Check 'roblox apply exit' $r.Code 0
$j = Get-Content -LiteralPath $f1 -Raw | ConvertFrom-Json
Check 'roblox own flag kept' $j.FFlagMine 'True'
Check 'roblox grass off' $j.FIntFRMMaxGrassDistance '0'
Check 'roblox MSAA off' $j.FIntDebugForceMSAASamples '0'
Check 'roblox NVIDIA keeps textures' ($null -eq $j.DFIntTextureQualityOverride) $true
Check 'roblox file made where there was none' (Test-Path -LiteralPath $f2) $true
$r = Invoke-PresetArgs 'roblox-si-flags.ps1' @('-Root', $rb, '-Undo')
Check 'roblox undo exit' $r.Code 0
Check 'roblox undo gives the same bytes' (Get-Hash $f1) $h0
Check 'roblox undo removes the file it made' (Test-Path -LiteralPath $f2) $false
$r = Invoke-PresetArgs 'roblox-si-flags.ps1' @('-Root', $rb, '-MockGpu', 'Intel(R) UHD Graphics 620')
$j = Get-Content -LiteralPath $f2 -Raw | ConvertFrom-Json
Check 'roblox Intel-only lowest textures' $j.DFIntTextureQualityOverride '0'
$null = Invoke-PresetArgs 'roblox-si-flags.ps1' @('-Root', $rb, '-Undo')
$r = Invoke-PresetArgs 'roblox-si-flags.ps1' @('-Root', (Join-Path $tmp 'none'), '-MockGpu', 'x')
Check 'roblox not installed exit' $r.Code 2

# --- SI UE (Unreal Engine.ini) ---
$ue = Join-Path $tmp 'ue'; $null = New-Item -ItemType Directory -Path $ue
$f = Join-Path $ue 'Engine.ini'
$ini = "[Core.System]`r`nPaths=../../../Engine/Content`r`n`r`n[SystemSettings]`r`nr.MotionBlurQuality=4`r`nr.DepthOfFieldQuality=0`r`n"
[IO.File]::WriteAllText($f, $ini, (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'si-ue.ps1' @('-CfgDir', $ue)
Check 'ue apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'ue motion blur set to 0' ($t -match '(?m)^r\.MotionBlurQuality=0\r?$') $true
Check 'ue one SystemSettings section' ([regex]::Matches($t, '(?m)^\[SystemSettings\]').Count) 1
Check 'ue other section kept' ($t -match '(?m)^Paths=\.\./\.\./\.\./Engine/Content\r?$') $true
Check 'ue film grain added' ($t -match '(?m)^r\.FilmGrain=0\r?$') $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'si-ue.ps1' @('-CfgDir', $ue)
Check 'ue apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'si-ue.ps1' @('-CfgDir', $ue, '-Undo')
Check 'ue undo exit' $r.Code 0
Check 'ue undo gives the same bytes' (Get-Hash $f) $h0
$ue2 = Join-Path $tmp 'ue2'; $null = New-Item -ItemType Directory -Path $ue2
$null = Invoke-PresetArgs 'si-ue.ps1' @('-CfgDir', $ue2)
Check 'ue makes Engine.ini when there was none' (Test-Path -LiteralPath (Join-Path $ue2 'Engine.ini')) $true
$null = Invoke-PresetArgs 'si-ue.ps1' @('-CfgDir', $ue2, '-Undo')
Check 'ue undo removes the file it made' (Test-Path -LiteralPath (Join-Path $ue2 'Engine.ini')) $false
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'si-ue.ps1' @('-CfgDir', $ue)
Check 'ue read-only file exit' $r.Code 5
Check 'ue read-only file unchanged' (Get-Hash $f) $h0
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $false

Remove-Item -LiteralPath $tmp -Recurse -Force
"preset runs checked, $fail failed"
if ($fail) { exit 1 }
exit 0
