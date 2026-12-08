# SI LITE - Super Mario RPG (Switch, 2023), SMRPG Recomp native PC port (ElKiro1311/smrpg-recompiled, MIT, your own
# copy of the game) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. The port's defaults
# (runtime/settings.c) draw sharper than the Switch: 16x anisotropic filtering and 4096 shadows ("the game's 2048").
# This writes the port's own lighter choices in larecomp.ini, the file its F1 menu saves:
#   resolution = 50%     (Internal resolution: "75% / 50% / 25%: a share of the display, for slower machines", menu.mm)
#   shadows = 0          ("Game default (2048)"; settings.c: "0 (or 2048) = the game's own")
#   aniso = 0            (settings.c: "0 = the game's own")
#   supersample = 1      (no supersampling, the default)
#   antialias = smaa     (the default; settings.c: SMAA "costs next to nothing", FSR / DLSS cost more)
# larecomp.ini is next to the saves in the game's folder (GUIDE.md: installing over it keeps save/ and larecomp.ini).
# "key = value" lines (settings.c settings_load_file); every other line (window, frame limit, HDR, controls,
# randomizer) stays, line ends and BOM too. Close the game first. Backup first (larecomp.ini.sigame.bak); -Undo.
param(
    [switch]$Undo
)

function Find-SmrpgIni {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($p in $env:LOCALAPPDATA, $env:ProgramFiles, ${env:ProgramFiles(x86)}) { if ($p) { $roots += , @($p, 2) } }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 2)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        $exe = Get-ChildItem -LiteralPath $r[0] -Filter 'smrpg-recomp.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($exe) {
            # the exe's own folder, or the installation folder above it (game\ or build\)
            foreach ($d in $exe.DirectoryName, (Split-Path -Parent $exe.DirectoryName)) {
                if ($d -and (Test-Path -LiteralPath (Join-Path $d 'larecomp.ini'))) { return $d }
            }
            return $exe.DirectoryName
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_SMRPG_DIR) { $env:SIGAME_SMRPG_DIR } else { Find-SmrpgIni }
if (-not $Dir) {
    Write-Output '[FAIL] SMRPG Recomp not found (smrpg-recomp.exe). Install the port first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'larecomp.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup larecomp.ini.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Ini -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   larecomp.ini restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] larecomp.ini not found: start the game, open the menu (F1), press Save, close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'smrpg-recomp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Super Mario RPG (SMRPG Recomp) is running: close it first (its menu saves larecomp.ini).'
    exit 4
}

$want = [ordered]@{
    'resolution'  = '50%'
    'shadows'     = '0'
    'aniso'       = '0'
    'supersample' = '1'
    'antialias'   = 'smaa'
}

$text = [IO.File]::ReadAllText($Ini)
$bytes = [IO.File]::ReadAllBytes($Ini)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    # the port's parser: sscanf " %63[^= ] = %127[^\n]", names with their case, every line read (the last one wins)
    if ($lines[$i] -cmatch '^\s*([^=\s]+)\s*=\s*(.*)$' -and @($want.Keys) -ccontains $Matches[1]) {
        $k = $Matches[1]
        $was[$k] = $Matches[2].Trim()
        $lines[$i] = "$k = $($want[$k])"
    }
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k = $($want[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or $text -eq '') { $nl } else { '' })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$wr = if ($was['resolution']) { $was['resolution'] } else { 'not set' }
$wsh = if ($was['shadows']) { $was['shadows'] } else { 'not set' }
Write-Output "[SET]  Internal resolution 50% of the display, the port's choice for slower machines (was $wr)"
Write-Output "[SET]  Shadows at the game's own 2048 (shadows = 0, was $wsh); anisotropic filtering the game's own; no supersampling; SMAA"
Write-Output '[OK]   SI LITE applied. Start the game: F1 > Video shows the new values.'
exit 0
