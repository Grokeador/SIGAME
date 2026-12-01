# SI FPS - Minecraft Java Edition (official launcher, Prism Launcher, Modrinth App) - by SI NEWS, MIT.
# Sets four keys of the game's own options.txt, as documented on the Minecraft Wiki page "Options.txt (Java Edition)"
# (minecraft.wiki/w/Options.txt_(Java_Edition)):
#   maxFps:260                  "The maximum framerate", range 10-260 (default 120): the top of the range
#   enableVsync:false           v-sync off (default true)
#   entityDistanceScaling:1.0   "The maximum distance from the player that entities render", 0.5-5.0, default 1.0
#   pauseOnLostFocus:false      switching away from the game no longer pauses it (default true)
# Only keys already in your file change; every other byte stays (no BOM is added: the same wiki page says that if the
# "version" line cannot be read "the file is replaced with the default settings"). A missing options.txt is never
# created. Works on .minecraft, every Prism Launcher instance and every Modrinth App profile.
# Minecraft writes options.txt when it quits, so close it first. Backup first (options.txt.sigame.bak); -Undo puts
# your exact file back. Version 2 also wrote si_jvm_flags.txt, which no launcher reads: -Undo removes it.
param(
    [switch]$Undo,
    [string]$Root = ''        # test only: one folder with options.txt
)

$mc = Get-CimInstance Win32_Process -Filter "Name='javaw.exe' OR Name='java.exe'" -ErrorAction SilentlyContinue |
    Where-Object { $_.CommandLine -match 'minecraft' }
if ($mc -and -not $Root) {
    Write-Output '[FAIL] Minecraft is running: quit it completely first (it rewrites options.txt when it quits), then APPLY.'
    exit 4
}

$dirs = @()
if ($Root) { $dirs = @($Root) } else {
    $dirs += Join-Path $env:APPDATA '.minecraft'
    foreach ($i in @(Get-ChildItem -LiteralPath (Join-Path $env:APPDATA 'PrismLauncher\instances') -Directory -ErrorAction SilentlyContinue)) {
        $dirs += Join-Path $i.FullName '.minecraft'
        $dirs += Join-Path $i.FullName 'minecraft'
    }
    foreach ($i in @(Get-ChildItem -LiteralPath (Join-Path $env:APPDATA 'com.modrinth.theseus\profiles') -Directory -ErrorAction SilentlyContinue)) {
        $dirs += $i.FullName
    }
}

if ($Undo) {
    $n = 0
    foreach ($d in $dirs) {
        $opt = Join-Path $d 'options.txt'
        if (Test-Path -LiteralPath "$opt.sigame.bak") {
            Move-Item -LiteralPath "$opt.sigame.bak" -Destination $opt -Force
            Write-Output "[OK]   options.txt restored: $d"; $n++
        }
        $jvm = Join-Path $d 'si_jvm_flags.txt'
        if (Test-Path -LiteralPath "$jvm.sigame.bak") {
            Remove-Item -LiteralPath $jvm, "$jvm.sigame.bak" -Force -ErrorAction SilentlyContinue
            Write-Output "[OK]   unused si_jvm_flags.txt from version 2 removed: $d"; $n++
        }
    }
    if (-not $n) { Write-Output '[KEEP] nothing to undo' }
    exit 0
}

$files = @($dirs | ForEach-Object { Join-Path $_ 'options.txt' } | Where-Object { Test-Path -LiteralPath $_ })
if (-not $files) {
    Write-Output '[FAIL] Minecraft Java Edition options.txt not found: start the game once with the official launcher, Prism or Modrinth, quit it, then APPLY.'
    exit 2
}

$want = [ordered]@{ maxFps = '260'; enableVsync = 'false'; entityDistanceScaling = '1.0'; pauseOnLostFocus = 'false' }
foreach ($f in $files) {
    $b = [IO.File]::ReadAllBytes($f)
    $bom = $b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF
    $text = (New-Object System.Text.UTF8Encoding($false)).GetString($b, $(if ($bom) { 3 } else { 0 }), $b.Length - $(if ($bom) { 3 } else { 0 }))
    $new = $text
    foreach ($k in $want.Keys) {
        $m = [regex]::Match($new, '(?m)^' + $k + ':([^\r\n]*)')
        if (-not $m.Success) { Write-Output "[SKIP] ${k}: not in this file"; continue }
        if ($m.Groups[1].Value -eq $want[$k]) { Write-Output "[KEEP] $k $($want[$k])"; continue }
        $new = $new.Substring(0, $m.Groups[1].Index) + $want[$k] + $new.Substring($m.Groups[1].Index + $m.Groups[1].Length)
        Write-Output "[SET]  $k $($m.Groups[1].Value) -> $($want[$k])"
    }
    if ($new -eq $text) { Write-Output "[OK]   already set: $f"; continue }
    if (-not (Test-Path -LiteralPath "$f.sigame.bak")) { Copy-Item -LiteralPath $f -Destination "$f.sigame.bak" }
    [IO.File]::WriteAllText($f, $new, (New-Object System.Text.UTF8Encoding($bom)))
    Write-Output "[OK]   SI FPS applied: $f"
}
Write-Output '[OK]   Start Minecraft. Undo = APPLY, Yes.'
exit 0
