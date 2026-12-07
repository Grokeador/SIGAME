# SI LITE - Monster Hunter XX and Monster Hunter Generations (3DS), xx-native 1.0.2.6 (khorne-hub/xx-native, GPL-3.0,
# your own game) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in mh4u-app.ini (pc/pc_app.h:
# beside MHXX.exe) two F1 settings (app_settings.h, app_settings.cpp render_scale_times, app_live.h):
#   [Graphics] RenderScale = 50   the 3D at 50% instead of the default 100%: 2x the 3DS's 400 x 240 on a 1080p window
#                                 instead of 5x (16% of the pixels)
#   [Graphics] Shadows = off      the native renderer's shadows off, as the port's own Low-end mode does
# Window, V-Sync, upscale filter, controls, saves and every other line stay. Backup first (mh4u-app.ini.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'MHXX.exe'
function Find-MxDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'MHXX', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Path -LiteralPath (Join-Path $r[0] $Exe)) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

# The program's home as pc_app.h names it: MH4U_HOME, or else the folder MHXX.exe is in.
$Dir = if ($env:SIGAME_MHXX_DIR) { $env:SIGAME_MHXX_DIR } elseif ($env:MH4U_HOME) { $env:MH4U_HOME } else { Find-MxDir }
if (-not $Dir -or -not (Test-Path -LiteralPath $Dir -PathType Container)) {
    Write-Output '[FAIL] MHXX not found (MHXX.exe). Unzip the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'mh4u-app.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   mh4u-app.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup mh4u-app.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] mh4u-app.ini not found: start MHXX.exe once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'MHXX' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Monster Hunter (MHXX) is running: close it first (its F1 settings write mh4u-app.ini).'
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

# [Sections] and "Key = value" lines as app_settings.cpp writes them (app_settings.h).
$rows = @(
    @('Graphics', 'RenderScale', '50'),
    @('Graphics', 'Shadows', 'off')
)
foreach ($row in $rows) {
    $sec, $k, $v = $row
    $cur = ''; $hit = $false; $last = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*\[([^\]]+)\]\s*$') { $cur = $Matches[1].Trim(); continue }
        if ($cur -ne $sec) { continue }
        if ($lines[$i].Trim()) { $last = $i }
        if ($lines[$i] -match "^\s*$k\s*=") { $lines[$i] = "$k = $v"; $hit = $true }
    }
    if ($hit) { continue }
    if ($last -lt 0) {
        $h = -1
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match "^\s*\[\s*$sec\s*\]\s*$") { $h = $i } }
        if ($h -ge 0) { $last = $h }
    }
    if ($last -ge 0) { $lines.Insert($last + 1, "$k = $v") }
    else {
        if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
        $lines.Add("[$sec]"); $lines.Add("$k = $v")
    }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  3D resolution 50% (2x the 3DS on a 1080p window instead of 5x), Shadows off'
Write-Output '[OK]   SI LITE applied. Start MHXX.exe: it reads mh4u-app.ini at start.'
exit 0
