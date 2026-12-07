# SI LITE - Paper Mario: The Thousand-Year Door (Switch), TTYDRecomp v0.0.1 (gminustwo/ttydrecomp, MIT, your own game
# dump) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in ttydrecomp.ini (runtime/paths.c:
# user\ beside ttydrecomp.exe; recomplauncher.json: or %LOCALAPPDATA%\ttydrecomp\user for RecompLauncher installs) two
# Video tab settings (runtime/settings.c):
#   aniso = 4            texture filtering 4x, the value of the author's own Steam Deck Performance preset, instead of
#                        the port's default 16x
#   resolution = 75%     the game drawn at 75% of the display (the Video tab's share of the display), scaled up with
#                        the port's default FSR 1, instead of match (the full display)
# Game resolution, anti-aliasing (off by default), frame rate, window, controls and every other line stay. Backup
# first (ttydrecomp.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'ttydrecomp.exe'
function Find-TtDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'TTYDRecomp', 'ttydrecomp', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Path -LiteralPath (Join-Path $r[0] $Exe)) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

# The folders recomplauncher.json lists for ttydrecomp.ini: user\ beside the exe, and the RecompLauncher one.
$Dir = if ($env:SIGAME_TTYD_DIR) { $env:SIGAME_TTYD_DIR } else { Find-TtDir }
$Local = if ($env:SIGAME_TTYD_LOCAL) { $env:SIGAME_TTYD_LOCAL } else { Join-Path $env:LOCALAPPDATA 'ttydrecomp' }
$Dirs = @()
if ($Dir -and (Test-Path -LiteralPath (Join-Path $Dir $Exe))) { $Dirs += Join-Path $Dir 'user' }
$Dirs += Join-Path $Local 'user'

if ($Undo) {
    $done = 0
    foreach ($d in $Dirs) {
        $b = Join-Path $d 'ttydrecomp.ini.sigame.bak'
        if (Test-Path -LiteralPath $b) {
            Copy-Item -LiteralPath $b -Destination (Join-Path $d 'ttydrecomp.ini') -Force
            Remove-Item -LiteralPath $b -Force
            $done++
        }
    }
    if ($done) {
        Write-Output "[OK]   ttydrecomp.ini restored from the backup ($done file(s))."
        exit 0
    }
    Write-Output '[FAIL] No backup ttydrecomp.ini.sigame.bak to restore.'
    exit 3
}

$Cfgs = @($Dirs | ForEach-Object { Join-Path $_ 'ttydrecomp.ini' } | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf })
if (-not $Cfgs.Count) {
    Write-Output '[FAIL] ttydrecomp.ini not found: start ttydrecomp.exe once (it writes user\ttydrecomp.ini), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'ttydrecomp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Paper Mario (ttydrecomp) is running: close it first (it saves ttydrecomp.ini from its menu).'
    exit 4
}

foreach ($Cfg in $Cfgs) {
    $Bak = "$Cfg.sigame.bak"
    $bytes = [IO.File]::ReadAllBytes($Cfg)
    $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $text = [IO.File]::ReadAllText($Cfg)
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
    $endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
    if ($endNl) { $lines.RemoveAt($lines.Count - 1) }
    # "key = value" lines as settings_save writes them (the last line of a key wins): every line of the key gets the value.
    $rows = [ordered]@{ 'aniso' = '4'; 'resolution' = '75%' }
    foreach ($k in $rows.Keys) {
        $hit = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
        }
        if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
    }
    $out = ($lines -join $nl) + $nl
    if ($out -cne $text) {
        if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
        [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
    }
}

Write-Output "[SET]  Texture filtering 4x instead of 16x, Resolution 75% of the display (FSR 1) instead of match ($($Cfgs.Count) file(s))"
Write-Output '[OK]   SI LITE applied. Start ttydrecomp.exe: it reads ttydrecomp.ini at start.'
exit 0
