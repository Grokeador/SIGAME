# SI LITE - God of War II, God of War II Recompiled 0.4 native Windows port (almost-drowned-rat/God-of-War-2-Recompiled,
# GPL-3.0, your own game's disc image) - by SI NEWS, MIT. For integrated graphics, laptops and old cards. Sets one line
# in pc_settings.ini, the port's settings file in its folder (beside gow2_launcher.exe, the game in data\gow2.exe:
# ps2recomp-option-p platform.h RootDir, host/src/main.cpp), which the game reads at start:
#   texture_filtering=fast   Texture filtering Fast: textures filtered by the graphics card itself instead of Accurate
#                            (the PS2's own filter rebuilt in the shader, which Auto picks on Windows) - the port's
#                            launcher calls Fast "quicker, for weak graphics cards", its README "lighter on weak
#                            graphics cards (for example handhelds), not bit-exact" (host/src/gpu_bridge.cpp
#                            ApplyTextureFilteringSetting)
# Read like the port (host/src/settings.cpp LoadSettings): "key=value", both trimmed, lines starting with # or without
# '=' skipped, names case-sensitive, the last line of a key wins. Every texture_filtering line gets the new value or it
# goes at the end; your disc, antialiasing, render size, alpha test, logic rate and every other line stay, line ends as
# they were. Backup first (pc_settings.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-Gow2Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'pc_settings.ini')) -and
        ((Test-Path -LiteralPath (Join-Path $d 'data\gow2.exe')) -or (Test-Path -LiteralPath (Join-Path $d 'gow2.exe')))
}
function Find-Gow2Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Gow2Dir $r[0]) { return $r[0] }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'gow2.exe' -File -Recurse -Depth ($r[1] + 1) -ErrorAction SilentlyContinue)) {
            # the port's root: the exe's folder, or its parent when the exe sits in data\ (RootDir)
            $d = $hit.DirectoryName
            if ((Split-Path -Leaf $d) -eq 'data') { $d = Split-Path -Parent $d }
            if (Test-Gow2Dir $d) { return $d }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_GOW2_DIR) { $env:SIGAME_GOW2_DIR } else { Find-Gow2Dir }
if (-not (Test-Gow2Dir $Dir)) {
    Write-Output '[FAIL] God of War II Recompiled not found (pc_settings.ini beside gow2_launcher.exe, the game in data\gow2.exe): start the game once and choose your disc image, close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'pc_settings.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   pc_settings.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup pc_settings.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'gow2', 'gow2_launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] God of War II or its launcher is running: close it first (the port reads pc_settings.ini at start and writes it from its menus).'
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

$was = ''; $hit = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    $l = $lines[$i]
    $eq = $l.IndexOf('=')
    if ($l -eq '' -or $l[0] -eq '#' -or $eq -lt 0) { continue }
    if ($l.Substring(0, $eq).Trim(" `t`r`n") -cne 'texture_filtering') { continue }
    $was = $l.Substring($eq + 1).Trim(" `t`r`n")
    $lines[$i] = 'texture_filtering=fast'; $hit = $true
}
if (-not $hit) { $lines.Add('texture_filtering=fast') }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$w = if ($was) { $was } else { 'auto' }
Write-Output "[SET]  Texture filtering Fast, by the graphics card (was $w)"
Write-Output '[OK]   SI LITE applied. Start gow2_launcher.exe: the game reads pc_settings.ini at start (the launcher''s advanced Texture filtering option shows it).'
exit 0
