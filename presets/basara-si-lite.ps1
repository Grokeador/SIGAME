# SI LITE - Sengoku BASARA: Sanada Yukimura-den, native Windows port 1.0.0 by DateMasanaga (GPL-2.0, your own PS4 dump
# CUSA04918 / CUSA04243) - by SI NEWS, MIT. For integrated graphics, laptops and 8 GB PCs. Sets the launcher's own
# lightest Graphics Preset, "Low / Smooth", with the exact values its code puts on it (launcher/win/yukimura_win_ui.cpp,
# apply_preset 0; the README: 720p + FSR 1 + Low-Memory Mode for 8 GB RAM), instead of Balanced (native 1080p, 8x
# anisotropic, sharpening) that the launcher picks on PCs with more than 9 GB:
#   user\settings.cfg   preset=0 resolution=1 (720p) fps_limit=60 aniso=2 fsr1=1 rcas=0 vsync=1 low_mem=1
#                       (low_mem: the launcher gives the game a 2560 MB memory budget)
#   user\yukimura.ini   render_resolution=720p fps_limit=60 anisotropy=2 fsr1=1 rcas=0 vsync=1, only when it exists:
#                       the launcher reads FSR 1, sharpening and VSync back from it and rewrites it at every launch
# Read like the launcher: "key=value", names exact, the last line wins. Every line of these keys gets the new value or it
# goes at the end; game folder, window mode, graphics card, language, HUD, cheats, DLC and every other line stay, line
# ends as they were. Backup first (<file>.sigame.bak, or .sigame.new when there was no file); -Undo puts both back.
param(
    [switch]$Undo
)

function Test-BasaraDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'bin\yukimura-core.exe'))
}
function Find-BasaraDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 2)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-BasaraDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'yukimura-core.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { $_.Directory.Name -eq 'bin' } | Select-Object -First 1
        if ($hit) { return $hit.Directory.Parent.FullName }
    }
    return $null
}

$Dir = if ($env:SIGAME_BASARA_DIR) { $env:SIGAME_BASARA_DIR } else { Find-BasaraDir }
if (-not (Test-BasaraDir $Dir)) {
    Write-Output '[FAIL] Sengoku BASARA Yukimura-den port not found (bin\yukimura-core.exe). Extract the Win zip and open its launcher once, then apply again.'
    exit 2
}
$User = Join-Path $Dir 'user'
$Files = @((Join-Path $User 'settings.cfg'), (Join-Path $User 'yukimura.ini'))

if ($Undo) {
    $done = 0
    foreach ($f in $Files) {
        if (Test-Path -LiteralPath "$f.sigame.bak") {
            Copy-Item -LiteralPath "$f.sigame.bak" -Destination $f -Force
            Remove-Item -LiteralPath "$f.sigame.bak" -Force; $done++
        } elseif (Test-Path -LiteralPath "$f.sigame.new") {
            if (Test-Path -LiteralPath $f) { Remove-Item -LiteralPath $f -Force }
            Remove-Item -LiteralPath "$f.sigame.new" -Force; $done++
        }
    }
    if ($done -eq 0) { Write-Output '[FAIL] No backup settings.cfg.sigame.bak to restore.'; exit 3 }
    Write-Output '[OK]   settings.cfg and yukimura.ini restored from the backup: the launcher shows your old preset again.'
    exit 0
}

$full = (Resolve-Path -LiteralPath $Dir).Path.TrimEnd('\') + '\'
if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($full, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] The game or its launcher is running: close both first (the launcher rewrites these files).'
    exit 4
}

function Set-Keys([string]$f, $set, [bool]$create) {
    $had = Test-Path -LiteralPath $f
    if (-not $had -and -not $create) { return }
    if (-not $had -and -not (Test-Path -LiteralPath $User)) { $null = New-Item -ItemType Directory -Path $User -Force }
    if (-not (Test-Path -LiteralPath "$f.sigame.bak") -and -not (Test-Path -LiteralPath "$f.sigame.new")) {
        if ($had) { Copy-Item -LiteralPath $f -Destination "$f.sigame.bak" -Force }
        else { [IO.File]::WriteAllText("$f.sigame.new", '') }
    }
    $bytes = if ($had) { [IO.File]::ReadAllBytes($f) } else { @() }
    $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $text = if ($had) { [IO.File]::ReadAllText($f) } else { '' }
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.Generic.List[string]
    if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
    $endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
    if ($endNl) { $lines.RemoveAt($lines.Count - 1) }
    $hit = @{}
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $eq = $lines[$i].IndexOf('=')
        if ($eq -lt 0) { continue }
        $k = $lines[$i].Substring(0, $eq)
        if (-not ($set.Keys -ccontains $k)) { continue }
        $lines[$i] = "$k=$($set[$k])"; $hit[$k] = $true
    }
    foreach ($k in $set.Keys) { if (-not $hit[$k]) { $lines.Add("$k=$($set[$k])") } }
    $out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
    if ($out -cne $text -or $bom) { [IO.File]::WriteAllText($f, $out, (New-Object System.Text.UTF8Encoding($false))) }
}

$was = 'Balanced'
if (Test-Path -LiteralPath $Files[0]) {
    foreach ($l in [IO.File]::ReadAllLines($Files[0])) {
        if ($l.StartsWith('preset=')) { $was = switch ($l.Substring(7).Trim()) { '0' { 'Low / Smooth' } '2' { 'High Quality' } '3' { 'Custom' } default { 'Balanced' } } }
    }
}
Set-Keys $Files[0] ([ordered]@{ preset = '0'; resolution = '1'; fps_limit = '60'; aniso = '2'; fsr1 = '1'; rcas = '0'; vsync = '1'; low_mem = '1' }) $true
Set-Keys $Files[1] ([ordered]@{ render_resolution = '720p'; fps_limit = '60'; anisotropy = '2'; fsr1 = '1'; rcas = '0'; vsync = '1' }) $false

Write-Output "[SET]  Graphics Preset Low / Smooth: 720p with FSR 1, 60 fps limit, VSync, 2x anisotropic, no sharpening, Low-Memory Mode (was $was)"
Write-Output '[OK]   SI LITE applied. Open the launcher: Graphics Preset shows Low / Smooth; click Launch Game.'
exit 0
