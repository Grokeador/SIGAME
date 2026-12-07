# SI LITE - Luigi's Mansion 2 HD, LM2 Recomp 0.1.5 (williamlavant7-dev/LM2-Recomp, MIT, your own game files) - by
# SI NEWS, MIT. For integrated graphics, laptops and weak cards. Writes to lm2recomp.ini in the data folder
# (runtime/paths.c: the folder of files\lm2recomp.exe, or the folder the start screen chose, kept in its data_root.txt)
# the lightest values of the port's own Graphics menu (runtime/ui/menu.mm, its help text):
#   resolution = 50%           "75%, 50% and 25% are for slower machines" (the default matches the display)
#   dynamic_resolution = 0     "The Resolution setting is set aside while it's on"
#   antialias = off            no SMAA
#   ambient_occlusion = off    "Off removes them" (the soft shadows in corners)
#   shadows = 0.5x             "0.5x is faster with blockier edges"; shadows stay
# Every other line stays (window, upscaler, frame rate, sound, controls, recording). Lines as runtime/settings.c
# settings_load reads them: name = value. The port writes lm2recomp.ini from its menu, so a missing one is created.
# Backup first (lm2recomp.ini.sigame.bak, or a .sigame.new marker when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'lm2recomp.exe'
function Test-LmDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-LmDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'LM2 Recomp', 'LM2Recomp', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-LmDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_LM2RECOMP_DIR) { $env:SIGAME_LM2RECOMP_DIR } else { Find-LmDir }
if (-not (Test-LmDir $Dir)) {
    Write-Output '[FAIL] LM2 Recomp not found (files\lm2recomp.exe). Extract the release first, then apply again.'
    exit 2
}
# The data folder as paths.c picks it: the one in data_root.txt beside lm2recomp.exe if it is there, else that folder.
$User = $Dir
$ptr = Join-Path $Dir 'data_root.txt'
if (Test-Path -LiteralPath $ptr -PathType Leaf) {
    $p = (@(Get-Content -LiteralPath $ptr -TotalCount 1) + '')[0].Trim()
    if ($p -and (Test-Path -LiteralPath $p -PathType Container)) { $User = $p }
}
$Cfg = Join-Path $User 'lm2recomp.ini'
$Bak = "$Cfg.sigame.bak"
$New = "$Cfg.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   lm2recomp.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Cfg) { Remove-Item -LiteralPath $Cfg -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   lm2recomp.ini removed: the port is back to its own defaults.'
        exit 0
    }
    Write-Output '[FAIL] No backup lm2recomp.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg) -and (Test-Path -LiteralPath (Join-Path $User 'larecomp.ini'))) {
    Write-Output '[FAIL] An older larecomp.ini is there: start LM2 Recomp once (it renames it to lm2recomp.ini), close it, then apply again.'
    exit 5
}
if (Get-Process -Name 'lm2recomp' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] LM2 Recomp is running: close it first (its menu writes lm2recomp.ini).'
    exit 4
}

$text = ''
if (Test-Path -LiteralPath $Cfg) {
    if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    $text = [IO.File]::ReadAllText($Cfg)
} else {
    [IO.File]::WriteAllText($New, '')
    $text = ''
}
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text) { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# Names as settings_load reads them (sscanf " %63[^= ] = ..."): the text before the first '=' or space.
$rows = [ordered]@{ 'resolution' = '50%'; 'dynamic_resolution' = '0'; 'antialias' = 'off'; 'ambient_occlusion' = 'off'; 'shadows' = '0.5x' }
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^= \t]+)')
        if ($m.Success -and $m.Groups[1].Value -ceq $k) { $lines[$i] = "$k = $($rows[$k])"; $hit = $true }
    }
    if (-not $hit) { $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
[IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  Resolution 50%, Dynamic resolution off, Anti-aliasing off, Ambient occlusion off, Shadows 0.5x'
Write-Output '[OK]   SI LITE applied. Start vacuum.exe: the Graphics settings show the new values.'
exit 0
