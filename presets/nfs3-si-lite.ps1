# SI LITE - Need for Speed III: Hot Pursuit, NFS3 native Windows port 1.3.1 (Buyukcaglar/NFS3, MIT, your own game with
# the Modern Patch v1.6.1) - by SI NEWS, MIT. For integrated graphics, laptops and old cards. Sets in USER\port.txt, the
# port's own options file beside its nfs3.exe (src/platform/pc/main_pc.c; written with the defaults at the first start,
# src/runtime/core.c g_cfg_default), three lines the port reads when the race opens (src/platform/pc/gfx_gl.c):
#   resolution = 1280x720   race resolution instead of auto (the monitor's own, 3840x2160 on a 4K screen); the port takes
#                           any WIDTHxHEIGHT from 640x480 and its file calls a set size "lighter for older graphics cards"
#   antialias = 0           multisample anti-aliasing off instead of 4 samples
#   anisotropy = 1          anisotropic filtering off instead of 16x
# Read like the port: key = value, both trimmed, lines starting with # or ; skipped, the last line of a key wins. The key
# changes on its own lines or goes at the end; mipmaps, rumble, wheels, language and every other line stay, line ends as
# they were. The menus and movies stay 640x480, scaled (the port's own note). Backup first (port.txt.sigame.bak); -Undo
# puts it back.
param(
    [switch]$Undo
)

function Test-Nfs3Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'nfs3.exe')) -and (Test-Path -LiteralPath (Join-Path $d 'USER\port.txt'))
}
function Find-Nfs3Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Ports', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Nfs3Dir $r[0]) { return $r[0] }
        # the game folder holds an nfs3.exe too (the Modern Patch's): the port's is the one with USER\port.txt beside it
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'nfs3.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-Nfs3Dir $hit.DirectoryName) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_NFS3_DIR) { $env:SIGAME_NFS3_DIR } else { Find-Nfs3Dir }
if (-not (Test-Nfs3Dir $Dir)) {
    Write-Output '[FAIL] NFS3 native port not found (nfs3.exe with USER\port.txt beside it): start the port''s nfs3.exe once with your game folder (it writes USER\port.txt), close it, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'USER\port.txt'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   port.txt restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup port.txt.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'nfs3' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Need for Speed III is running: close it first (the port reads port.txt at start).'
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

$rows = [ordered]@{ 'resolution' = '1280x720'; 'antialias' = '0'; 'anisotropy' = '1' }
$was = @{}
foreach ($k in $rows.Keys) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $l = $lines[$i]
        if ($l.StartsWith('#') -or $l.StartsWith(';')) { continue }
        $eq = $l.IndexOf('=')
        if ($eq -lt 0 -or $l.Substring(0, $eq).Trim(" `t") -ne $k) { continue }
        $was[$k] = $l.Substring($eq + 1).Trim(" `t`r")
        $lines[$i] = "$k = $($rows[$k])"; $hit = $true
    }
    if (-not $hit) { $was[$k] = ''; $lines.Add("$k = $($rows[$k])") }
}
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$r = if ($was['resolution']) { $was['resolution'] } else { 'auto' }
Write-Output "[SET]  Race resolution 1280x720 (was $r), anti-aliasing off, anisotropic filtering off"
Write-Output '[OK]   SI LITE applied. Start the port''s nfs3.exe with your game folder: it reads USER\port.txt at start.'
exit 0
