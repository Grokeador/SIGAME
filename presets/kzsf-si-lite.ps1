# SI LITE - Killzone Shadow Fall, Killzone Shadow Fall OWL 1.0.3 native Windows port (buser2/killzone-shadowfall-owl,
# GPL-2.0, your own game's files) - by SI NEWS, MIT. For integrated graphics, laptops and old cards. Sets the launcher's
# own "Low" graphics preset (scripts/graphics_options.py PRESET_VALUES['low'], the one its Auto picks for a card with
# under 6 GB of video memory) in user\settings.ini, the port's settings file (launcher/kzsf_launcher.py: USER_DIR =
# the port's folder\user, SETTINGS_FILE = user\settings.ini, passed to bin\KillzoneShadowFall.exe at start):
#   upscale_quality=performance   the scene drawn at a smaller size and brought up to the screen by FSR/DLSS
#                                 (default native; the launcher's choices full, native, quality, balanced,
#                                 performance, ultra)
#   anisotropy=4                  texture filtering x4 (default 16)
#   lod_distance=75               objects switch to their simpler models sooner (default 100)
# mip_lod_bias stays as it is (0 in every preset of the launcher).
# Read like the port: the game (gpu/shim/gow3_settings.cpp Load) skips empty lines, lines starting with # and lines
# without '=', the last line of a key wins; the launcher (read_ini) trims key and value. Every line of the three keys
# gets the new value, a missing one goes at the end; every other line stays, line ends and BOM too. Backup first
# (settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-KzsfDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'user\settings.ini')) -and
        (Test-Path -LiteralPath (Join-Path $d 'bin\KillzoneShadowFall.exe'))
}
function Find-KzsfDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-KzsfDir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'KillzoneShadowFall.exe' -File -Recurse -Depth ($r[1] + 1) -ErrorAction SilentlyContinue)) {
            # the port's folder: the parent of bin\ (packaging/windows/package_kzsf.sh)
            $d = Split-Path -Parent $hit.DirectoryName
            if (Test-KzsfDir $d) { return $d }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_KZSF_DIR) { $env:SIGAME_KZSF_DIR } else { Find-KzsfDir }
if (-not (Test-KzsfDir $Dir)) {
    Write-Output '[FAIL] Killzone Shadow Fall OWL not found (user\settings.ini and bin\KillzoneShadowFall.exe in the port''s folder): start "Killzone Shadow Fall OWL.exe" once, close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'user\settings.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   settings.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'KillzoneShadowFall', 'Killzone Shadow Fall OWL' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Killzone Shadow Fall or its launcher is running: close both first (the launcher writes settings.ini).'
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
if ($lines.Count -eq 1 -and $lines[0] -eq '') { $lines.RemoveAt(0) }

$want = [ordered]@{ 'upscale_quality' = 'performance'; 'anisotropy' = '4'; 'lod_distance' = '75' }
$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $t = $lines[$i].Trim()
    $eq = $t.IndexOf('=')
    if ($t -eq '' -or $t[0] -eq '#' -or $eq -lt 0) { continue }
    $k = $t.Substring(0, $eq).Trim()
    if (-not $want.Contains($k)) { continue }
    if (-not $was.ContainsKey($k)) { $was[$k] = $t.Substring($eq + 1).Trim() }
    $lines[$i] = "$k=$($want[$k])"
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k=$($want[$k])") } }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

function Get-Was([string]$k, [string]$def) { if ($was.ContainsKey($k) -and $was[$k]) { return $was[$k] } return $def }
Write-Output "[SET]  Upscale quality Performance (was $(Get-Was 'upscale_quality' 'native'))"
Write-Output "[SET]  Anisotropic filtering x4 (was $(Get-Was 'anisotropy' '16'))"
Write-Output "[SET]  LOD distance 75 (was $(Get-Was 'lod_distance' '100'))"
Write-Output '[OK]   SI LITE applied. Start "Killzone Shadow Fall OWL.exe": the game reads user\settings.ini at start (the launcher''s graphics page shows the values).'
exit 0
