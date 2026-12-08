# SI LITE - Sakura Wars: So Long, My Love (Wii), native Windows port 1.0.2 (johnnydcat/sakura-wars-v-pc-port, CC0-1.0,
# your own disc) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in sakurawars5.ini, the port's
# own settings file next to sakurawars5.exe (docs/options.md "Where the settings are kept"), one row of its Options:
#   render_scale=1   Internal resolution 1x, the Wii's own 640x480, instead of Automatic (the smallest multiple of
#                    640x480 that covers the picture: 3x, 1920x1440, in a 1080p fullscreen); the picture is still
#                    scaled to your window, text edges stay as you chose
# Read like the port (src/main/pc_settings.cpp split_line): key=value, lines starting with # or ; skipped, the last line
# of a key wins. The key changes on its own lines or goes at the end; window, backend, volumes, game version, data and
# every other line stay, line ends as they were. Backup first (sakurawars5.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-Sw5Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'sakurawars5.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'sakurawars5.ini'))
}
function Find-Sw5Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($b in $env:LOCALAPPDATA, $env:ProgramFiles, ${env:ProgramFiles(x86)}) { if ($b) { $roots += , @($b, 2) } }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Sw5Dir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'sakurawars5.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-Sw5Dir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_SW5_DIR) { $env:SIGAME_SW5_DIR } else { Find-Sw5Dir }
if (-not (Test-Sw5Dir $Dir)) {
    Write-Output '[FAIL] Sakura Wars V port not found (sakurawars5.exe with sakurawars5.ini beside it): install it with the setup from your disc (it writes sakurawars5.ini), then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'sakurawars5.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   sakurawars5.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup sakurawars5.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'sakurawars5' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Sakura Wars V is running: close it first (it rewrites sakurawars5.ini at exit).'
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

$k = 'render_scale'; $v = '1'; $was = ''; $hit = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    $l = $lines[$i]
    if ($l.StartsWith('#') -or $l.StartsWith(';')) { continue }
    $eq = $l.IndexOf('=')
    if ($eq -lt 0 -or $l.Substring(0, $eq) -cne $k) { continue }
    $was = $l.Substring($eq + 1).TrimEnd(' ')
    $lines[$i] = "$k=$v"; $hit = $true
}
if (-not $hit) { $lines.Add("$k=$v") }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$w = if (-not $was -or $was -eq 'auto') { 'Automatic' } elseif ($was -eq '0') { 'window size' } else { "${was}x" }
Write-Output "[SET]  Internal resolution 1x, the Wii's 640x480 (was $w)"
Write-Output '[OK]   SI LITE applied. Start Sakura Wars V: it reads sakurawars5.ini at start.'
exit 0
