# SI LITE - Bayonetta Origins: Cereza and the Lost Demon, Storybook 0.1.4 (Zexyen/storybook, GPL-3.0, your own game
# dump) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets one line in graphics.ini, the port's
# display and rendering file (runtime/gfx_options.c; launcher/src/config.cpp: config\ beside storybook-launcher.exe, or
# recompdata\config\ in the game folder for RecompLauncher installs, recomplauncher.json {data}/config/graphics.ini):
#   profile = low   the set the author measured for a weak or integrated GPU (Intel integrated: 4.2 ms of GPU time per
#                   fight frame instead of 9.0, the author's own graphics.ini notes): resolution_scale 0.5, the game's
#                   own texture filtering and vsync = clock, instead of custom (every key as written)
# Read like the port: "key = value", both trimmed, names in any case, lines starting with ; # or [ or without '='
# skipped, the last profile line wins. Every profile line gets the new value or it goes at the end; your window, size,
# upscaler, frame rate, HDR and every other line stay, line ends as they were. Backup first (graphics.ini.sigame.bak,
# or .sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-StorybookDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'storybook-launcher.exe')) -and
        (Test-Path -LiteralPath (Join-Path $d 'build\storybook-launcher.exe'))
}
function Find-StorybookDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-StorybookDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'storybook-launcher.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-StorybookDir $_.DirectoryName } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_CEREZA_DIR) { $env:SIGAME_CEREZA_DIR } else { Find-StorybookDir }
if (-not (Test-StorybookDir $Dir)) {
    Write-Output '[FAIL] Storybook (Bayonetta Origins recomp) not found (storybook-launcher.exe with build\storybook-launcher.exe). Extract the release first, then apply again.'
    exit 2
}
# RecompLauncher installs keep the settings in recompdata\config (the launcher copies config\ there once)
$Conf = if (Test-Path -LiteralPath (Join-Path $Dir 'recompdata')) { Join-Path $Dir 'recompdata\config' } else { Join-Path $Dir 'config' }
$Ini = Join-Path $Conf 'graphics.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   graphics.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   graphics.ini removed: the game writes its defaults again at the next start.'
        exit 0
    }
    Write-Output '[FAIL] No backup graphics.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'storybook-game' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Bayonetta Origins is running: close it first (its F1 PC settings menu writes graphics.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not $had -and -not (Test-Path -LiteralPath $Conf)) { $null = New-Item -ItemType Directory -Path $Conf -Force }
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { '' }
$bytes = if ($had) { [IO.File]::ReadAllBytes($Ini) } else { @() }
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or -not $had) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$was = ''; $hit = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    $t = $lines[$i].Trim(" `t`r`n")
    $eq = $t.IndexOf('=')
    if ($t -eq '' -or $t[0] -eq ';' -or $t[0] -eq '#' -or $t[0] -eq '[' -or $eq -lt 0) { continue }
    if ($t.Substring(0, $eq).Trim(" `t") -ne 'profile') { continue }
    $was = $t.Substring($eq + 1).Trim(" `t")
    $lines[$i] = 'profile = low'; $hit = $true
}
if (-not $hit) { $lines.Add('profile = low') }
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
if ($out -cne $text) { [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom))) }

$w = if ($was) { $was } else { 'custom' }
Write-Output "[SET]  Graphics profile low: resolution scale 0.5, the game's own texture filtering, vsync clock (was $w)"
Write-Output '[OK]   SI LITE applied. Start the game: the F1 PC settings menu shows "Set by profile = low in graphics.ini" on Internal resolution.'
exit 0
