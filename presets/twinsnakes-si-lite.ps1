# SI LITE - Metal Gear Solid: The Twin Snakes, Twin Snakes Recomp native PC port 1.0.1 (gminustwo/mgs-snakes, MIT) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Writes to settings.ini the port's own first-start profile for a
# phone's GPU (src/runtime/settings.cpp load(), Android: "rendered at 960 lines rather than the screen's own (a
# phone's GPU)"), plus the two GPU options its menu leaves off by default:
#   resolution=2   960p (2x) instead of the window's size ("Internal resolution: What the game renders at")
#   ubershaders=0  menu help (src/runtime/gfx/menu.cpp): "no pop-in, but more GPU work"; off on Android and on a
#                  Steam Deck's first start. Off, a shader seen for the first time skips its objects for a few frames
#                  (pop-in) until it is compiled; "Prepare shaders at start" stays as it is.
#   msaa=1         anti-aliasing off: 4x MSAA hung the integrated AMD Vega 8 at the next start (issue #14, open)
#   anisotropy=1   off, the game's own filtering ("Off: only where the game asks for it")
# Lines as settings.cpp parseLine reads them: key=value. Every other line stays (disc paths, controls, cheats).
# The folder is the one src/runtime/mods.cpp userDir picks on Windows: "user" next to mgs_snakes.exe (the release zip
# has one); without it an existing %APPDATA%\Twin Snakes Recomp; RecompLauncher starts use the game's "recompdata"
# folder, which gets the same lines when it is there. Backup first (settings.ini.sigame.bak, or .sigame.new when
# there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'mgs_snakes.exe'
function Test-TsDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-TsDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'TwinSnakesRecomp', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-TsDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_TS_DIR) { $env:SIGAME_TS_DIR } else { Find-TsDir }
if (-not (Test-TsDir $Dir)) {
    Write-Output '[FAIL] Twin Snakes Recomp not found (mgs_snakes.exe). Extract the release zip first, then apply again.'
    exit 2
}
$AppData = if ($env:SIGAME_TS_APPDATA) { $env:SIGAME_TS_APPDATA } else { Join-Path $env:APPDATA 'Twin Snakes Recomp' }
$User = Join-Path $Dir 'user'
$Launcher = Join-Path $Dir 'recompdata'

# The folder userDir picks for a start without RecompLauncher, then RecompLauncher's when it is there.
$main = if (Test-Path -LiteralPath $User -PathType Container) { $User }
elseif (Test-Path -LiteralPath $AppData -PathType Container) { $AppData }
else { $User }
$targets = @($main)
if (Test-Path -LiteralPath $Launcher -PathType Container) { $targets += $Launcher }

if ($Undo) {
    $done = $false
    foreach ($d in @($User, $AppData, $Launcher)) {
        $i = Join-Path $d 'settings.ini'
        if (Test-Path -LiteralPath "$i.sigame.bak") {
            Copy-Item -LiteralPath "$i.sigame.bak" -Destination $i -Force
            Remove-Item -LiteralPath "$i.sigame.bak" -Force
            Write-Output "[OK]   settings.ini restored from the backup ($d)."
            $done = $true
        }
        elseif (Test-Path -LiteralPath "$i.sigame.new") {
            if (Test-Path -LiteralPath $i) { Remove-Item -LiteralPath $i -Force }
            Remove-Item -LiteralPath "$i.sigame.new" -Force
            Write-Output "[OK]   settings.ini removed ($d): the game uses its defaults again."
            $done = $true
        }
    }
    if ($done) { exit 0 }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'mgs_snakes' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Twin Snakes Recomp is running: close it first (its F1 menu writes settings.ini).'
    exit 4
}

$rows = [ordered]@{ 'resolution' = '2'; 'ubershaders' = '0'; 'msaa' = '1'; 'anisotropy' = '1' }
foreach ($d in $targets) {
    if (-not (Test-Path -LiteralPath $d)) { $null = New-Item -ItemType Directory -Path $d -Force }
    $Ini = Join-Path $d 'settings.ini'
    $Bak = "$Ini.sigame.bak"
    $New = "$Ini.sigame.new"
    $had = Test-Path -LiteralPath $Ini
    if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
        if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
        else { [IO.File]::WriteAllText($New, '') }
    }
    $text = if ($had) { [IO.File]::ReadAllText($Ini) } else { "# Twin Snakes Recomp settings`n" }
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
    $endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
    if ($endNl) { $lines.RemoveAt($lines.Count - 1) }
    foreach ($k in $rows.Keys) {
        $hit = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            $m = [regex]::Match($lines[$i], '^[ \t]*([^=#;\[]*?)[ \t]*=')
            if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k=$($rows[$k])"; $hit = $true }
        }
        if (-not $hit) { $lines.Add("$k=$($rows[$k])") }
    }
    $out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false)))
    Write-Output "[INFO] Settings folder: $d"
}

Write-Output '[SET]  resolution=2 (960p, the port''s profile for a phone''s GPU), ubershaders=0 (less GPU work), MSAA off, anisotropic off'
Write-Output '[INFO] Without ubershaders a shader seen for the first time pops in for a few frames while it compiles.'
Write-Output '[OK]   SI LITE applied. Start Twin Snakes Recomp: F1 > DISPLAY shows Internal resolution 960p (2x).'
exit 0
