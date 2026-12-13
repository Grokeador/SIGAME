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

# Every UNDO that copies a .sigame.bak back must also remove it: a backup left behind is kept by the next APPLY,
# and the UNDO after that puts back an outdated file (15 presets had this, fixed 01/12/2026).
foreach ($p in Get-ChildItem -LiteralPath (Join-Path $repo 'presets') -Filter '*.ps1') {
    $L = [IO.File]::ReadAllLines($p.FullName)
    for ($i = 0; $i -lt $L.Count; $i++) {
        $m = [regex]::Match($L[$i], 'Copy-Item -LiteralPath (\S*[Bb]ak\S*) -Destination')
        if (-not $m.Success) { continue }
        $src = [regex]::Escape($m.Groups[1].Value)
        $win = ($L[$i..([math]::Min($L.Count - 1, $i + 3))]) -join "`n"
        if ($win -notmatch ('Remove-Item -LiteralPath ' + $src) -and $win -notmatch ('Move-Item')) { Fail "$($p.Name):$($i + 1) UNDO keeps its backup" }
    }
}
# Steam writes libraryfolders.vdf / appmanifest .acf in UTF-8 without BOM: Get-Content in Windows PowerShell 5.1 reads
# them as ANSI and a library path with accents (D:\Jogos\Ação) is never found (4 presets fixed 01/12/2026).
foreach ($p in Get-ChildItem -LiteralPath (Join-Path $repo 'presets') -Filter '*.ps1') {
    if ([IO.File]::ReadAllText($p.FullName) -match 'Get-Content[^|\r\n]*\$(vdf|acf)\b') { Fail "$($p.Name) reads a Steam file with Get-Content (ANSI): use [IO.File]::ReadAllText" }
}
# An empty backup = there was no file before: UNDO must delete the file, not copy 0 bytes back (8 presets fixed 01/12/2026).
foreach ($p in Get-ChildItem -LiteralPath (Join-Path $repo 'presets') -Filter '*.ps1') {
    $t = [IO.File]::ReadAllText($p.FullName)
    if ($t -match "WriteAllText\([^,]*[Bb]ak[^,]*,\s*''\)" -and $t -notmatch 'Length -eq 0') { Fail "$($p.Name) UNDO copies an empty backup back" }
    if ($t -match 'Set-Content.*[Bb]ak.*-Value ''''') { Fail "$($p.Name) Set-Content '' writes CRLF, not an empty backup" }
}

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

# --- Hogwarts Legacy SI ULTRA (Engine.ini, pool = half the video memory, file left read-only) ---
$hl = Join-Path $tmp 'hl'; $null = New-Item -ItemType Directory -Path $hl
$f = Join-Path $hl 'Engine.ini'
$ini = "[Core.System]`r`nPaths=../../../Engine/Content`r`n`r`n[SystemSettings]`r`nr.Streaming.PoolSize=1000`r`n"
[IO.File]::WriteAllText($f, $ini, (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$env:SIGAME_HL_CFG = $hl; $env:SIGAME_TEST_VRAM_MB = '8192'
$r = Invoke-PresetArgs 'hl-si-ultra.ps1' @()
Check 'hl apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'hl pool = half of 8192' ($t -match '(?m)^r\.Streaming\.PoolSize=4096\r?$') $true
Check 'hl one SystemSettings section' ([regex]::Matches($t, '(?m)^\[SystemSettings\]').Count) 1
Check 'hl other section kept' ($t -match '(?m)^Paths=\.\./\.\./\.\./Engine/Content\r?$') $true
Check 'hl ConsoleVariables key' ($t -match '(?m)^\[ConsoleVariables\]\r?\nAllowAsyncRenderThreadUpdates=1\r?$') $true
Check 'hl no BOM added' ([IO.File]::ReadAllBytes($f)[0]) ([byte][char]'[')
Check 'hl file read-only' (Get-Item -LiteralPath $f).IsReadOnly $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'hl-si-ultra.ps1' @()
Check 'hl apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'hl-si-ultra.ps1' @('-Undo')
Check 'hl undo exit' $r.Code 0
Check 'hl undo gives the same bytes' (Get-Hash $f) $h0
Check 'hl undo clears read-only' (Get-Item -LiteralPath $f).IsReadOnly $false
Check 'hl undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$env:SIGAME_TEST_VRAM_MB = '1024'
$r = Invoke-PresetArgs 'hl-si-ultra.ps1' @()
Check 'hl unreadable video memory exit' $r.Code 6
Check 'hl unreadable video memory unchanged' (Get-Hash $f) $h0
$hl2 = Join-Path $tmp 'hl2'; $null = New-Item -ItemType Directory -Path $hl2
$env:SIGAME_HL_CFG = $hl2; $env:SIGAME_TEST_VRAM_MB = '6144'
$null = Invoke-PresetArgs 'hl-si-ultra.ps1' @()
Check 'hl makes Engine.ini when there was none' ((Get-Content -LiteralPath (Join-Path $hl2 'Engine.ini') -Raw) -match 'PoolSize=3072') $true
$null = Invoke-PresetArgs 'hl-si-ultra.ps1' @('-Undo')
Check 'hl undo removes the file it made' (Test-Path -LiteralPath (Join-Path $hl2 'Engine.ini')) $false
Check 'hl undo removes the marker' (Test-Path -LiteralPath (Join-Path $hl2 'Engine.ini.sigame.none')) $false
$env:SIGAME_HL_CFG = Join-Path $tmp 'no-hl'
$r = Invoke-PresetArgs 'hl-si-ultra.ps1' @()
Check 'hl missing folder exit' $r.Code 2
Remove-Item Env:\SIGAME_HL_CFG, Env:\SIGAME_TEST_VRAM_MB

# --- KCD2 SI ULTRA (user.cfg, VRAM gates 8 GB / 12 GB, a better value stays) ---
$kc = Join-Path $tmp 'kcd2'; $null = New-Item -ItemType Directory -Path $kc
$f = Join-Path $kc 'user.cfg'
[IO.File]::WriteAllText($f, "e_ViewDistRatio = 100`r`ne_MergedMeshesViewDistRatio=400`r`nsys_MaxFPS=60", (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$env:SIGAME_KCD2_CFG = $kc; $env:SIGAME_TEST_VRAM_MB = '4096'
$r = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @()
Check 'kcd2 under 8 GB exit' $r.Code 0
Check 'kcd2 under 8 GB unchanged' (Get-Hash $f) $h0
Check 'kcd2 under 8 GB no backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$env:SIGAME_TEST_VRAM_MB = '8192'
$r = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @()
Check 'kcd2 8 GB exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'kcd2 distance raised, spacing kept' ($t -match '(?m)^e_ViewDistRatio = 200\r?$') $true
Check 'kcd2 better grass value stays' ($t -match '(?m)^e_MergedMeshesViewDistRatio=400\r?$') $true
Check 'kcd2 own line kept' ($t -match '(?m)^sys_MaxFPS=60\r?$') $true
Check 'kcd2 8 GB: no 12 GB lines' ($t -match 'e_LodRatio') $false
$env:SIGAME_TEST_VRAM_MB = '16384'
$null = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'kcd2 12 GB lines added once' ([regex]::Matches($t, '(?m)^e_LodRatio=285\r?$').Count) 1
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @()
Check 'kcd2 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @('-Undo')
Check 'kcd2 undo exit' $r.Code 0
Check 'kcd2 undo gives the same bytes' (Get-Hash $f) $h0
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @()
Check 'kcd2 read-only file exit' $r.Code 5
Check 'kcd2 read-only file unchanged' (Get-Hash $f) $h0
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $false
$kc2 = Join-Path $tmp 'kcd2b'; $null = New-Item -ItemType Directory -Path $kc2
$env:SIGAME_KCD2_CFG = $kc2
$null = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @()
Check 'kcd2 makes user.cfg when there was none' (Test-Path -LiteralPath (Join-Path $kc2 'user.cfg')) $true
$null = Invoke-PresetArgs 'kcd2-si-ultra.ps1' @('-Undo')
Check 'kcd2 undo removes the file it made' (Test-Path -LiteralPath (Join-Path $kc2 'user.cfg')) $false
Check 'kcd2 undo removes the marker' (Test-Path -LiteralPath (Join-Path $kc2 'user.cfg.sigame.new')) $false
Remove-Item Env:\SIGAME_KCD2_CFG, Env:\SIGAME_TEST_VRAM_MB

# --- Witcher 3 SI ULTRA (AMDLSS5 dlssnr_on_amd.ini, RX 9070 only, UTF-16 or single-byte file kept as it is) ---
$w3 = Join-Path $tmp 'w3'; $x64 = Join-Path $w3 'bin\x64_dx12'; $null = New-Item -ItemType Directory -Path $x64
$f = Join-Path $x64 'dlssnr_on_amd.ini'
$ini = "[DlssNrOnAmd]`r`nNeuralStyle=0`r`nOwnKey=keep`r`n"
[IO.File]::WriteAllBytes($f, [byte[]](@(0xFF, 0xFE) + (New-Object Text.UnicodeEncoding($false, $false)).GetBytes($ini)))
$h0 = Get-Hash $f
$env:SIGAME_W3_DIR = $w3; $env:SIGAME_TEST_GPU = 'NVIDIA GeForce RTX 4070'
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 other card exit' $r.Code 0
Check 'w3 other card unchanged' (Get-Hash $f) $h0
$env:SIGAME_TEST_GPU = 'AMD Radeon RX 9070 XT'
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 apply exit' $r.Code 0
$b = [IO.File]::ReadAllBytes($f)
Check 'w3 UTF-16 kept' ('{0:X2}{1:X2}' -f $b[0], $b[1]) 'FFFE'
$t = [Text.Encoding]::Unicode.GetString($b, 2, $b.Length - 2)
Check 'w3 style set' ($t -match '(?m)^NeuralStyle=2\r?$') $true
Check 'w3 XT network 100' ($t -match '(?m)^NeuralPreScalePercent=100\r?$') $true
Check 'w3 own line kept' ($t -match '(?m)^OwnKey=keep\r?$') $true
Check 'w3 one section' ([regex]::Matches($t, '(?m)^\[DlssNrOnAmd\]').Count) 1
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @('-Undo')
Check 'w3 undo exit' $r.Code 0
Check 'w3 undo gives the same bytes' (Get-Hash $f) $h0
[IO.File]::WriteAllBytes($f, [Text.Encoding]::GetEncoding(28591).GetBytes($ini))
$h0 = Get-Hash $f
$env:SIGAME_TEST_GPU = 'AMD Radeon RX 9070'
$null = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'w3 single-byte file: no BOM added' ([IO.File]::ReadAllBytes($f)[0]) ([byte][char]'[')
Check 'w3 non-XT network 75' ($t -match '(?m)^NeuralPreScalePercent=75\r?$') $true
$null = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @('-Undo')
Check 'w3 single-byte undo same bytes' (Get-Hash $f) $h0
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 read-only file exit' $r.Code 5
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $false
[IO.File]::WriteAllText($f, "[Other]`r`nA=1`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 no section exit' $r.Code 8
Check 'w3 no section unchanged' (Get-Hash $f) $h0
Remove-Item -LiteralPath $f -Force
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 mod missing exit' $r.Code 7
$dx11 = Join-Path $w3 'bin\x64'; $null = New-Item -ItemType Directory -Path $dx11
[IO.File]::WriteAllText((Join-Path $dx11 'dlssnr_on_amd.ini'), $ini)
$r = Invoke-PresetArgs 'witcher3-si-ultra.ps1' @()
Check 'w3 mod in the DirectX 11 folder exit' $r.Code 6
Remove-Item Env:\SIGAME_W3_DIR, Env:\SIGAME_TEST_GPU

# --- RDR2 SI ULTRA (system.xml + RDR2VulkanFG.ini + Parley.ini: CRLF lines and BOM state kept) ---
$rd = Join-Path $tmp 'rdr2'; $rs = Join-Path $rd 'Settings'; $null = New-Item -ItemType Directory -Path $rs
$xml = Join-Path $rs 'system.xml'; $fg = Join-Path $rd 'RDR2VulkanFG.ini'; $pa = Join-Path $rd 'Parley.ini'
[IO.File]::WriteAllText($xml, "<?xml version=`"1.0`" encoding=`"UTF-8`"?>`r`n<rage__fwuiSystemSettingsCollection>`r`n  <API>kSettingAPI_DX12</API>`r`n</rage__fwuiSystemSettingsCollection>`r`n", (New-Object System.Text.UTF8Encoding($true)))
[IO.File]::WriteAllText($fg, "[fgvk]`r`nFPSCap=0`r`nOutputFPSCap=200`r`nOwnKey=keep`r`n", (New-Object System.Text.UTF8Encoding($false)))
[IO.File]::WriteAllText($pa, "AiService=openai`r`n", (New-Object System.Text.UTF8Encoding($false)))
$hx = Get-Hash $xml; $hf = Get-Hash $fg; $hp = Get-Hash $pa
$env:SIGAME_RDR2_DIR = $rd; $env:SIGAME_RDR2_SETTINGS = $rs; $env:SIGAME_TEST_GPU = 'NVIDIA GeForce RTX 4070'; $env:SIGAME_TEST_HZ = '144'
$r = Invoke-PresetArgs 'rdr2-si-ultra.ps1' @()
Check 'rdr2 apply exit' $r.Code 0
Check 'rdr2 Vulkan set' ([IO.File]::ReadAllText($xml) -match '<API>kSettingAPI_Vulkan</API>') $true
Check 'rdr2 system.xml BOM kept' ('{0:X2}' -f [IO.File]::ReadAllBytes($xml)[0]) 'EF'
$t = [IO.File]::ReadAllText($fg)
Check 'rdr2 output cap = Hz - 3, line ending kept' ($t -match "(?m)^OutputFPSCap=141`r$") $true
Check 'rdr2 no bare LF' ([regex]::Matches($t, "(?<!`r)`n").Count) 0
Check 'rdr2 own line kept' ($t -match "(?m)^OwnKey=keep`r$") $true
Check 'rdr2 Parley free service' ([IO.File]::ReadAllText($pa) -match "(?m)^AiService=player2`r$") $true
$r = Invoke-PresetArgs 'rdr2-si-ultra.ps1' @('-Undo')
Check 'rdr2 undo exit' $r.Code 0
Check 'rdr2 undo system.xml same bytes' (Get-Hash $xml) $hx
Check 'rdr2 undo ini same bytes' (Get-Hash $fg) $hf
Check 'rdr2 undo Parley same bytes' (Get-Hash $pa) $hp
Check 'rdr2 undo removes the backups' (@(Get-ChildItem -LiteralPath $rd -Recurse -Filter '*.sigame.bak').Count) 0
$r = Invoke-PresetArgs 'rdr2-si-ultra.ps1' @('-Undo')
Check 'rdr2 nothing to undo exit' $r.Code 3
Remove-Item Env:\SIGAME_RDR2_DIR, Env:\SIGAME_RDR2_SETTINGS, Env:\SIGAME_TEST_GPU, Env:\SIGAME_TEST_HZ

# --- CoD4 SI ULTRA (players\profiles\<you>\config_mp.cfg, seta lines) ---
$c4 = Join-Path $tmp 'cod4'; $pr = Join-Path $c4 'players\profiles\me'; $null = New-Item -ItemType Directory -Path $pr
$f = Join-Path $pr 'config_mp.cfg'
[IO.File]::WriteAllText($f, "seta com_maxfps `"85`"`r`nseta name `"me`"`r`n", (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$env:SIGAME_COD4_ROOT = $c4; $env:SIGAME_TEST_HZ = '144'; $env:SIGAME_TEST_VRAM_GB = '8'
$r = Invoke-PresetArgs 'cod4-si-ultra.ps1' @()
Check 'cod4 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'cod4 fps = Hz' ($t -match "(?m)^seta com_maxfps `"144`"`r$") $true
Check 'cod4 one com_maxfps line' ([regex]::Matches($t, '(?m)^seta com_maxfps ').Count) 1
Check 'cod4 8 GB: 8x AA' ($t -match "(?m)^seta r_aaSamples `"8`"`r$") $true
Check 'cod4 own line kept' ($t -match "(?m)^seta name `"me`"`r$") $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'cod4-si-ultra.ps1' @()
Check 'cod4 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'cod4-si-ultra.ps1' @('-Undo')
Check 'cod4 undo exit' $r.Code 0
Check 'cod4 undo gives the same bytes' (Get-Hash $f) $h0
Check 'cod4 undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$env:SIGAME_COD4_ROOT = Join-Path $tmp 'no-cod4'
$r = Invoke-PresetArgs 'cod4-si-ultra.ps1' @()
Check 'cod4 no profile exit' $r.Code 2
Remove-Item Env:\SIGAME_COD4_ROOT, Env:\SIGAME_TEST_HZ, Env:\SIGAME_TEST_VRAM_GB

# --- MW4 SI FPS (s.1.0.cod26.txt: only keys already there, only values the line's own comment allows) ---
$mw = Join-Path $tmp 'mw4'; $null = New-Item -ItemType Directory -Path $mw
$f = Join-Path $mw 's.1.0.cod26.txt'
$cod = "// Call of Duty settings`r`nGraphicsQuality@0;1;2 = Ultra // one of Minimum, Low, Normal, High, Ultra, Custom`r`n" +
    "CorpseLimit@0;3;4 = 20 // 4 to 100`r`nShowBrass@0;5;6 = true`r`nMyOwnKey@0;7;8 = 1 // 0 to 9`r`n"
[IO.File]::WriteAllText($f, $cod, (New-Object System.Text.UTF8Encoding($false)))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'mw4-si-fps.ps1' @('-PlayersPath', $mw)
Check 'mw4 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'mw4 allowed value set, comment kept' ($t -match "(?m)^GraphicsQuality@0;1;2 = Minimum // one of Minimum, Low, Normal, High, Ultra, Custom`r$") $true
Check 'mw4 value outside the allowed range skipped' ($t -match "(?m)^CorpseLimit@0;3;4 = 20 // 4 to 100`r$") $true
Check 'mw4 line without comment set' ($t -match "(?m)^ShowBrass@0;5;6 = false`r$") $true
Check 'mw4 own line kept' ($t -match "(?m)^MyOwnKey@0;7;8 = 1 // 0 to 9`r$") $true
Check 'mw4 missing keys never added' ($t -match 'RendererWorkerCount') $false
Check 'mw4 no bare LF' ([regex]::Matches($t, "(?<!`r)`n").Count) 0
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'mw4-si-fps.ps1' @('-PlayersPath', $mw)
Check 'mw4 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'mw4-si-fps.ps1' @('-PlayersPath', $mw, '-Undo')
Check 'mw4 undo exit' $r.Code 0
Check 'mw4 undo gives the same bytes' (Get-Hash $f) $h0
Check 'mw4 undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$r = Invoke-PresetArgs 'mw4-si-fps.ps1' @('-PlayersPath', (Join-Path $tmp 'no-mw4'))
Check 'mw4 missing file exit' $r.Code 2

# --- F1 25 SI ULTRA (hardware_settings_config.xml: only cheaper, BOM and CRLF kept) ---
$f1 = Join-Path $tmp 'f125'; $null = New-Item -ItemType Directory -Path $f1
$env:SIGAME_F125_CFG = $f1
$f = Join-Path $f1 'hardware_settings_config.xml'
$xml = "<?xml version=`"1.0`" encoding=`"UTF-8`"?>`r`n<hardware_settings_config version=`"1`">`r`n  <ssao algorithm=`"2`" />`r`n" +
    "  <ssrt quality=`"3`" enabled=`"true`" />`r`n  <weather_effects proceduralCloudRTScale=`"1.0`" />`r`n  <ground_cover drawDistance=`"40.0`" />`r`n</hardware_settings_config>`r`n"
[IO.File]::WriteAllText($f, $xml, (New-Object System.Text.UTF8Encoding($true)))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'f125-si-ultra.ps1' @()
Check 'f125 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'f125 ssao algorithm set' ($t -match '<ssao algorithm="1" />') $true
Check 'f125 ssr quality set, other attribute kept' ($t -match '<ssrt quality="2" enabled="true" />') $true
Check 'f125 cloud scale set' ($t -match 'proceduralCloudRTScale="2.0"') $true
Check 'f125 cheaper grass distance kept' ($t -match 'drawDistance="40.0"') $true
Check 'f125 missing tag never added' ($t -match 'vehicle_reflections') $false
$b = [IO.File]::ReadAllBytes($f)
Check 'f125 BOM kept' ($b[0] -eq 0xEF -and $b[1] -eq 0xBB) $true
Check 'f125 no bare LF' ([regex]::Matches($t, "(?<!`r)`n").Count) 0
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'f125-si-ultra.ps1' @()
Check 'f125 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'f125-si-ultra.ps1' @('-Undo')
Check 'f125 undo exit' $r.Code 0
Check 'f125 undo gives the same bytes' (Get-Hash $f) $h0
Check 'f125 undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
[IO.File]::WriteAllText($f, '<settings />')
$r = Invoke-PresetArgs 'f125-si-ultra.ps1' @()
Check 'f125 other xml exit' $r.Code 5
Check 'f125 other xml no backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Remove-Item -LiteralPath $f
$r = Invoke-PresetArgs 'f125-si-ultra.ps1' @()
Check 'f125 missing file exit' $r.Code 2
Remove-Item Env:\SIGAME_F125_CFG

# --- Starfield SI ULTRA (StarfieldCustom.ini: texture bias from your render scale, VRAM and thread gates) ---
$sfd = Join-Path $tmp 'starfield'; $null = New-Item -ItemType Directory -Path $sfd
$env:SIGAME_SF_CFG = $sfd; $env:SIGAME_TEST_CPU = '8'; $env:SIGAME_TEST_VRAM_MB = '16384'
$f = Join-Path $sfd 'StarfieldCustom.ini'
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @()
Check 'sf no StarfieldPrefs.ini exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $sfd 'StarfieldPrefs.ini'), "[Display]`r`nfRenderResolutionScaleFactor=0.6600`r`n")
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @()
Check 'sf create exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'sf created: bias -0.5 for 66%' ($t -match "(?m)^fMipBiasOffset=-0\.5`r$") $true
Check 'sf created: async compute at 8 threads' ($t -match "(?m)^bEnableMultiFrameAsyncCompute=1`r$") $true
Check 'sf created: streaming off at 16 GB' ($t -match "(?m)^\[Terrain\]`r`nbDisableStreaming=1`r$") $true
Check 'sf created: one Display section' ([regex]::Matches($t, '\[Display\]').Count) 1
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @('-Undo')
Check 'sf undo of a created file exit' $r.Code 0
Check 'sf undo removes the created file' (Test-Path -LiteralPath $f) $false
Check 'sf undo removes the marker' (Test-Path -LiteralPath "$f.sigame.new") $false
$env:SIGAME_TEST_VRAM_MB = '8192'
[IO.File]::WriteAllText($f, "[Display]`r`nfMipBiasOffset=-1.0`r`n[General]`r`nsFoo=bar`r`n", (New-Object System.Text.UTF8Encoding($true)))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @()
Check 'sf apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'sf better bias kept' ($t -match "(?m)^fMipBiasOffset=-1\.0`r$") $true
Check 'sf key added inside its section' ($t -match "^\[Display\]`r`nbEnableMultiFrameAsyncCompute=1`r`nfMipBiasOffset") $true
Check 'sf 8 GB: no streaming line' ($t -match 'bDisableStreaming') $false
Check 'sf own line kept' ($t -match "(?m)^sFoo=bar`r$") $true
Check 'sf BOM kept' ([IO.File]::ReadAllBytes($f)[0]) 0xEF
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'sf-si-ultra.ps1' @()
Check 'sf apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @('-Undo')
Check 'sf undo exit' $r.Code 0
Check 'sf undo gives the same bytes' (Get-Hash $f) $h0
Check 'sf undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @('-Undo')
Check 'sf second undo exit' $r.Code 3
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @()
Check 'sf read-only exit' $r.Code 5
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $false
$env:SIGAME_SF_CFG = Join-Path $tmp 'no-starfield'
$r = Invoke-PresetArgs 'sf-si-ultra.ps1' @()
Check 'sf missing folder exit' $r.Code 2
Remove-Item Env:\SIGAME_SF_CFG, Env:\SIGAME_TEST_CPU, Env:\SIGAME_TEST_VRAM_MB

# --- Subnautica 2 SI ULTRA (Engine.ini past Cinematic, pool 60% of VRAM, 21:9 FOV, file left read-only) ---
$snd = Join-Path $tmp 'sn2'; $null = New-Item -ItemType Directory -Path $snd
$env:SIGAME_SN2_CFG = $snd; $env:SIGAME_TEST_W = '3440'; $env:SIGAME_TEST_H = '1440'; $env:SIGAME_TEST_VRAM_MB = '8192'
$f = Join-Path $snd 'Engine.ini'
[IO.File]::WriteAllText($f, "[Core.System]`r`nPaths=../x`r`n`r`n[SystemSettings]`r`nr.MaxAnisotropy=8`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'sn2-si-ultra.ps1' @()
Check 'sn2 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'sn2 value replaced in place' ($t -match "(?m)^r\.MaxAnisotropy=16`r$") $true
Check 'sn2 one MaxAnisotropy line' ([regex]::Matches($t, 'r\.MaxAnisotropy').Count) 1
Check 'sn2 pool 60% of 8192' ($t -match "(?m)^r\.Streaming\.PoolSize=4900`r$") $true
Check 'sn2 21:9 FOV section' ($t -match "(?m)^\[/Script/Engine\.LocalPlayer\]`r`nAspectRatioAxisConstraint=AspectRatio_MaintainYFOV`r$") $true
Check 'sn2 own line kept' ($t -match "(?m)^Paths=\.\./x`r$") $true
Check 'sn2 file left read-only' (Get-Item -LiteralPath $f).IsReadOnly $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'sn2-si-ultra.ps1' @()
Check 'sn2 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'sn2-si-ultra.ps1' @('-Undo')
Check 'sn2 undo exit' $r.Code 0
Check 'sn2 undo gives the same bytes' (Get-Hash $f) $h0
Check 'sn2 undo clears read-only' (Get-Item -LiteralPath $f).IsReadOnly $false
Check 'sn2 undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_W = '1920'; $env:SIGAME_TEST_H = '1080'
$r = Invoke-PresetArgs 'sn2-si-ultra.ps1' @()
Check 'sn2 create exit' $r.Code 0
Check 'sn2 16:9: no FOV section' ([IO.File]::ReadAllText($f) -match 'LocalPlayer') $false
$r = Invoke-PresetArgs 'sn2-si-ultra.ps1' @('-Undo')
Check 'sn2 undo removes the created file' (Test-Path -LiteralPath $f) $false
Check 'sn2 undo of a created file removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$env:SIGAME_SN2_CFG = Join-Path $tmp 'no-sn2'
$r = Invoke-PresetArgs 'sn2-si-ultra.ps1' @()
Check 'sn2 missing folder exit' $r.Code 2
Remove-Item Env:\SIGAME_SN2_CFG, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_VRAM_MB

# --- Silksong SI CO-OP (BepInEx\config\com.silksong.coop.cfg: keys set in their sections, missing ones added) ---
$ss = Join-Path $tmp 'silksong'; $null = New-Item -ItemType Directory -Path $ss
$env:SIGAME_SILKSONG_ROOT = $ss
$r = Invoke-PresetArgs 'silksong-si-coop.ps1' @()
Check 'silksong no game exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $ss 'Hollow Knight Silksong.exe'), '')
$r = Invoke-PresetArgs 'silksong-si-coop.ps1' @()
Check 'silksong no BepInEx exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $ss 'BepInEx\plugins'), (Join-Path $ss 'BepInEx\config')
$f = Join-Path $ss 'BepInEx\config\com.silksong.coop.cfg'
[IO.File]::WriteAllText($f, "[Network]`r`n`r`n## tick`r`nTickRateHz = 30`r`n`r`n[Quality]`r`n`r`nPreset = Medium`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'silksong-si-coop.ps1' @()
Check 'silksong apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'silksong tick rate set in place' ($t -match "(?m)^## tick`r`nTickRateHz = 60`r`nAutoReconnect = true`r`nMaxReconnectAttempts = 10`r$") $true
Check 'silksong preset Custom' ($t -match "(?m)^Preset = Custom`r$") $true
Check 'silksong new section, key right under it' ($t -match "(?m)^\[Gameplay\]`r`nReviveCooldownSeconds = 15`r$") $true
Check 'silksong one TickRateHz line' ([regex]::Matches($t, 'TickRateHz').Count) 1
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'silksong-si-coop.ps1' @()
Check 'silksong apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'silksong-si-coop.ps1' @('-Undo')
Check 'silksong undo exit' $r.Code 0
Check 'silksong undo gives the same bytes' (Get-Hash $f) $h0
Check 'silksong undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Remove-Item -LiteralPath $f
$null = Invoke-PresetArgs 'silksong-si-coop.ps1' @()
Check 'silksong created file' (Test-Path -LiteralPath $f) $true
$r = Invoke-PresetArgs 'silksong-si-coop.ps1' @('-Undo')
Check 'silksong undo removes the created file' (Test-Path -LiteralPath $f) $false
$r = Invoke-PresetArgs 'silksong-si-coop.ps1' @('-Undo')
Check 'silksong second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_SILKSONG_ROOT

# --- RE Requiem SI ULTRA (REFramework re2_fw_config.txt: FOV 90 on 16:9, ultrawide fix on 21:9) ---
$re = Join-Path $tmp 're9'; $null = New-Item -ItemType Directory -Path $re
$env:SIGAME_RE9_ROOT = $re; $env:SIGAME_TEST_W = '1920'; $env:SIGAME_TEST_H = '1080'
[IO.File]::WriteAllText((Join-Path $re 're9.exe'), '')
$r = Invoke-PresetArgs 're9-si-ultra.ps1' @()
Check 're9 no REFramework exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $re 'dinput8.dll'), '')
$f = Join-Path $re 're2_fw_config.txt'
[IO.File]::WriteAllText($f, "Camera_Enabled=false`nFrameworkStuff=1`nCamera_GlobalFOV=70.000000`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 're9-si-ultra.ps1' @()
Check 're9 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 're9 key set in place' ($t -match "(?m)^Camera_Enabled=true$") $true
Check 're9 FOV 90 on 16:9' ($t -match "(?m)^Camera_GlobalFOV=90\.000000$") $true
Check 're9 missing key added' ($t -match "(?m)^Camera_DisableVignette=true$") $true
Check 're9 16:9: no ultrawide fix' ($t -match 'UltrawideFix') $false
Check 're9 own line kept' ($t -match "(?m)^FrameworkStuff=1$") $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 're9-si-ultra.ps1' @()
Check 're9 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 're9-si-ultra.ps1' @('-Undo')
Check 're9 undo exit' $r.Code 0
Check 're9 undo gives the same bytes' (Get-Hash $f) $h0
Check 're9 undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_W = '3440'; $env:SIGAME_TEST_H = '1440'
$r = Invoke-PresetArgs 're9-si-ultra.ps1' @()
Check 're9 create exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 're9 21:9: ultrawide fix' ($t -match "(?m)^Graphics_UltrawideFix=true$") $true
Check 're9 21:9: global FOV off' ($t -match "(?m)^Camera_GlobalFOVEnabled=false$") $true
$r = Invoke-PresetArgs 're9-si-ultra.ps1' @('-Undo')
Check 're9 undo removes the created file' (Test-Path -LiteralPath $f) $false
Check 're9 undo of a created file removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$r = Invoke-PresetArgs 're9-si-ultra.ps1' @('-Undo')
Check 're9 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_RE9_ROOT, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H

# --- TMNT 2003 PS2 SI UNLOCKER (PCSX2 inis\PCSX2.ini + two .pnach files + a guide folder) ---
$pc = Join-Path $tmp 'pcsx2'; $null = New-Item -ItemType Directory -Path (Join-Path $pc 'inis')
$env:SIGAME_PCSX2_ROOT = $pc; $env:SIGAME_TEST_H = '1080'
$f = Join-Path $pc 'inis\PCSX2.ini'
[IO.File]::WriteAllText($f, "[EmuCore]`nEnableCheats = false`n`n[EmuCore/GS]`nupscale_multiplier = 1`n[UI]`nTheme = Dark`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'tmnt-ps2-si-unlocker.ps1' @()
Check 'tmnt apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'tmnt cheats on in place' ($t -match "(?m)^EnableCheats = true$") $true
Check 'tmnt one EnableCheats line' ([regex]::Matches($t, 'EnableCheats').Count) 1
Check 'tmnt 3x for 1080 lines' ($t -match "(?m)^upscale_multiplier = 3$") $true
Check 'tmnt keys stay in their section' ($t -match "(?s)\[EmuCore/GS\].*anisotropy = 16.*\[UI\]") $true
Check 'tmnt own line kept' ($t -match "(?m)^Theme = Dark$") $true
Check 'tmnt pnach written' (Test-Path -LiteralPath (Join-Path $pc 'cheats\B5F61433.sigame-tmnt.pnach')) $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'tmnt-ps2-si-unlocker.ps1' @()
Check 'tmnt apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'tmnt-ps2-si-unlocker.ps1' @('-Undo')
Check 'tmnt undo exit' $r.Code 0
Check 'tmnt undo gives the same bytes' (Get-Hash $f) $h0
Check 'tmnt undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Check 'tmnt undo removes the pnach' (Test-Path -LiteralPath (Join-Path $pc 'cheats\B5F61433.sigame-tmnt.pnach')) $false
Check 'tmnt undo removes the guide' (Test-Path -LiteralPath (Join-Path $pc 'cheats\SIGAME_TMNT_2003')) $false
Remove-Item -LiteralPath $f
$null = Invoke-PresetArgs 'tmnt-ps2-si-unlocker.ps1' @()
Check 'tmnt created ini' (Test-Path -LiteralPath $f) $true
$r = Invoke-PresetArgs 'tmnt-ps2-si-unlocker.ps1' @('-Undo')
Check 'tmnt undo removes the created ini' (Test-Path -LiteralPath $f) $false
Remove-Item Env:\SIGAME_PCSX2_ROOT, Env:\SIGAME_TEST_H

# --- Perfect Dark SI ULTRA (pd.ini: Video / Game / Game.Player1, FPS cap <= 165, wider FOV on 21:9) ---
$pd = Join-Path $tmp 'pdark'; $null = New-Item -ItemType Directory -Path $pd
$env:SIGAME_PD_DIR = $pd; $env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1080'; $env:SIGAME_TEST_HZ = '240'
$f = Join-Path $pd 'pd.ini'
[IO.File]::WriteAllText($f, "[Video]`r`nDefaultWidth=640`r`nMSAA=1`r`n`r`n[Audio]`r`nBgmVolume=5`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'pdark-si-ultra.ps1' @()
Check 'pdark apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'pdark width from the monitor' ($t -match "(?m)^DefaultWidth=2560\r$") $true
Check 'pdark 240 Hz capped at 165' ($t -match "(?m)^FramerateLimit=165\r$") $true
Check 'pdark one MSAA line' ([regex]::Matches($t, '(?m)^MSAA=').Count) 1
Check 'pdark 21:9 FOV 80' ($t -match "(?m)^FovY=80\.000000\r$") $true
Check 'pdark own section kept' ($t -match "(?s)\[Audio\]\r\nBgmVolume=5") $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'pdark-si-ultra.ps1' @()
Check 'pdark apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'pdark-si-ultra.ps1' @('-Undo')
Check 'pdark undo exit' $r.Code 0
Check 'pdark undo gives the same bytes' (Get-Hash $f) $h0
Check 'pdark undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_W = '1920'; $env:SIGAME_TEST_HZ = '60'
$null = Invoke-PresetArgs 'pdark-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'pdark created: 16:9 FOV 75' ($t -match "(?m)^FovY=75\.000000\r$") $true
Check 'pdark created: 60 Hz floor' ($t -match "(?m)^FramerateLimit=60\r$") $true
$r = Invoke-PresetArgs 'pdark-si-ultra.ps1' @('-Undo')
Check 'pdark undo removes the created ini' (Test-Path -LiteralPath $f) $false
Check 'pdark undo of a created ini removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$r = Invoke-PresetArgs 'pdark-si-ultra.ps1' @('-Undo')
Check 'pdark second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_PD_DIR, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ

# --- MarioKart 64 Recompiled SI ULTRA (graphics.json + general.json, two backups) ---
$mk = Join-Path $tmp 'mk64'; $null = New-Item -ItemType Directory -Path $mk
$env:SIGAME_MK64_DIR = $mk; $env:SIGAME_TEST_W = '1920'; $env:SIGAME_TEST_H = '1080'; $env:SIGAME_TEST_HZ = '144'
$g = Join-Path $mk 'graphics.json'; $n = Join-Path $mk 'general.json'
[IO.File]::WriteAllText($g, "{`n  `"res_option`": `"Original`"`n}`n")
$h0 = Get-Hash $g
$r = Invoke-PresetArgs 'mk64-si-ultra.ps1' @()
Check 'mk64 apply exit' $r.Code 0
$j = [IO.File]::ReadAllText($g) | ConvertFrom-Json
Check 'mk64 Original2x' $j.res_option 'Original2x'
Check 'mk64 MSAA8X' $j.msaa_option 'MSAA8X'
Check 'mk64 4x downsample' $j.ds_option 4
Check 'mk64 general.json created' ((Get-Content -LiteralPath $n -Raw | ConvertFrom-Json).targeting_mode) 'Switch'
$h1 = Get-Hash $g
$null = Invoke-PresetArgs 'mk64-si-ultra.ps1' @()
Check 'mk64 apply again changes nothing' (Get-Hash $g) $h1
$r = Invoke-PresetArgs 'mk64-si-ultra.ps1' @('-Undo')
Check 'mk64 undo exit' $r.Code 0
Check 'mk64 undo gives the same graphics bytes' (Get-Hash $g) $h0
Check 'mk64 undo removes the created general.json' (Test-Path -LiteralPath $n) $false
Check 'mk64 undo removes both backups' ((Test-Path -LiteralPath "$g.sigame.bak") -or (Test-Path -LiteralPath "$n.sigame.bak")) $false
$r = Invoke-PresetArgs 'mk64-si-ultra.ps1' @('-Undo')
Check 'mk64 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_MK64_DIR, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ

# --- Assetto Corsa Competizione SI ULTRA (Engine.ini [ConsoleVariables], only cheaper values, .sigame.none marker) ---
$ac = Join-Path $tmp 'acc'
$env:SIGAME_ACC_CFG = $ac
$r = Invoke-PresetArgs 'acc-si-ultra.ps1' @()
Check 'acc no config folder exit' $r.Code 2
$null = New-Item -ItemType Directory -Path $ac
$f = Join-Path $ac 'Engine.ini'
[IO.File]::WriteAllText($f, "[Core.System]`r`nPaths=x`r`n`r`n[ConsoleVariables]`r`nr.MotionBlurQuality=4`r`nr.BloomQuality=1`r`n", (New-Object System.Text.UTF8Encoding($true)))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'acc-si-ultra.ps1' @()
Check 'acc apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'acc motion blur 4 -> 0' ($t -match "(?m)^r\.MotionBlurQuality=0\r$") $true
Check 'acc cheaper bloom 1 kept' ($t -match "(?m)^r\.BloomQuality=1\r$") $true
Check 'acc missing key under [ConsoleVariables]' ($t -match "(?s)\[ConsoleVariables\]\r\n[^\[]*r\.SSR\.Quality=0") $true
Check 'acc own line kept' ($t -match "(?m)^Paths=x\r$") $true
Check 'acc BOM kept' ([IO.File]::ReadAllBytes($f)[0]) 0xEF
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'acc-si-ultra.ps1' @()
Check 'acc apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'acc-si-ultra.ps1' @('-Undo')
Check 'acc undo exit' $r.Code 0
Check 'acc undo gives the same bytes' (Get-Hash $f) $h0
Check 'acc undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'acc-si-ultra.ps1' @()
Check 'acc read-only exit' $r.Code 5
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $false
Remove-Item -LiteralPath $f
$null = Invoke-PresetArgs 'acc-si-ultra.ps1' @()
Check 'acc created file has the section' ([IO.File]::ReadAllText($f) -match "^\[ConsoleVariables\]\r\nr\.MotionBlurQuality=0") $true
$r = Invoke-PresetArgs 'acc-si-ultra.ps1' @('-Undo')
Check 'acc undo removes the created file' (Test-Path -LiteralPath $f) $false
Check 'acc undo removes the marker' (Test-Path -LiteralPath "$f.sigame.none") $false
$r = Invoke-PresetArgs 'acc-si-ultra.ps1' @('-Undo')
Check 'acc second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_ACC_CFG

# --- VRChat SI ULTRA (config.json: particle limiter, cache by free space, never smaller than yours) ---
$vr = Join-Path $tmp 'vrc'
$env:SIGAME_VRC_CFG = $vr; $env:SIGAME_TEST_FREE_GB = '300'
$r = Invoke-PresetArgs 'vrc-si-ultra.ps1' @()
Check 'vrc no folder exit' $r.Code 2
$null = New-Item -ItemType Directory -Path $vr
$f = Join-Path $vr 'config.json'
[IO.File]::WriteAllText($f, '{ broken')
$r = Invoke-PresetArgs 'vrc-si-ultra.ps1' @()
Check 'vrc bad JSON exit' $r.Code 5
Check 'vrc bad JSON: no backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
[IO.File]::WriteAllText($f, '{"cache_size": 200, "betas": ["x"], "mine": 1}')
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'vrc-si-ultra.ps1' @()
Check 'vrc apply exit' $r.Code 0
$j = [IO.File]::ReadAllText($f) | ConvertFrom-Json
Check 'vrc bigger cache of yours kept' $j.cache_size 200
Check 'vrc your beta kept' ($j.betas -contains 'x') $true
Check 'vrc limiter beta added' ($j.betas -contains 'particle_system_limiter') $true
Check 'vrc own key kept' $j.mine 1
Check 'vrc camera 8K' $j.camera_res_width 7680
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'vrc-si-ultra.ps1' @()
Check 'vrc apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'vrc-si-ultra.ps1' @('-Undo')
Check 'vrc undo exit' $r.Code 0
Check 'vrc undo gives the same bytes' (Get-Hash $f) $h0
Check 'vrc undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_FREE_GB = '50'
$null = Invoke-PresetArgs 'vrc-si-ultra.ps1' @()
Check 'vrc created: 30 GB cache on a full drive' (([IO.File]::ReadAllText($f) | ConvertFrom-Json).cache_size) 30
$r = Invoke-PresetArgs 'vrc-si-ultra.ps1' @('-Undo')
Check 'vrc undo removes the created file' (Test-Path -LiteralPath $f) $false
$r = Invoke-PresetArgs 'vrc-si-ultra.ps1' @('-Undo')
Check 'vrc second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_VRC_CFG, Env:\SIGAME_TEST_FREE_GB

# --- S.T.A.L.K.E.R. Anomaly/GAMMA SI TACTICAL (appdata\user.ltx, line endings kept) ---
$an = Join-Path $tmp 'anomaly'; $null = New-Item -ItemType Directory -Path (Join-Path $an 'appdata')
$env:SIGAME_ANOMALY_DIR = $an
$f = Join-Path $an 'appdata\user.ltx'
$r = Invoke-PresetArgs 'stalker-si-tactical.ps1' @()
Check 'stalker no user.ltx exit' $r.Code 5
[IO.File]::WriteAllText($f, "hud_crosshair on`r`ng_firepos off`r`ng_firepos_zoom off`r`nrs_vis_distance 1.`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'stalker-si-tactical.ps1' @()
Check 'stalker apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'stalker key set in place' ($t -match "(?m)^hud_crosshair off\r$") $true
Check 'stalker g_firepos does not eat g_firepos_zoom' ($t -match "(?m)^g_firepos_zoom on\r$") $true
Check 'stalker own line kept' ($t -match "(?m)^rs_vis_distance 1\.\r$") $true
Check 'stalker missing key added' ($t -match "(?m)^ai_search_inertia_time 120000\r$") $true
Check 'stalker no bare LF' ([regex]::Matches($t, "(?<!\r)\n").Count) 0
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'stalker-si-tactical.ps1' @()
Check 'stalker apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'stalker-si-tactical.ps1' @('-Undo')
Check 'stalker undo exit' $r.Code 0
Check 'stalker undo gives the same bytes' (Get-Hash $f) $h0
Check 'stalker undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
[IO.File]::WriteAllText($f, "hud_crosshair on`nmouse_sens 0.12`n")
$null = Invoke-PresetArgs 'stalker-si-tactical.ps1' @()
Check 'stalker LF file stays LF' ([IO.File]::ReadAllText($f).Contains("`r")) $false
$r = Invoke-PresetArgs 'stalker-si-tactical.ps1' @('-Undo')
$r = Invoke-PresetArgs 'stalker-si-tactical.ps1' @('-Undo')
Check 'stalker second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_ANOMALY_DIR

# --- Minecraft RealWorldMC SI REAL WORLD (three json files per instance, created ones removed by UNDO) ---
$mc = Join-Path $tmp 'mc'; $null = New-Item -ItemType Directory -Path $mc
$env:SIGAME_MC_DIR = $mc
$r = Invoke-PresetArgs 'minecraft-si-realworld.ps1' @()
Check 'minecraft no mod exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $mc 'mods'), (Join-Path $mc 'config')
[IO.File]::WriteAllText((Join-Path $mc 'mods\realworldmc-1.0.jar'), '')
$rf = Join-Path $mc 'config\realworldmc-render.json'; $mf = Join-Path $mc 'config\realworldmc.json'; $sf = Join-Path $mc 'realworldmc-service\config.json'
[IO.File]::WriteAllText($rf, '{"render": {"far": 8000, "mine": 3}, "other": true}')
$h0 = Get-Hash $rf
$r = Invoke-PresetArgs 'minecraft-si-realworld.ps1' @()
Check 'minecraft apply exit' $r.Code 0
$j = [IO.File]::ReadAllText($rf) | ConvertFrom-Json
Check 'minecraft far 24000' $j.render.far 24000
Check 'minecraft own render key kept' $j.render.mine 3
Check 'minecraft own top key kept' $j.other $true
Check 'minecraft hidden far plane' (([IO.File]::ReadAllText($mf) | ConvertFrom-Json).mapRenderDistance) 24000
Check 'minecraft service falloff' (([IO.File]::ReadAllText($sf) | ConvertFrom-Json).render.falloff) 1200
$h1 = Get-Hash $rf
$null = Invoke-PresetArgs 'minecraft-si-realworld.ps1' @()
Check 'minecraft apply again changes nothing' (Get-Hash $rf) $h1
$r = Invoke-PresetArgs 'minecraft-si-realworld.ps1' @('-Undo')
Check 'minecraft undo exit' $r.Code 0
Check 'minecraft undo gives the same bytes' (Get-Hash $rf) $h0
Check 'minecraft undo removes the created files' ((Test-Path -LiteralPath $mf) -or (Test-Path -LiteralPath $sf)) $false
Check 'minecraft undo removes the backups' (@(Get-ChildItem -LiteralPath $mc -Recurse -Filter '*.sigame.bak').Count) 0
Remove-Item Env:\SIGAME_MC_DIR

# --- Monster Hunter Wilds SI ULTRA (config.ini: threads, priority, texture bias by VRAM, the engine's typo) ---
$mw = Join-Path $tmp 'mhw'; $null = New-Item -ItemType Directory -Path $mw
$env:SIGAME_MHW_CFG = $mw; $env:SIGAME_TEST_CPU = '16'; $env:SIGAME_TEST_VRAM_MB = '16384'
$f = Join-Path $mw 'config.ini'
$r = Invoke-PresetArgs 'mhw-si-ultra.ps1' @()
Check 'mhw no config.ini exit' $r.Code 2
[IO.File]::WriteAllText($f, "[Render]`r`nParallelBuildProcessorCount=4`r`nRenderWorkerThreadPriorityAboveNormal=Disable`r`nStreamingTextureLoadLevelBias=0`r`nMinimumStreamingTextureResolution=MinimumStreamingTextureResolution_1024`r`nOther=1`r`n", (New-Object System.Text.UTF8Encoding($true)))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'mhw-si-ultra.ps1' @()
Check 'mhw apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'mhw 16 build threads' ($t -match "(?m)^ParallelBuildProcessorCount=16\r$") $true
Check 'mhw priority on 16 threads' ($t -match "(?m)^RenderWorkerThreadPriorityAboveNormal=Enable\r$") $true
Check 'mhw bias -1 on 16 GB' ($t -match "(?m)^StreamingTextureLoadLevelBias=-1\r$") $true
Check 'mhw engine typo put back' ($t -match "(?m)^MinimumStreamingTextureResolution=MinimumStreamingTextureResoltuion_1024\r$") $true
Check 'mhw own line kept' ($t -match "(?m)^Other=1\r$") $true
Check 'mhw BOM kept' ([IO.File]::ReadAllBytes($f)[0]) 0xEF
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'mhw-si-ultra.ps1' @()
Check 'mhw apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'mhw-si-ultra.ps1' @('-Undo')
Check 'mhw undo exit' $r.Code 0
Check 'mhw undo gives the same bytes' (Get-Hash $f) $h0
Check 'mhw undo removes the backup' (Test-Path -LiteralPath "$f.sigame.bak") $false
$env:SIGAME_TEST_CPU = '4'; $env:SIGAME_TEST_VRAM_MB = '8192'
[IO.File]::WriteAllText($f, "ParallelBuildProcessorCount=32`r`nRenderWorkerThreadPriorityAboveNormal=Disable`r`nStreamingTextureLoadLevelBias=0`r`n")
$null = Invoke-PresetArgs 'mhw-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'mhw more threads of yours kept' ($t -match "(?m)^ParallelBuildProcessorCount=32\r$") $true
Check 'mhw 4 threads: priority stays yours' ($t -match "(?m)^RenderWorkerThreadPriorityAboveNormal=Disable\r$") $true
Check 'mhw 8 GB: bias stays yours' ($t -match "(?m)^StreamingTextureLoadLevelBias=0\r$") $true
$null = Invoke-PresetArgs 'mhw-si-ultra.ps1' @('-Undo')
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'mhw-si-ultra.ps1' @()
Check 'mhw read-only exit' $r.Code 5
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $false
$r = Invoke-PresetArgs 'mhw-si-ultra.ps1' @('-Undo')
Check 'mhw second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_MHW_CFG, Env:\SIGAME_TEST_CPU, Env:\SIGAME_TEST_VRAM_MB

# --- BotW Savage Wind SI ULTRA (savagewind.ini, scale by screen height; SIGAME_BOTW_NO_ENV keeps the user env untouched) ---
$bw = Join-Path $tmp 'botw'; $null = New-Item -ItemType Directory -Path $bw
$env:SIGAME_BOTW_ROOT = $bw; $env:SIGAME_BOTW_NO_ENV = '1'; $env:SIGAME_TEST_W = '3840'; $env:SIGAME_TEST_H = '2160'; $env:SIGAME_TEST_HZ = '100'
$r = Invoke-PresetArgs 'botw-si-ultra.ps1' @()
Check 'botw no exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $bw 'savagewind.exe'), '')
$f = Join-Path $bw 'savagewind.ini'
[IO.File]::WriteAllText($f, "fullscreen = 0`r`n# frame_rate = 30`r`nmy_key = 7`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'botw-si-ultra.ps1' @()
Check 'botw apply exit' $r.Code 0
Check 'botw 2160 lines: scale 4' ($r.Out -match 'SAVAGEWIND_SCALE = 4') $true
$t = [IO.File]::ReadAllText($f)
Check 'botw window from the monitor' ($t -match "(?m)^window_size = 3840x2160\r$") $true
Check 'botw 100 Hz -> 90 FPS step' ($t -match "(?m)^frame_rate = 90\r$") $true
Check 'botw one fullscreen line' ([regex]::Matches($t, '(?m)^fullscreen').Count) 1
Check 'botw commented key replaced' ($t -match '# frame_rate') $false
Check 'botw own line kept' ($t -match "(?m)^my_key = 7\r$") $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'botw-si-ultra.ps1' @()
Check 'botw apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'botw-si-ultra.ps1' @('-Undo')
Check 'botw undo exit' $r.Code 0
Check 'botw undo gives the same bytes' (Get-Hash $f) $h0
Check 'botw undo removes both backups' ((Test-Path -LiteralPath "$f.sigame.bak") -or (Test-Path -LiteralPath (Join-Path $bw 'savagewind.scale.sigame.bak'))) $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_H = '1080'; $env:SIGAME_TEST_HZ = '50'
$r = Invoke-PresetArgs 'botw-si-ultra.ps1' @()
Check 'botw 1080 lines: scale 2' ($r.Out -match 'SAVAGEWIND_SCALE = 2') $true
Check 'botw 50 Hz: 60 FPS floor' ([IO.File]::ReadAllText($f) -match "(?m)^frame_rate = 60\r$") $true
$r = Invoke-PresetArgs 'botw-si-ultra.ps1' @('-Undo')
Check 'botw undo removes the created ini' (Test-Path -LiteralPath $f) $false
$r = Invoke-PresetArgs 'botw-si-ultra.ps1' @('-Undo')
Check 'botw second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_BOTW_ROOT, Env:\SIGAME_BOTW_NO_ENV, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ

# --- Zelda OoT3D Ocarina ReTuned SI ULTRA (user preset in the port's config, active settings untouched, UTF-8 kept) ---
$oo = Join-Path $tmp 'oot3d'; $null = New-Item -ItemType Directory -Path $oo
$env:SIGAME_OOT3D_DIR = $oo
$r = Invoke-PresetArgs 'oot3d-si-ultra.ps1' @()
Check 'oot3d no config exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $oo 'cfg')
$f = Join-Path $oo 'cfg\config.json'
$city = 'Citt' + [char]0xE0
[IO.File]::WriteAllText($f, '{"Name": "' + $city + '", "Graphics": {"Preset": "High", "RenderScale": 1.0}, "GraphicsPresets": {"SchemaVersion": 1, "Presets": [{"Name": "Mine", "Graphics": {"RenderScale": 1.5}}]}, "Reframed": {"movement_speed": 1}}')
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'oot3d-si-ultra.ps1' @()
Check 'oot3d apply exit' $r.Code 0
$j = [IO.File]::ReadAllText($f) | ConvertFrom-Json
$si = @($j.GraphicsPresets.Presets | Where-Object { $_.Name -eq 'SI ULTRA' })
Check 'oot3d one SI ULTRA preset' $si.Count 1
Check 'oot3d preset render scale 2' $si[0].Graphics.RenderScale 2
Check 'oot3d active settings untouched' $j.Graphics.RenderScale 1
Check 'oot3d own preset kept' (@($j.GraphicsPresets.Presets | Where-Object { $_.Name -eq 'Mine' }).Count) 1
Check 'oot3d accents kept (UTF-8 read)' $j.Name $city
Check 'oot3d run +20%' $j.Reframed.movement_speed 2
Check 'oot3d missing Reframed key added' $j.Reframed.camera_distance 6
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'oot3d-si-ultra.ps1' @()
Check 'oot3d apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'oot3d-si-ultra.ps1' @('-Undo')
Check 'oot3d undo exit' $r.Code 0
Check 'oot3d undo gives the same bytes' (Get-Hash $f) $h0
Check 'oot3d undo removes the backup' (Test-Path -LiteralPath "$f.bak") $false
$r = Invoke-PresetArgs 'oot3d-si-ultra.ps1' @('-Undo')
Check 'oot3d second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_OOT3D_DIR

# --- Rayman 3 HD Recompiled SI ULTRA (bin\r3hd.toml top-level keys + settings.json render scale) ---
$rh = Join-Path $tmp 'r3hd'; $null = New-Item -ItemType Directory -Path (Join-Path $rh 'bin')
$env:SIGAME_R3HD_DIR = $rh
$r = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @()
Check 'r3hd no exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $rh 'bin\r3hd.exe'), '')
$f = Join-Path $rh 'bin\r3hd.toml'; $sj = Join-Path $rh 'settings.json'
[IO.File]::WriteAllText($f, "anisotropic_override = 2`r`nmine = 1`r`n[gpu]`r`nswap_post_effect = `"none`"`r`n")
[IO.File]::WriteAllText($sj, '{"schema": 2, "preferences": {"vsync": "1"}}')
$h0 = Get-Hash $f; $s0 = Get-Hash $sj
$r = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @()
Check 'r3hd apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'r3hd 16x anisotropic once' ([regex]::Matches($t, '(?m)^anisotropic_override = 5\r$').Count) 1
Check 'r3hd old top value gone' ($t -match 'anisotropic_override = 2') $false
Check 'r3hd key inside a table kept' ($t -match "(?m)^swap_post_effect = `"none`"\r$") $true
Check 'r3hd own key kept' ($t -match "(?m)^mine = 1\r$") $true
$j = [IO.File]::ReadAllText($sj) | ConvertFrom-Json
Check 'r3hd render scale 2160p' $j.preferences.render_scale '3'
Check 'r3hd own preference kept' $j.preferences.vsync '1'
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @()
Check 'r3hd apply again changes nothing (one header)' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @('-Undo')
Check 'r3hd undo exit' $r.Code 0
Check 'r3hd undo toml same bytes' (Get-Hash $f) $h0
Check 'r3hd undo settings same bytes' (Get-Hash $sj) $s0
Check 'r3hd undo removes the backups' ((Test-Path -LiteralPath "$f.sigame.bak") -or (Test-Path -LiteralPath "$sj.sigame.bak")) $false
Remove-Item -LiteralPath $f
[IO.File]::WriteAllText($sj, '{"schema": 1}')
$s0 = Get-Hash $sj
$null = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @()
Check 'r3hd old settings schema untouched' (Get-Hash $sj) $s0
$r = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @('-Undo')
Check 'r3hd undo removes the created toml' (Test-Path -LiteralPath $f) $false
$r = Invoke-PresetArgs 'r3hd-si-ultra.ps1' @('-Undo')
Check 'r3hd second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_R3HD_DIR

# --- Marvel Ultimate Alliance Recompiled SI ULTRA (settings.toml + each game's file, scale and aspect by monitor) ---
$mu = Join-Path $tmp 'mua'; $null = New-Item -ItemType Directory -Path (Join-Path $mu 'user_data\mua2')
$env:SIGAME_MUA_ROOT = $mu; $env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1440'
$r = Invoke-PresetArgs 'mua-si-ultra.ps1' @()
Check 'mua no exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $mu 'marvel_ultimate_alliance_bundle.exe'), '')
$f = Join-Path $mu 'user_data\settings.toml'; $g = Join-Path $mu 'user_data\mua2\game_settings.toml'
[IO.File]::WriteAllText($f, "fullscreen = false`r`n# present_effect = `"none`"`r`nmine = 1`r`n")
[IO.File]::WriteAllText($g, "mua_upscaler = `"fsr1`"`r`nother = 2`r`n")
$h0 = Get-Hash $f; $g0 = Get-Hash $g
$r = Invoke-PresetArgs 'mua-si-ultra.ps1' @()
Check 'mua apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'mua 1440 lines: scale 4' ($t -match "(?m)^resolution_scale = 4\r$") $true
Check 'mua hidden CAS' ($t -match "(?m)^present_effect = `"cas`"\r$") $true
Check 'mua 16:9 monitor' ($t -match "(?m)^mua_aspect_ratio = `"16:9`"\r$") $true
Check 'mua one fullscreen line' ([regex]::Matches($t, '(?m)^fullscreen').Count) 1
Check 'mua commented key dropped' ($t -match '# present_effect') $false
Check 'mua own line kept' ($t -match "(?m)^mine = 1\r$") $true
$u = [IO.File]::ReadAllText($g)
Check 'mua game file upscaler off' ($u -match "(?m)^mua_upscaler = `"off`"\r$") $true
Check 'mua game file gets only its keys' ($u -match 'present_effect') $false
Check 'mua game file own line kept' ($u -match "(?m)^other = 2\r$") $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'mua-si-ultra.ps1' @()
Check 'mua apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'mua-si-ultra.ps1' @('-Undo')
Check 'mua undo exit' $r.Code 0
Check 'mua undo settings same bytes' (Get-Hash $f) $h0
Check 'mua undo game file same bytes' (Get-Hash $g) $g0
Check 'mua undo removes the backups' (@(Get-ChildItem -LiteralPath $mu -Recurse -Filter '*.sigame.bak').Count) 0
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_H = '1080'
$null = Invoke-PresetArgs 'mua-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'mua 1080 lines: scale 3' ($t -match "(?m)^resolution_scale = 3\r$") $true
Check 'mua 2560x1080: 21:9' ($t -match "(?m)^mua_aspect_ratio = `"21:9`"\r$") $true
$r = Invoke-PresetArgs 'mua-si-ultra.ps1' @('-Undo')
Check 'mua undo removes the created settings' (Test-Path -LiteralPath $f) $false
$r = Invoke-PresetArgs 'mua-si-ultra.ps1' @('-Undo')
Check 'mua second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_MUA_ROOT, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H

# --- TF2 SI COMFIG (a vpk with the wrong SHA-256 installs nothing; UNDO with nothing installed = exit 3) ---
$tf = Join-Path $tmp 'tf2'; $null = New-Item -ItemType Directory -Path (Join-Path $tf 'tf\custom'), (Join-Path $tf 'tf\cfg')
[IO.File]::WriteAllText((Join-Path $tf 'tf\gameinfo.txt'), '"GameInfo" {}')
$bad = Join-Path $tmp 'bad.vpk'; [IO.File]::WriteAllText($bad, 'not the official vpk')
$r = Invoke-PresetArgs 'tf2-si-comfig.ps1' @('-TfDir', $tf, '-Vpk', $bad, '-MockGpu', 'NVIDIA GeForce RTX 3060')
Check 'tf2 wrong SHA exit' $r.Code 9
Check 'tf2 wrong SHA: no vpk installed' (Test-Path -LiteralPath (Join-Path $tf 'tf\custom\mastercomfig-base.vpk')) $false
Check 'tf2 wrong SHA: no install log' (Test-Path -LiteralPath (Join-Path $tf 'tf\custom\mastercomfig-base.vpk.sigame.json')) $false
Check 'tf2 wrong SHA: cfg untouched' (@(Get-ChildItem -LiteralPath (Join-Path $tf 'tf\cfg') -Recurse).Count) 0
Check 'tf2 wrong SHA: temp download removed' (Test-Path -LiteralPath (Join-Path $env:TEMP 'sigame-mastercomfig-base.vpk')) $false
$r = Invoke-PresetArgs 'tf2-si-comfig.ps1' @('-Undo', '-TfDir', $tf)
Check 'tf2 undo with nothing installed exit' $r.Code 3

# --- Cyberpunk 2077 SI PHOTOREAL (ReShade.ini PresetPath, user.ini path tracing only on RTX x080/x090, created files removed by UNDO) ---
$cp = Join-Path $tmp 'cp2077'; $cb = Join-Path $cp 'bin\x64'; $null = New-Item -ItemType Directory -Path $cb
$env:SIGAME_CP_DIR = $cp; $env:SIGAME_TEST_GPU = 'NVIDIA GeForce RTX 4080'; $env:SIGAME_TEST_HZ = '144'
$rs = Join-Path $cb 'ReShade.ini'; $ui = Join-Path $cp 'engine\config\platform\pc\user.ini'; $pr = Join-Path $cb 'SI-PHOTOREAL.ini'
[IO.File]::WriteAllText($rs, "[GENERAL]`r`nPresetPath=.\Mine.ini`r`nMyKey=1`r`n")
$h0 = Get-Hash $rs
$r = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @()
Check 'cp apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($rs)
Check 'cp PresetPath set' ($t -match "(?m)^PresetPath=\.\\SI-PHOTOREAL\.ini\r$") $true
Check 'cp one PresetPath' ([regex]::Matches($t, '(?m)^PresetPath=').Count) 1
Check 'cp own ReShade key kept' ($t -match "(?m)^MyKey=1\r$") $true
Check 'cp preset written' (Test-Path -LiteralPath $pr) $true
$u = [IO.File]::ReadAllText($ui)
Check 'cp RTX 4080: 3 rays' ($u -match "(?m)^RayNumber = 3\r$") $true
Check 'cp RTX 4080: 3 bounces' ($u -match "(?m)^BounceNumber = 3\r$") $true
$h1 = Get-Hash $rs; $u1 = Get-Hash $ui
$null = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @()
Check 'cp apply again: ReShade.ini same' (Get-Hash $rs) $h1
Check 'cp apply again: user.ini same' (Get-Hash $ui) $u1
$r = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @('-Undo')
Check 'cp undo exit' $r.Code 0
Check 'cp undo gives the same ReShade.ini' (Get-Hash $rs) $h0
Check 'cp undo removes the created files' ((Test-Path -LiteralPath $ui) -or (Test-Path -LiteralPath $pr)) $false
Check 'cp undo removes the backups and marker' (@(Get-ChildItem -LiteralPath $cp -Recurse -File | Where-Object { $_.Name -match 'sigame' }).Count) 0
[IO.File]::WriteAllText($ui, "[Mine]`r`nA = 1`r`n")
$u0 = Get-Hash $ui
$env:SIGAME_TEST_GPU = 'NVIDIA GeForce RTX 3060'
$null = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @()
Check 'cp RTX 3060: user.ini untouched' (Get-Hash $ui) $u0
$env:SIGAME_TEST_GPU = 'NVIDIA GeForce RTX 5090'
$null = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @()
$u = [IO.File]::ReadAllText($ui)
Check 'cp own user.ini section kept' ($u -match "(?m)^\[Mine\]\r$") $true
Check 'cp RTX 5090: 3 rays' ($u -match "(?m)^RayNumber = 3\r$") $true
$r = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @('-Undo')
Check 'cp undo gives the same user.ini' (Get-Hash $ui) $u0
[IO.File]::WriteAllText($rs, "[GENERAL]`r`nMyKey=1`r`n")
$null = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @()
Check 'cp PresetPath added under [GENERAL], CRLF kept' ([IO.File]::ReadAllText($rs)) "[GENERAL]`r`nPresetPath=.\SI-PHOTOREAL.ini`r`nMyKey=1`r`n"
$null = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @('-Undo')
$r = Invoke-PresetArgs 'cp2077-si-photoreal.ps1' @('-Undo')
Check 'cp second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_CP_DIR, Env:\SIGAME_TEST_GPU, Env:\SIGAME_TEST_HZ

# --- TotK recomp SI LITE (totk.ini: our keys first, the player's lines kept; tier from every GPU; RAM <= 8 GB = heap_lazy) ---
$tk = Join-Path $tmp 'totk'; $null = New-Item -ItemType Directory -Path $tk
$env:SIGAME_TOTK_ROOT = $tk; $env:SIGAME_TEST_W = '1920'; $env:SIGAME_TEST_H = '1080'; $env:SIGAME_TEST_HZ = '60'
$env:SIGAME_TEST_GPU = 'Intel(R) UHD Graphics 620'; $env:SIGAME_TEST_RAMGB = '8'
$r = Invoke-PresetArgs 'totk-si-lite.ps1' @()
Check 'totk lite no exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $tk 'totk.exe'), '')
$f = Join-Path $tk 'totk.ini'
[IO.File]::WriteAllText($f, "[Graphics]`r`nfps_limit = 120`r`nmy_key = 5`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'totk-si-lite.ps1' @()
Check 'totk lite apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'totk lite iGPU: FSR performance' ($t -match "(?m)^dlss = performance\r$") $true
Check 'totk lite iGPU: scene 50 %' ($t -match "(?m)^render_scale = 50\r$") $true
Check 'totk lite iGPU: 30 fps' ($t -match "(?m)^fps_limit = 30\r$") $true
Check 'totk lite one fps_limit line' ([regex]::Matches($t, '(?m)^fps_limit').Count) 1
Check 'totk lite 8 GB: heap_lazy' ($t -match "(?m)^heap_lazy = 1\r$") $true
Check 'totk lite iGPU: replay_async' ($t -match "(?m)^replay_async = 1\r$") $true
Check 'totk lite own line kept' ($t -match "(?m)^my_key = 5\r$") $true
Check 'totk lite section kept' ($t -match "(?m)^\[Graphics\]\r$") $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'totk-si-lite.ps1' @()
Check 'totk lite apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'totk-si-lite.ps1' @('-Undo')
Check 'totk lite undo exit' $r.Code 0
Check 'totk lite undo gives the same bytes' (Get-Hash $f) $h0
Check 'totk lite undo removes the backups' ((Test-Path -LiteralPath "$f.sigame.bak") -or (Test-Path -LiteralPath "$f.sigame-lite")) $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_GPU = 'Intel(R) UHD Graphics;NVIDIA GeForce RTX 3060'; $env:SIGAME_TEST_RAMGB = '16'
$tg = 'Software\SIGAME-test-totk-gpu'; $env:SIGAME_TOTK_GPUREG = 'HKCU:\' + $tg
$tgExe = Join-Path $tk 'totk.exe'
function Get-TestGpu { $k = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($tg); if (-not $k) { return $null }; try { return $k.GetValue($tgExe, $null) } finally { $k.Close() } }
$env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1440'; $env:SIGAME_TEST_HZ = '144'
$null = Invoke-PresetArgs 'totk-si-lite.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'totk lite laptop RTX: FSR quality' ($t -match "(?m)^dlss = quality\r$") $true
Check 'totk lite 1440p monitor: 1080p output' ($t -match "(?m)^output_res = 1920x1080\r$") $true
Check 'totk lite RTX: 60 fps' ($t -match "(?m)^fps_limit = 60\r$") $true
Check 'totk lite 16 GB: no heap_lazy' ($t -match 'heap_lazy') $false
Check 'totk lite RTX: no replay_async' ($t -match 'replay_async') $false
Check 'totk lite 2 GPUs: high performance GPU' (Get-TestGpu) 'GpuPreference=2;'
$r = Invoke-PresetArgs 'totk-si-lite.ps1' @('-Undo')
Check 'totk lite undo removes the created ini' (Test-Path -LiteralPath $f) $false
Check 'totk lite undo: GPU value gone again' (Get-TestGpu) $null
Check 'totk lite undo: GPU backup gone' (Test-Path -LiteralPath (Join-Path $tk 'totk.gpu.sigame.bak.json')) $false
$k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($tg); $k.SetValue($tgExe, 'GpuPreference=1;', 'String'); $k.Close()
$null = Invoke-PresetArgs 'totk-si-lite.ps1' @()
$null = Invoke-PresetArgs 'totk-si-lite.ps1' @('-Undo')
Check 'totk lite undo: player GPU value back' (Get-TestGpu) 'GpuPreference=1;'
$env:SIGAME_TEST_W = '1366'; $env:SIGAME_TEST_H = '768'
$null = Invoke-PresetArgs 'totk-si-lite.ps1' @()
Check 'totk lite 768p monitor: 720p output' ([IO.File]::ReadAllText($f) -match "(?m)^output_res = 1280x720\r$") $true
$null = Invoke-PresetArgs 'totk-si-lite.ps1' @('-Undo')
[Microsoft.Win32.Registry]::CurrentUser.DeleteSubKeyTree($tg, $false)
Remove-Item Env:\SIGAME_TOTK_ROOT, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ, Env:\SIGAME_TEST_GPU, Env:\SIGAME_TEST_RAMGB, Env:\SIGAME_TOTK_GPUREG

# --- TotK SI ULTRA + SI ULTRAWIDE (one shared backup: undoing one puts the other back, APPLY again changes nothing) ---
$tu = Join-Path $tmp 'totku'; $null = New-Item -ItemType Directory -Path $tu
[IO.File]::WriteAllText((Join-Path $tu 'totk.exe'), '')
$env:SIGAME_TOTK_ROOT = $tu; $env:SIGAME_TOTK_SETUP = (Join-Path $tmp 'no-setup'); $env:SIGAME_TEST_GPU = 'NVIDIA GeForce RTX 4070'
$env:SIGAME_TEST_CPU = '8'; $env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1440'; $env:SIGAME_TEST_HZ = '144'
$f = Join-Path $tu 'totk.ini'
[IO.File]::WriteAllText($f, "[Graphics]`r`nmy_key = 5`r`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'totk-si-ultra.ps1' @()
Check 'totk ultra apply exit' $r.Code 0
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'totk-si-ultra.ps1' @()
Check 'totk ultra apply again changes nothing' (Get-Hash $f) $h1
$env:SIGAME_TEST_W = '3440'
$r = Invoke-PresetArgs 'totk-si-ultrawide.ps1' @()
Check 'totk ultrawide apply exit' $r.Code 0
$h2 = Get-Hash $f
$null = Invoke-PresetArgs 'totk-si-ultrawide.ps1' @()
Check 'totk ultrawide apply again changes nothing' (Get-Hash $f) $h2
Check 'totk ultrawide own line kept' ([IO.File]::ReadAllText($f) -match "(?m)^my_key = 5\r$") $true
$env:SIGAME_TEST_W = '2560'
$r = Invoke-PresetArgs 'totk-si-ultrawide.ps1' @('-Undo')
Check 'totk ultrawide undo exit' $r.Code 0
Check 'totk ultrawide undo puts SI ULTRA back' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'totk-si-ultra.ps1' @('-Undo')
Check 'totk ultra undo gives the same bytes' (Get-Hash $f) $h0
Check 'totk ultra undo removes the backups' (@(Get-ChildItem -LiteralPath $tu -File | Where-Object { $_.Name -match 'sigame' }).Count) 0
Remove-Item Env:\SIGAME_TOTK_ROOT, Env:\SIGAME_TOTK_SETUP, Env:\SIGAME_TEST_GPU, Env:\SIGAME_TEST_CPU, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ

# --- SI OPTI (OptiScaler from a local folder: the game's own dll kept as .sigame.bak, ini per GPU maker, UNDO = folder as before) ---
$os = Join-Path $tmp 'opti-src'; $null = New-Item -ItemType Directory -Path (Join-Path $os 'D3D12_Optiscaler')
[IO.File]::WriteAllText((Join-Path $os 'OptiScaler.dll'), 'opti')
[IO.File]::WriteAllText((Join-Path $os 'D3D12_Optiscaler\D3D12Core.dll'), 'core')
[IO.File]::WriteAllText((Join-Path $os 'setup_windows.bat'), 'rem')
[IO.File]::WriteAllText((Join-Path $os 'OptiScaler.ini'), "[Upscalers]`r`nDx12Upscaler=auto`r`nDx11Upscaler=auto`r`nVulkanUpscaler=auto`r`n[FSR]`r`nFsr4Update=auto`r`nFsrAgilitySDKUpgrade=false`r`n[Spoofing]`r`nDxgi=auto`r`n")
$og = Join-Path $tmp 'opti-game'; $null = New-Item -ItemType Directory -Path $og
$oe = Join-Path $og 'Game.exe'; [IO.File]::WriteAllText($oe, '')
$od = Join-Path $og 'dxgi.dll'; [IO.File]::WriteAllText($od, 'mine')
$oa = @('-GameKey', 'Test', '-GameExe', $oe, '-SourceDir', $os, '-MockWin10', '-Set', 'Dxgi=false;nvidia:Fsr4Update=false')
$r = Invoke-PresetArgs 'si-opti.ps1' ($oa + @('-MockGpu', 'AMD Radeon RX 9070 XT'))
Check 'opti apply exit' $r.Code 0
Check 'opti dll installed as dxgi.dll' ([IO.File]::ReadAllText($od)) 'opti'
Check 'opti game dll kept as backup' ([IO.File]::ReadAllText("$od.sigame.bak")) 'mine'
Check 'opti setup script not copied' (Test-Path -LiteralPath (Join-Path $og 'setup_windows.bat')) $false
$oi = Join-Path $og 'OptiScaler.ini'; $t = [IO.File]::ReadAllText($oi)
Check 'opti RX 9070: FSR4 upscaler' ($t -match "(?m)^Dx12Upscaler=fsr31\r$") $true
Check 'opti RX 9070 on Windows 10: Agility SDK' ($t -match "(?m)^FsrAgilitySDKUpgrade=true\r$") $true
Check 'opti game key set' ($t -match "(?m)^Dxgi=false\r$") $true
Check 'opti nvidia-only key skipped on AMD' ($t -match "(?m)^Fsr4Update=true\r$") $true
$h1 = Get-Hash $oi
$r = Invoke-PresetArgs 'si-opti.ps1' ($oa + @('-MockGpu', 'AMD Radeon RX 9070 XT'))
Check 'opti apply again exit' $r.Code 0
Check 'opti apply again: ini same' (Get-Hash $oi) $h1
Check 'opti apply again: backup still the game dll' ([IO.File]::ReadAllText("$od.sigame.bak")) 'mine'
$r = Invoke-PresetArgs 'si-opti.ps1' @('-Undo', '-GameKey', 'Test', '-GameExe', $oe)
Check 'opti undo exit' $r.Code 0
Check 'opti undo puts the game dll back' ([IO.File]::ReadAllText($od)) 'mine'
Check 'opti undo leaves the folder as before' ((@(Get-ChildItem -LiteralPath $og -Recurse -Force | ForEach-Object { $_.Name }) | Sort-Object) -join ',') 'dxgi.dll,Game.exe'
$r = Invoke-PresetArgs 'si-opti.ps1' @('-Undo', '-GameKey', 'Test', '-GameExe', $oe)
Check 'opti second undo exit' $r.Code 3
$r = Invoke-PresetArgs 'si-opti.ps1' ($oa + @('-MockGpu', 'NVIDIA GeForce RTX 3060'))
$t = [IO.File]::ReadAllText($oi)
Check 'opti RTX: upscaler left to the game' ($t -match "(?m)^Dx12Upscaler=auto\r$") $true
Check 'opti RTX: nvidia-only key set' ($t -match "(?m)^Fsr4Update=false\r$") $true
$null = Invoke-PresetArgs 'si-opti.ps1' @('-Undo', '-GameKey', 'Test', '-GameExe', $oe)
$r = Invoke-PresetArgs 'si-opti.ps1' @('-GameKey', 'Test', '-GameExe', $oe, '-SourceDir', $os, '-Dll', 'evil.dll')
Check 'opti unknown dll name exit' $r.Code 8
$null = New-Item -ItemType Directory -Path (Join-Path $og 'EasyAntiCheat')
$r = Invoke-PresetArgs 'si-opti.ps1' ($oa + @('-MockGpu', 'NVIDIA GeForce RTX 3060'))
Check 'opti anti-cheat exit' $r.Code 7
Check 'opti anti-cheat: nothing installed' ([IO.File]::ReadAllText($od)) 'mine'

# --- SI DLSS (driver DLSS overrides through a mock store: first backup kept, UNDO puts your own values back) ---
$ds = Join-Path $tmp 'dlss-store.txt'; $db = Join-Path $tmp 'dlss\si-dlss.sigame.bak.json'
[IO.File]::WriteAllLines($ds, @('0x10E41E01 0x5 1', '0x12345678 0x7 1'))
$da = @('-MockStore', $ds, '-BackupPath', $db)
$r = Invoke-PresetArgs 'si-dlss.ps1' ($da + @('-MockGpu', 'NVIDIA GeForce GTX 1660'))
Check 'dlss GTX exit' $r.Code 2
Check 'dlss GTX: no backup' (Test-Path -LiteralPath $db) $false
$r = Invoke-PresetArgs 'si-dlss.ps1' ($da + @('-MockGpu', 'NVIDIA GeForce RTX 4070'))
Check 'dlss apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($ds)
Check 'dlss SR latest DLL' ($t -match '(?m)^0x10E41E01 0x1 1\r?$') $true
Check 'dlss preset recommended' ($t -match '(?m)^0x10E41DF3 0xFFFFFF 1\r?$') $true
Check 'dlss other driver setting kept' ($t -match '(?m)^0x12345678 0x7 1\r?$') $true
Check 'dlss backup written' (Test-Path -LiteralPath $db) $true
$h1 = Get-Hash $db
$null = Invoke-PresetArgs 'si-dlss.ps1' ($da + @('-MockGpu', 'NVIDIA GeForce RTX 4070'))
Check 'dlss apply again: first backup kept' (Get-Hash $db) $h1
$r = Invoke-PresetArgs 'si-dlss.ps1' (@('-Undo') + $da)
Check 'dlss undo exit' $r.Code 0
Check 'dlss undo puts your value back, drops ours' ((@([IO.File]::ReadAllLines($ds)) | Sort-Object) -join ',') '0x10E41E01 0x5 1,0x12345678 0x7 1'
Check 'dlss undo retires the backup' (Test-Path -LiteralPath $db) $false
$r = Invoke-PresetArgs 'si-dlss.ps1' (@('-Undo') + $da)
Check 'dlss second undo exit' $r.Code 3

# --- DBZ BT3 Tenkaichi3Decomp SI ULTRA (bt3_settings.txt from the monitor; SIGAME_BT3_NO_ENV keeps the user env untouched) ---
$b3 = Join-Path $tmp 'bt3'; $null = New-Item -ItemType Directory -Path $b3
$env:SIGAME_BT3_ROOT = $b3; $env:SIGAME_BT3_NO_ENV = '1'; $env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1080'; $env:SIGAME_TEST_HZ = '144'; $env:SIGAME_TEST_CPU = '8'; $env:SIGAME_TEST_RAM_MB = '16384'
$r = Invoke-PresetArgs 'bt3-si-ultra.ps1' @()
Check 'bt3 no exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $b3 'Tenkaichi3Decomp.exe'), '')
$f = Join-Path $b3 'bt3_settings.txt'
[IO.File]::WriteAllText($f, "scale=1`nvolume=80`nonline_name=`"Goku`"`n")
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'bt3-si-ultra.ps1' @()
Check 'bt3 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'bt3 21:9 shape past the menu' ($t -match '(?m)^aspect_milli=2370$') $true
Check 'bt3 1080 lines: 5x' ($t -match '(?m)^scale=5$') $true
Check 'bt3 144 Hz: 120 fps motion' ($t -match '(?m)^interp=2$') $true
Check 'bt3 one scale line' ([regex]::Matches($t, '(?m)^scale=').Count) 1
Check 'bt3 own number kept before ours' ($t.StartsWith("volume=80`n")) $true
Check 'bt3 text line kept last' ($t.EndsWith("online_name=`"Goku`"`n")) $true
Check 'bt3 16 GB: pack 4096 MB' ($r.Out -match 'pack 4096 MB') $true
Check 'bt3 mod folders made' ((Test-Path -LiteralPath (Join-Path $b3 'textures')) -and (Test-Path -LiteralPath (Join-Path $b3 'songs'))) $true
$h1 = Get-Hash $f
$null = Invoke-PresetArgs 'bt3-si-ultra.ps1' @()
Check 'bt3 apply again changes nothing' (Get-Hash $f) $h1
$r = Invoke-PresetArgs 'bt3-si-ultra.ps1' @('-Undo')
Check 'bt3 undo exit' $r.Code 0
Check 'bt3 undo gives the same bytes' (Get-Hash $f) $h0
Check 'bt3 undo removes the backups' ((Test-Path -LiteralPath "$f.sigame.bak") -or (Test-Path -LiteralPath "$f.sigame.packmb")) $false
Remove-Item -LiteralPath $f
$env:SIGAME_TEST_W = '1280'; $env:SIGAME_TEST_H = '1024'; $env:SIGAME_TEST_HZ = '60'; $env:SIGAME_TEST_CPU = '2'
$null = Invoke-PresetArgs 'bt3-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($f)
Check 'bt3 5:4 floors at 4:3' ($t -match '(?m)^aspect_milli=1333$') $true
Check 'bt3 2 threads: no render thread' ($t -match '(?m)^render_thread=0$') $true
$r = Invoke-PresetArgs 'bt3-si-ultra.ps1' @('-Undo')
Check 'bt3 undo removes the created file' (Test-Path -LiteralPath $f) $false
$r = Invoke-PresetArgs 'bt3-si-ultra.ps1' @('-Undo')
Check 'bt3 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_BT3_ROOT, Env:\SIGAME_BT3_NO_ENV, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ, Env:\SIGAME_TEST_CPU, Env:\SIGAME_TEST_RAM_MB

# --- Fortnite SI LOCK (copy of your settings; the guard puts it back after an update reset; no real task in tests) ---
$fc = Join-Path $tmp 'fn-cfg'; $fl = Join-Path $tmp 'fn-lock'; $fm = Join-Path $tmp 'fn-man'
$null = New-Item -ItemType Directory -Path $fc, $fm
$env:SIGAME_FN_CFG = $fc; $env:SIGAME_LOCK_DIR = $fl; $env:SIGAME_EPIC_MANIFESTS = $fm; $env:SIGAME_LOCK_NOTASK = '1'
$f = Join-Path $fc 'GameUserSettings.ini'; $mi = Join-Path $fm 'A1.item'
$r = Invoke-PresetArgs 'fn-si-lock.ps1' @()
Check 'fn no settings exit' $r.Code 2
[IO.File]::WriteAllText($mi, '{"AppName": "Fortnite", "DisplayName": "Fortnite", "AppVersionString": "++Fortnite+Release-33.00-CL-1"}')
[IO.File]::WriteAllText($f, "[ScalabilityGroups]`r`nsg.ViewDistanceQuality=3`r`n")
Set-ItemProperty -LiteralPath $f -Name IsReadOnly -Value $true
$r = Invoke-PresetArgs 'fn-si-lock.ps1' @()
Check 'fn apply exit' $r.Code 0
Check 'fn read-only cleared' ((Get-Item -LiteralPath $f).IsReadOnly) $false
Check 'fn copy saved' (Get-Hash (Join-Path $fl 'GameUserSettings.ini')) (Get-Hash $f)
Check 'fn version read from the manifest' (([IO.File]::ReadAllText((Join-Path $fl 'state.json')) | ConvertFrom-Json).Version) '++Fortnite+Release-33.00-CL-1'
[IO.File]::WriteAllText($f, "[ScalabilityGroups]`r`nsg.ViewDistanceQuality=1`r`n")
$mine = Get-Hash $f
$r = Invoke-PresetArgs 'fn-si-lock.ps1' @('-Guard')
Check 'fn guard same version: your change followed' (Get-Hash (Join-Path $fl 'GameUserSettings.ini')) $mine
[IO.File]::WriteAllText($mi, '{"AppName": "Fortnite", "DisplayName": "Fortnite", "AppVersionString": "++Fortnite+Release-33.10-CL-2"}')
[IO.File]::WriteAllText($f, "[ScalabilityGroups]`r`nsg.ViewDistanceQuality=0`r`n")
$r = Invoke-PresetArgs 'fn-si-lock.ps1' @('-Guard')
Check 'fn guard after update: yours back' (Get-Hash $f) $mine
Check 'fn guard keeps the reset file' (@(Get-ChildItem -LiteralPath $fl -Filter 'reset-*.ini').Count) 1
Check 'fn guard new version saved' (([IO.File]::ReadAllText((Join-Path $fl 'state.json')) | ConvertFrom-Json).Version) '++Fortnite+Release-33.10-CL-2'
$null = Invoke-PresetArgs 'fn-si-lock.ps1' @('-Guard')
Check 'fn guard again changes nothing' (Get-Hash $f) $mine
$r = Invoke-PresetArgs 'fn-si-lock.ps1' @('-Undo')
Check 'fn undo exit' $r.Code 0
Check 'fn undo removes the lock folder' (Test-Path -LiteralPath $fl) $false
Check 'fn undo leaves your settings' (Get-Hash $f) $mine
Remove-Item Env:\SIGAME_FN_CFG, Env:\SIGAME_LOCK_DIR, Env:\SIGAME_EPIC_MANIFESTS, Env:\SIGAME_LOCK_NOTASK

# --- Spider-Man Remastered SI ULTRA (registry through SIGAME_REG_MOCK: the tests never write the real registry) ---
$sm = Join-Path $tmp 'smr-reg.json'; $sk = 'HKCU:\Software\SIGAME-test\SMR'; $G = "$sk\Graphics"
$env:SIGAME_REG_MOCK = $sm; $env:SIGAME_SMR_KEY = $sk; $env:SIGAME_SMR_BAKDIR = Join-Path $tmp 'smr-bak'
function Get-Mock([string]$m, [string]$p, [string]$n) { $j = [IO.File]::ReadAllText($m) | ConvertFrom-Json; $e = @(@($j) | Where-Object { $_.Path -eq $p -and $_.Name -eq $n }); if ($e.Count) { "$($e[0].Value)" } else { 'absent' } }
$r = Invoke-PresetArgs 'smr-si-ultra.ps1' @()
Check 'smr no key exit' $r.Code 2
[IO.File]::WriteAllText($sm, (ConvertTo-Json -Depth 3 -InputObject @(
    [pscustomobject]@{ Path = $G; Name = 'RTReflections'; Value = 2; Kind = 'DWord' },
    [pscustomobject]@{ Path = $G; Name = 'Sharpness'; Value = 1; Kind = 'DWord' },
    [pscustomobject]@{ Path = $G; Name = 'VSync'; Value = 1; Kind = 'DWord' },
    [pscustomobject]@{ Path = $G; Name = 'TextureQuality'; Value = 3; Kind = 'DWord' },
    [pscustomobject]@{ Path = $sk; Name = 'ShowLauncher'; Value = 1; Kind = 'DWord' })))
$r = Invoke-PresetArgs 'smr-si-ultra.ps1' @()
Check 'smr apply exit' $r.Code 0
Check 'smr RT reflections off' (Get-Mock $sm $G 'RTReflections') '0'
Check 'smr vsync off' (Get-Mock $sm $G 'VSync') '0'
Check 'smr sharpness already lowest: kept' (Get-Mock $sm $G 'Sharpness') '1'
Check 'smr own value kept' (Get-Mock $sm $G 'TextureQuality') '3'
Check 'smr launcher popup off' (Get-Mock $sm $sk 'ShowLauncher') '0'
Check 'smr value the game never saved: not created' (Get-Mock $sm $G 'RTShadows') 'absent'
$sb = Join-Path $tmp 'smr-bak\smr-si-ultra.bak.json'; $h1 = Get-Hash $sb
$null = Invoke-PresetArgs 'smr-si-ultra.ps1' @()
Check 'smr apply again: first backup kept' (Get-Hash $sb) $h1
$r = Invoke-PresetArgs 'smr-si-ultra.ps1' @('-Undo')
Check 'smr undo exit' $r.Code 0
Check 'smr undo: reflections back' (Get-Mock $sm $G 'RTReflections') '2'
Check 'smr undo: vsync back' (Get-Mock $sm $G 'VSync') '1'
Check 'smr undo: launcher back' (Get-Mock $sm $sk 'ShowLauncher') '1'
Check 'smr undo removes the backup' (Test-Path -LiteralPath $sb) $false
$r = Invoke-PresetArgs 'smr-si-ultra.ps1' @('-Undo')
Check 'smr second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_SMR_KEY, Env:\SIGAME_SMR_BAKDIR

# --- Lost Skies SI ULTRA (boot.config + registry through SIGAME_REG_MOCK; absent values removed again by UNDO) ---
$ld = Join-Path $tmp 'ls\LostSkies_Data'; $null = New-Item -ItemType Directory -Path $ld
$lm = Join-Path $tmp 'ls-reg.json'; $lr = 'HKCU:\Software\SIGAME-test\LS'; $lg = 'HKCU:\Software\SIGAME-test\GPU'
$env:SIGAME_REG_MOCK = $lm; $env:SIGAME_LS_DIR = $ld; $env:SIGAME_LS_REG = $lr; $env:SIGAME_LS_GPUREG = $lg; $env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1440'
$r = Invoke-PresetArgs 'lostskies-si-ultra.ps1' @()
Check 'lostskies no boot.config exit' $r.Code 5
$f = Join-Path $ld 'boot.config'
[IO.File]::WriteAllText($f, "gfx-enable-gfx-jobs=0`r`nscripting-runtime-version=latest`r`n")
[IO.File]::WriteAllText($lm, (ConvertTo-Json -Depth 3 -InputObject @([pscustomobject]@{ Path = $lr; Name = 'Screenmanager Resolution Width_h182942802'; Value = 1920; Kind = 'DWord' })))
$h0 = Get-Hash $f
$r = Invoke-PresetArgs 'lostskies-si-ultra.ps1' @()
Check 'lostskies apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($f)
Check 'lostskies graphics jobs on' ($t -match "(?m)^gfx-enable-gfx-jobs=1\r$") $true
Check 'lostskies gc slice added' ($t -match "(?m)^gc-max-time-slice=3\r$") $true
Check 'lostskies own line kept' ($t -match "(?m)^scripting-runtime-version=latest\r$") $true
Check 'lostskies no bare LF' ([regex]::Matches($t, "(?<!\r)\n").Count) 0
Check 'lostskies width from the monitor' (Get-Mock $lm $lr 'Screenmanager Resolution Width_h182942802') '2560'
Check 'lostskies height from the monitor' (Get-Mock $lm $lr 'Screenmanager Resolution Height_h2627697771') '1440'
Check 'lostskies high performance GPU' (Get-Mock $lm $lg (Join-Path (Join-Path $tmp 'ls') 'LostSkies.exe')) 'GpuPreference=2;'
$h1 = Get-Hash $f; $rb = Join-Path $ld 'LostSkies-registry.sigame.json'; $r1 = Get-Hash $rb
$null = Invoke-PresetArgs 'lostskies-si-ultra.ps1' @()
Check 'lostskies apply again changes nothing' (Get-Hash $f) $h1
Check 'lostskies apply again: first registry backup kept' (Get-Hash $rb) $r1
$r = Invoke-PresetArgs 'lostskies-si-ultra.ps1' @('-Undo')
Check 'lostskies undo exit' $r.Code 0
Check 'lostskies undo gives the same bytes' (Get-Hash $f) $h0
Check 'lostskies undo: your width back' (Get-Mock $lm $lr 'Screenmanager Resolution Width_h182942802') '1920'
Check 'lostskies undo: values we added removed' ((Get-Mock $lm $lr 'Screenmanager Resolution Height_h2627697771') + (Get-Mock $lm $lg (Join-Path (Join-Path $tmp 'ls') 'LostSkies.exe'))) 'absentabsent'
Check 'lostskies undo removes the backups' ((Test-Path -LiteralPath "$f.sigame.bak") -or (Test-Path -LiteralPath $rb)) $false
$r = Invoke-PresetArgs 'lostskies-si-ultra.ps1' @('-Undo')
Check 'lostskies second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_REG_MOCK, Env:\SIGAME_LS_DIR, Env:\SIGAME_LS_REG, Env:\SIGAME_LS_GPUREG, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H

# mw2-si-ultra: .env beside mw2-launcher.exe (PaulCombal/mw2-recompiled launcher/src/settings.rs)
$mw = Join-Path $tmp 'mw2'; $null = New-Item -ItemType Directory -Path $mw
$me = Join-Path $mw '.env'
[IO.File]::WriteAllText($me, "MW2_NETWORK=lan
MW2_NO_MSAA=1
MW2_RENDER=960x540
ZZ_OWN=x y
")
$m0 = Get-Hash $me
$env:SIGAME_MW2_DIR = $mw; $env:SIGAME_TEST_W = '2560'; $env:SIGAME_TEST_H = '1440'; $env:SIGAME_TEST_HZ = '165'
$r = Invoke-PresetArgs 'mw2-si-ultra.ps1' @()
Check 'mw2 apply exit' $r.Code 0
$t = [IO.File]::ReadAllText($me)
Check 'mw2 1440p = console frame x2, no MW2_RENDER line' (($t -match "(?m)^MW2_SCALE=2$") -and ($t -notmatch 'MW2_RENDER=')) $true
Check 'mw2 FPS limit = refresh rate' ($t -match "(?m)^MW2_FPS_LIMIT=165$") $true
Check 'mw2 NO_MSAA replaced by MSAA 4' (($t -match "(?m)^MW2_MSAA=4$") -and ($t -notmatch 'NO_MSAA')) $true
Check 'mw2 own lines kept, CR dropped' (($t -match "(?m)^MW2_NETWORK=lan$") -and ($t -match "(?m)^ZZ_OWN=x y$")) $true
Check 'mw2 no CR written' ($t.Contains("`r")) $false
Check 'mw2 lines in name order' (($t.Trim() -split "`n" | ForEach-Object { ($_ -split '=')[0] }) -join ',') 'MW2_ANISOTROPY,MW2_FOV,MW2_FPS_LIMIT,MW2_FULLSCREEN,MW2_MSAA,MW2_NETWORK,MW2_SCALE,MW2_SHADOW_SCALE,ZZ_OWN'
$m1 = Get-Hash $me
$null = Invoke-PresetArgs 'mw2-si-ultra.ps1' @()
Check 'mw2 apply again changes nothing' (Get-Hash $me) $m1
$r = Invoke-PresetArgs 'mw2-si-ultra.ps1' @('-Undo')
Check 'mw2 undo exit' $r.Code 0
Check 'mw2 undo gives the same bytes' (Get-Hash $me) $m0
Check 'mw2 undo removes the backup' (Test-Path -LiteralPath "$me.sigame.bak") $false
Remove-Item -LiteralPath $me
$env:SIGAME_TEST_W = '1920'; $env:SIGAME_TEST_H = '1200'; $env:SIGAME_TEST_HZ = '60'
$null = Invoke-PresetArgs 'mw2-si-ultra.ps1' @()
$t = [IO.File]::ReadAllText($me)
Check 'mw2 16:10 1200p = 960x600 x2' (($t -match "(?m)^MW2_RENDER=960x600$") -and ($t -match "(?m)^MW2_SCALE=2$")) $true
$r = Invoke-PresetArgs 'mw2-si-ultra.ps1' @('-Undo')
Check 'mw2 undo with no .env before removes it' (Test-Path -LiteralPath $me) $false
$r = Invoke-PresetArgs 'mw2-si-ultra.ps1' @('-Undo')
Check 'mw2 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_MW2_DIR, Env:\SIGAME_TEST_W, Env:\SIGAME_TEST_H, Env:\SIGAME_TEST_HZ

# ultratears-si-ultra: ultratears.cfg beside UltraTears.exe (kuraeow/ultratears src/launcher/ui.cpp)
$ut = Join-Path $tmp 'ultratears'; $null = New-Item -ItemType Directory -Path $ut
[IO.File]::WriteAllText((Join-Path $ut 'UltraTears.exe'), '')
$uc = Join-Path $ut 'ultratears.cfg'
[IO.File]::WriteAllText($uc, "lang=it`r`nfps=40`nscale=150`nmods_order=a,b`nfps=30`n")
$u0 = Get-Hash $uc
$env:SIGAME_UT_DIR = $ut
$r = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @()
Check 'ultratears apply exit' $r.Code 0
Check 'ultratears keys in place, own lines kept, scale 150 back to the game''s' ([IO.File]::ReadAllText($uc)) "lang=it`nfps=display`nmods_order=a,b`nresolution=display`nantialias=fsr3`nwindow=borderless`n"
$u1 = Get-Hash $uc
$null = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @()
Check 'ultratears apply again changes nothing' (Get-Hash $uc) $u1
$r = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @('-Undo')
Check 'ultratears undo exit' $r.Code 0
Check 'ultratears undo gives the same bytes' (Get-Hash $uc) $u0
Check 'ultratears undo removes the backup' (Test-Path -LiteralPath "$uc.sigame.bak") $false
[IO.File]::WriteAllText($uc, "scale=67`n")
$null = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @()
Check 'ultratears keeps a lower FSR 3.1 scale' (([IO.File]::ReadAllText($uc)) -match "(?m)^scale=67$") $true
$null = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @('-Undo')
$r = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @('-Undo')
Check 'ultratears second undo exit' $r.Code 3
Remove-Item -LiteralPath (Join-Path $ut 'ultratears.cfg')
$r = Invoke-PresetArgs 'ultratears-si-ultra.ps1' @()
Check 'ultratears without ultratears.cfg exit' $r.Code 2
Remove-Item Env:\SIGAME_UT_DIR

# cod3-si-ultra: CoD3Recomp.ini beside CoD3SP_s.exe (FrankHUN88453/CoD3Recomp CoD3Host/settings.cpp)
$c3 = Join-Path $tmp 'cod3'; $null = New-Item -ItemType Directory -Path $c3
[IO.File]::WriteAllText((Join-Path $c3 'CoD3SP_s.exe'), '')
$ci = Join-Path $c3 'CoD3Recomp.ini'
$env:SIGAME_COD3_DIR = $c3
$r = Invoke-PresetArgs 'cod3-si-ultra.ps1' @()
Check 'cod3 apply without an ini exit' $r.Code 0
Check 'cod3 new ini has the three keys' ([IO.File]::ReadAllText($ci)) "[graphics]`nshadow_quality = 3`naspect_ratio = 1`nwindow_mode = 1`n"
$r = Invoke-PresetArgs 'cod3-si-ultra.ps1' @('-Undo')
Check 'cod3 undo of a new ini exit' $r.Code 0
Check 'cod3 undo removes the ini it made' (Test-Path -LiteralPath $ci) $false
Check 'cod3 undo removes the marker' (Test-Path -LiteralPath "$ci.sigame.new") $false
[IO.File]::WriteAllText($ci, "# menu`r`n[graphics]`nrenderer = 0`nwindow_mode = 0`naspect_ratio = 0`nshadow_quality = 1`n[game]`nfov = 80`n")
$c0 = Get-Hash $ci
$r = Invoke-PresetArgs 'cod3-si-ultra.ps1' @()
Check 'cod3 apply exit' $r.Code 0
Check 'cod3 keys in place, own lines kept' ([IO.File]::ReadAllText($ci)) "# menu`n[graphics]`nrenderer = 0`nwindow_mode = 1`naspect_ratio = 1`nshadow_quality = 3`n[game]`nfov = 80`n"
$c1 = Get-Hash $ci
$null = Invoke-PresetArgs 'cod3-si-ultra.ps1' @()
Check 'cod3 apply again changes nothing' (Get-Hash $ci) $c1
$r = Invoke-PresetArgs 'cod3-si-ultra.ps1' @('-Undo')
Check 'cod3 undo exit' $r.Code 0
Check 'cod3 undo gives the same bytes' (Get-Hash $ci) $c0
Check 'cod3 undo removes the backup' (Test-Path -LiteralPath "$ci.sigame.bak") $false
[IO.File]::WriteAllText($ci, "aspect_ratio = 2`nshadow_quality = 4`n")
$null = Invoke-PresetArgs 'cod3-si-ultra.ps1' @()
Check 'cod3 keeps a chosen 21:9 and 4096' ([IO.File]::ReadAllText($ci)) "[graphics]`nwindow_mode = 1`naspect_ratio = 2`nshadow_quality = 4`n"
$null = Invoke-PresetArgs 'cod3-si-ultra.ps1' @('-Undo')
$r = Invoke-PresetArgs 'cod3-si-ultra.ps1' @('-Undo')
Check 'cod3 second undo exit' $r.Code 3
Remove-Item -LiteralPath (Join-Path $c3 'CoD3SP_s.exe')
$r = Invoke-PresetArgs 'cod3-si-ultra.ps1' @()
Check 'cod3 without CoD3SP_s.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_COD3_DIR

# mkw-si-ultrawide: mkw.ini beside mkw.exe, in GAME_DIR or in recompdata (adriadam10/mkw-recomp runtime/core/base/cfg.c)
$mk = Join-Path $tmp 'mkw'; $null = New-Item -ItemType Directory -Path $mk
foreach ($f in 'mkw.exe', 'mkwgame.id') { [IO.File]::WriteAllText((Join-Path $mk $f), '') }
$mi = Join-Path $mk 'mkw.ini'
$env:SIGAME_MKW_DIR = $mk
$r = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw apply without an ini exit' $r.Code 0
Check 'mkw new ini has the two keys' ([IO.File]::ReadAllText($mi)) "[display]`nASPECT = window`nFULLSCREEN = 1`n"
$r = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @('-Undo')
Check 'mkw undo of a new ini exit' $r.Code 0
Check 'mkw undo removes the ini it made' (Test-Path -LiteralPath $mi) $false
Check 'mkw undo removes the marker' (Test-Path -LiteralPath "$mi.sigame.new") $false
[IO.File]::WriteAllText($mi, "# mkw`r`n[display]`nmkw_fullscreen = 0`nASPECT = 16:9`nfullscreen=0`n[audio]`nVOLUME = 80`n")
$m0 = Get-Hash $mi
$r = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw apply exit' $r.Code 0
Check 'mkw last line of each key changed, own lines kept' ([IO.File]::ReadAllText($mi)) "# mkw`n[display]`nmkw_fullscreen = 0`nASPECT = window`nFULLSCREEN = 1`n[audio]`nVOLUME = 80`n"
$m1 = Get-Hash $mi
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw apply again changes nothing' (Get-Hash $mi) $m1
$r = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @('-Undo')
Check 'mkw undo exit' $r.Code 0
Check 'mkw undo gives the same bytes' (Get-Hash $mi) $m0
Check 'mkw undo removes the backup' (Test-Path -LiteralPath "$mi.sigame.bak") $false
[IO.File]::WriteAllText($mi, "ASPECT = 21:9`n")
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw keeps a chosen 21:9' ([IO.File]::ReadAllText($mi)) "ASPECT = 21:9`n[display]`nFULLSCREEN = 1`n"
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @('-Undo')
$r = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @('-Undo')
Check 'mkw second undo exit' $r.Code 3
$rd = Join-Path $mk 'recompdata'; $null = New-Item -ItemType Directory -Path $rd
Remove-Item -LiteralPath $mi
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw RecompLauncher recompdata ini written' ([IO.File]::ReadAllText((Join-Path $rd 'mkw.ini'))) "[display]`nASPECT = window`nFULLSCREEN = 1`n"
Check 'mkw ini beside mkw.exe written too' (Test-Path -LiteralPath $mi) $true
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @('-Undo')
Check 'mkw undo clears recompdata' (@(Get-ChildItem -LiteralPath $rd -Force).Count) 0
Check 'mkw undo clears beside mkw.exe' (Test-Path -LiteralPath $mi) $false
$gd = Join-Path $tmp 'mkw game'; $null = New-Item -ItemType Directory -Path $gd
[IO.File]::WriteAllText($mi, "[paths]`nGAME_DIR = $gd`n")
$g0 = Get-Hash $mi
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw GAME_DIR ini written' ([IO.File]::ReadAllText((Join-Path $gd 'mkw.ini'))) "[display]`nASPECT = window`nFULLSCREEN = 1`n"
Check 'mkw launcher ini left alone with GAME_DIR' (Get-Hash $mi) $g0
Check 'mkw recompdata left alone with GAME_DIR' (@(Get-ChildItem -LiteralPath $rd -Force).Count) 0
$null = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @('-Undo')
Check 'mkw undo clears GAME_DIR' (@(Get-ChildItem -LiteralPath $gd -Force).Count) 0
Remove-Item -LiteralPath (Join-Path $mk 'mkwgame.id')
$r = Invoke-PresetArgs 'mkw-si-ultrawide.ps1' @()
Check 'mkw without mkwgame.id exit' $r.Code 2
Remove-Item Env:\SIGAME_MKW_DIR

# dkb-si-lite: dkb.ini beside dkb.exe, the 4 GB VRAM guide's values (Lucas-blip-png/dkb-pc-recomp runtime/cfg.c)
$dk = Join-Path $tmp 'dkb'; $null = New-Item -ItemType Directory -Path $dk
[IO.File]::WriteAllText((Join-Path $dk 'dkb.exe'), '')
$di = Join-Path $dk 'dkb.ini'
$dkAll = "[frame rate]`nfps_limit = 60`n[performance]`ntex_vram_pressure = 75`nsplit_draws = 16`nsplit_us = 100`n[display]`nvk_present = mailbox`nwindow_mode = borderless`nassume_focus = 1`nperf_overlay = fps`noutput_res = 1920x1080`nscene_res = auto`nupscaler = fsr`nsharpness = 40`n"
$env:SIGAME_DKB_DIR = $dk
$r = Invoke-PresetArgs 'dkb-si-lite.ps1' @()
Check 'dkb apply without an ini exit' $r.Code 0
Check 'dkb new ini has the guide keys by section' ([IO.File]::ReadAllText($di)) $dkAll
$r = Invoke-PresetArgs 'dkb-si-lite.ps1' @('-Undo')
Check 'dkb undo of a new ini exit' $r.Code 0
Check 'dkb undo removes the ini it made' (Test-Path -LiteralPath $di) $false
Check 'dkb undo removes the marker' (Test-Path -LiteralPath "$di.sigame.new") $false
[IO.File]::WriteAllText($di, "# mine`r`n[display]`nDKB_SHARPNESS = 90`nupscaler=dlss`nsharpness = 70`n`n[audio]`nvolume = 80`n")
$d0 = Get-Hash $di
$r = Invoke-PresetArgs 'dkb-si-lite.ps1' @()
Check 'dkb apply exit' $r.Code 0
Check 'dkb last line of each key changed, own lines kept' ([IO.File]::ReadAllText($di)) "# mine`n[display]`nDKB_SHARPNESS = 90`nupscaler = fsr`nsharpness = 40`nvk_present = mailbox`nwindow_mode = borderless`nassume_focus = 1`nperf_overlay = fps`noutput_res = 1920x1080`nscene_res = auto`n`n[audio]`nvolume = 80`n[frame rate]`nfps_limit = 60`n[performance]`ntex_vram_pressure = 75`nsplit_draws = 16`nsplit_us = 100`n"
$d1 = Get-Hash $di
$null = Invoke-PresetArgs 'dkb-si-lite.ps1' @()
Check 'dkb apply again changes nothing' (Get-Hash $di) $d1
$r = Invoke-PresetArgs 'dkb-si-lite.ps1' @('-Undo')
Check 'dkb undo exit' $r.Code 0
Check 'dkb undo gives the same bytes' (Get-Hash $di) $d0
Check 'dkb undo removes the backup' (Test-Path -LiteralPath "$di.sigame.bak") $false
$r = Invoke-PresetArgs 'dkb-si-lite.ps1' @('-Undo')
Check 'dkb second undo exit' $r.Code 3
Remove-Item -LiteralPath $di
$ti = Join-Path $dk 'totk.ini'
[IO.File]::WriteAllText($ti, "[audio]`nvolume = 50`n")
$t0 = Get-Hash $ti
$null = Invoke-PresetArgs 'dkb-si-lite.ps1' @()
Check 'dkb starts from an older totk.ini as the port does' ([IO.File]::ReadAllText($di)) ("[audio]`nvolume = 50`n" + $dkAll)
Check 'dkb leaves totk.ini alone' (Get-Hash $ti) $t0
$null = Invoke-PresetArgs 'dkb-si-lite.ps1' @('-Undo')
Check 'dkb undo removes dkb.ini, totk.ini stays' ((Test-Path -LiteralPath $di), (Get-Hash $ti) -join ' ') ("False $t0")
Remove-Item -LiteralPath (Join-Path $dk 'dkb.exe')
$r = Invoke-PresetArgs 'dkb-si-lite.ps1' @()
Check 'dkb without dkb.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_DKB_DIR

# pkp-si-lite: controls.ini in the game folder, the port's Laptop preset rows (Dittobyte/Recompia pkp_quality.cpp, controls_schema.json)
$pk = Join-Path $tmp 'pkp'; $null = New-Item -ItemType Directory -Path $pk
[IO.File]::WriteAllText((Join-Path $pk 'pkp.exe'), '')
$pc = Join-Path $pk 'controls.ini'
$pkAll = "[display]`nquality_preset = laptop`nrender_scale = 75`nfps_limit = 60`nanisotropy = 4`nlod_bias = 0`nshadow_quality = default`nwindow_mode = borderless`n`n[upscale]`naa = off`n"
$env:SIGAME_PKP_DIR = $pk
$r = Invoke-PresetArgs 'pkp-si-lite.ps1' @()
Check 'pkp apply without controls.ini exit' $r.Code 0
Check 'pkp new controls.ini has the Laptop rows' ([IO.File]::ReadAllText($pc)) $pkAll
$r = Invoke-PresetArgs 'pkp-si-lite.ps1' @('-Undo')
Check 'pkp undo of a new file exit' $r.Code 0
Check 'pkp undo removes the file it made' (Test-Path -LiteralPath $pc) $false
Check 'pkp undo removes the marker' (Test-Path -LiteralPath "$pc.sigame.new") $false
[IO.File]::WriteAllText($pc, "# mine`r`n[Display]`r`nwidth = 1920`r`nfps_cap = 30 ; old`r`nRender_Scale = 100`r`n`r`n[upscale]`r`nmode = dlss`r`n`r`n[bindings.all]`r`n; = jump`r`nrender_scale = keep`r`n")
[IO.File]::WriteAllText((Join-Path $pk 'pkp.ini'), "[pkp]`nquality_preset = ultra`n")
$p0 = Get-Hash $pc
$r = Invoke-PresetArgs 'pkp-si-lite.ps1' @()
Check 'pkp apply exit' $r.Code 0
Check 'pkp rows changed in their sections, other lines and CRLF kept' ([IO.File]::ReadAllText($pc)) "# mine`r`n[Display]`r`nwidth = 1920`r`nfps_limit = 60`r`nrender_scale = 75`r`nquality_preset = laptop`r`nanisotropy = 4`r`nlod_bias = 0`r`nshadow_quality = default`r`nwindow_mode = borderless`r`n`r`n[upscale]`r`nmode = off`r`naa = off`r`n`r`n[bindings.all]`r`n; = jump`r`nrender_scale = keep`r`n"
Check 'pkp says pkp.ini quality_preset wins' ([bool]($r.Out -match 'quality_preset = ultra')) $true
$p1 = Get-Hash $pc
$null = Invoke-PresetArgs 'pkp-si-lite.ps1' @()
Check 'pkp apply again changes nothing' (Get-Hash $pc) $p1
$r = Invoke-PresetArgs 'pkp-si-lite.ps1' @('-Undo')
Check 'pkp undo exit' $r.Code 0
Check 'pkp undo gives the same bytes' (Get-Hash $pc) $p0
Check 'pkp undo removes the backup' (Test-Path -LiteralPath "$pc.sigame.bak") $false
$r = Invoke-PresetArgs 'pkp-si-lite.ps1' @('-Undo')
Check 'pkp second undo exit' $r.Code 3
[IO.File]::WriteAllText($pc, "[upscale]`nmode = fsr1`n")
$null = Invoke-PresetArgs 'pkp-si-lite.ps1' @()
Check 'pkp keeps FSR 1' ([IO.File]::ReadAllText($pc)) "[upscale]`nmode = fsr1`naa = off`n`n[display]`nquality_preset = laptop`nrender_scale = 75`nfps_limit = 60`nanisotropy = 4`nlod_bias = 0`nshadow_quality = default`nwindow_mode = borderless`n"
$null = Invoke-PresetArgs 'pkp-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $pk 'pkp.exe')
$r = Invoke-PresetArgs 'pkp-si-lite.ps1' @()
Check 'pkp without pkp.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_PKP_DIR

# xc2-si-lite: nxrt.ini beside xc2-launcher.exe, [upscale] render_quality = performance (weile10000/xc2-ns2-recomp render_quality.h, CONFIG.md)
$xc = Join-Path $tmp 'xc2'; $null = New-Item -ItemType Directory -Path $xc
[IO.File]::WriteAllText((Join-Path $xc 'xc2-launcher.exe'), '')
$xi = Join-Path $xc 'nxrt.ini'
$env:SIGAME_XC2_DIR = $xc
$r = Invoke-PresetArgs 'xc2-si-lite.ps1' @()
Check 'xc2 apply without nxrt.ini exit' $r.Code 2
Check 'xc2 apply without nxrt.ini writes nothing' (Test-Path -LiteralPath $xi) $false
[IO.File]::WriteAllText($xi, "; mine`n[gfx]`npresent_mode = fifo`nastc_quality = uncompressed`n[UpScale]`nrender_quality = native ; F1`nlock_render_size = 1`n[xc2]`nfps = 60`nnative_res = 1`n[dlss]`nrender_quality = keep`n")
$x0 = Get-Hash $xi
$r = Invoke-PresetArgs 'xc2-si-lite.ps1' @()
Check 'xc2 apply exit' $r.Code 0
Check 'xc2 rows changed in their sections, other lines kept' ([IO.File]::ReadAllText($xi)) "; mine`n[gfx]`npresent_mode = fifo`nastc_quality = high`n[UpScale]`nrender_quality = performance`nlock_render_size = 1`n[xc2]`nfps = 60`nnative_res = 1`n[dlss]`nrender_quality = keep`n"
Check 'xc2 says native_res wins' ([bool]($r.Out -match 'native_res = 1 wins')) $true
Check 'xc2 says what it was' ([bool]($r.Out -match 'was native')) $true
$x1 = Get-Hash $xi
$null = Invoke-PresetArgs 'xc2-si-lite.ps1' @()
Check 'xc2 apply again changes nothing' (Get-Hash $xi) $x1
$r = Invoke-PresetArgs 'xc2-si-lite.ps1' @('-Undo')
Check 'xc2 undo exit' $r.Code 0
Check 'xc2 undo gives the same bytes' (Get-Hash $xi) $x0
Check 'xc2 undo removes the backup' (Test-Path -LiteralPath "$xi.sigame.bak") $false
$r = Invoke-PresetArgs 'xc2-si-lite.ps1' @('-Undo')
Check 'xc2 second undo exit' $r.Code 3
[IO.File]::WriteAllText($xi, "[am]`r`nresolution = 1920x1080`r`n")
[IO.File]::WriteAllText((Join-Path $xc 'controls.ini'), "[display]`nastc_quality = uncompressed`n")
$r = Invoke-PresetArgs 'xc2-si-lite.ps1' @()
Check 'xc2 adds the section, CRLF kept' ([IO.File]::ReadAllText($xi)) "[am]`r`nresolution = 1920x1080`r`n`r`n[upscale]`r`nrender_quality = performance`r`n"
Check 'xc2 says the F1 texture setting is uncompressed' ([bool]($r.Out -match 'Texture compression quality is Uncompressed')) $true
$null = Invoke-PresetArgs 'xc2-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $xc 'xc2-launcher.exe')
$r = Invoke-PresetArgs 'xc2-si-lite.ps1' @()
Check 'xc2 without xc2-launcher.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_XC2_DIR

# gunvalkyrie-si-lite: gvrecomp.ini in the folder config.c gvr_data_dir picks, frame_rate 30 (wootbeer/gvrecomp README, overlay.c, renderer.c)
$gv = Join-Path $tmp 'gv'; $gp = Join-Path $tmp 'gvpref'; $null = New-Item -ItemType Directory -Path $gv
[IO.File]::WriteAllText((Join-Path $gv 'GunValkyrieRecomp.exe'), '')
$env:SIGAME_GV_DIR = $gv; $env:SIGAME_GV_PREF = $gp
$gi = Join-Path $gv 'gvrecomp.ini'
$r = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @()
Check 'gv first start exit' $r.Code 0
Check 'gv first start makes the portable.txt the game writes' (Test-Path -LiteralPath (Join-Path $gv 'portable.txt')) $true
Check 'gv first start writes the preset' ([IO.File]::ReadAllText($gi)) "# GunValkyrie Recomp settings`nrender_scale=1`nmsaa=1`ngpu_vertex=1`ngpu_fixed=1`nlsfg_multiplier=1`nframe_rate=30`n"
$r = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @('-Undo')
Check 'gv undo removes the new file and portable.txt' "$((Test-Path -LiteralPath $gi))$((Test-Path -LiteralPath (Join-Path $gv 'portable.txt')))" 'FalseFalse'
$null = New-Item -ItemType Directory -Path $gp
$gi = Join-Path $gp 'gvrecomp.ini'
[IO.File]::WriteAllText($gi, "# GunValkyrie Recomp settings`r`ngame_dir=C:\gv`r`nrender_scale=4`r`nframe_rate=60`r`nshadows=high`r`nmenu=Escape`r`n")
$g0 = Get-Hash $gi
$r = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @()
Check 'gv user folder exit' $r.Code 0
Check 'gv user folder lines replaced, others kept, CRLF kept' ([IO.File]::ReadAllText($gi)) "# GunValkyrie Recomp settings`r`ngame_dir=C:\gv`r`nrender_scale=1`r`nframe_rate=30`r`nshadows=high`r`nmenu=Escape`r`nmsaa=1`r`ngpu_vertex=1`r`ngpu_fixed=1`r`nlsfg_multiplier=1`r`n"
$g1 = Get-Hash $gi
$null = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @()
Check 'gv apply again changes nothing' (Get-Hash $gi) $g1
$r = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @('-Undo')
Check 'gv undo exit' $r.Code 0
Check 'gv undo gives the same bytes' (Get-Hash $gi) $g0
$r = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @('-Undo')
Check 'gv second undo exit' $r.Code 3
Remove-Item -LiteralPath (Join-Path $gv 'GunValkyrieRecomp.exe')
$r = Invoke-PresetArgs 'gunvalkyrie-si-lite.ps1' @()
Check 'gv without GunValkyrieRecomp.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_GV_DIR; Remove-Item Env:\SIGAME_GV_PREF

# sfneo-si-lite: options.ini next to ShiningForceNeo.exe, the README's "If the game runs slowly" list (Anyelou/ShiningForceNeo-Recomp sfn_options.cpp)
$sf = Join-Path $tmp 'sfn'; $null = New-Item -ItemType Directory -Path $sf
[IO.File]::WriteAllText((Join-Path $sf 'ShiningForceNeo.exe'), '')
$env:SIGAME_SFN_DIR = $sf
$si = Join-Path $sf 'options.ini'
$r = Invoke-PresetArgs 'sfneo-si-lite.ps1' @()
Check 'sfneo without options.ini asks for a first start' $r.Code 2
Check 'sfneo writes nothing without options.ini' (Test-Path -LiteralPath $si) $false
[IO.File]::WriteAllText($si, "; Shining Force Neo (PC) options.`ndisplay=window`nresolution=x3`nfotogramas=60`nglow=original`niso=C:\a;b.iso`n")
$s0 = Get-Hash $si
$r = Invoke-PresetArgs 'sfneo-si-lite.ps1' @()
Check 'sfneo apply exit' $r.Code 0
Check 'sfneo rows set, Spanish key rewritten, other lines kept' ([IO.File]::ReadAllText($si)) "; Shining Force Neo (PC) options.`ndisplay=window`nresolution=x1`nframe_rate=30`nglow=full`niso=C:\a;b.iso`ncontact_shading=off`n"
$s1 = Get-Hash $si
$null = Invoke-PresetArgs 'sfneo-si-lite.ps1' @()
Check 'sfneo apply again changes nothing' (Get-Hash $si) $s1
$r = Invoke-PresetArgs 'sfneo-si-lite.ps1' @('-Undo')
Check 'sfneo undo exit' $r.Code 0
Check 'sfneo undo gives the same bytes' (Get-Hash $si) $s0
$r = Invoke-PresetArgs 'sfneo-si-lite.ps1' @('-Undo')
Check 'sfneo second undo exit' $r.Code 3
Remove-Item -LiteralPath (Join-Path $sf 'ShiningForceNeo.exe')
$r = Invoke-PresetArgs 'sfneo-si-lite.ps1' @()
Check 'sfneo without ShiningForceNeo.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_SFN_DIR

# twinsnakes-si-lite: settings.ini in "user" next to mgs_snakes.exe (gminustwo/mgs-snakes mods.cpp userDir), the port's Android first-start profile
$ts = Join-Path $tmp 'ts'; $null = New-Item -ItemType Directory -Path $ts
$env:SIGAME_TS_DIR = $ts; $env:SIGAME_TS_APPDATA = Join-Path $tmp 'ts-appdata'
$r = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @()
Check 'twinsnakes without mgs_snakes.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $ts 'mgs_snakes.exe'), '')
$ti = Join-Path $ts 'user\settings.ini'
$r = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @()
Check 'twinsnakes first start exit' $r.Code 0
Check 'twinsnakes first start writes only its lines' ([IO.File]::ReadAllText($ti)) "# Twin Snakes Recomp settings`nresolution=2`nubershaders=0`nmsaa=1`nanisotropy=1`n"
$r = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @('-Undo')
Check 'twinsnakes undo of a first start exit' $r.Code 0
Check 'twinsnakes undo removes the file it made' (Test-Path -LiteralPath $ti) $false
[IO.File]::WriteAllText($ti, "# x`r`ndisc_path=C:\a=b.iso`r`nresolution=0`r`nmsaa=4`r`nfps=60`r`n")
$null = New-Item -ItemType Directory -Path (Join-Path $ts 'recompdata')
$t0 = Get-Hash $ti
$r = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @()
Check 'twinsnakes apply exit' $r.Code 0
Check 'twinsnakes rows set, CRLF and other lines kept' ([IO.File]::ReadAllText($ti)) "# x`r`ndisc_path=C:\a=b.iso`r`nresolution=2`r`nmsaa=1`r`nfps=60`r`nubershaders=0`r`nanisotropy=1`r`n"
Check 'twinsnakes RecompLauncher folder gets the lines too' (Test-Path -LiteralPath (Join-Path $ts 'recompdata\settings.ini')) $true
$t1 = Get-Hash $ti
$null = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @()
Check 'twinsnakes apply again changes nothing' (Get-Hash $ti) $t1
$r = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @('-Undo')
Check 'twinsnakes undo exit' $r.Code 0
Check 'twinsnakes undo gives the same bytes' (Get-Hash $ti) $t0
Check 'twinsnakes undo removes the RecompLauncher file it made' (Test-Path -LiteralPath (Join-Path $ts 'recompdata\settings.ini')) $false
$r = Invoke-PresetArgs 'twinsnakes-si-lite.ps1' @('-Undo')
Check 'twinsnakes second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_TS_DIR; Remove-Item Env:\SIGAME_TS_APPDATA

# rr3-si-lite: rr3_pc.ini next to rr3_pc.exe, the launcher's lowest (PythonnXD/Real-Racing-3-PC-Port config.cpp, configurator.cpp)
$rr = Join-Path $tmp 'rr3'; $null = New-Item -ItemType Directory -Path $rr
$env:SIGAME_RR3_DIR = $rr
$r = Invoke-PresetArgs 'rr3-si-lite.ps1' @()
Check 'rr3 without rr3_pc.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $rr 'rr3_pc.exe'), '')
$ri = Join-Path $rr 'rr3_pc.ini'
[IO.File]::WriteAllText($ri, "[display]`r`nvsync=true`r`n[graphics]`r`n# q`r`nquality_preset=ultra`r`nrender_scale=1.0`r`nanisotropy=16`r`nmsaa_samples=4`r`naa_mode=smaa`r`ntexture_upscale=2x_xbr`r`n")
$q0 = Get-Hash $ri
$r = Invoke-PresetArgs 'rr3-si-lite.ps1' @()
Check 'rr3 apply exit' $r.Code 0
Check 'rr3 rows set, CRLF and other lines kept' ([IO.File]::ReadAllText($ri)) "[display]`r`nvsync=true`r`n[graphics]`r`ntonemap=off`r`nsharpen=0`r`nscaling_filter=bilinear`r`nextended_draw_distance=false`r`n# q`r`nquality_preset=low`r`nrender_scale=0.75`r`nanisotropy=1`r`nmsaa_samples=0`r`naa_mode=off`r`ntexture_upscale=off`r`n"
$q1 = Get-Hash $ri
$null = Invoke-PresetArgs 'rr3-si-lite.ps1' @()
Check 'rr3 apply again changes nothing' (Get-Hash $ri) $q1
$r = Invoke-PresetArgs 'rr3-si-lite.ps1' @('-Undo')
Check 'rr3 undo exit' $r.Code 0
Check 'rr3 undo gives the same bytes' (Get-Hash $ri) $q0
$r = Invoke-PresetArgs 'rr3-si-lite.ps1' @('-Undo')
Check 'rr3 second undo exit' $r.Code 3
Remove-Item -LiteralPath $ri
$r = Invoke-PresetArgs 'rr3-si-lite.ps1' @()
Check 'rr3 without rr3_pc.ini exit' $r.Code 0
Check 'rr3 without rr3_pc.ini writes its lines' ([IO.File]::ReadAllText($ri)) "[graphics]`ntonemap=off`nsharpen=0`ntexture_upscale=off`nscaling_filter=bilinear`naa_mode=off`nextended_draw_distance=false`nmsaa_samples=0`nanisotropy=1`nrender_scale=0.75`nquality_preset=low`n"
$r = Invoke-PresetArgs 'rr3-si-lite.ps1' @('-Undo')
Check 'rr3 undo removes the file it made' (Test-Path -LiteralPath $ri) $false
Remove-Item Env:\SIGAME_RR3_DIR

# star-si-lite: "STAR settings.ini" next to STAR.exe, the port's lighter values (crow15669/STAR-Shadow-Tower-Abyss-Recomp options.cpp)
$sd = Join-Path $tmp 'star'; $null = New-Item -ItemType Directory -Path $sd
$env:SIGAME_STAR_DIR = $sd
$r = Invoke-PresetArgs 'star-si-lite.ps1' @()
Check 'star without STAR.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $sd 'STAR.exe'), '')
$si = Join-Path $sd 'STAR settings.ini'
[IO.File]::WriteAllText($si, "# n`r`ndisc_image = C:\a=b;#.iso`r`nResolution = 3`r`nfxaa = on`r`nsmooth_60fps = on`r`npreset = star`r`n")
$s0 = Get-Hash $si
$r = Invoke-PresetArgs 'star-si-lite.ps1' @()
Check 'star apply exit' $r.Code 0
Check 'star rows set, CRLF and other lines kept' ([IO.File]::ReadAllText($si)) "# n`r`ndisc_image = C:\a=b;#.iso`r`nresolution = 2`r`nfxaa = off`r`nsmooth_60fps = on`r`npreset = custom`r`nsharp_shadows = off`r`nshadow_walls = off`r`n"
$s1 = Get-Hash $si
$null = Invoke-PresetArgs 'star-si-lite.ps1' @()
Check 'star apply again changes nothing' (Get-Hash $si) $s1
$r = Invoke-PresetArgs 'star-si-lite.ps1' @('-Undo')
Check 'star undo exit' $r.Code 0
Check 'star undo gives the same bytes' (Get-Hash $si) $s0
$r = Invoke-PresetArgs 'star-si-lite.ps1' @('-Undo')
Check 'star second undo exit' $r.Code 3
Remove-Item -LiteralPath $si
$r = Invoke-PresetArgs 'star-si-lite.ps1' @()
Check 'star without its ini exit' $r.Code 0
Check 'star without its ini writes its lines' ([IO.File]::ReadAllText($si)) "# STAR settings`nresolution = 2`nfxaa = off`nsharp_shadows = off`nshadow_walls = off`npreset = custom`n"
$r = Invoke-PresetArgs 'star-si-lite.ps1' @('-Undo')
Check 'star undo removes the file it made' (Test-Path -LiteralPath $si) $false
Remove-Item Env:\SIGAME_STAR_DIR

# gr2-si-lite: settings.toml beside GhostRecon2.exe, top-level keys only (PepperBelly01/GR2-XBERecomp settings.cpp, menu.cpp)
$gd = Join-Path $tmp 'gr2'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_GR2_DIR = $gd
$r = Invoke-PresetArgs 'gr2-si-lite.ps1' @()
Check 'gr2 without GhostRecon2.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $gd 'GhostRecon2.exe'), '')
$gt = Join-Path $gd 'settings.toml'
[IO.File]::WriteAllText($gt, "display_mode = 'borderless'`nrender_percent = 100`nmsaa = 4`nvsync = true`n`n[keys]`nfire = [ 1, 0 ]`n")
$g0 = Get-Hash $gt
$r = Invoke-PresetArgs 'gr2-si-lite.ps1' @()
Check 'gr2 apply exit' $r.Code 0
Check 'gr2 keys set before the first table' ([IO.File]::ReadAllText($gt)) "display_mode = 'borderless'`nrender_percent = 75`nmsaa = 0`nvsync = true`n`nsmaa = false`nambient_occlusion = 0`ngrass_distance = 100`n[keys]`nfire = [ 1, 0 ]`n"
$g1 = Get-Hash $gt
$null = Invoke-PresetArgs 'gr2-si-lite.ps1' @()
Check 'gr2 apply again changes nothing' (Get-Hash $gt) $g1
$r = Invoke-PresetArgs 'gr2-si-lite.ps1' @('-Undo')
Check 'gr2 undo exit' $r.Code 0
Check 'gr2 undo gives the same bytes' (Get-Hash $gt) $g0
$r = Invoke-PresetArgs 'gr2-si-lite.ps1' @('-Undo')
Check 'gr2 second undo exit' $r.Code 3
Remove-Item -LiteralPath $gt
$r = Invoke-PresetArgs 'gr2-si-lite.ps1' @()
Check 'gr2 without settings.toml exit' $r.Code 0
Check 'gr2 without settings.toml writes its keys' ([IO.File]::ReadAllText($gt)) "render_percent = 75`nmsaa = 0`nsmaa = false`nambient_occlusion = 0`ngrass_distance = 100`n"
$r = Invoke-PresetArgs 'gr2-si-lite.ps1' @('-Undo')
Check 'gr2 undo removes the file it made' (Test-Path -LiteralPath $gt) $false
Remove-Item Env:\SIGAME_GR2_DIR

# 50cent-si-lite: userdata\settings.toml beside Bulletproof.exe, top-level keys only (Atecep/50Cent-Bulletproof-PC-Port settings.cpp, userdata.cpp)
$fd = Join-Path $tmp '50cent'; $null = New-Item -ItemType Directory -Path $fd
$env:SIGAME_50CENT_DIR = $fd
$r = Invoke-PresetArgs '50cent-si-lite.ps1' @()
Check '50cent without Bulletproof.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $fd 'Bulletproof.exe'), '')
$ft = Join-Path $fd 'userdata\settings.toml'
$r = Invoke-PresetArgs '50cent-si-lite.ps1' @()
Check '50cent without settings.toml exit' $r.Code 0
Check '50cent without settings.toml writes its keys' ([IO.File]::ReadAllText($ft)) "render_percent = 75`nanti_aliasing = `"off`"`nanisotropic_filtering = 0`nsharpening_percent = 0`n"
$r = Invoke-PresetArgs '50cent-si-lite.ps1' @('-Undo')
Check '50cent undo removes the file it made' (Test-Path -LiteralPath $ft) $false
[IO.File]::WriteAllText($ft, "display_mode = 'borderless'`nrender_percent = 100`nanti_aliasing = 'smaa'`nvsync = true`n`n[controls]`nfire = 1`n")
$f0 = Get-Hash $ft
$r = Invoke-PresetArgs '50cent-si-lite.ps1' @()
Check '50cent apply exit' $r.Code 0
Check '50cent keys set before the first table' ([IO.File]::ReadAllText($ft)) "display_mode = 'borderless'`nrender_percent = 75`nanti_aliasing = `"off`"`nvsync = true`n`nanisotropic_filtering = 0`nsharpening_percent = 0`n[controls]`nfire = 1`n"
$f1 = Get-Hash $ft
$null = Invoke-PresetArgs '50cent-si-lite.ps1' @()
Check '50cent apply again changes nothing' (Get-Hash $ft) $f1
$r = Invoke-PresetArgs '50cent-si-lite.ps1' @('-Undo')
Check '50cent undo exit' $r.Code 0
Check '50cent undo gives the same bytes' (Get-Hash $ft) $f0
$r = Invoke-PresetArgs '50cent-si-lite.ps1' @('-Undo')
Check '50cent second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_50CENT_DIR

# nova-si-lite: NovaData\Player\settings.ini, key = value with case (aggc01/phantasy-star-nova-recomp settings.c, overlay.cpp)
$nd = Join-Path $tmp 'nova'; $null = New-Item -ItemType Directory -Path $nd
$env:SIGAME_NOVA_DIR = $nd
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @()
Check 'nova without Phantasy Star Nova.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $nd 'Phantasy Star Nova.exe'), '')
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @()
Check 'nova without NovaData\Player exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $nd 'NovaData\Player')
$ni = Join-Path $nd 'NovaData\Player\settings.ini'
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @()
Check 'nova without settings.ini exit' $r.Code 0
Check 'nova without settings.ini writes its keys' ([IO.File]::ReadAllText($ni)) "render_scale = 1`nfsr = 0`nshadow_filter = 0`nframe_rate = 30`n"
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @('-Undo')
Check 'nova undo removes the file it made' (Test-Path -LiteralPath $ni) $false
[IO.File]::WriteAllText($ni, "# settings`r`nrender_scale = 4`r`nFSR = 9`r`nfsr = 1`r`npost_aa = 1`r`nlanguage = en`r`n")
$n0 = Get-Hash $ni
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @()
Check 'nova apply exit' $r.Code 0
Check 'nova keys set, case kept, CRLF kept' ([IO.File]::ReadAllText($ni)) "# settings`r`nrender_scale = 1`r`nFSR = 9`r`nfsr = 0`r`npost_aa = 1`r`nlanguage = en`r`nshadow_filter = 0`r`nframe_rate = 30`r`n"
$n1 = Get-Hash $ni
$null = Invoke-PresetArgs 'nova-si-lite.ps1' @()
Check 'nova apply again changes nothing' (Get-Hash $ni) $n1
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @('-Undo')
Check 'nova undo exit' $r.Code 0
Check 'nova undo gives the same bytes' (Get-Hash $ni) $n0
$r = Invoke-PresetArgs 'nova-si-lite.ps1' @('-Undo')
Check 'nova second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_NOVA_DIR

# cereza-si-lite: config\graphics.ini beside storybook-launcher.exe, or recompdata\config (Zexyen/storybook gfx_options.c, launcher/src/config.cpp)
$cz = Join-Path $tmp 'cereza'; $null = New-Item -ItemType Directory -Path $cz
$env:SIGAME_CEREZA_DIR = $cz
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @()
Check 'cereza without storybook-launcher.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $cz 'storybook-launcher.exe'), '')
$null = New-Item -ItemType Directory -Path (Join-Path $cz 'build')
[IO.File]::WriteAllText((Join-Path $cz 'build\storybook-launcher.exe'), '')
$ci = Join-Path $cz 'config\graphics.ini'
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @()
Check 'cereza without graphics.ini exit' $r.Code 0
Check 'cereza without graphics.ini writes the profile' ([IO.File]::ReadAllText($ci)) "profile = low`r`n"
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @('-Undo')
Check 'cereza undo removes the file it made' (Test-Path -LiteralPath $ci) $false
[IO.File]::WriteAllText($ci, "; graphics.ini`r`n; profile = custom | low`r`nresolution_scale = 1.6`r`n  Profile = custom  `r`nwindow = borderless`r`nprofile=custom`r`n")
$c0 = Get-Hash $ci
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @()
Check 'cereza apply exit' $r.Code 0
Check 'cereza every profile line low, comments and other keys kept' ([IO.File]::ReadAllText($ci)) "; graphics.ini`r`n; profile = custom | low`r`nresolution_scale = 1.6`r`nprofile = low`r`nwindow = borderless`r`nprofile = low`r`n"
$c1 = Get-Hash $ci
$null = Invoke-PresetArgs 'cereza-si-lite.ps1' @()
Check 'cereza apply again changes nothing' (Get-Hash $ci) $c1
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @('-Undo')
Check 'cereza undo exit' $r.Code 0
Check 'cereza undo gives the same bytes' (Get-Hash $ci) $c0
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @('-Undo')
Check 'cereza second undo exit' $r.Code 3
$null = New-Item -ItemType Directory -Path (Join-Path $cz 'recompdata\config')
$ri = Join-Path $cz 'recompdata\config\graphics.ini'
[IO.File]::WriteAllText($ri, "window = windowed`nwidth = 1280`n")
$r = Invoke-PresetArgs 'cereza-si-lite.ps1' @()
Check 'cereza RecompLauncher install exit' $r.Code 0
Check 'cereza RecompLauncher file gets the profile, LF kept' ([IO.File]::ReadAllText($ri)) "window = windowed`nwidth = 1280`nprofile = low`n"
Check 'cereza RecompLauncher install leaves config\ alone' ([IO.File]::ReadAllText($ci)) "; graphics.ini`r`n; profile = custom | low`r`nresolution_scale = 1.6`r`n  Profile = custom  `r`nwindow = borderless`r`nprofile=custom`r`n"
Remove-Item Env:\SIGAME_CEREZA_DIR

# msr-si-lite: data\graphics.json beside msr-recomp.exe and Graphics-Start.ps1 (edremix MSR HD tools/Graphics-Start.ps1, profile Original)
$md = Join-Path $tmp 'msr'; $null = New-Item -ItemType Directory -Path $md
$env:SIGAME_MSR_DIR = $md
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @()
Check 'msr without msr-recomp.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $md 'msr-recomp.exe'), '')
[IO.File]::WriteAllText((Join-Path $md 'Graphics-Start.ps1'), '')
$mj = Join-Path $md 'data\graphics.json'
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @()
Check 'msr without graphics.json exit' $r.Code 0
$o = [IO.File]::ReadAllText($mj) | ConvertFrom-Json
Check 'msr new file profile' "$($o.Profile) $($o.Aspect) $($o.Resolution)" 'Original 4:3 640x480'
Check 'msr new file switches off' "$($o.AF16) $($o.SSAA) $($o.HD) $($o.MenuHD) $($o.CarHD)" 'False False False False False'
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @('-Undo')
Check 'msr undo removes the file it made' (Test-Path -LiteralPath $mj) $false
[IO.File]::WriteAllText($mj, '{ "Profile": "Custom", broken')
$m0 = Get-Hash $mj
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @()
Check 'msr invalid json exit' $r.Code 5
Check 'msr invalid json left alone' (Get-Hash $mj) $m0
Check 'msr invalid json makes no backup' (Test-Path -LiteralPath "$mj.sigame.bak") $false
[IO.File]::WriteAllText($mj, "{`r`n    `"Profile`":  `"Quality`",`r`n    `"Aspect`":  `"16:9`",`r`n    `"Resolution`":  `"2560x1440`",`r`n    `"GPU`":  `"1`",`r`n    `"FullScreen`":  true,`r`n    `"AF16`":  true,`r`n    `"SSAA`":  true,`r`n    `"HD`":  true,`r`n    `"MenuHD`":  true,`r`n    `"CarHD`":  true,`r`n    `"TexturePath`":  `"D:/packs/msr`",`r`n    `"CheatCars`":  true,`r`n    `"Rewind`":  true`r`n}`r`n", (New-Object System.Text.UTF8Encoding($true)))
$m0 = Get-Hash $mj
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @()
Check 'msr apply exit' $r.Code 0
$o = [IO.File]::ReadAllText($mj) | ConvertFrom-Json
Check 'msr apply profile' "$($o.Profile) $($o.Aspect) $($o.Resolution)" 'Original 4:3 640x480'
Check 'msr apply switches off' "$($o.AF16) $($o.SSAA) $($o.HD) $($o.MenuHD) $($o.CarHD)" 'False False False False False'
Check 'msr apply keeps GPU, fullscreen, pack, cheats, rewind' "$($o.GPU) $($o.FullScreen) $($o.TexturePath) $($o.CheatCars) $($o.Rewind)" '1 True D:/packs/msr True True'
$b = [IO.File]::ReadAllBytes($mj)
Check 'msr apply keeps the BOM' "$($b[0]) $($b[1]) $($b[2])" '239 187 191'
$m1 = Get-Hash $mj
$null = Invoke-PresetArgs 'msr-si-lite.ps1' @()
Check 'msr apply again changes nothing' (Get-Hash $mj) $m1
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @('-Undo')
Check 'msr undo exit' $r.Code 0
Check 'msr undo gives the same bytes' (Get-Hash $mj) $m0
$r = Invoke-PresetArgs 'msr-si-lite.ps1' @('-Undo')
Check 'msr second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_MSR_DIR

# albw-si-lite: albw-settings.json beside albw.exe, graphics block (LinkFarore/ALBW-PC-Recomp albw_settings.cpp, albw_menu.cpp)
$ad = Join-Path $tmp 'albw'; $null = New-Item -ItemType Directory -Path $ad
$env:SIGAME_ALBW_DIR = $ad
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @()
Check 'albw without albw.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $ad 'albw.exe'), '')
$aj = Join-Path $ad 'albw-settings.json'
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @()
Check 'albw without settings exit' $r.Code 0
$o = [IO.File]::ReadAllText($aj) | ConvertFrom-Json
Check 'albw new file 3D resolution 1x' "$($o.graphics.auto_resolution) $($o.graphics.resolution_scale)" 'False 1'
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @('-Undo')
Check 'albw undo removes the file it made' (Test-Path -LiteralPath $aj) $false
[IO.File]::WriteAllText($aj, '{ "graphics": { broken')
$a0 = Get-Hash $aj
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @()
Check 'albw invalid json exit' $r.Code 5
Check 'albw invalid json left alone' (Get-Hash $aj) $a0
Check 'albw invalid json makes no backup' (Test-Path -LiteralPath "$aj.sigame.bak") $false
[IO.File]::WriteAllText($aj, "{`n  `"audio`": {`n    `"volume`": 0.8`n  },`n  `"controls`": {`n    `"a`": {`n      `"keys`": [`n        `"X`"`n      ],`n      `"pad`": [`n        `"A`",`n        `"B`"`n      ]`n    },`n    `"map`": {`n      `"keys`": [],`n      `"pad`": []`n    }`n  },`n  `"display`": {`n    `"fullscreen`": true,`n    `"vsync`": true`n  },`n  `"graphics`": {`n    `"async_shaders`": true,`n    `"auto_resolution`": true,`n    `"resolution_scale`": 4,`n    `"texture_filter`": 2`n  },`n  `"texture_packs`": {`n    `"enabled`": true`n  }`n}`n")
$a0 = Get-Hash $aj
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @()
Check 'albw apply exit' $r.Code 0
$o = [IO.File]::ReadAllText($aj) | ConvertFrom-Json
Check 'albw apply 3D resolution 1x' "$($o.graphics.auto_resolution) $($o.graphics.resolution_scale)" 'False 1'
Check 'albw apply keeps filter, shaders, display, packs, volume' "$($o.graphics.texture_filter) $($o.graphics.async_shaders) $($o.display.fullscreen) $($o.display.vsync) $($o.texture_packs.enabled) $($o.audio.volume)" '2 True True True True 0.8'
Check 'albw apply keeps control arrays' "$(@($o.controls.a.keys).Count) $($o.controls.a.keys) $(@($o.controls.a.pad).Count) $(@($o.controls.map.keys).Count)" '1 X 2 0'
Check 'albw apply keeps arrays as arrays' ([IO.File]::ReadAllText($aj) -match '"keys":\s+\[\s+"X"\s+\]') $true
$a1 = Get-Hash $aj
$null = Invoke-PresetArgs 'albw-si-lite.ps1' @()
Check 'albw apply again changes nothing' (Get-Hash $aj) $a1
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @('-Undo')
Check 'albw undo exit' $r.Code 0
Check 'albw undo gives the same bytes' (Get-Hash $aj) $a0
$r = Invoke-PresetArgs 'albw-si-lite.ps1' @('-Undo')
Check 'albw second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_ALBW_DIR

# gt4-si-lite: gt4.ini beside gt4pc.exe, '#' ends a line (zer0ducksgiven/Gran-Turismo-4-ReGPU src/host/settings.cpp, launcher Install.cs)
$gd = Join-Path $tmp 'gt4'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_GT4_DIR = $gd
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @()
Check 'gt4 without gt4pc.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $gd 'gt4pc.exe'), '')
$gi = Join-Path $gd 'gt4.ini'
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @()
Check 'gt4 without gt4.ini exit' $r.Code 0
Check 'gt4 new file' ([IO.File]::ReadAllText($gi)) "physics_hz = 60`r`nrender_scale = 1`r`nframe_interpolation = false`r`nui_upscale = off`r`nsettings_version = 2`r`n"
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @('-Undo')
Check 'gt4 undo removes the file it made' (Test-Path -LiteralPath $gi) $false
[IO.File]::WriteAllText($gi, "# old launcher file`r`nwidth = 1280`r`nPhysics_Hz = 60 # PS2`r`nframe_interpolation = true`r`nrender_scale = 2`r`nchase_fov = 60`r`n")
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @()
Check 'gt4 old file exit' $r.Code 0
Check 'gt4 old file reports 360 Hz (the game moves its 60 to 360)' (($r.Out -join ' ') -match 'instead of 360 Hz') $true
Check 'gt4 old file gets version 2, CRLF kept' ([IO.File]::ReadAllText($gi)) "# old launcher file`r`nwidth = 1280`r`nphysics_hz = 60`r`nframe_interpolation = false`r`nrender_scale = 1`r`nchase_fov = 60`r`nui_upscale = off`r`nsettings_version = 2`r`n"
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @('-Undo')
Check 'gt4 old file undo exit' $r.Code 0
[IO.File]::WriteAllText($gi, "settings_version = 2`nwidth = 2560`nvsync = true`nphysics_hz = 240`nrender_scale = 3`nui_upscale = 1080p`nphysics_hz=360`ndisc = D:/GT4/SCUS-97328.iso`nmemory_card = port0", (New-Object System.Text.UTF8Encoding($true)))
$g0 = Get-Hash $gi
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @()
Check 'gt4 apply exit' $r.Code 0
Check 'gt4 apply reports the last physics line' (($r.Out -join ' ') -match 'instead of 360 Hz') $true
Check 'gt4 apply sets every line, keeps the rest, LF and no end newline' ([IO.File]::ReadAllText($gi)) "settings_version = 2`nwidth = 2560`nvsync = true`nphysics_hz = 60`nrender_scale = 1`nui_upscale = off`nphysics_hz = 60`ndisc = D:/GT4/SCUS-97328.iso`nmemory_card = port0`nframe_interpolation = false"
$b = [IO.File]::ReadAllBytes($gi)
Check 'gt4 apply keeps the BOM' "$($b[0]) $($b[1]) $($b[2])" '239 187 191'
$g1 = Get-Hash $gi
$null = Invoke-PresetArgs 'gt4-si-lite.ps1' @()
Check 'gt4 apply again changes nothing' (Get-Hash $gi) $g1
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @('-Undo')
Check 'gt4 undo exit' $r.Code 0
Check 'gt4 undo gives the same bytes' (Get-Hash $gi) $g0
$r = Invoke-PresetArgs 'gt4-si-lite.ps1' @('-Undo')
Check 'gt4 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_GT4_DIR

# vj-si-lite: data\recompful.ini beside "Recompful Joe.exe", key = value, exact names (IlluminaeX/Recompful-Joe wiikit/runtime/wiiboot.cpp, overlay.inc)
$vd = Join-Path $tmp 'vj'; $null = New-Item -ItemType Directory -Path $vd
$env:SIGAME_VJ_DIR = $vd
$vjData = $env:RECOMPLAUNCHER_DATA; Remove-Item Env:\RECOMPLAUNCHER_DATA -ErrorAction SilentlyContinue
$r = Invoke-PresetArgs 'vj-si-lite.ps1' @()
Check 'vj without exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $vd 'Recompful Joe.exe'), '')
$vi = Join-Path $vd 'data\recompful.ini'
$r = Invoke-PresetArgs 'vj-si-lite.ps1' @()
Check 'vj without ini exit' $r.Code 0
Check 'vj new file' ([IO.File]::ReadAllText($vi)) "scale = 1`r`naniso = 1`r`n"
Check 'vj new file reports Auto' (($r.Out -join ' ') -match 'instead of Auto') $true
$r = Invoke-PresetArgs 'vj-si-lite.ps1' @('-Undo')
Check 'vj undo removes the file it made' (Test-Path -LiteralPath $vi) $false
[IO.File]::WriteAllText($vi, "scale = 3`r`naspect = 16:9`r`n# scale = 4`r`nfullscreen = 1`r`nScale = 2`r`naniso = 16`r`nvsync = 1`r`nfps_cap = 60`r`nscale=4`r`npad_jump = a`r`n", (New-Object System.Text.UTF8Encoding($true)))
$v0 = Get-Hash $vi
$r = Invoke-PresetArgs 'vj-si-lite.ps1' @()
Check 'vj apply exit' $r.Code 0
Check 'vj apply reports the last scale line' (($r.Out -join ' ') -match 'instead of 4x') $true
Check 'vj apply sets every exact line, keeps comments, other case and the rest' ([IO.File]::ReadAllText($vi)) "scale = 1`r`naspect = 16:9`r`n# scale = 4`r`nfullscreen = 1`r`nScale = 2`r`naniso = 1`r`nvsync = 1`r`nfps_cap = 60`r`nscale = 1`r`npad_jump = a`r`n"
$b = [IO.File]::ReadAllBytes($vi)
Check 'vj apply drops the BOM' ($b[0] -eq 0xEF) $false
$v1 = Get-Hash $vi
$null = Invoke-PresetArgs 'vj-si-lite.ps1' @()
Check 'vj apply again changes nothing' (Get-Hash $vi) $v1
$r = Invoke-PresetArgs 'vj-si-lite.ps1' @('-Undo')
Check 'vj undo exit' $r.Code 0
Check 'vj undo gives the same bytes' (Get-Hash $vi) $v0
[IO.File]::WriteAllText($vi, "scale = auto`naspect = 4:3")
$null = Invoke-PresetArgs 'vj-si-lite.ps1' @()
Check 'vj LF file, no end newline' ([IO.File]::ReadAllText($vi)) "scale = 1`naspect = 4:3`naniso = 1"
$null = Invoke-PresetArgs 'vj-si-lite.ps1' @('-Undo')
$r = Invoke-PresetArgs 'vj-si-lite.ps1' @('-Undo')
Check 'vj second undo exit' $r.Code 3
if ($vjData) { $env:RECOMPLAUNCHER_DATA = $vjData }
Remove-Item Env:\SIGAME_VJ_DIR

# basara-si-lite: user\settings.cfg and user\yukimura.ini beside bin\yukimura-core.exe, key=value exact (DateMasanaga/Basara-Yukimura-den-Win-Mac-Port launcher/win/yukimura_win_ui.cpp)
$sd = Join-Path $tmp 'basara'; $null = New-Item -ItemType Directory -Path $sd
$env:SIGAME_BASARA_DIR = $sd
$r = Invoke-PresetArgs 'basara-si-lite.ps1' @()
Check 'basara without core exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $sd 'bin')
[IO.File]::WriteAllText((Join-Path $sd 'bin\yukimura-core.exe'), '')
$sc = Join-Path $sd 'user\settings.cfg'; $si = Join-Path $sd 'user\yukimura.ini'
$r = Invoke-PresetArgs 'basara-si-lite.ps1' @()
Check 'basara without files exit' $r.Code 0
Check 'basara new settings.cfg' ([IO.File]::ReadAllText($sc)) "preset=0`nresolution=1`nfps_limit=60`naniso=2`nfsr1=1`nrcas=0`nvsync=1`nlow_mem=1`n"
Check 'basara no yukimura.ini made' (Test-Path -LiteralPath $si) $false
$r = Invoke-PresetArgs 'basara-si-lite.ps1' @('-Undo')
Check 'basara undo removes the file it made' (Test-Path -LiteralPath $sc) $false
[IO.File]::WriteAllText($sc, "game_dir=D:\Games\Basara`npreset=1`nwindow_mode=2`nresolution=3`nfps_limit=60`naniso=8`ngpu_index=-1`nlang=2`nfsr1=0`nrcas=1`nvsync=1`nlow_mem=0`nhud=0`nvibration=1`ncheats_CUSA04918=3`nPreset=2`n")
[IO.File]::WriteAllText($si, "display_mode=fullscreen`r`nrender_resolution=native`r`nvsync=1`r`nfps_limit=60`r`nanisotropy=8`r`nfsr1=0`r`nrcas=1`r`nshow_fps=0`r`ngpu_id=-1`r`nfsr1=0`r`n")
$c0 = Get-Hash $sc; $i0 = Get-Hash $si
$r = Invoke-PresetArgs 'basara-si-lite.ps1' @()
Check 'basara apply exit' $r.Code 0
Check 'basara apply reports Balanced' (($r.Out -join ' ') -match 'was Balanced') $true
Check 'basara apply settings.cfg' ([IO.File]::ReadAllText($sc)) "game_dir=D:\Games\Basara`npreset=0`nwindow_mode=2`nresolution=1`nfps_limit=60`naniso=2`ngpu_index=-1`nlang=2`nfsr1=1`nrcas=0`nvsync=1`nlow_mem=1`nhud=0`nvibration=1`ncheats_CUSA04918=3`nPreset=2`n"
Check 'basara apply yukimura.ini, CRLF kept' ([IO.File]::ReadAllText($si)) "display_mode=fullscreen`r`nrender_resolution=720p`r`nvsync=1`r`nfps_limit=60`r`nanisotropy=2`r`nfsr1=1`r`nrcas=0`r`nshow_fps=0`r`ngpu_id=-1`r`nfsr1=1`r`n"
$c1 = Get-Hash $sc; $i1 = Get-Hash $si
$null = Invoke-PresetArgs 'basara-si-lite.ps1' @()
Check 'basara apply again changes nothing' "$(Get-Hash $sc) $(Get-Hash $si)" "$c1 $i1"
$r = Invoke-PresetArgs 'basara-si-lite.ps1' @('-Undo')
Check 'basara undo exit' $r.Code 0
Check 'basara undo gives the same bytes' "$(Get-Hash $sc) $(Get-Hash $si)" "$c0 $i0"
$r = Invoke-PresetArgs 'basara-si-lite.ps1' @('-Undo')
Check 'basara second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_BASARA_DIR

# sm2-si-lite: sm2.ini beside sm2.exe and SM2Launcher.exe, name to the first space or '=' (w1284603830/WebBug2 port/loader/src/settings.cpp)
$md = Join-Path $tmp 'sm2'; $null = New-Item -ItemType Directory -Path $md
$env:SIGAME_SM2_DIR = $md
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @()
Check 'sm2 without exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $md 'sm2.exe'), ''); [IO.File]::WriteAllText((Join-Path $md 'SM2Launcher.exe'), '')
$mi = Join-Path $md 'sm2.ini'
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @()
Check 'sm2 new file exit' $r.Code 0
Check 'sm2 new file reports 1440' (($r.Out -join ' ') -match 'instead of 1440 lines') $true
Check 'sm2 new file' ([IO.File]::ReadAllText($mi)) "render = scale`r`nscale = 1.500`r`nanisotropy = 0`r`n"
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @('-Undo')
Check 'sm2 undo removes the file it made' (Test-Path -LiteralPath $mi) $false
[IO.File]::WriteAllBytes($mi, [byte[]](0xEF, 0xBB, 0xBF) + [Text.Encoding]::ASCII.GetBytes("# Spider-Man 2 PC port settings`r`ngame_language = en`r`n# render = native | scale | a height`r`nrender = 1080`r`nrender_factor = 1.00`r`nscale = 3.000`r`nfullscreen = 1`r`naa = 1`r`n# anisotropy = 8`r`nanisotropy = 16`r`nfps60 = 1`r`n"))
$m0 = Get-Hash $mi
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @()
Check 'sm2 apply reports the height' (($r.Out -join ' ') -match 'instead of 1080 lines') $true
Check 'sm2 apply, comments and CRLF kept, BOM dropped' ([IO.File]::ReadAllText($mi)) "# Spider-Man 2 PC port settings`r`ngame_language = en`r`n# render = native | scale | a height`r`nrender = scale`r`nrender_factor = 1.00`r`nscale = 1.500`r`nfullscreen = 1`r`naa = 1`r`n# anisotropy = 8`r`nanisotropy = 0`r`nfps60 = 1`r`n"
Check 'sm2 no BOM' ([IO.File]::ReadAllBytes($mi)[0]) ([byte][char]'#')
$m1 = Get-Hash $mi
$null = Invoke-PresetArgs 'sm2-si-lite.ps1' @()
Check 'sm2 apply again changes nothing' (Get-Hash $mi) $m1
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @('-Undo')
Check 'sm2 undo gives the same bytes' (Get-Hash $mi) $m0
[IO.File]::WriteAllText($mi, "render = native`nscale=2.25`nanisotropy=8")
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @()
Check 'sm2 native reported' (($r.Out -join ' ') -match 'instead of the window size') $true
Check 'sm2 LF without end newline' ([IO.File]::ReadAllText($mi)) "render = scale`nscale = 1.500`nanisotropy = 0"
$null = Invoke-PresetArgs 'sm2-si-lite.ps1' @('-Undo')
$r = Invoke-PresetArgs 'sm2-si-lite.ps1' @('-Undo')
Check 'sm2 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_SM2_DIR

# shpc-si-lite: config.cfg next to SilentHillPC.exe, key = value trimmed (keklick1337/silent-hill-pc pc_paths.h, pc_config.cpp, assets/config.cfg)
$sd = Join-Path $tmp 'shpc'; $null = New-Item -ItemType Directory -Path $sd
$env:SIGAME_SHPC_DIR = $sd
$r = Invoke-PresetArgs 'shpc-si-lite.ps1' @()
Check 'shpc without SilentHillPC.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $sd 'SilentHillPC.exe'), '')
$r = Invoke-PresetArgs 'shpc-si-lite.ps1' @()
Check 'shpc without config.cfg exit' $r.Code 2
$sc = Join-Path $sd 'config.cfg'
Check 'shpc without config.cfg writes nothing' (Test-Path -LiteralPath $sc) $false
[IO.File]::WriteAllText($sc, "# Silent Hill PC configuration`r`n# render_scale = 1.0`r`n  renderer  =  vulkan`r`nRender_Scale = 2`r`nmsaa = 8`r`n; msaa = 4`r`nwidth = 1024`r`n")
$s0 = Get-Hash $sc
$r = Invoke-PresetArgs 'shpc-si-lite.ps1' @()
Check 'shpc apply exit' $r.Code 0
Check 'shpc keys set, comments and case kept, CRLF kept' ([IO.File]::ReadAllText($sc)) "# Silent Hill PC configuration`r`n# render_scale = 1.0`r`nrenderer = gl`r`nRender_Scale = 2`r`nmsaa = 0`r`n; msaa = 4`r`nwidth = 1024`r`nrender_scale = 0.5`r`n"
$s1 = Get-Hash $sc
$null = Invoke-PresetArgs 'shpc-si-lite.ps1' @()
Check 'shpc apply again changes nothing' (Get-Hash $sc) $s1
$r = Invoke-PresetArgs 'shpc-si-lite.ps1' @('-Undo')
Check 'shpc undo exit' $r.Code 0
Check 'shpc undo gives the same bytes' (Get-Hash $sc) $s0
$r = Invoke-PresetArgs 'shpc-si-lite.ps1' @('-Undo')
Check 'shpc second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_SHPC_DIR

# otherm-si-lite: UserData\Config.toml beside MetroidOtherM.exe, keys in [video] (gminustwo/otherm-recomp runtime_config.h, settings_overlay.cpp)
$od = Join-Path $tmp 'otherm'; $null = New-Item -ItemType Directory -Path $od
$env:SIGAME_OTHERM_DIR = $od
$r = Invoke-PresetArgs 'otherm-si-lite.ps1' @()
Check 'otherm without MetroidOtherM.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $od 'MetroidOtherM.exe'), '')
$r = Invoke-PresetArgs 'otherm-si-lite.ps1' @()
Check 'otherm without Config.toml exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $od 'UserData')
$oc = Join-Path $od 'UserData\Config.toml'
Check 'otherm without Config.toml writes nothing' (Test-Path -LiteralPath $oc) $false
[IO.File]::WriteAllText($oc, "[general]`r`nlanguage = `"en`"`r`n`r`n[video]`r`nupscaler = `"off`"`r`n  anti_aliasing=`"smaa`"`r`nframe_interpolation_fps = 120`r`n# resolution_multiplier = 3`r`n`r`n[input]`r`nresolution_multiplier = 9`r`n")
$o0 = Get-Hash $oc
$r = Invoke-PresetArgs 'otherm-si-lite.ps1' @()
Check 'otherm apply exit' $r.Code 0
Check 'otherm [video] keys set, missing key added in [video], other tables and CRLF kept' ([IO.File]::ReadAllText($oc)) "[general]`r`nlanguage = `"en`"`r`n`r`n[video]`r`nupscaler = `"fsr`"`r`nanti_aliasing = `"off`"`r`nframe_interpolation_fps = 0`r`n# resolution_multiplier = 3`r`nresolution_multiplier = 1.5`r`n`r`n[input]`r`nresolution_multiplier = 9`r`n"
$o1 = Get-Hash $oc
$null = Invoke-PresetArgs 'otherm-si-lite.ps1' @()
Check 'otherm apply again changes nothing' (Get-Hash $oc) $o1
$r = Invoke-PresetArgs 'otherm-si-lite.ps1' @('-Undo')
Check 'otherm undo exit' $r.Code 0
Check 'otherm undo gives the same bytes' (Get-Hash $oc) $o0
$r = Invoke-PresetArgs 'otherm-si-lite.ps1' @('-Undo')
Check 'otherm second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_OTHERM_DIR

# regaliant-si-lite: pcsettings.txt in the settings folder (SulphurS16/Regaliant dsconfig paths.rs; pcsettings presets.rs, store.rs), portable layout
$gd = Join-Path $tmp 'regaliant'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_REGALIANT_DIR = $gd
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @()
Check 'regaliant without regaliant.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $gd 'regaliant.exe'), '')
[IO.File]::WriteAllText((Join-Path $gd 'portable.txt'), '')
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @()
Check 'regaliant without the settings folder exit' $r.Code 2
$gu = Join-Path $gd 'user'; $null = New-Item -ItemType Directory -Path $gu
$gc = Join-Path $gu 'pcsettings.txt'
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @()
Check 'regaliant apply without pcsettings.txt exit' $r.Code 0
Check 'regaliant creates pcsettings.txt with the Low preset' ([IO.File]::ReadAllText($gc)) "# PC settings (the game's SETTINGS screen, PC tab); written by the port`nSetting_PC_RenderScale = 3`nSetting_PC_GeometryDetail = 1`nSetting_PC_ShadowDistance = 3`nSetting_PC_TextureFiltering = 0`n"
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @('-Undo')
Check 'regaliant undo of a created file exit' $r.Code 0
Check 'regaliant undo removes the created file' (Test-Path -LiteralPath $gc) $false
[IO.File]::WriteAllText($gc, "# PC settings (the game's SETTINGS screen, PC tab); written by the port`r`nSetting_PC_FrameRateLimit = 2`r`n  Setting_PC_RenderScale  =  0`r`nSetting_PC_ShadowDistance = 0`r`nsetting_pc_geometrydetail = 5`r`n")
$g0 = Get-Hash $gc
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @()
Check 'regaliant apply exit' $r.Code 0
Check 'regaliant keys set, others and case kept, CRLF kept' ([IO.File]::ReadAllText($gc)) "# PC settings (the game's SETTINGS screen, PC tab); written by the port`r`nSetting_PC_FrameRateLimit = 2`r`nSetting_PC_RenderScale = 3`r`nSetting_PC_ShadowDistance = 3`r`nsetting_pc_geometrydetail = 5`r`nSetting_PC_GeometryDetail = 1`r`nSetting_PC_TextureFiltering = 0`r`n"
$g1 = Get-Hash $gc
$null = Invoke-PresetArgs 'regaliant-si-lite.ps1' @()
Check 'regaliant apply again changes nothing' (Get-Hash $gc) $g1
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @('-Undo')
Check 'regaliant undo exit' $r.Code 0
Check 'regaliant undo gives the same bytes' (Get-Hash $gc) $g0
$r = Invoke-PresetArgs 'regaliant-si-lite.ps1' @('-Undo')
Check 'regaliant second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_REGALIANT_DIR

# nierrein-si-lite: settings.json next to NieR.exe, graphics.quality (AllenWalkerED/nier-reincarnation-pc launcher main.cpp, ui/app.js)
$nd = Join-Path $tmp 'nierrein'; $null = New-Item -ItemType Directory -Path $nd
$env:SIGAME_NIERREIN_DIR = $nd
$r = Invoke-PresetArgs 'nierrein-si-lite.ps1' @()
Check 'nierrein without NieR.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $nd 'NieR.exe'), '')
$r = Invoke-PresetArgs 'nierrein-si-lite.ps1' @()
Check 'nierrein without settings.json exit' $r.Code 2
$nc = Join-Path $nd 'settings.json'
[IO.File]::WriteAllText($nc, "{`n  `"version`": 6`n}`n")
$r = Invoke-PresetArgs 'nierrein-si-lite.ps1' @()
Check 'nierrein without graphics quality exit' $r.Code 5
Check 'nierrein without graphics quality makes no backup' (Test-Path -LiteralPath "$nc.sigame.bak") $false
[IO.File]::WriteAllText($nc, "{`n  `"version`": 6,`n  `"display`": {`n    `"mode`": `"fullscreen`",`n    `"quality`": `"keep`"`n  },`n  `"graphics`": {`n    `"backend`": `"d3d11`",`n    `"quality`": `"1`",`n    `"aa`": `"fxaa`"`n  },`n  `"performance`": {`n    `"engine`": `"aot`",`n    `"fps`": `"60`"`n  }`n}`n")
$q0 = Get-Hash $nc
$r = Invoke-PresetArgs 'nierrein-si-lite.ps1' @()
Check 'nierrein apply exit' $r.Code 0
Check 'nierrein graphics quality Low, the rest kept' ([IO.File]::ReadAllText($nc)) "{`n  `"version`": 6,`n  `"display`": {`n    `"mode`": `"fullscreen`",`n    `"quality`": `"keep`"`n  },`n  `"graphics`": {`n    `"backend`": `"d3d11`",`n    `"quality`": `"4`",`n    `"aa`": `"fxaa`"`n  },`n  `"performance`": {`n    `"engine`": `"aot`",`n    `"fps`": `"60`"`n  }`n}`n"
$q1 = Get-Hash $nc
$null = Invoke-PresetArgs 'nierrein-si-lite.ps1' @()
Check 'nierrein apply again changes nothing' (Get-Hash $nc) $q1
$r = Invoke-PresetArgs 'nierrein-si-lite.ps1' @('-Undo')
Check 'nierrein undo exit' $r.Code 0
Check 'nierrein undo gives the same bytes' (Get-Hash $nc) $q0
$r = Invoke-PresetArgs 'nierrein-si-lite.ps1' @('-Undo')
Check 'nierrein second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_NIERREIN_DIR

# lm2recomp-si-lite: lm2recomp.ini in the data folder (williamlavant7-dev/LM2-Recomp runtime/paths.c, settings.c settings_load, ui/menu.mm)
$gd = Join-Path $tmp 'lm2recomp'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_LM2RECOMP_DIR = $gd
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @()
Check 'lm2recomp without lm2recomp.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $gd 'lm2recomp.exe'), '')
$gc = Join-Path $gd 'lm2recomp.ini'
[IO.File]::WriteAllText((Join-Path $gd 'larecomp.ini'), "resolution = match`n")
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @()
Check 'lm2recomp with only the older larecomp.ini exit' $r.Code 5
Check 'lm2recomp leaves larecomp.ini alone' (Test-Path -LiteralPath $gc) $false
Remove-Item -LiteralPath (Join-Path $gd 'larecomp.ini')
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @()
Check 'lm2recomp apply without lm2recomp.ini exit' $r.Code 0
Check 'lm2recomp creates lm2recomp.ini with the light values' ([IO.File]::ReadAllText($gc)) "resolution = 50%`ndynamic_resolution = 0`nantialias = off`nambient_occlusion = off`nshadows = 0.5x`n"
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @('-Undo')
Check 'lm2recomp undo of a created file exit' $r.Code 0
Check 'lm2recomp undo removes the created file' (Test-Path -LiteralPath $gc) $false
$gr = Join-Path $tmp 'lm2data'; $null = New-Item -ItemType Directory -Path $gr
[IO.File]::WriteAllText((Join-Path $gd 'data_root.txt'), "$gr`r`n")
$gc = Join-Path $gr 'lm2recomp.ini'
[IO.File]::WriteAllText($gc, "aspect = unlocked`r`nresolution = auto`r`n  antialias = smaa`r`nshadows_x = 1`r`nshadows = 4x`r`nframe_rate = 60`r`n")
$g0 = Get-Hash $gc
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @()
Check 'lm2recomp apply in the data_root.txt folder exit' $r.Code 0
Check 'lm2recomp keys set, others kept, CRLF kept' ([IO.File]::ReadAllText($gc)) "aspect = unlocked`r`nresolution = 50%`r`nantialias = off`r`nshadows_x = 1`r`nshadows = 0.5x`r`nframe_rate = 60`r`ndynamic_resolution = 0`r`nambient_occlusion = off`r`n"
Check 'lm2recomp no lm2recomp.ini beside the exe' (Test-Path -LiteralPath (Join-Path $gd 'lm2recomp.ini')) $false
$g1 = Get-Hash $gc
$null = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @()
Check 'lm2recomp apply again changes nothing' (Get-Hash $gc) $g1
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @('-Undo')
Check 'lm2recomp undo exit' $r.Code 0
Check 'lm2recomp undo gives the same bytes' (Get-Hash $gc) $g0
$r = Invoke-PresetArgs 'lm2recomp-si-lite.ps1' @('-Undo')
Check 'lm2recomp second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_LM2RECOMP_DIR

# orbitals-si-lite: the active profile's preset in launcher.json (Dimi-Sama/OrbitalsPCRecomp launcher/core.py Profiles, page_settings.py set_preset)
$od = Join-Path $tmp 'orbitals'; $null = New-Item -ItemType Directory -Path $od
$env:SIGAME_ORBITALS_DIR = $od
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
Check 'orbitals without the launcher exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $od 'Orbitals-Launcher.bat'), '')
$null = New-Item -ItemType Directory -Path (Join-Path $od 'bin')
[IO.File]::WriteAllText((Join-Path $od 'bin\runtime_win64_win32.exe'), '')
[IO.File]::WriteAllText((Join-Path $od 'portable.txt'), '')
$oa = Join-Path $od 'portable-data'; $null = New-Item -ItemType Directory -Path $oa
$oc = Join-Path $oa 'launcher.json'
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
Check 'orbitals without launcher.json exit' $r.Code 2
[IO.File]::WriteAllText($oc, "{`n  `"profiles`": {},`n  `"active`": null`n}`n")
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
Check 'orbitals without an active profile exit' $r.Code 5
$pa = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'; $pb = 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
[IO.File]::WriteAllText($oc, "{`n  `"profiles`": {`n    `"$pa`": {`n      `"name`": `"Player`",`n      `"settings`": {`n        `"fps`": `"60 (experimental)`",`n        `"gfx_preset`": `"High`",`n        `"mode`": `"TV`",`n        `"gyro_sensitivity_x`": 1.5,`n        `"wb_gpu`": null,`n        `"vsync`": false`n      }`n    },`n    `"$pb`": {`n      `"name`": `"Jo" + [char]0xEB + "l`",`n      `"settings`": {}`n    }`n  },`n  `"active`": `"$pb`",`n  `"install`": `"C:\\Games\\Orbitals`"`n}`n", (New-Object System.Text.UTF8Encoding($false)))
$o0 = Get-Hash $oc
$lf = [IO.File]::Open((Join-Path $oa '.lock'), 'OpenOrCreate', 'ReadWrite', 'ReadWrite'); $lf.Lock(0, 1)
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
$lf.Unlock(0, 1); $lf.Dispose()
Check 'orbitals while the launcher holds its lock exit' $r.Code 4
Check 'orbitals while the launcher is open changes nothing' (Get-Hash $oc) $o0
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
Check 'orbitals apply exit' $r.Code 0
$j = [IO.File]::ReadAllText($oc) | ConvertFrom-Json
Check 'orbitals active profile preset' $j.profiles.$pb.settings.gfx_preset 'Performance'
Check 'orbitals active profile 3D resolution' $j.profiles.$pb.settings.mode '1280x720'
Check 'orbitals active profile name kept' $j.profiles.$pb.name ('Jo' + [char]0xEB + 'l')
Check 'orbitals other profile preset kept' $j.profiles.$pa.settings.gfx_preset 'High'
Check 'orbitals other profile fps kept' $j.profiles.$pa.settings.fps '60 (experimental)'
Check 'orbitals other profile number kept' $j.profiles.$pa.settings.gyro_sensitivity_x 1.5
Check 'orbitals other profile null kept' ($null -eq $j.profiles.$pa.settings.wb_gpu) $true
Check 'orbitals other profile false kept' $j.profiles.$pa.settings.vsync $false
Check 'orbitals active and install kept' "$($j.active)|$($j.install)" "$pb|C:\Games\Orbitals"
$o1 = Get-Hash $oc
$null = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
Check 'orbitals apply again changes nothing' (Get-Hash $oc) $o1
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @('-Undo')
Check 'orbitals undo exit' $r.Code 0
Check 'orbitals undo gives the same bytes' (Get-Hash $oc) $o0
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @('-Undo')
Check 'orbitals second undo exit' $r.Code 3
Remove-Item -LiteralPath (Join-Path $od 'portable.txt')
$lad = $env:LOCALAPPDATA
$env:LOCALAPPDATA = Join-Path $tmp 'orblocal'
$ol = Join-Path $env:LOCALAPPDATA 'OrbitalsLauncher'; $null = New-Item -ItemType Directory -Path $ol
[IO.File]::WriteAllText((Join-Path $ol 'launcher.json'), "{`"profiles`": {`"$pa`": {`"name`": `"Player`", `"settings`": {}}}, `"active`": `"$pa`"}")
$r = Invoke-PresetArgs 'orbitals-si-lite.ps1' @()
$env:LOCALAPPDATA = $lad
Check 'orbitals apply in LOCALAPPDATA exit' $r.Code 0
Check 'orbitals LOCALAPPDATA profile preset' ([IO.File]::ReadAllText((Join-Path $ol 'launcher.json')) | ConvertFrom-Json).profiles.$pa.settings.gfx_preset 'Performance'
Check 'orbitals portable-data untouched without portable.txt' (Get-Hash $oc) $o0
Remove-Item Env:\SIGAME_ORBITALS_DIR

# uprising-si-lite: top-level keys of settings.toml (Angle-Brackets/UprisingRecompiled zakuro/src/settings.rs, lib.rs apply_hardware_kiu_defaults)
$kd = Join-Path $tmp 'uprising'; $null = New-Item -ItemType Directory -Path $kd
$env:SIGAME_UPRISING_DIR = $kd
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @()
Check 'uprising without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $kd 'uprising-recompiled.exe'), '')
[IO.File]::WriteAllText((Join-Path $kd 'portable.txt'), '')
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @()
Check 'uprising without settings.toml exit' $r.Code 2
$kp = Join-Path $kd 'portable'; $null = New-Item -ItemType Directory -Path $kp
$kc = Join-Path $kp 'settings.toml'
[IO.File]::WriteAllText($kc, "renderer = `"vulkan`"`nhardware_rasterizer = true`nresolution = 5`nfps_limit = `"fps60`"`ntexture_packs = true`nscale = 4`nvolume = 0.8`n`n[keys]`na = `"KeyK`"`n`n[hud]`npreset = `"full`"`nresolution = 9`nanisotropy = 16`n")
$k0 = Get-Hash $kc
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @()
Check 'uprising apply exit' $r.Code 0
$kt = [IO.File]::ReadAllText($kc)
Check 'uprising settings after apply' $kt "renderer = `"vulkan`"`nhardware_rasterizer = true`nresolution = 2`nfps_limit = `"fps60`"`ntexture_packs = true`nscale = 4`nvolume = 0.8`nanisotropy = 4`nframe_interpolation = false`n`n[keys]`na = `"KeyK`"`n`n[hud]`npreset = `"full`"`nresolution = 9`nanisotropy = 16`n"
$k1 = Get-Hash $kc
$null = Invoke-PresetArgs 'uprising-si-lite.ps1' @()
Check 'uprising apply again changes nothing' (Get-Hash $kc) $k1
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @('-Undo')
Check 'uprising undo exit' $r.Code 0
Check 'uprising undo gives the same bytes' (Get-Hash $kc) $k0
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @('-Undo')
Check 'uprising second undo exit' $r.Code 3
[IO.File]::WriteAllText($kc, "resolution = 2`r`nanisotropy = 4`r`nframe_interpolation = false`r`n")
$k2 = Get-Hash $kc
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @()
Check 'uprising already light exit' $r.Code 0
Check 'uprising already light keeps the bytes' (Get-Hash $kc) $k2
Check 'uprising already light makes no backup' (Test-Path -LiteralPath "$kc.sigame.bak") $false
$ke = Join-Path $tmp 'uprising2'; $null = New-Item -ItemType Directory -Path $ke
[IO.File]::WriteAllText((Join-Path $ke 'uprising-recompiled.exe'), '')
$env:SIGAME_UPRISING_DIR = $ke
$ad = $env:APPDATA
$env:APPDATA = Join-Path $tmp 'kiuroaming'
$kz = Join-Path $env:APPDATA 'zakuro'; $null = New-Item -ItemType Directory -Path $kz
[IO.File]::WriteAllText((Join-Path $kz 'settings.toml'), "resolution = 4`r`nframe_interpolation = true`r`n")
$r = Invoke-PresetArgs 'uprising-si-lite.ps1' @()
$env:APPDATA = $ad
Check 'uprising apply in APPDATA exit' $r.Code 0
Check 'uprising APPDATA settings' ([IO.File]::ReadAllText((Join-Path $kz 'settings.toml'))) "resolution = 2`r`nframe_interpolation = false`r`nanisotropy = 4`r`n"
Remove-Item Env:\SIGAME_UPRISING_DIR

# origami-si-lite: Steam Deck Performance graphics keys in user\origamirecomp.ini (gminustwo/origamirecomp runtime/settings.c settings_steam_deck_preset)
$gd = Join-Path $tmp 'origami'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_ORIGAMI_DIR = $gd
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @()
Check 'origami without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $gd 'origamirecomp.exe'), '')
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @()
Check 'origami without the ini exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $gd 'user')
$gc = Join-Path $gd 'user\origamirecomp.ini'
[IO.File]::WriteAllText($gc, "game_fps = 60`nswitch_mode = tv`nupscaler = fsr1`nfsr_sharpness = 2`nrenderer = auto`nantialias = smaa`naniso = 16`nresolution = 75%`nmods_order = a,b`n")
$g0 = Get-Hash $gc
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @()
Check 'origami apply exit' $r.Code 0
Check 'origami ini after apply' ([IO.File]::ReadAllText($gc)) "game_fps = 60`nswitch_mode = handheld`nupscaler = fsr1`nfsr_sharpness = 2`nrenderer = auto`nantialias = off`naniso = 2`nresolution = 75%`nmods_order = a,b`n"
$g1 = Get-Hash $gc
$null = Invoke-PresetArgs 'origami-si-lite.ps1' @()
Check 'origami apply again changes nothing' (Get-Hash $gc) $g1
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @('-Undo')
Check 'origami undo exit' $r.Code 0
Check 'origami undo gives the same bytes' (Get-Hash $gc) $g0
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @('-Undo')
Check 'origami second undo exit' $r.Code 3
[IO.File]::WriteAllText($gc, "volume = 1.00`r`nfullscreen = 0`r`n", (New-Object System.Text.UTF8Encoding($true)))
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @()
Check 'origami missing keys exit' $r.Code 0
$gb = [IO.File]::ReadAllBytes($gc)
Check 'origami keeps the BOM' "$($gb[0]) $($gb[1]) $($gb[2])" '239 187 191'
Check 'origami missing keys added' ([IO.File]::ReadAllText($gc)) "volume = 1.00`r`nfullscreen = 0`r`nswitch_mode = handheld`r`nantialias = off`r`naniso = 2`r`n"
Remove-Item -LiteralPath "$gc.sigame.bak"
[IO.File]::WriteAllText($gc, "switch_mode = handheld`nantialias = off`naniso = 2`n")
$g2 = Get-Hash $gc
$r = Invoke-PresetArgs 'origami-si-lite.ps1' @()
Check 'origami already light exit' $r.Code 0
Check 'origami already light keeps the bytes' (Get-Hash $gc) $g2
Check 'origami already light makes no backup' (Test-Path -LiteralPath "$gc.sigame.bak") $false
Remove-Item Env:\SIGAME_ORIGAMI_DIR

# 3dnewworld-si-lite: Steam Deck 60 fps graphics keys in 3dnewworld.ini (gminustwo/3dnew-world runtime/settings.c settings_steam_deck_preset)
$wd = Join-Path $tmp '3dnewworld'; $null = New-Item -ItemType Directory -Path $wd
$env:SIGAME_3DNEWWORLD_DIR = $wd
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $wd '3dnewworld.exe'), '')
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld without the ini exit' $r.Code 2
$wc = Join-Path $wd '3dnewworld.ini'
[IO.File]::WriteAllText($wc, "game_fps = 60`nupscaler = fsr1`nantialias = smaa`naniso = 16`nresolution = match`nmods_order = a,b`n")
$w0 = Get-Hash $wc
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld apply exit' $r.Code 0
Check '3dnewworld ini after apply' ([IO.File]::ReadAllText($wc)) "game_fps = 60`nupscaler = fsr1`nantialias = off`naniso = 2`nresolution = 75%`nmods_order = a,b`n"
$w1 = Get-Hash $wc
$null = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld apply again changes nothing' (Get-Hash $wc) $w1
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @('-Undo')
Check '3dnewworld undo exit' $r.Code 0
Check '3dnewworld undo gives the same bytes' (Get-Hash $wc) $w0
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @('-Undo')
Check '3dnewworld second undo exit' $r.Code 3
[IO.File]::WriteAllText($wc, "antialias = fxaa`r`naniso = 8`r`nresolution = 50%`r`n")
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld lighter resolution exit' $r.Code 0
Check '3dnewworld keeps a lighter resolution' ([IO.File]::ReadAllText($wc)) "antialias = off`r`naniso = 2`r`nresolution = 50%`r`n"
Remove-Item -LiteralPath "$wc.sigame.bak"
[IO.File]::WriteAllText($wc, "volume = 1.00`n")
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld missing keys added' ([IO.File]::ReadAllText($wc)) "volume = 1.00`nantialias = off`naniso = 2`nresolution = 75%`n"
Remove-Item -LiteralPath "$wc.sigame.bak"
[IO.File]::WriteAllText($wc, "antialias = off`naniso = 2`nresolution = 75%`n")
$w2 = Get-Hash $wc
$r = Invoke-PresetArgs '3dnewworld-si-lite.ps1' @()
Check '3dnewworld already light exit' $r.Code 0
Check '3dnewworld already light keeps the bytes' (Get-Hash $wc) $w2
Check '3dnewworld already light makes no backup' (Test-Path -LiteralPath "$wc.sigame.bak") $false
Remove-Item Env:\SIGAME_3DNEWWORLD_DIR

# rnc-si-lite: shadow_quality and ambient_occlusion in the save folder's settings.ini (YAPhoa/rnc-pc settings.example.ini, setup/setup.cpp paths.ini)
$rd = Join-Path $tmp 'rnc'; $null = New-Item -ItemType Directory -Path $rd
$env:SIGAME_RNC_DIR = $rd
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @()
Check 'rnc without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $rd 'rnc-pc.exe'), '')
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @()
Check 'rnc without settings.ini exit' $r.Code 2
$rr = Join-Path $rd 'settings.ini'
[IO.File]::WriteAllText($rr, "vsync=1`r`nshadow_quality=ps4`r`nambient_occlusion=1`r`n")
$rs = Join-Path $tmp 'rncsaves'; $null = New-Item -ItemType Directory -Path $rs
[IO.File]::WriteAllText((Join-Path $rd 'paths.ini'), "; Written by rnc-pc-setup.exe.`r`n[paths]`r`ngame=C:\dump`r`nsave=..\rncsaves`r`n")
$rc = Join-Path $rs 'settings.ini'
[IO.File]::WriteAllText($rc, "# comment`ndisplay_mode=borderless`nshadow_quality=high`nambient_occlusion=1`nbloom=1`nshadow_quality=ps4`n")
$r0 = Get-Hash $rc; $rr0 = Get-Hash $rr
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @()
Check 'rnc apply exit' $r.Code 0
Check 'rnc save folder settings after apply' ([IO.File]::ReadAllText($rc)) "# comment`ndisplay_mode=borderless`nshadow_quality=low`nambient_occlusion=0`nbloom=1`nshadow_quality=low`n"
Check 'rnc settings next to the exe untouched' (Get-Hash $rr) $rr0
$r1 = Get-Hash $rc
$null = Invoke-PresetArgs 'rnc-si-lite.ps1' @()
Check 'rnc apply again changes nothing' (Get-Hash $rc) $r1
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @('-Undo')
Check 'rnc undo exit' $r.Code 0
Check 'rnc undo gives the same bytes' (Get-Hash $rc) $r0
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @('-Undo')
Check 'rnc second undo exit' $r.Code 3
Remove-Item -LiteralPath $rc
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @()
Check 'rnc apply before the first start exit' $r.Code 0
Check 'rnc settings next to the exe before the first start' ([IO.File]::ReadAllText($rr)) "vsync=1`r`nshadow_quality=low`r`nambient_occlusion=0`r`n"
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @('-Undo')
Check 'rnc undo next to the exe' (Get-Hash $rr) $rr0
Remove-Item -LiteralPath (Join-Path $rd 'paths.ini')
$rds = Join-Path $rd 'save'; $null = New-Item -ItemType Directory -Path $rds
[IO.File]::WriteAllText((Join-Path $rds 'settings.ini'), "upscaler=off")
$r = Invoke-PresetArgs 'rnc-si-lite.ps1' @()
Check 'rnc default save folder' ([IO.File]::ReadAllText((Join-Path $rds 'settings.ini'))) "upscaler=off`nshadow_quality=low`nambient_occlusion=0`n"
Remove-Item Env:\SIGAME_RNC_DIR

# crisis-si-lite: resolution = 0 (ORIG) in each game's tc3_settings.ini (projectedan/CrisisLauncher tc3_quick_menu.cpp, launcher main.cpp)
$cd = Join-Path $tmp 'crisis'; $null = New-Item -ItemType Directory -Path $cd
$env:SIGAME_CRISIS_DIR = $cd
$r = Invoke-PresetArgs 'crisis-si-lite.ps1' @()
Check 'crisis without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $cd 'CrisisLauncher.exe'), '')
$r = Invoke-PresetArgs 'crisis-si-lite.ps1' @()
Check 'crisis without settings exit' $r.Code 2
$c3 = Join-Path $cd 'games\tc3'; $null = New-Item -ItemType Directory -Path $c3 -Force
$cs3 = Join-Path $c3 'tc3_settings.ini'
[IO.File]::WriteAllText($cs3, "window_mode = 1`nresolution = 1`n")
$cz = Join-Path $tmp 'czdev'; $null = New-Item -ItemType Directory -Path $cz
[IO.File]::WriteAllText((Join-Path $cd 'launcher.ini'), "# dev`r`ncz=$cz`r`n")
$csz = Join-Path $cz 'tc3_settings.ini'
[IO.File]::WriteAllText($csz, "crosshair = 1`r`nresolution = 3`r`nvsync = 1`r`nresolution = 4`r`n")
$c30 = Get-Hash $cs3; $cz0 = Get-Hash $csz
$r = Invoke-PresetArgs 'crisis-si-lite.ps1' @()
Check 'crisis apply exit' $r.Code 0
Check 'crisis tc3 after apply' ([IO.File]::ReadAllText($cs3)) "window_mode = 1`nresolution = 0`n"
Check 'crisis cz (launcher.ini folder) after apply' ([IO.File]::ReadAllText($csz)) "crosshair = 1`r`nresolution = 0`r`nvsync = 1`r`nresolution = 0`r`n"
Check 'crisis no tc2 file made' (Test-Path (Join-Path $cd 'games\tc2')) $false
$c31 = Get-Hash $cs3
$null = Invoke-PresetArgs 'crisis-si-lite.ps1' @()
Check 'crisis apply again changes nothing' (Get-Hash $cs3) $c31
$r = Invoke-PresetArgs 'crisis-si-lite.ps1' @('-Undo')
Check 'crisis undo exit' $r.Code 0
Check 'crisis undo tc3 same bytes' (Get-Hash $cs3) $c30
Check 'crisis undo cz same bytes' (Get-Hash $csz) $cz0
$r = Invoke-PresetArgs 'crisis-si-lite.ps1' @('-Undo')
Check 'crisis second undo exit' $r.Code 3
[IO.File]::WriteAllText($cs3, "size = 2")
$r = Invoke-PresetArgs 'crisis-si-lite.ps1' @()
Check 'crisis adds a missing key' ([IO.File]::ReadAllText($cs3)) "size = 2`nresolution = 0`n"
Remove-Item Env:\SIGAME_CRISIS_DIR

# p2-si-lite: internal_scale=2 in p2_config.ini beside p2is.exe / p2ep.exe and in the SDL pref folder (Saumayd/Persona2-PSP-Recomp p2_sdl_host.cpp)
$pw = Join-Path $tmp 'p2work'; $null = New-Item -ItemType Directory -Path $pw
$pp = Join-Path $tmp 'p2pref'; $null = New-Item -ItemType Directory -Path $pp
$env:SIGAME_P2_DIR = $pw; $env:SIGAME_P2_PREF = $pp
$r = Invoke-PresetArgs 'p2-si-lite.ps1' @()
Check 'p2 without a build exit' $r.Code 2
$pb = Join-Path $pw 'Games\p2is-ULUS-10584\build\bin'; $null = New-Item -ItemType Directory -Path $pb -Force
[IO.File]::WriteAllText((Join-Path $pb 'p2is.exe'), '')
$r = Invoke-PresetArgs 'p2-si-lite.ps1' @()
Check 'p2 without p2_config.ini exit' $r.Code 2
$pc = Join-Path $pb 'p2_config.ini'
[IO.File]::WriteAllText($pc, "gpu_backend=1`nhd_textures=1`nprompt_style=4`n")
$pq = Join-Path $pp 'p2_config.ini'
[IO.File]::WriteAllText($pq, "resolution_index=1`r`ninternal_scale=3`r`nframe_gen=1`r`ninternal_scale = 4`r`n")
$p0 = Get-Hash $pc; $q0 = Get-Hash $pq
$r = Invoke-PresetArgs 'p2-si-lite.ps1' @()
Check 'p2 apply exit' $r.Code 0
Check 'p2 build config after apply' ([IO.File]::ReadAllText($pc)) "gpu_backend=1`nhd_textures=1`nprompt_style=4`ninternal_scale=2`n"
Check 'p2 pref config after apply' ([IO.File]::ReadAllText($pq)) "resolution_index=1`r`ninternal_scale=2`r`nframe_gen=1`r`ninternal_scale=2`r`n"
$p1 = Get-Hash $pc
$null = Invoke-PresetArgs 'p2-si-lite.ps1' @()
Check 'p2 apply again changes nothing' (Get-Hash $pc) $p1
$r = Invoke-PresetArgs 'p2-si-lite.ps1' @('-Undo')
Check 'p2 undo exit' $r.Code 0
Check 'p2 undo build same bytes' (Get-Hash $pc) $p0
Check 'p2 undo pref same bytes' (Get-Hash $pq) $q0
$r = Invoke-PresetArgs 'p2-si-lite.ps1' @('-Undo')
Check 'p2 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_P2_DIR; Remove-Item Env:\SIGAME_P2_PREF

# gta4-si-lite: [Video] AnisotropicFiltering = 0, [Graphics] ShadowFiltering / EdgeAntiAliasing = false in config.toml (azhvibes/reliberty config_def.h)
$gd = Join-Path $tmp 'reliberty'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_GTA4_DIR = $gd
$r = Invoke-PresetArgs 'gta4-si-lite.ps1' @()
Check 'gta4 without config.toml exit' $r.Code 2
$gc = Join-Path $gd 'config.toml'
[IO.File]::WriteAllText($gc, "[System]`r`nLanguage = `"English`"`r`n`r`n[Video]`r`nResolutionScale = 1.0`r`nAnisotropicFiltering = 16`r`n`r`n[Graphics]`r`nExposureScale = 1.0`r`nEdgeAntiAliasing = true`r`nTemporalAA = false`r`n`r`n[Debug]`r`nShadowFiltering = true`r`n")
$g0 = Get-Hash $gc
$r = Invoke-PresetArgs 'gta4-si-lite.ps1' @()
Check 'gta4 apply exit' $r.Code 0
Check 'gta4 config after apply' ([IO.File]::ReadAllText($gc)) "[System]`r`nLanguage = `"English`"`r`n`r`n[Video]`r`nResolutionScale = 1.0`r`nAnisotropicFiltering = 0`r`n`r`n[Graphics]`r`nExposureScale = 1.0`r`nEdgeAntiAliasing = false`r`nTemporalAA = false`r`nShadowFiltering = false`r`n`r`n[Debug]`r`nShadowFiltering = true`r`n"
$g1 = Get-Hash $gc
$null = Invoke-PresetArgs 'gta4-si-lite.ps1' @()
Check 'gta4 apply again changes nothing' (Get-Hash $gc) $g1
$r = Invoke-PresetArgs 'gta4-si-lite.ps1' @('-Undo')
Check 'gta4 undo exit' $r.Code 0
Check 'gta4 undo same bytes' (Get-Hash $gc) $g0
$r = Invoke-PresetArgs 'gta4-si-lite.ps1' @('-Undo')
Check 'gta4 second undo exit' $r.Code 3
[IO.File]::WriteAllText($gc, "[Video]`nFPS = 60`n")
$null = Invoke-PresetArgs 'gta4-si-lite.ps1' @()
Check 'gta4 missing table added' ([IO.File]::ReadAllText($gc)) "[Video]`nFPS = 60`nAnisotropicFiltering = 0`n`n[Graphics]`nShadowFiltering = false`nEdgeAntiAliasing = false`n"
Remove-Item Env:\SIGAME_GTA4_DIR

# deadaim-si-lite: resolucao_interna=1 in config\rda.ini beside Resident Evil Dead Aim.exe (haaisexyz/dead-aim-pc-port-public win_main.c)
$dd = Join-Path $tmp 'DeadAimPort'; $null = New-Item -ItemType Directory -Path $dd
$env:SIGAME_DEADAIM_DIR = $dd
$r = Invoke-PresetArgs 'deadaim-si-lite.ps1' @()
Check 'deadaim without the launcher exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $dd 'Resident Evil Dead Aim.exe'), '')
$r = Invoke-PresetArgs 'deadaim-si-lite.ps1' @()
Check 'deadaim without rda.ini exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $dd 'config')
$dc = Join-Path $dd 'config\rda.ini'
[IO.File]::WriteAllText($dc, "disc=C:\iso\dead aim.iso`r`nresolucao_interna=auto`r`naa_renderizador=2`r`n")
$d0 = Get-Hash $dc
$r = Invoke-PresetArgs 'deadaim-si-lite.ps1' @()
Check 'deadaim apply exit' $r.Code 0
Check 'deadaim rda.ini after apply' ([IO.File]::ReadAllText($dc)) "disc=C:\iso\dead aim.iso`r`nresolucao_interna=1`r`naa_renderizador=2`r`n"
$d1 = Get-Hash $dc
$null = Invoke-PresetArgs 'deadaim-si-lite.ps1' @()
Check 'deadaim apply again changes nothing' (Get-Hash $dc) $d1
$r = Invoke-PresetArgs 'deadaim-si-lite.ps1' @('-Undo')
Check 'deadaim undo exit' $r.Code 0
Check 'deadaim undo same bytes' (Get-Hash $dc) $d0
$r = Invoke-PresetArgs 'deadaim-si-lite.ps1' @('-Undo')
Check 'deadaim second undo exit' $r.Code 3
[IO.File]::WriteAllText($dc, "disc=x.iso`n")
$null = Invoke-PresetArgs 'deadaim-si-lite.ps1' @()
Check 'deadaim missing key added' ([IO.File]::ReadAllText($dc)) "disc=x.iso`nresolucao_interna=1`n"
Remove-Item Env:\SIGAME_DEADAIM_DIR

# ttyd-si-lite: aniso = 4, resolution = 75% in user\ttydrecomp.ini beside ttydrecomp.exe (gminustwo/ttydrecomp runtime/settings.c)
$td = Join-Path $tmp 'TTYDRecomp'; $null = New-Item -ItemType Directory -Path $td
$tl = Join-Path $tmp 'ttydlocal'
$env:SIGAME_TTYD_DIR = $td
$env:SIGAME_TTYD_LOCAL = $tl
$r = Invoke-PresetArgs 'ttyd-si-lite.ps1' @()
Check 'ttyd without ttydrecomp.ini exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $td 'ttydrecomp.exe'), '')
$null = New-Item -ItemType Directory -Path (Join-Path $td 'user')
$tc = Join-Path $td 'user\ttydrecomp.ini'
[IO.File]::WriteAllText($tc, "fullscreen = 0`r`naniso = 16`r`nresolution = match`r`nupscaler = fsr1`r`n")
$t0 = Get-Hash $tc
$r = Invoke-PresetArgs 'ttyd-si-lite.ps1' @()
Check 'ttyd apply exit' $r.Code 0
Check 'ttyd ini after apply' ([IO.File]::ReadAllText($tc)) "fullscreen = 0`r`naniso = 4`r`nresolution = 75%`r`nupscaler = fsr1`r`n"
$t1 = Get-Hash $tc
$null = Invoke-PresetArgs 'ttyd-si-lite.ps1' @()
Check 'ttyd apply again changes nothing' (Get-Hash $tc) $t1
$r = Invoke-PresetArgs 'ttyd-si-lite.ps1' @('-Undo')
Check 'ttyd undo exit' $r.Code 0
Check 'ttyd undo same bytes' (Get-Hash $tc) $t0
$r = Invoke-PresetArgs 'ttyd-si-lite.ps1' @('-Undo')
Check 'ttyd second undo exit' $r.Code 3
$null = New-Item -ItemType Directory -Path (Join-Path $tl 'user') -Force
$lc = Join-Path $tl 'user\ttydrecomp.ini'
[IO.File]::WriteAllText($lc, "fullscreen = 1`n")
[IO.File]::WriteAllText($tc, "aniso = 8`n")
$r = Invoke-PresetArgs 'ttyd-si-lite.ps1' @()
Check 'ttyd both files exit' $r.Code 0
Check 'ttyd launcher ini keys added' ([IO.File]::ReadAllText($lc)) "fullscreen = 1`naniso = 4`nresolution = 75%`n"
Check 'ttyd exe ini' ([IO.File]::ReadAllText($tc)) "aniso = 4`nresolution = 75%`n"
Remove-Item Env:\SIGAME_TTYD_DIR
Remove-Item Env:\SIGAME_TTYD_LOCAL

# mhxx-si-lite: [Graphics] RenderScale = 50, Shadows = off in mh4u-app.ini beside MHXX.exe (khorne-hub/xx-native app_settings.h)
$md = Join-Path $tmp 'MHXX'; $null = New-Item -ItemType Directory -Path $md
$env:SIGAME_MHXX_DIR = $md
$r = Invoke-PresetArgs 'mhxx-si-lite.ps1' @()
Check 'mhxx without mh4u-app.ini exit' $r.Code 2
$mc = Join-Path $md 'mh4u-app.ini'
[IO.File]::WriteAllText($mc, "# MHXX`r`n[Graphics]`r`nRenderScale = 100`r`nVSync = on`r`n`r`n[Audio]`r`nVolume = 80`r`n")
$m0 = Get-Hash $mc
$r = Invoke-PresetArgs 'mhxx-si-lite.ps1' @()
Check 'mhxx apply exit' $r.Code 0
Check 'mhxx ini after apply' ([IO.File]::ReadAllText($mc)) "# MHXX`r`n[Graphics]`r`nRenderScale = 50`r`nVSync = on`r`nShadows = off`r`n`r`n[Audio]`r`nVolume = 80`r`n"
$m1 = Get-Hash $mc
$null = Invoke-PresetArgs 'mhxx-si-lite.ps1' @()
Check 'mhxx apply again changes nothing' (Get-Hash $mc) $m1
$r = Invoke-PresetArgs 'mhxx-si-lite.ps1' @('-Undo')
Check 'mhxx undo exit' $r.Code 0
Check 'mhxx undo same bytes' (Get-Hash $mc) $m0
$r = Invoke-PresetArgs 'mhxx-si-lite.ps1' @('-Undo')
Check 'mhxx second undo exit' $r.Code 3
[IO.File]::WriteAllText($mc, "[Audio]`nVolume = 80`n")
$null = Invoke-PresetArgs 'mhxx-si-lite.ps1' @()
Check 'mhxx missing section added' ([IO.File]::ReadAllText($mc)) "[Audio]`nVolume = 80`n`n[Graphics]`nRenderScale = 50`nShadows = off`n"
Remove-Item Env:\SIGAME_MHXX_DIR

# doa-si-lite: render = 720, shadow = 2 in hayabusa.ini beside the DOA PC launcher (akirahayabusa DOA port settings.cpp)
$dd = Join-Path $tmp 'DOA'; $null = New-Item -ItemType Directory -Path $dd
$env:SIGAME_DOA_DIR = $dd
$r = Invoke-PresetArgs 'doa-si-lite.ps1' @()
Check 'doa without hayabusa.ini exit' $r.Code 2
$dc = Join-Path $dd 'hayabusa.ini'
[IO.File]::WriteAllText($dc, "render = scale`r`nrender_factor = 1.00`r`nscale = 3.000`r`naa = 1`r`nshadow = 4`r`nvsync = 1`r`n")
$d0 = Get-Hash $dc
$r = Invoke-PresetArgs 'doa-si-lite.ps1' @()
Check 'doa apply exit' $r.Code 0
Check 'doa ini after apply' ([IO.File]::ReadAllText($dc)) "render = 720`r`nrender_factor = 1.00`r`nscale = 3.000`r`naa = 1`r`nshadow = 2`r`nvsync = 1`r`n"
$d1 = Get-Hash $dc
$null = Invoke-PresetArgs 'doa-si-lite.ps1' @()
Check 'doa apply again changes nothing' (Get-Hash $dc) $d1
$r = Invoke-PresetArgs 'doa-si-lite.ps1' @('-Undo')
Check 'doa undo exit' $r.Code 0
Check 'doa undo same bytes' (Get-Hash $dc) $d0
$r = Invoke-PresetArgs 'doa-si-lite.ps1' @('-Undo')
Check 'doa second undo exit' $r.Code 3
[IO.File]::WriteAllText($dc, "fps = 60`n")
$null = Invoke-PresetArgs 'doa-si-lite.ps1' @()
Check 'doa missing keys added' ([IO.File]::ReadAllText($dc)) "fps = 60`nrender = 720`nshadow = 2`n"
Remove-Item Env:\SIGAME_DOA_DIR

# sonic4-si-lite: [global_graphics] Performance preset lines in launcher_config.toml (Sonic 4 Recompiled launcher/src/config.rs)
$sd = Join-Path $tmp 'Sonic4'; $null = New-Item -ItemType Directory -Path $sd
$env:SIGAME_SONIC4_DIR = $sd
$r = Invoke-PresetArgs 'sonic4-si-lite.ps1' @()
Check 'sonic4 without launcher_config.toml exit' $r.Code 2
$sc = Join-Path $sd 'launcher_config.toml'
[IO.File]::WriteAllText($sc, "selected_title_id = `"NPEB00153`"`r`n`r`n[global_graphics]`r`npreset = `"Balanced`"`r`nwidth = 1920`r`nheight = 1080`r`nanisotropic_filter = 4`r`n`r`n[global_audio]`r`nenabled = true`r`n")
$s0 = Get-Hash $sc
$r = Invoke-PresetArgs 'sonic4-si-lite.ps1' @()
Check 'sonic4 apply exit' $r.Code 0
Check 'sonic4 toml after apply' ([IO.File]::ReadAllText($sc)) "selected_title_id = `"NPEB00153`"`r`n`r`n[global_graphics]`r`npreset = `"Performance`"`r`nwidth = 1280`r`nheight = 720`r`nanisotropic_filter = 0`r`nps3_video_res = `"P720`"`r`n`r`n[global_audio]`r`nenabled = true`r`n"
$s1 = Get-Hash $sc
$null = Invoke-PresetArgs 'sonic4-si-lite.ps1' @()
Check 'sonic4 apply again changes nothing' (Get-Hash $sc) $s1
$r = Invoke-PresetArgs 'sonic4-si-lite.ps1' @('-Undo')
Check 'sonic4 undo exit' $r.Code 0
Check 'sonic4 undo same bytes' (Get-Hash $sc) $s0
$r = Invoke-PresetArgs 'sonic4-si-lite.ps1' @('-Undo')
Check 'sonic4 second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_SONIC4_DIR

# segagt-si-lite: [graphics] lines in settings.ini beside the exe (Sega GT Online settings.defaults.ini)
$gd = Join-Path $tmp 'SegaGT'; $null = New-Item -ItemType Directory -Path $gd
$env:SIGAME_SEGAGT_DIR = $gd
$r = Invoke-PresetArgs 'segagt-si-lite.ps1' @()
Check 'segagt without settings.ini exit' $r.Code 2
$gc = Join-Path $gd 'settings.ini'
[IO.File]::WriteAllText($gc, "[game]`r`nskip_intro = true`r`n`r`n[graphics]`r`n; Internal 3D render resolution`r`nresolution_multiplier = 5`r`nhdr = true`r`nmotion_blur = true`r`nssr = true`r`nupscaler = fsr`r`n`r`n[wheel]`r`nenabled = false`r`n")
$g0 = Get-Hash $gc
$r = Invoke-PresetArgs 'segagt-si-lite.ps1' @()
Check 'segagt apply exit' $r.Code 0
Check 'segagt ini after apply' ([IO.File]::ReadAllText($gc)) "[game]`r`nskip_intro = true`r`n`r`n[graphics]`r`n; Internal 3D render resolution`r`nresolution_multiplier = 2`r`nhdr = false`r`nmotion_blur = false`r`nssr = false`r`nupscaler = fsr`r`ndepth_of_field = false`r`nscreen_space_lighting = false`r`nvolumetric_lighting = false`r`n`r`n[wheel]`r`nenabled = false`r`n"
$g1 = Get-Hash $gc
$null = Invoke-PresetArgs 'segagt-si-lite.ps1' @()
Check 'segagt apply again changes nothing' (Get-Hash $gc) $g1
$r = Invoke-PresetArgs 'segagt-si-lite.ps1' @('-Undo')
Check 'segagt undo exit' $r.Code 0
Check 'segagt undo same bytes' (Get-Hash $gc) $g0
$r = Invoke-PresetArgs 'segagt-si-lite.ps1' @('-Undo')
Check 'segagt second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_SEGAGT_DIR

# dw8xl-si-lite: engine_fps and depth_of_field in UserData\dw8xl.ini (DW8XL PC Port sanctuary_settings.cpp)
$wd = Join-Path $tmp 'DW8XL'; $null = New-Item -ItemType Directory -Path $wd
$env:SIGAME_DW8XL_DIR = $wd
$r = Invoke-PresetArgs 'dw8xl-si-lite.ps1' @()
Check 'dw8xl without dw8xl.ini exit' $r.Code 2
$wc = Join-Path $wd 'dw8xl.ini'
[IO.File]::WriteAllText($wc, "temporal_aa=off`npreset=0`ndisplay_mode=borderless`nrender_resolution=native`nengine_fps=120`nsplit_submit=1`n")
$w0 = Get-Hash $wc
$r = Invoke-PresetArgs 'dw8xl-si-lite.ps1' @()
Check 'dw8xl apply exit' $r.Code 0
Check 'dw8xl ini after apply' ([IO.File]::ReadAllText($wc)) "temporal_aa=off`npreset=0`ndisplay_mode=borderless`nrender_resolution=native`nengine_fps=60`nsplit_submit=1`ndepth_of_field=0`n"
$w1 = Get-Hash $wc
$null = Invoke-PresetArgs 'dw8xl-si-lite.ps1' @()
Check 'dw8xl apply again changes nothing' (Get-Hash $wc) $w1
$r = Invoke-PresetArgs 'dw8xl-si-lite.ps1' @('-Undo')
Check 'dw8xl undo exit' $r.Code 0
Check 'dw8xl undo same bytes' (Get-Hash $wc) $w0
$r = Invoke-PresetArgs 'dw8xl-si-lite.ps1' @('-Undo')
Check 'dw8xl second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_DW8XL_DIR

# msae-si-lite: four values in launcher_config.json beside MotorStormLauncher.exe (MotorStorm AE PS2 Recomp LauncherConfig.cs)
$md = Join-Path $tmp 'MSAE'; $null = New-Item -ItemType Directory -Path $md
$env:SIGAME_MSAE_DIR = $md
$r = Invoke-PresetArgs 'msae-si-lite.ps1' @()
Check 'msae without launcher_config.json exit' $r.Code 2
$mc = Join-Path $md 'launcher_config.json'
[IO.File]::WriteAllText($mc, "{`r`n  `"isoPath`": `"D:/Games/MSAE.iso`",`r`n  `"fpsCap`": `"60`",`r`n  `"resScale`": 2,`r`n  `"anisoEnabled`": true,`r`n  `"anisoLevel`": 16,`r`n  `"gfxEnhance`": true,`r`n  `"customMusicMode`": `"mix`"`r`n}")
$m0 = Get-Hash $mc
$r = Invoke-PresetArgs 'msae-si-lite.ps1' @()
Check 'msae apply exit' $r.Code 0
Check 'msae json after apply' ([IO.File]::ReadAllText($mc)) "{`r`n  `"hqReflections`": false,`r`n  `"isoPath`": `"D:/Games/MSAE.iso`",`r`n  `"fpsCap`": `"60`",`r`n  `"resScale`": 1,`r`n  `"anisoEnabled`": false,`r`n  `"anisoLevel`": 16,`r`n  `"gfxEnhance`": false,`r`n  `"customMusicMode`": `"mix`"`r`n}"
Check 'msae json parses' ([string]((Get-Content -LiteralPath $mc -Raw | ConvertFrom-Json).resScale)) '1'
$m1 = Get-Hash $mc
$null = Invoke-PresetArgs 'msae-si-lite.ps1' @()
Check 'msae apply again changes nothing' (Get-Hash $mc) $m1
$r = Invoke-PresetArgs 'msae-si-lite.ps1' @('-Undo')
Check 'msae undo exit' $r.Code 0
Check 'msae undo same bytes' (Get-Hash $mc) $m0
$r = Invoke-PresetArgs 'msae-si-lite.ps1' @('-Undo')
Check 'msae second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_MSAE_DIR

# blacklist-si-lite: [Display] lines of the F1 preset Low in settings.ini (Project Blacklist 360 settings.cpp / overlay.cpp)
$bd = Join-Path $tmp 'BlacklistRecomp'; $null = New-Item -ItemType Directory -Path $bd
$env:SIGAME_BLACKLIST_DIR = $bd
$r = Invoke-PresetArgs 'blacklist-si-lite.ps1' @()
Check 'blacklist without settings.ini exit' $r.Code 2
$bc = Join-Path $bd 'settings.ini'
[IO.File]::WriteAllText($bc, "[Input]`r`nMouseDPI=1600`r`n`r`n[Display]`r`nScale=2`r`nFrameRate=60`r`nshadowquality=High`r`n`r`n[Audio]`r`nVolume=80`r`n")
$b0 = Get-Hash $bc
$r = Invoke-PresetArgs 'blacklist-si-lite.ps1' @()
Check 'blacklist apply exit' $r.Code 0
Check 'blacklist ini after apply' ([IO.File]::ReadAllText($bc)) "[Input]`r`nMouseDPI=1600`r`n`r`n[Display]`r`nScale=1`r`nFrameRate=60`r`nShadowQuality=Low`r`nUpscaling=Off`r`nHaze=0`r`nAntiAliasing=Off`r`nAnisotropy=1`r`nSharpening=0`r`n`r`n[Audio]`r`nVolume=80`r`n"
$b1 = Get-Hash $bc
$null = Invoke-PresetArgs 'blacklist-si-lite.ps1' @()
Check 'blacklist apply again changes nothing' (Get-Hash $bc) $b1
$r = Invoke-PresetArgs 'blacklist-si-lite.ps1' @('-Undo')
Check 'blacklist undo exit' $r.Code 0
Check 'blacklist undo same bytes' (Get-Hash $bc) $b0
$r = Invoke-PresetArgs 'blacklist-si-lite.ps1' @('-Undo')
Check 'blacklist second undo exit' $r.Code 3
Remove-Item Env:\SIGAME_BLACKLIST_DIR

# xc1de-si-lite: nxrt.ini beside xc1de_boot.exe, [upscale] render_quality = performance (MorpheusCode117/xc1de-ns2-recomp render_quality.h, keys.tsv)
$xd = Join-Path $tmp 'xc1de'; $null = New-Item -ItemType Directory -Path $xd
[IO.File]::WriteAllText((Join-Path $xd 'xc1de_boot.exe'), '')
$xi = Join-Path $xd 'nxrt.ini'
$env:SIGAME_XC1DE_DIR = $xd
$r = Invoke-PresetArgs 'xc1de-si-lite.ps1' @()
Check 'xc1de apply without nxrt.ini exit' $r.Code 2
Check 'xc1de apply without nxrt.ini writes nothing' (Test-Path -LiteralPath $xi) $false
[IO.File]::WriteAllText($xi, "; mine`n[gfx]`npresent_mode = fifo`nastc_quality = uncompressed`n[UpScale]`nrender_quality = native ; F1`nlock_render_size = 1`n[xc1de]`nfps = 60`nnative_res = 1`n[dlss]`nrender_quality = keep`n")
$x0 = Get-Hash $xi
$r = Invoke-PresetArgs 'xc1de-si-lite.ps1' @()
Check 'xc1de apply exit' $r.Code 0
Check 'xc1de rows changed in their sections, other lines kept' ([IO.File]::ReadAllText($xi)) "; mine`n[gfx]`npresent_mode = fifo`nastc_quality = high`n[UpScale]`nrender_quality = performance`nlock_render_size = 1`n[xc1de]`nfps = 60`nnative_res = 1`n[dlss]`nrender_quality = keep`n"
Check 'xc1de says native_res wins' ([bool]($r.Out -match 'native_res = 1 wins')) $true
Check 'xc1de says what it was' ([bool]($r.Out -match 'was native')) $true
$x1 = Get-Hash $xi
$null = Invoke-PresetArgs 'xc1de-si-lite.ps1' @()
Check 'xc1de apply again changes nothing' (Get-Hash $xi) $x1
$r = Invoke-PresetArgs 'xc1de-si-lite.ps1' @('-Undo')
Check 'xc1de undo exit' $r.Code 0
Check 'xc1de undo gives the same bytes' (Get-Hash $xi) $x0
Check 'xc1de undo removes the backup' (Test-Path -LiteralPath "$xi.sigame.bak") $false
$r = Invoke-PresetArgs 'xc1de-si-lite.ps1' @('-Undo')
Check 'xc1de second undo exit' $r.Code 3
[IO.File]::WriteAllText($xi, "[am]`r`nresolution = 1920x1080`r`n")
[IO.File]::WriteAllText((Join-Path $xd 'controls.ini'), "[display]`nastc_quality = uncompressed`n")
$r = Invoke-PresetArgs 'xc1de-si-lite.ps1' @()
Check 'xc1de adds the section, CRLF kept' ([IO.File]::ReadAllText($xi)) "[am]`r`nresolution = 1920x1080`r`n`r`n[upscale]`r`nrender_quality = performance`r`n"
Check 'xc1de says the F1 texture setting is uncompressed' ([bool]($r.Out -match 'Texture compression quality is Uncompressed')) $true
$null = Invoke-PresetArgs 'xc1de-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $xd 'xc1de_boot.exe')
$r = Invoke-PresetArgs 'xc1de-si-lite.ps1' @()
Check 'xc1de without xc1de_boot.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_XC1DE_DIR

# nfs3-si-lite: USER\port.txt beside the port's nfs3.exe, resolution/antialias/anisotropy (Buyukcaglar/NFS3 src/runtime/core.c, src/platform/pc/gfx_gl.c)
$nd = Join-Path $tmp 'nfs3'; $null = New-Item -ItemType Directory -Path (Join-Path $nd 'USER')
[IO.File]::WriteAllText((Join-Path $nd 'nfs3.exe'), '')
$np = Join-Path $nd 'USER\port.txt'
$env:SIGAME_NFS3_DIR = $nd
$r = Invoke-PresetArgs 'nfs3-si-lite.ps1' @()
Check 'nfs3 apply without port.txt exit' $r.Code 2
Check 'nfs3 apply without port.txt writes nothing' (Test-Path -LiteralPath $np) $false
[IO.File]::WriteAllText($np, "# Race resolution: auto or WIDTHxHEIGHT`nresolution = auto`n`n# antialias = 8`nantialias = 4`nmipmaps = 1`nanisotropy = 16`nrumble = high`n  antialias=8`n")
$n0 = Get-Hash $np
$r = Invoke-PresetArgs 'nfs3-si-lite.ps1' @()
Check 'nfs3 apply exit' $r.Code 0
Check 'nfs3 keys changed on their lines, comments and other lines kept' ([IO.File]::ReadAllText($np)) "# Race resolution: auto or WIDTHxHEIGHT`nresolution = 1280x720`n`n# antialias = 8`nantialias = 0`nmipmaps = 1`nanisotropy = 1`nrumble = high`nantialias = 0`n"
Check 'nfs3 says what the resolution was' ([bool]($r.Out -match 'was auto')) $true
$n1 = Get-Hash $np
$null = Invoke-PresetArgs 'nfs3-si-lite.ps1' @()
Check 'nfs3 apply again changes nothing' (Get-Hash $np) $n1
$r = Invoke-PresetArgs 'nfs3-si-lite.ps1' @('-Undo')
Check 'nfs3 undo exit' $r.Code 0
Check 'nfs3 undo gives the same bytes' (Get-Hash $np) $n0
Check 'nfs3 undo removes the backup' (Test-Path -LiteralPath "$np.sigame.bak") $false
$r = Invoke-PresetArgs 'nfs3-si-lite.ps1' @('-Undo')
Check 'nfs3 second undo exit' $r.Code 3
[IO.File]::WriteAllText($np, "rumble = low`r`nresolution = 1920x1080`r`n")
$r = Invoke-PresetArgs 'nfs3-si-lite.ps1' @()
Check 'nfs3 adds missing keys at the end, CRLF kept' ([IO.File]::ReadAllText($np)) "rumble = low`r`nresolution = 1280x720`r`nantialias = 0`r`nanisotropy = 1`r`n"
Check 'nfs3 says the old set size' ([bool]($r.Out -match 'was 1920x1080')) $true
$null = Invoke-PresetArgs 'nfs3-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $nd 'nfs3.exe')
$r = Invoke-PresetArgs 'nfs3-si-lite.ps1' @()
Check 'nfs3 without nfs3.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_NFS3_DIR

# defjam-si-lite: launcher.cfg beside DefJamLauncher.exe, scale=3 sharp=2 (mechplaysgames/Def-Jam-Vendetta-Remix-Public tools/launcher/launcher.cpp applyHandheld)
$dd = Join-Path $tmp 'defjam'; $null = New-Item -ItemType Directory -Path $dd
[IO.File]::WriteAllText((Join-Path $dd 'DefJamLauncher.exe'), '')
[IO.File]::WriteAllText((Join-Path $dd 'ps2EntryRunner.exe'), '')
$dc = Join-Path $dd 'launcher.cfg'
$env:SIGAME_DEFJAM_DIR = $dd
$r = Invoke-PresetArgs 'defjam-si-lite.ps1' @()
Check 'defjam apply without launcher.cfg exit' $r.Code 2
Check 'defjam apply without launcher.cfg writes nothing' (Test-Path -LiteralPath $dc) $false
[IO.File]::WriteAllText($dc, "scale=10`nfullscreen=1`naspect=1`nrenderer=0`nperf=0`nsharp=3`ntexhd=1`nsfxvol=100`n")
$d0 = Get-Hash $dc
$r = Invoke-PresetArgs 'defjam-si-lite.ps1' @()
Check 'defjam apply exit' $r.Code 0
Check 'defjam rows changed, other lines kept' ([IO.File]::ReadAllText($dc)) "scale=3`nfullscreen=1`naspect=1`nrenderer=0`nperf=0`nsharp=2`ntexhd=1`nsfxvol=100`n"
Check 'defjam says what the scale was' ([bool]($r.Out -match 'was 10')) $true
Check 'defjam no software note with the GPU renderer' ([bool]($r.Out -match 'Software')) $false
$d1 = Get-Hash $dc
$null = Invoke-PresetArgs 'defjam-si-lite.ps1' @()
Check 'defjam apply again changes nothing' (Get-Hash $dc) $d1
$r = Invoke-PresetArgs 'defjam-si-lite.ps1' @('-Undo')
Check 'defjam undo exit' $r.Code 0
Check 'defjam undo gives the same bytes' (Get-Hash $dc) $d0
Check 'defjam undo removes the backup' (Test-Path -LiteralPath "$dc.sigame.bak") $false
$r = Invoke-PresetArgs 'defjam-si-lite.ps1' @('-Undo')
Check 'defjam second undo exit' $r.Code 3
[IO.File]::WriteAllText($dc, "renderer=1`r`nscale=8`r`n")
$r = Invoke-PresetArgs 'defjam-si-lite.ps1' @()
Check 'defjam adds the missing row, CRLF kept' ([IO.File]::ReadAllText($dc)) "renderer=1`r`nscale=3`r`nsharp=2`r`n"
Check 'defjam says the software renderer ignores the scale' ([bool]($r.Out -match 'renderer is Software')) $true
$null = Invoke-PresetArgs 'defjam-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $dd 'ps2EntryRunner.exe')
$r = Invoke-PresetArgs 'defjam-si-lite.ps1' @()
Check 'defjam without ps2EntryRunner.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_DEFJAM_DIR

# pso3-si-lite: caelum.ini next to Caelum.exe, [video] internal_scale=1 unlock_fps=2 (theanine3D/Caelum caelum/gfx/pso_launcher.cpp)
$pd = Join-Path $tmp 'caelum'; $null = New-Item -ItemType Directory -Path $pd
[IO.File]::WriteAllText((Join-Path $pd 'Caelum.exe'), '')
$pc = Join-Path $pd 'caelum.ini'
$env:SIGAME_PSO3_DIR = $pd
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @()
Check 'pso3 apply without caelum.ini exit' $r.Code 2
Check 'pso3 apply without caelum.ini writes nothing' (Test-Path -LiteralPath $pc) $false
[IO.File]::WriteAllText($pc, "; PSO Episode III recomp settings.`r`n`r`n[general]`r`ndisc=G:\PSO.gcm`r`n`r`n[video]`r`nunlock_fps=1`r`n; internal_scale=8`r`ninternal_scale=0`r`nmsaa=0`r`n`r`n[input]`r`nkey.A=27`r`n")
$p0 = Get-Hash $pc
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @()
Check 'pso3 apply exit' $r.Code 0
Check 'pso3 rows changed in [video], comments and other lines kept' ([IO.File]::ReadAllText($pc)) "; PSO Episode III recomp settings.`r`n`r`n[general]`r`ndisc=G:\PSO.gcm`r`n`r`n[video]`r`nunlock_fps=2`r`n; internal_scale=8`r`ninternal_scale=1`r`nmsaa=0`r`n`r`n[input]`r`nkey.A=27`r`n"
Check 'pso3 says what it was' ([bool]($r.Out -match 'was Auto')) $true
$p1 = Get-Hash $pc
$null = Invoke-PresetArgs 'pso3-si-lite.ps1' @()
Check 'pso3 apply again changes nothing' (Get-Hash $pc) $p1
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @('-Undo')
Check 'pso3 undo exit' $r.Code 0
Check 'pso3 undo gives the same bytes' (Get-Hash $pc) $p0
Check 'pso3 undo removes the backup' (Test-Path -LiteralPath "$pc.sigame.bak") $false
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @('-Undo')
Check 'pso3 second undo exit' $r.Code 3
[IO.File]::WriteAllText($pc, "[general]`ndisc=x.iso`n[audio]`ninternal_scale=6`n")
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @()
Check 'pso3 adds [video], other sections untouched' ([IO.File]::ReadAllText($pc)) "[general]`ndisc=x.iso`n[audio]`ninternal_scale=6`n`n[video]`ninternal_scale=1`nunlock_fps=2`n"
$null = Invoke-PresetArgs 'pso3-si-lite.ps1' @('-Undo')
[IO.File]::WriteAllText($pc, "[video]`ninternal_scale=4`n")
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @()
Check 'pso3 adds the missing row in its section' ([IO.File]::ReadAllText($pc)) "[video]`ninternal_scale=1`nunlock_fps=2`n"
Check 'pso3 says the old scale' ([bool]($r.Out -match 'was 4x')) $true
$null = Invoke-PresetArgs 'pso3-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $pd 'Caelum.exe')
$r = Invoke-PresetArgs 'pso3-si-lite.ps1' @()
Check 'pso3 without Caelum.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_PSO3_DIR

# sw5-si-lite: sakurawars5.ini next to sakurawars5.exe, render_scale=1 (johnnydcat/sakura-wars-v-pc-port docs/options.md)
$sd = Join-Path $tmp 'sw5'; $null = New-Item -ItemType Directory -Path $sd
[IO.File]::WriteAllText((Join-Path $sd 'sakurawars5.exe'), '')
$sc = Join-Path $sd 'sakurawars5.ini'
$env:SIGAME_SW5_DIR = $sd
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @()
Check 'sw5 apply without ini exit' $r.Code 2
Check 'sw5 apply without ini writes nothing' (Test-Path -LiteralPath $sc) $false
[IO.File]::WriteAllText($sc, "data=D:\SW5\data`r`ndata_version=us`r`n# render_scale=6`r`nfullscreen=1`r`nrender_scale=auto`r`nbackend=d3d11`r`n")
$s0 = Get-Hash $sc
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @()
Check 'sw5 apply exit' $r.Code 0
Check 'sw5 row changed, comment and other lines kept' ([IO.File]::ReadAllText($sc)) "data=D:\SW5\data`r`ndata_version=us`r`n# render_scale=6`r`nfullscreen=1`r`nrender_scale=1`r`nbackend=d3d11`r`n"
Check 'sw5 says what it was' ([bool]($r.Out -match 'was Automatic')) $true
$s1 = Get-Hash $sc
$null = Invoke-PresetArgs 'sw5-si-lite.ps1' @()
Check 'sw5 apply again changes nothing' (Get-Hash $sc) $s1
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @('-Undo')
Check 'sw5 undo exit' $r.Code 0
Check 'sw5 undo gives the same bytes' (Get-Hash $sc) $s0
Check 'sw5 undo removes the backup' (Test-Path -LiteralPath "$sc.sigame.bak") $false
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @('-Undo')
Check 'sw5 second undo exit' $r.Code 3
[IO.File]::WriteAllText($sc, "fullscreen=0`nRender_Scale=4`nwindow=1280x960`n")
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @()
Check 'sw5 adds the row at the end, other case key untouched' ([IO.File]::ReadAllText($sc)) "fullscreen=0`nRender_Scale=4`nwindow=1280x960`nrender_scale=1`n"
$null = Invoke-PresetArgs 'sw5-si-lite.ps1' @('-Undo')
[IO.File]::WriteAllText($sc, "render_scale=5`n")
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @()
Check 'sw5 says the old scale' ([bool]($r.Out -match 'was 5x')) $true
$null = Invoke-PresetArgs 'sw5-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath (Join-Path $sd 'sakurawars5.exe')
$r = Invoke-PresetArgs 'sw5-si-lite.ps1' @()
Check 'sw5 without sakurawars5.exe exit' $r.Code 2
Remove-Item Env:\SIGAME_SW5_DIR

# rr95-si-lite: rr95.ini beside rr95.exe and in Documents\rr95, [Display] frame_limit = 60 (xzyxzy/rr95 docs/SETTINGS.md)
$rd = Join-Path $tmp 'rr95'; $null = New-Item -ItemType Directory -Path $rd
$rdoc = Join-Path $tmp 'rr95docs'; $null = New-Item -ItemType Directory -Path $rdoc
[IO.File]::WriteAllText((Join-Path $rd 'rr95.exe'), '')
$rc = Join-Path $rd 'rr95.ini'; $rc2 = Join-Path $rdoc 'rr95.ini'
$env:SIGAME_RR95_DIR = $rd; $env:SIGAME_RR95_DOCS = $rdoc
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @()
Check 'rr95 apply without ini exit' $r.Code 2
Check 'rr95 apply without ini writes nothing' (Test-Path -LiteralPath $rc) $false
[IO.File]::WriteAllText($rc, "; rr95 settings`r`n[Game files]`r`ndata_folder = D:\RoadRash`r`n`r`n[display]`r`nrace_height = 480p`r`n  Frame_Limit = 120 ; fast`r`nvsync = true`r`n`r`n[Audio]`r`nmusic = 80`r`nframe_limit = 30`r`n")
$q0 = Get-Hash $rc
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @()
Check 'rr95 apply exit' $r.Code 0
Check 'rr95 row changed, other lines kept' ([IO.File]::ReadAllText($rc)) "; rr95 settings`r`n[Game files]`r`ndata_folder = D:\RoadRash`r`n`r`n[display]`r`nrace_height = 480p`r`nframe_limit = 60`r`nvsync = true`r`n`r`n[Audio]`r`nmusic = 80`r`nframe_limit = 30`r`n"
Check 'rr95 says what it was' ([bool]($r.Out -match 'was 120\)')) $true
$q1 = Get-Hash $rc
$null = Invoke-PresetArgs 'rr95-si-lite.ps1' @()
Check 'rr95 apply again changes nothing' (Get-Hash $rc) $q1
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @('-Undo')
Check 'rr95 undo exit' $r.Code 0
Check 'rr95 undo gives the same bytes' (Get-Hash $rc) $q0
Check 'rr95 undo removes the backup' (Test-Path -LiteralPath "$rc.sigame.bak") $false
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @('-Undo')
Check 'rr95 second undo exit' $r.Code 3
[IO.File]::WriteAllText($rc, "[Display]`nrace_height = 720p`n`n[Audio]`nmusic = 80`n")
[IO.File]::WriteAllText($rc2, "[Game files]`ndata_folder = C:\RR`n")
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @()
Check 'rr95 adds the row at the end of [Display]' ([IO.File]::ReadAllText($rc)) "[Display]`nrace_height = 720p`nframe_limit = 60`n`n[Audio]`nmusic = 80`n"
Check 'rr95 Documents ini gets [Display] too' ([IO.File]::ReadAllText($rc2)) "[Game files]`ndata_folder = C:\RR`n`n[Display]`nframe_limit = 60`n"
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @('-Undo')
Check 'rr95 undo restores the Documents ini' ([IO.File]::ReadAllText($rc2)) "[Game files]`ndata_folder = C:\RR`n"
Remove-Item -LiteralPath $rc
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @()
Check 'rr95 Documents ini alone exit' $r.Code 0
$null = Invoke-PresetArgs 'rr95-si-lite.ps1' @('-Undo')
Remove-Item -LiteralPath $rc2
$r = Invoke-PresetArgs 'rr95-si-lite.ps1' @()
Check 'rr95 without any ini exit' $r.Code 2
Remove-Item Env:\SIGAME_RR95_DIR; Remove-Item Env:\SIGAME_RR95_DOCS

# ge007-si-lite: data\ge007.ini beside ge007.x86_64.exe, [Video] FpsCap 60, DrawDistance/LodDistance 100, MSAA 1 (Joshspeakman/goldeneye-uplink port/src/video.c)
$gd = Join-Path $tmp 'ge007'; $null = New-Item -ItemType Directory -Path (Join-Path $gd 'data')
[IO.File]::WriteAllText((Join-Path $gd 'ge007.x86_64.exe'), '')
$gc = Join-Path $gd 'data\ge007.ini'
$env:SIGAME_GE007_DIR = $gd
$r = Invoke-PresetArgs 'ge007-si-lite.ps1' @()
Check 'ge007 apply without ini exit' $r.Code 2
Check 'ge007 apply without ini writes nothing' (Test-Path -LiteralPath $gc) $false
[IO.File]::WriteAllText($gc, "# GoldenEye`r`n[video]`r`nFullscreen = 0`r`n  fpscap = -1`r`nMSAA = 2`r`nDrawDistance = 200`r`nLodDistance = 200`r`n`r`n[Audio]`r`nMasterVolume = 100`r`nMSAA = 8`r`n")
$q0 = Get-Hash $gc
$r = Invoke-PresetArgs 'ge007-si-lite.ps1' @()
Check 'ge007 apply exit' $r.Code 0
Check 'ge007 rows changed, other lines kept' ([IO.File]::ReadAllText($gc)) "# GoldenEye`r`n[video]`r`nFullscreen = 0`r`nfpscap = 60`r`nMSAA = 1`r`nDrawDistance = 100`r`nLodDistance = 100`r`n`r`n[Audio]`r`nMasterVolume = 100`r`nMSAA = 8`r`n"
Check 'ge007 says what it was' ([bool]($r.Out -match 'was -1\)')) $true
$q1 = Get-Hash $gc
$null = Invoke-PresetArgs 'ge007-si-lite.ps1' @()
Check 'ge007 apply again changes nothing' (Get-Hash $gc) $q1
$r = Invoke-PresetArgs 'ge007-si-lite.ps1' @('-Undo')
Check 'ge007 undo exit' $r.Code 0
Check 'ge007 undo gives the same bytes' (Get-Hash $gc) $q0
Check 'ge007 undo removes the backup' (Test-Path -LiteralPath "$gc.sigame.bak") $false
$r = Invoke-PresetArgs 'ge007-si-lite.ps1' @('-Undo')
Check 'ge007 second undo exit' $r.Code 3
[IO.File]::WriteAllText($gc, "Video.FpsCap = 144`n[Video]`nVSync = 1`n`n[Audio]`nMasterVolume = 100`n")
$r = Invoke-PresetArgs 'ge007-si-lite.ps1' @()
Check 'ge007 dotted key set, missing rows at the end of [Video]' ([IO.File]::ReadAllText($gc)) "Video.FpsCap = 60`n[Video]`nVSync = 1`nDrawDistance = 100`nLodDistance = 100`nMSAA = 1`n`n[Audio]`nMasterVolume = 100`n"
$null = Invoke-PresetArgs 'ge007-si-lite.ps1' @('-Undo')
[IO.File]::WriteAllText($gc, "[Audio]`nMasterVolume = 100`n")
$r = Invoke-PresetArgs 'ge007-si-lite.ps1' @()
Check 'ge007 makes [Video] when missing' ([IO.File]::ReadAllText($gc)) "[Audio]`nMasterVolume = 100`n`n[Video]`nFpsCap = 60`nDrawDistance = 100`nLodDistance = 100`nMSAA = 1`n"
$null = Invoke-PresetArgs 'ge007-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_GE007_DIR

# goodjob-si-lite: goodjob.ini beside goodjobrecomp.exe, resolution = 50% (sumeriangod/goodjobrecomp runtime/settings.c, runtime/nvn/output_scale.c)
$jd = Join-Path $tmp 'goodjob'; $null = New-Item -ItemType Directory -Path $jd
[IO.File]::WriteAllText((Join-Path $jd 'goodjobrecomp.exe'), '')
$jc = Join-Path $jd 'goodjob.ini'
$env:SIGAME_GOODJOB_DIR = $jd
$r = Invoke-PresetArgs 'goodjob-si-lite.ps1' @()
Check 'goodjob apply without ini exit' $r.Code 2
Check 'goodjob apply without ini writes nothing' (Test-Path -LiteralPath $jc) $false
[IO.File]::WriteAllText($jc, "# Good Job! settings`r`naspect = unlocked`r`nupscaler = fsr1`r`nframe_rate = game`r`nresolution = match`r`nResolution = 2x`r`n#resolution = 4x`r`n")
$q0 = Get-Hash $jc
$r = Invoke-PresetArgs 'goodjob-si-lite.ps1' @()
Check 'goodjob apply exit' $r.Code 0
Check 'goodjob resolution changed, other lines kept' ([IO.File]::ReadAllText($jc)) "# Good Job! settings`r`naspect = unlocked`r`nupscaler = fsr1`r`nframe_rate = game`r`nresolution = 50%`r`nResolution = 2x`r`n#resolution = 4x`r`n"
Check 'goodjob says what it was' ([bool]($r.Out -match 'was match\)')) $true
$q1 = Get-Hash $jc
$null = Invoke-PresetArgs 'goodjob-si-lite.ps1' @()
Check 'goodjob apply again changes nothing' (Get-Hash $jc) $q1
$r = Invoke-PresetArgs 'goodjob-si-lite.ps1' @('-Undo')
Check 'goodjob undo exit' $r.Code 0
Check 'goodjob undo gives the same bytes' (Get-Hash $jc) $q0
Check 'goodjob undo removes the backup' (Test-Path -LiteralPath "$jc.sigame.bak") $false
$r = Invoke-PresetArgs 'goodjob-si-lite.ps1' @('-Undo')
Check 'goodjob second undo exit' $r.Code 3
[IO.File]::WriteAllText($jc, "volume = 1.00`n  resolution=3x`nresolution = dynamic`n")
$r = Invoke-PresetArgs 'goodjob-si-lite.ps1' @()
Check 'goodjob every resolution line set' ([IO.File]::ReadAllText($jc)) "volume = 1.00`nresolution = 50%`nresolution = 50%`n"
$null = Invoke-PresetArgs 'goodjob-si-lite.ps1' @('-Undo')
[IO.File]::WriteAllText($jc, "volume = 1.00`n")
$r = Invoke-PresetArgs 'goodjob-si-lite.ps1' @()
Check 'goodjob adds resolution at the end' ([IO.File]::ReadAllText($jc)) "volume = 1.00`nresolution = 50%`n"
$null = Invoke-PresetArgs 'goodjob-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_GOODJOB_DIR

# gow2-si-lite: pc_settings.ini beside gow2_launcher.exe, game in data\gow2.exe, texture_filtering=fast (ps2recomp-option-p host/src/settings.cpp, gpu_bridge.cpp)
$wd = Join-Path $tmp 'gow2'; $null = New-Item -ItemType Directory -Path (Join-Path $wd 'data')
[IO.File]::WriteAllText((Join-Path $wd 'data\gow2.exe'), '')
$wc = Join-Path $wd 'pc_settings.ini'
$env:SIGAME_GOW2_DIR = $wd
$r = Invoke-PresetArgs 'gow2-si-lite.ps1' @()
Check 'gow2 apply without ini exit' $r.Code 2
Check 'gow2 apply without ini writes nothing' (Test-Path -LiteralPath $wc) $false
[IO.File]::WriteAllText($wc, "# The PC port's settings (PC SETTINGS in the main menu).`nalpha_test=fast`ndisc=D:\Games\GoW2.iso`ntexture_filtering=auto`nTexture_filtering=accurate`n#texture_filtering=accurate`n")
$q0 = Get-Hash $wc
$r = Invoke-PresetArgs 'gow2-si-lite.ps1' @()
Check 'gow2 apply exit' $r.Code 0
Check 'gow2 texture_filtering changed, other lines kept' ([IO.File]::ReadAllText($wc)) "# The PC port's settings (PC SETTINGS in the main menu).`nalpha_test=fast`ndisc=D:\Games\GoW2.iso`ntexture_filtering=fast`nTexture_filtering=accurate`n#texture_filtering=accurate`n"
Check 'gow2 says what it was' ([bool]($r.Out -match 'was auto\)')) $true
$q1 = Get-Hash $wc
$null = Invoke-PresetArgs 'gow2-si-lite.ps1' @()
Check 'gow2 apply again changes nothing' (Get-Hash $wc) $q1
$r = Invoke-PresetArgs 'gow2-si-lite.ps1' @('-Undo')
Check 'gow2 undo exit' $r.Code 0
Check 'gow2 undo gives the same bytes' (Get-Hash $wc) $q0
Check 'gow2 undo removes the backup' (Test-Path -LiteralPath "$wc.sigame.bak") $false
$r = Invoke-PresetArgs 'gow2-si-lite.ps1' @('-Undo')
Check 'gow2 second undo exit' $r.Code 3
[IO.File]::WriteAllText($wc, "disc=E:\gow2.iso`r`n  texture_filtering = accurate `r`ntexture_filtering=accurate`r`n")
$r = Invoke-PresetArgs 'gow2-si-lite.ps1' @()
Check 'gow2 every texture_filtering line set, CRLF kept' ([IO.File]::ReadAllText($wc)) "disc=E:\gow2.iso`r`ntexture_filtering=fast`r`ntexture_filtering=fast`r`n"
$null = Invoke-PresetArgs 'gow2-si-lite.ps1' @('-Undo')
[IO.File]::WriteAllText($wc, "disc=E:\gow2.iso`n", (New-Object System.Text.UTF8Encoding($true)))
$r = Invoke-PresetArgs 'gow2-si-lite.ps1' @()
Check 'gow2 adds texture_filtering at the end' ([IO.File]::ReadAllText($wc)) "disc=E:\gow2.iso`ntexture_filtering=fast`n"
Check 'gow2 keeps the BOM' ([IO.File]::ReadAllBytes($wc)[0]) 0xEF
$null = Invoke-PresetArgs 'gow2-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_GOW2_DIR

# exmbo-si-lite: exmbo.ini beside exMBO-Launcher.exe, game in bin\exmbo.exe, render_resolution=720p (Robot-vs-exMBO graphics_options.rs, patches/MBON.xml)
$wd = Join-Path $tmp 'exmbo'; $null = New-Item -ItemType Directory -Path (Join-Path $wd 'bin')
[IO.File]::WriteAllText((Join-Path $wd 'bin\exmbo.exe'), '')
$wc = Join-Path $wd 'exmbo.ini'
$env:SIGAME_EXMBO_DIR = $wd
$r = Invoke-PresetArgs 'exmbo-si-lite.ps1' @()
Check 'exmbo apply without ini exit' $r.Code 2
Check 'exmbo apply without ini writes nothing' (Test-Path -LiteralPath $wc) $false
[IO.File]::WriteAllText($wc, "# Robot vs exMBO settings`nengine_fps=120`nrender_resolution=native`nRender_resolution=1440p`n  # render_resolution=4K`nupscaler=off`n")
$q0 = Get-Hash $wc
$r = Invoke-PresetArgs 'exmbo-si-lite.ps1' @()
Check 'exmbo apply exit' $r.Code 0
Check 'exmbo render_resolution changed, other lines kept' ([IO.File]::ReadAllText($wc)) "# Robot vs exMBO settings`nengine_fps=120`nrender_resolution=720p`nRender_resolution=1440p`n  # render_resolution=4K`nupscaler=off`n"
Check 'exmbo says what it was' ([bool]($r.Out -match 'was native\)')) $true
$q1 = Get-Hash $wc
$null = Invoke-PresetArgs 'exmbo-si-lite.ps1' @()
Check 'exmbo apply again changes nothing' (Get-Hash $wc) $q1
$r = Invoke-PresetArgs 'exmbo-si-lite.ps1' @('-Undo')
Check 'exmbo undo exit' $r.Code 0
Check 'exmbo undo gives the same bytes' (Get-Hash $wc) $q0
Check 'exmbo undo removes the backup' (Test-Path -LiteralPath "$wc.sigame.bak") $false
$r = Invoke-PresetArgs 'exmbo-si-lite.ps1' @('-Undo')
Check 'exmbo second undo exit' $r.Code 3
[IO.File]::WriteAllText($wc, "vsync=1`r`n  render_resolution = 900p `r`nrender_resolution=1440p`r`n")
$r = Invoke-PresetArgs 'exmbo-si-lite.ps1' @()
Check 'exmbo every render_resolution line set, CRLF kept' ([IO.File]::ReadAllText($wc)) "vsync=1`r`nrender_resolution=720p`r`nrender_resolution=720p`r`n"
Check 'exmbo reports the last value' ([bool]($r.Out -match 'was 1440p\)')) $true
$null = Invoke-PresetArgs 'exmbo-si-lite.ps1' @('-Undo')
[IO.File]::WriteAllText($wc, "vsync=1`n", (New-Object System.Text.UTF8Encoding($true)))
$r = Invoke-PresetArgs 'exmbo-si-lite.ps1' @()
Check 'exmbo adds render_resolution at the end' ([IO.File]::ReadAllText($wc)) "vsync=1`nrender_resolution=720p`n"
Check 'exmbo keeps the BOM' ([IO.File]::ReadAllBytes($wc)[0]) 0xEF
$null = Invoke-PresetArgs 'exmbo-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_EXMBO_DIR

# dpour-si-lite: downpour.toml next to the exe, top-level keys only (LittleBitUA/DownpourRecomp README, rexglue-sdk-dpour cvar.cpp, simple_settings_overlay.cpp)
$dd = Join-Path $tmp 'dpour'; $null = New-Item -ItemType Directory -Path $dd
$env:SIGAME_DPOUR_DIR = $dd
$r = Invoke-PresetArgs 'dpour-si-lite.ps1' @()
Check 'dpour without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $dd 'PlayDownpour.exe'), '')
$r = Invoke-PresetArgs 'dpour-si-lite.ps1' @()
Check 'dpour without downpour.toml exit' $r.Code 2
$dt = Join-Path $dd 'downpour.toml'
Check 'dpour without downpour.toml writes nothing' (Test-Path -LiteralPath $dt) $false
[IO.File]::WriteAllText($dt, "# ===== Render =====`r`nrender_target_path_d3d12 = 'rov'`r`n  resolution_scale = 2   # 2x SSAA`r`nswap_post_effect = 'fxaa'`r`n[custom]`r`nresolution_scale = 3`r`n")
$d0 = Get-Hash $dt
$r = Invoke-PresetArgs 'dpour-si-lite.ps1' @()
Check 'dpour apply exit' $r.Code 0
Check 'dpour top-level keys set and added before the table, CRLF kept' ([IO.File]::ReadAllText($dt)) "# ===== Render =====`r`nrender_target_path_d3d12 = 'rov'`r`nresolution_scale = 1`r`nswap_post_effect = 'fxaa'`r`ndraw_resolution_scale_x = 1`r`ndraw_resolution_scale_y = 1`r`n[custom]`r`nresolution_scale = 3`r`n"
Check 'dpour reports the old value' ([bool]($r.Out -match 'was 2\)')) $true
$d1 = Get-Hash $dt
$null = Invoke-PresetArgs 'dpour-si-lite.ps1' @()
Check 'dpour apply again changes nothing' (Get-Hash $dt) $d1
$r = Invoke-PresetArgs 'dpour-si-lite.ps1' @('-Undo')
Check 'dpour undo exit' $r.Code 0
Check 'dpour undo gives the same bytes' (Get-Hash $dt) $d0
Check 'dpour undo removes the backup' (Test-Path -LiteralPath "$dt.sigame.bak") $false
$r = Invoke-PresetArgs 'dpour-si-lite.ps1' @('-Undo')
Check 'dpour second undo exit' $r.Code 3
[IO.File]::WriteAllText($dt, "vsync = true`n", (New-Object System.Text.UTF8Encoding($true)))
$r = Invoke-PresetArgs 'dpour-si-lite.ps1' @()
Check 'dpour adds the keys at the end, LF kept' ([IO.File]::ReadAllText($dt)) "vsync = true`nresolution_scale = 1`ndraw_resolution_scale_x = 1`ndraw_resolution_scale_y = 1`n"
Check 'dpour keeps the BOM' ([IO.File]::ReadAllBytes($dt)[0]) 0xEF
$null = Invoke-PresetArgs 'dpour-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_DPOUR_DIR

# wf-si-lite: EE.cfg in %LocalAppData%\Warframe, Graphics.* keys (WARFRAME Wiki, Settings/Config)
$wd = Join-Path $tmp 'wf'; $null = New-Item -ItemType Directory -Path $wd
$env:SIGAME_WF_DIR = $wd
$r = Invoke-PresetArgs 'wf-si-lite.ps1' @()
Check 'wf without EE.cfg exit' $r.Code 2
$we = Join-Path $wd 'EE.cfg'
[IO.File]::WriteAllText($we, "[LotusWindows_KeyBindings,/Lotus/Types/Input/KeyBindings]`r`nMOVE_X=EN_D`r`n")
$r = Invoke-PresetArgs 'wf-si-lite.ps1' @()
Check 'wf without Graphics lines exit' $r.Code 2
Check 'wf without Graphics lines makes no backup' (Test-Path -LiteralPath "$we.sigame.bak") $false
[IO.File]::WriteAllText($we, "[Windows_Config,/EE/Types/Base/Config]`r`nGraphics.EnableBloom=1`r`nGraphics.ShadowQuality=SQ_HIGH`r`nGraphics.TextureQuality=TQ_HIGH`r`nGraphics.AutoDetectGraphicsSettings=1`r`nGraphics.EnableGrain=0`r`n")
$w0 = Get-Hash $we
$r = Invoke-PresetArgs 'wf-si-lite.ps1' @()
Check 'wf apply exit' $r.Code 0
Check 'wf only the listed lines change, others and CRLF kept' ([IO.File]::ReadAllText($we)) "[Windows_Config,/EE/Types/Base/Config]`r`nGraphics.EnableBloom=0`r`nGraphics.ShadowQuality=SQ_LOW`r`nGraphics.TextureQuality=TQ_HIGH`r`nGraphics.AutoDetectGraphicsSettings=0`r`nGraphics.EnableGrain=0`r`n"
Check 'wf reports the count' ([bool]($r.Out -match '4 of 12 graphics lines')) $true
Check 'wf reports the missing keys' ([bool]($r.Out -match 'SKIP.*Graphics\.SSGI')) $true
$w1 = Get-Hash $we
$null = Invoke-PresetArgs 'wf-si-lite.ps1' @()
Check 'wf apply again changes nothing' (Get-Hash $we) $w1
$r = Invoke-PresetArgs 'wf-si-lite.ps1' @('-Undo')
Check 'wf undo exit' $r.Code 0
Check 'wf undo gives the same bytes' (Get-Hash $we) $w0
Check 'wf undo removes the backup' (Test-Path -LiteralPath "$we.sigame.bak") $false
$r = Invoke-PresetArgs 'wf-si-lite.ps1' @('-Undo')
Check 'wf second undo exit' $r.Code 3
[IO.File]::WriteAllText($we, "Graphics.SSGI = 1`nGraphics.GPUParticlesQuality = GPQ_HIGH`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'wf-si-lite.ps1' @()
Check 'wf keeps spacing and LF' ([IO.File]::ReadAllText($we)) "Graphics.SSGI = 0`nGraphics.GPUParticlesQuality = GPQ_LOW`n"
Check 'wf keeps the BOM' ([IO.File]::ReadAllBytes($we)[0]) 0xEF
$null = Invoke-PresetArgs 'wf-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_WF_DIR

# tvc-si-lite: tvc.ini next to tvc.exe, plain key=value (kensaiken/TvC-Stars runtime/config.c, README)
$vd = Join-Path $tmp 'tvc'; $null = New-Item -ItemType Directory -Path $vd
$env:SIGAME_TVC_DIR = $vd
$r = Invoke-PresetArgs 'tvc-si-lite.ps1' @()
Check 'tvc without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $vd 'tvc.exe'), '')
$r = Invoke-PresetArgs 'tvc-si-lite.ps1' @()
Check 'tvc without tvc.ini exit' $r.Code 2
$vi = Join-Path $vd 'tvc.ini'
Check 'tvc without tvc.ini writes nothing' (Test-Path -LiteralPath $vi) $false
[IO.File]::WriteAllText($vi, "; TvC native port settings`r`nrenderer=1`r`nscale=2`r`nfullscreen=0`r`naniso=4`r`nmsaa=4`r`np1.key.a=A`r`nonline_name=Jugador0042`r`n")
$v0 = Get-Hash $vi
$r = Invoke-PresetArgs 'tvc-si-lite.ps1' @()
Check 'tvc apply exit' $r.Code 0
Check 'tvc scale and msaa set, others and CRLF kept' ([IO.File]::ReadAllText($vi)) "; TvC native port settings`r`nrenderer=1`r`nscale=1`r`nfullscreen=0`r`naniso=4`r`nmsaa=1`r`np1.key.a=A`r`nonline_name=Jugador0042`r`n"
Check 'tvc reports the old scale' ([bool]($r.Out -match 'scale=1 \(was 2\)')) $true
$v1 = Get-Hash $vi
$null = Invoke-PresetArgs 'tvc-si-lite.ps1' @()
Check 'tvc apply again changes nothing' (Get-Hash $vi) $v1
$r = Invoke-PresetArgs 'tvc-si-lite.ps1' @('-Undo')
Check 'tvc undo exit' $r.Code 0
Check 'tvc undo gives the same bytes' (Get-Hash $vi) $v0
Check 'tvc undo removes the backup' (Test-Path -LiteralPath "$vi.sigame.bak") $false
$r = Invoke-PresetArgs 'tvc-si-lite.ps1' @('-Undo')
Check 'tvc second undo exit' $r.Code 3
[IO.File]::WriteAllText($vi, "vsync=1`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'tvc-si-lite.ps1' @()
Check 'tvc adds missing keys at the end, LF kept' ([IO.File]::ReadAllText($vi)) "vsync=1`nscale=1`nmsaa=1`n"
Check 'tvc keeps the BOM' ([IO.File]::ReadAllBytes($vi)[0]) 0xEF
$null = Invoke-PresetArgs 'tvc-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_TVC_DIR

# woe-si-lite: %APPDATA%\nxrecomp\TotK-engine\settings.ini, "key = value" (weeping-of-the-empire pc_settings.cpp, totk_patches.c)
$wd = Join-Path $tmp 'woe'; $null = New-Item -ItemType Directory -Path $wd
$env:SIGAME_WOE_DIR = $wd
$r = Invoke-PresetArgs 'woe-si-lite.ps1' @()
Check 'woe without settings.ini exit' $r.Code 2
$wi = Join-Path $wd 'settings.ini'
[IO.File]::WriteAllText($wi, "# settings`r`ndisplay.window_mode = borderless`r`ngraphics.preset = ultra`r`ngraphics.render_scale = auto`r`ngraphics.antialiasing = smaa # edge`r`ngraphics.lod_distance = 4`r`ncontrols.gameplay = pc`r`n")
$w0 = Get-Hash $wi
$r = Invoke-PresetArgs 'woe-si-lite.ps1' @()
Check 'woe apply exit' $r.Code 0
$wt = [IO.File]::ReadAllText($wi)
Check 'woe rows set in place, others and CRLF kept' ($wt.StartsWith("# settings`r`ndisplay.window_mode = borderless`r`ngraphics.preset = low`r`ngraphics.render_scale = 0.8`r`ngraphics.antialiasing = `r`ngraphics.lod_distance = 1`r`ncontrols.gameplay = pc`r`ngraphics.dynres = 1`r`n")) $true
Check 'woe writes all 14 rows once' ([regex]::Matches($wt, '(?m)^graphics\.').Count) 14
Check 'woe ends with the shadow distance' ($wt.EndsWith("graphics.shadow_distance = 1`r`n")) $true
Check 'woe reports the old preset' ([bool]($r.Out -match 'was ultra')) $true
$w1 = Get-Hash $wi
$null = Invoke-PresetArgs 'woe-si-lite.ps1' @()
Check 'woe apply again changes nothing' (Get-Hash $wi) $w1
$r = Invoke-PresetArgs 'woe-si-lite.ps1' @('-Undo')
Check 'woe undo exit' $r.Code 0
Check 'woe undo gives the same bytes' (Get-Hash $wi) $w0
Check 'woe undo removes the backup' (Test-Path -LiteralPath "$wi.sigame.bak") $false
$r = Invoke-PresetArgs 'woe-si-lite.ps1' @('-Undo')
Check 'woe second undo exit' $r.Code 3
[IO.File]::WriteAllText($wi, "game.language = es`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'woe-si-lite.ps1' @()
$wt = [IO.File]::ReadAllText($wi)
Check 'woe adds missing rows, LF kept' ($wt.StartsWith("game.language = es`ngraphics.preset = low`n") -and -not $wt.Contains("`r")) $true
Check 'woe keeps the BOM' ([IO.File]::ReadAllBytes($wi)[0]) 0xEF
$null = Invoke-PresetArgs 'woe-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_WOE_DIR

# jsrf-si-lite: jsrf.ini next to jsrf_recomp.exe, NAME=value (Miggas/JSRF-Recomp portable/jsrf.ini, main.c ini_load)
$jd = Join-Path $tmp 'jsrf'; $null = New-Item -ItemType Directory -Path $jd
$env:SIGAME_JSRF_DIR = $jd
$r = Invoke-PresetArgs 'jsrf-si-lite.ps1' @()
Check 'jsrf without the exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $jd 'jsrf_recomp.exe'), 'x')
$r = Invoke-PresetArgs 'jsrf-si-lite.ps1' @()
Check 'jsrf without jsrf.ini exit' $r.Code 2
$ji = Join-Path $jd 'jsrf.ini'
[IO.File]::WriteAllText($ji, "[game]`r`nRECOMP_QUIET=1`r`n`r`n[display]`r`n; 1 = 640x480`r`nRECOMP_GL_SCALE=2`r`n;RECOMP_GL_ANISO=4`r`n  recomp_gl_aniso = 16 ; max`r`n;RECOMP_GL_MSAA=1`r`n[draw distance]`r`nRECOMP_OBJ_DRAW_DIST=2`r`n")
$j0 = Get-Hash $ji
$r = Invoke-PresetArgs 'jsrf-si-lite.ps1' @()
Check 'jsrf apply exit' $r.Code 0
Check 'jsrf lines set in place, comments, others and CRLF kept' ([IO.File]::ReadAllText($ji)) "[game]`r`nRECOMP_QUIET=1`r`n`r`n[display]`r`n; 1 = 640x480`r`nRECOMP_GL_SCALE=1`r`n;RECOMP_GL_ANISO=4`r`nRECOMP_GL_ANISO=2`r`n;RECOMP_GL_MSAA=1`r`n[draw distance]`r`nRECOMP_OBJ_DRAW_DIST=2`r`n"
Check 'jsrf reports the old values' ([bool]($r.Out -match 'was 2\)') -and [bool]($r.Out -match 'was 16\)')) $true
$j1 = Get-Hash $ji
$null = Invoke-PresetArgs 'jsrf-si-lite.ps1' @()
Check 'jsrf apply again changes nothing' (Get-Hash $ji) $j1
$r = Invoke-PresetArgs 'jsrf-si-lite.ps1' @('-Undo')
Check 'jsrf undo exit' $r.Code 0
Check 'jsrf undo gives the same bytes' (Get-Hash $ji) $j0
Check 'jsrf undo removes the backup' (Test-Path -LiteralPath "$ji.sigame.bak") $false
$r = Invoke-PresetArgs 'jsrf-si-lite.ps1' @('-Undo')
Check 'jsrf second undo exit' $r.Code 3
[IO.File]::WriteAllText($ji, "[game]`n;RECOMP_GL_SCALE=3`n[display]`nRECOMP_RENDERER=vulkan`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'jsrf-si-lite.ps1' @()
Check 'jsrf adds missing lines under [display], LF and BOM kept' ([IO.File]::ReadAllText($ji)) "[game]`n;RECOMP_GL_SCALE=3`n[display]`nRECOMP_GL_SCALE=1`nRECOMP_GL_ANISO=2`nRECOMP_RENDERER=vulkan`n"
Check 'jsrf keeps the BOM' ([IO.File]::ReadAllBytes($ji)[0]) 0xEF
$null = Invoke-PresetArgs 'jsrf-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_JSRF_DIR

# smrpg-si-lite: larecomp.ini in the game's folder, "key = value" (smrpg-recompiled runtime/settings.c, ui/menu.mm)
$sd = Join-Path $tmp 'smrpg'; $null = New-Item -ItemType Directory -Path $sd
$env:SIGAME_SMRPG_DIR = $sd
$r = Invoke-PresetArgs 'smrpg-si-lite.ps1' @()
Check 'smrpg without larecomp.ini exit' $r.Code 2
$si = Join-Path $sd 'larecomp.ini'
[IO.File]::WriteAllText($si, "# SMRPG Recomp settings`r`nwindow_mode = borderless`r`nantialias = fsr`r`nresolution = 1440p`r`nsupersample = 2`r`naniso = 16`r`nshadows = 8192`r`nfps_limit = 120`r`nAniso = 8`r`n")
$s0 = Get-Hash $si
$r = Invoke-PresetArgs 'smrpg-si-lite.ps1' @()
Check 'smrpg apply exit' $r.Code 0
Check 'smrpg lines set in place, others, case and CRLF kept' ([IO.File]::ReadAllText($si)) "# SMRPG Recomp settings`r`nwindow_mode = borderless`r`nantialias = smaa`r`nresolution = 50%`r`nsupersample = 1`r`naniso = 0`r`nshadows = 0`r`nfps_limit = 120`r`nAniso = 8`r`n"
Check 'smrpg reports the old values' ([bool]($r.Out -match 'was 1440p\)') -and [bool]($r.Out -match 'was 8192\)')) $true
$s1 = Get-Hash $si
$null = Invoke-PresetArgs 'smrpg-si-lite.ps1' @()
Check 'smrpg apply again changes nothing' (Get-Hash $si) $s1
$r = Invoke-PresetArgs 'smrpg-si-lite.ps1' @('-Undo')
Check 'smrpg undo exit' $r.Code 0
Check 'smrpg undo gives the same bytes' (Get-Hash $si) $s0
Check 'smrpg undo removes the backup' (Test-Path -LiteralPath "$si.sigame.bak") $false
$r = Invoke-PresetArgs 'smrpg-si-lite.ps1' @('-Undo')
Check 'smrpg second undo exit' $r.Code 3
[IO.File]::WriteAllText($si, "volume = 0.8`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'smrpg-si-lite.ps1' @()
Check 'smrpg adds missing lines, LF kept' ([IO.File]::ReadAllText($si)) "volume = 0.8`nresolution = 50%`nshadows = 0`naniso = 0`nsupersample = 1`nantialias = smaa`n"
Check 'smrpg keeps the BOM' ([IO.File]::ReadAllBytes($si)[0]) 0xEF
$null = Invoke-PresetArgs 'smrpg-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_SMRPG_DIR
# gt6-si-lite: gt6-launcher.ini beside GT6.exe, "key=value" (gt6-native runtime/core/settings.cpp, launcher/gt6_launcher.cpp)
$gd6 = Join-Path $tmp 'gt6'; $null = New-Item -ItemType Directory -Path $gd6
$env:SIGAME_GT6_DIR = $gd6
$r = Invoke-PresetArgs 'gt6-si-lite.ps1' @()
Check 'gt6 without GT6.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $gd6 'GT6.exe'), 'x')
$r = Invoke-PresetArgs 'gt6-si-lite.ps1' @()
Check 'gt6 without gt6-launcher.ini exit' $r.Code 2
$gi = Join-Path $gd6 'gt6-launcher.ini'
[IO.File]::WriteAllText($gi, "# GT6 launcher settings`r`ngt6_exe=C:\GT6\GT6.exe`r`nspectators=1`r`nres_height=1440`r`nanti_aliasing=ssaa200`r`nbloom=50`r`nreplay_60fps=1`r`naniso_filter=16`r`nmirror_res=2`r`nglare_res=2`r`nshadow_res=4096`r`n# res_scale=3`r`nres_scale=2`r`nSpectators=1`r`n")
$g0 = Get-Hash $gi
$r = Invoke-PresetArgs 'gt6-si-lite.ps1' @()
Check 'gt6 apply exit' $r.Code 0
Check 'gt6 lines set in place, comments, case and CRLF kept' ([IO.File]::ReadAllText($gi)) "# GT6 launcher settings`r`ngt6_exe=C:\GT6\GT6.exe`r`nspectators=0`r`nres_height=0`r`nanti_aliasing=0`r`nbloom=50`r`nreplay_60fps=0`r`naniso_filter=0`r`nmirror_res=0`r`nglare_res=0`r`nshadow_res=0`r`n# res_scale=3`r`nres_scale=1`r`nSpectators=1`r`n"
Check 'gt6 reports the old value' ([bool]($r.Out -match 'was 1\)')) $true
$g1 = Get-Hash $gi
$null = Invoke-PresetArgs 'gt6-si-lite.ps1' @()
Check 'gt6 apply again changes nothing' (Get-Hash $gi) $g1
$r = Invoke-PresetArgs 'gt6-si-lite.ps1' @('-Undo')
Check 'gt6 undo exit' $r.Code 0
Check 'gt6 undo gives the same bytes' (Get-Hash $gi) $g0
Check 'gt6 undo removes the backup' (Test-Path -LiteralPath "$gi.sigame.bak") $false
$r = Invoke-PresetArgs 'gt6-si-lite.ps1' @('-Undo')
Check 'gt6 second undo exit' $r.Code 3
[IO.File]::WriteAllText($gi, "volume=80`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'gt6-si-lite.ps1' @()
Check 'gt6 adds missing lines, no res_scale, LF kept' ([IO.File]::ReadAllText($gi)) "volume=80`nspectators=0`nreplay_60fps=0`nres_height=0`nanti_aliasing=0`naniso_filter=0`nmirror_res=0`nglare_res=0`nshadow_res=0`n"
Check 'gt6 keeps the BOM' ([IO.File]::ReadAllBytes($gi)[0]) 0xEF
$null = Invoke-PresetArgs 'gt6-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_GT6_DIR
# divaextend-si-lite: game\data\settings.ini under DivaExtendRecomp.exe, "key = value" (DivaExtendRecomp src/host/settings.c, src/launcher/launcher.c)
$dd = Join-Path $tmp 'diva'; $null = New-Item -ItemType Directory -Path $dd
$env:SIGAME_DIVA_DIR = $dd
$r = Invoke-PresetArgs 'divaextend-si-lite.ps1' @()
Check 'diva without DivaExtendRecomp.exe exit' $r.Code 2
[IO.File]::WriteAllText((Join-Path $dd 'DivaExtendRecomp.exe'), 'x')
$r = Invoke-PresetArgs 'divaextend-si-lite.ps1' @()
Check 'diva without settings.ini exit' $r.Code 2
$null = New-Item -ItemType Directory -Path (Join-Path $dd 'game\data')
$di = Join-Path $dd 'game\data\settings.ini'
[IO.File]::WriteAllText($di, "# Ajustes`r`nrenderizador = software`r`nescala = 2`r`n# escala = 8`r`nventana = 1`r`n60fps = 1`r`nEscala = 4`r`n")
$d0 = Get-Hash $di
$r = Invoke-PresetArgs 'divaextend-si-lite.ps1' @()
Check 'diva apply exit' $r.Code 0
Check 'diva lines set in place, comments, case and CRLF kept' ([IO.File]::ReadAllText($di)) "# Ajustes`r`nrenderizador = gl`r`nescala = 1`r`n# escala = 8`r`nventana = 1`r`n60fps = 0`r`nEscala = 4`r`n"
Check 'diva reports the old value' ([bool]($r.Out -match 'was 2\)')) $true
$d1 = Get-Hash $di
$null = Invoke-PresetArgs 'divaextend-si-lite.ps1' @()
Check 'diva apply again changes nothing' (Get-Hash $di) $d1
$r = Invoke-PresetArgs 'divaextend-si-lite.ps1' @('-Undo')
Check 'diva undo exit' $r.Code 0
Check 'diva undo gives the same bytes' (Get-Hash $di) $d0
Check 'diva undo removes the backup' (Test-Path -LiteralPath "$di.sigame.bak") $false
$r = Invoke-PresetArgs 'divaextend-si-lite.ps1' @('-Undo')
Check 'diva second undo exit' $r.Code 3
[IO.File]::WriteAllText($di, "volumen = 80`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'divaextend-si-lite.ps1' @()
Check 'diva adds missing lines, LF kept' ([IO.File]::ReadAllText($di)) "volumen = 80`nescala = 1`n60fps = 0`nrenderizador = gl`n"
Check 'diva keeps the BOM' ([IO.File]::ReadAllBytes($di)[0]) 0xEF
$null = Invoke-PresetArgs 'divaextend-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_DIVA_DIR

# kzsf-si-lite: user\settings.ini in the port's folder, game in bin\KillzoneShadowFall.exe, the launcher's Low preset (killzone-shadowfall-owl launcher/kzsf_launcher.py, scripts/graphics_options.py)
$wd = Join-Path $tmp 'kzsf'; $null = New-Item -ItemType Directory -Path (Join-Path $wd 'bin'), (Join-Path $wd 'user')
[IO.File]::WriteAllText((Join-Path $wd 'bin\KillzoneShadowFall.exe'), '')
$kc = Join-Path $wd 'user\settings.ini'
$env:SIGAME_KZSF_DIR = $wd
$r = Invoke-PresetArgs 'kzsf-si-lite.ps1' @()
Check 'kzsf apply without ini exit' $r.Code 2
Check 'kzsf apply without ini writes nothing' (Test-Path -LiteralPath $kc) $false
[IO.File]::WriteAllText($kc, "# Killzone Shadow Fall OWL`nresolution=1920x1080`nupscale_quality=native`nanisotropy = 16`n#lod_distance=300`nmip_lod_bias=0`nlod_distance=100`n")
$k0 = Get-Hash $kc
$r = Invoke-PresetArgs 'kzsf-si-lite.ps1' @()
Check 'kzsf apply exit' $r.Code 0
Check 'kzsf three keys set, other lines kept' ([IO.File]::ReadAllText($kc)) "# Killzone Shadow Fall OWL`nresolution=1920x1080`nupscale_quality=performance`nanisotropy=4`n#lod_distance=300`nmip_lod_bias=0`nlod_distance=75`n"
Check 'kzsf says what it was' ([bool]($r.Out -match 'was native\)') -and [bool]($r.Out -match 'was 16\)')) $true
$k1 = Get-Hash $kc
$null = Invoke-PresetArgs 'kzsf-si-lite.ps1' @()
Check 'kzsf apply again changes nothing' (Get-Hash $kc) $k1
$r = Invoke-PresetArgs 'kzsf-si-lite.ps1' @('-Undo')
Check 'kzsf undo exit' $r.Code 0
Check 'kzsf undo gives the same bytes' (Get-Hash $kc) $k0
Check 'kzsf undo removes the backup' (Test-Path -LiteralPath "$kc.sigame.bak") $false
$r = Invoke-PresetArgs 'kzsf-si-lite.ps1' @('-Undo')
Check 'kzsf second undo exit' $r.Code 3
[IO.File]::WriteAllText($kc, "fullscreen=1`r`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'kzsf-si-lite.ps1' @()
Check 'kzsf adds missing keys, CRLF kept' ([IO.File]::ReadAllText($kc)) "fullscreen=1`r`nupscale_quality=performance`r`nanisotropy=4`r`nlod_distance=75`r`n"
Check 'kzsf keeps the BOM' ([IO.File]::ReadAllBytes($kc)[0]) 0xEF
$null = Invoke-PresetArgs 'kzsf-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_KZSF_DIR

# albs-si-lite: user\albw\settings.ini in the port's home, [native] resolution/filter/power_saving = the author's Minimum (albs src/albw/overlay.h, native/runtime/albw/ini.cpp)
$wd = Join-Path $tmp 'albs'; $null = New-Item -ItemType Directory -Path (Join-Path $wd 'user\albw')
$ac = Join-Path $wd 'user\albw\settings.ini'
$env:SIGAME_ALBS_HOME = $wd
$r = Invoke-PresetArgs 'albs-si-lite.ps1' @()
Check 'albs apply without ini exit' $r.Code 2
Check 'albs apply without ini writes nothing' (Test-Path -LiteralPath $ac) $false
[IO.File]::WriteAllText($ac, "resolution=9`n[General]`nwide_culling=true`n`n[native]`nfullscreen=false`n resolution = 4`n;filter=fsr`nfilter=fsr`n`n[other]`nresolution=7`n")
$a0 = Get-Hash $ac
$r = Invoke-PresetArgs 'albs-si-lite.ps1' @()
Check 'albs apply exit' $r.Code 0
Check 'albs [native] keys set, missing one at the end of [native], other sections kept' ([IO.File]::ReadAllText($ac)) "resolution=9`n[General]`nwide_culling=true`n`n[native]`nfullscreen=false`nresolution=2`n;filter=fsr`nfilter=linear`npower_saving=true`n`n[other]`nresolution=7`n"
Check 'albs says what it was' ([bool]($r.Out -match 'was 4\)') -and [bool]($r.Out -match 'was fsr\)')) $true
$a1 = Get-Hash $ac
$null = Invoke-PresetArgs 'albs-si-lite.ps1' @()
Check 'albs apply again changes nothing' (Get-Hash $ac) $a1
$r = Invoke-PresetArgs 'albs-si-lite.ps1' @('-Undo')
Check 'albs undo exit' $r.Code 0
Check 'albs undo gives the same bytes' (Get-Hash $ac) $a0
Check 'albs undo removes the backup' (Test-Path -LiteralPath "$ac.sigame.bak") $false
$r = Invoke-PresetArgs 'albs-si-lite.ps1' @('-Undo')
Check 'albs second undo exit' $r.Code 3
[IO.File]::WriteAllText($ac, "[General]`r`nlanguage=en`r`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'albs-si-lite.ps1' @()
Check 'albs adds [native] at the end, CRLF kept' ([IO.File]::ReadAllText($ac)) "[General]`r`nlanguage=en`r`n`r`n[native]`r`nresolution=2`r`nfilter=linear`r`npower_saving=true`r`n"
Check 'albs keeps the BOM' ([IO.File]::ReadAllBytes($ac)[0]) 0xEF
$null = Invoke-PresetArgs 'albs-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_ALBS_HOME

# mm8-si-lite: launcher.ini in the game's folder, [video] high_resolution=0 widescreen=0 (MM8Recomp satrecomp/launcher/src/description.cpp, recomp-common settings.cpp, launcher/src/app.cpp)
$wd = Join-Path $tmp 'mm8'; $null = New-Item -ItemType Directory -Path $wd
$mc = Join-Path $wd 'launcher.ini'
$env:SIGAME_MM8_HOME = $wd
$r = Invoke-PresetArgs 'mm8-si-lite.ps1' @()
Check 'mm8 apply without ini exit' $r.Code 2
Check 'mm8 apply without ini writes nothing' (Test-Path -LiteralPath $mc) $false
[IO.File]::WriteAllText($mc, "[game]`ndisc=D:\Saturn\Mega Man 8 (USA).cue`nhigh_resolution=1`n`n[video]`nfullscreen=1`n high_resolution = 1 `n`n[features]`nwidescreen=1`n")
$m0 = Get-Hash $mc
$r = Invoke-PresetArgs 'mm8-si-lite.ps1' @()
Check 'mm8 apply exit' $r.Code 0
Check 'mm8 [video] switches set, other sections kept' ([IO.File]::ReadAllText($mc)) "[game]`ndisc=D:\Saturn\Mega Man 8 (USA).cue`nhigh_resolution=1`n`n[video]`nfullscreen=1`nhigh_resolution=0`nwidescreen=0`n`n[features]`nwidescreen=1`n"
Check 'mm8 says what it was' ([bool]($r.Out -match 'High resolution off.*was on\)') -and [bool]($r.Out -match 'Widescreen off.*was off\)')) $true
$m1 = Get-Hash $mc
$null = Invoke-PresetArgs 'mm8-si-lite.ps1' @()
Check 'mm8 apply again changes nothing' (Get-Hash $mc) $m1
$r = Invoke-PresetArgs 'mm8-si-lite.ps1' @('-Undo')
Check 'mm8 undo exit' $r.Code 0
Check 'mm8 undo gives the same bytes' (Get-Hash $mc) $m0
Check 'mm8 undo removes the backup' (Test-Path -LiteralPath "$mc.sigame.bak") $false
$r = Invoke-PresetArgs 'mm8-si-lite.ps1' @('-Undo')
Check 'mm8 second undo exit' $r.Code 3
[IO.File]::WriteAllText($mc, "[game]`r`ndisc=E:\mm8.cue`r`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'mm8-si-lite.ps1' @()
Check 'mm8 adds [video] at the end, CRLF kept' ([IO.File]::ReadAllText($mc)) "[game]`r`ndisc=E:\mm8.cue`r`n`r`n[video]`r`nhigh_resolution=0`r`nwidescreen=0`r`n"
Check 'mm8 keeps the BOM' ([IO.File]::ReadAllBytes($mc)[0]) 0xEF
$null = Invoke-PresetArgs 'mm8-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_MM8_HOME

# sunset-si-lite: ssriders.ini beside ssriders.exe, pixels=sharp wide=off (sunset-port console/settings.c, console/wide.c, ports/sdl/main.c)
$wd = Join-Path $tmp 'sunset'; $null = New-Item -ItemType Directory -Path $wd
[IO.File]::WriteAllText((Join-Path $wd 'ssriders.exe'), '')
$sc = Join-Path $wd 'ssriders.ini'
$env:SIGAME_SUNSET_DIR = $wd
$r = Invoke-PresetArgs 'sunset-si-lite.ps1' @()
Check 'sunset apply without ini exit' $r.Code 2
Check 'sunset apply without ini writes nothing' (Test-Path -LiteralPath $sc) $false
[IO.File]::WriteAllText($sc, "# The picture's pixels: sharp, smooth, bilinear, crt`npixels=crt`n# The picture wider than the board: off, 16:9, 20:9, 16:10`nwide=auto`n;wide=16:9`nvsync=1`n")
$s0 = Get-Hash $sc
$r = Invoke-PresetArgs 'sunset-si-lite.ps1' @()
Check 'sunset apply exit' $r.Code 0
Check 'sunset pixels and wide set, other lines kept' ([IO.File]::ReadAllText($sc)) "# The picture's pixels: sharp, smooth, bilinear, crt`npixels=sharp`n# The picture wider than the board: off, 16:9, 20:9, 16:10`nwide=off`n;wide=16:9`nvsync=1`n"
Check 'sunset says what it was' ([bool]($r.Out -match 'was crt\)') -and [bool]($r.Out -match 'was auto\)')) $true
$s1 = Get-Hash $sc
$null = Invoke-PresetArgs 'sunset-si-lite.ps1' @()
Check 'sunset apply again changes nothing' (Get-Hash $sc) $s1
$r = Invoke-PresetArgs 'sunset-si-lite.ps1' @('-Undo')
Check 'sunset undo exit' $r.Code 0
Check 'sunset undo gives the same bytes' (Get-Hash $sc) $s0
Check 'sunset undo removes the backup' (Test-Path -LiteralPath "$sc.sigame.bak") $false
$r = Invoke-PresetArgs 'sunset-si-lite.ps1' @('-Undo')
Check 'sunset second undo exit' $r.Code 3
[IO.File]::WriteAllText($sc, "window_scale=3`r`n", (New-Object System.Text.UTF8Encoding($true)))
$null = Invoke-PresetArgs 'sunset-si-lite.ps1' @()
Check 'sunset adds missing keys, CRLF kept' ([IO.File]::ReadAllText($sc)) "window_scale=3`r`npixels=sharp`r`nwide=off`r`n"
Check 'sunset keeps the BOM' ([IO.File]::ReadAllBytes($sc)[0]) 0xEF
$null = Invoke-PresetArgs 'sunset-si-lite.ps1' @('-Undo')
Remove-Item Env:\SIGAME_SUNSET_DIR

Remove-Item -LiteralPath $tmp -Recurse -Force
"preset runs checked, $fail failed"
if ($fail) { exit 1 }
exit 0
