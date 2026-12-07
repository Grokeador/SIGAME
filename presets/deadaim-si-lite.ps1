# SI LITE - Resident Evil: Dead Aim (PS2), dead-aim-pc-port Alpha 1.2.0 (haaisexyz/dead-aim-pc-port-public, MIT, your own
# disc image) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in config\rda.ini (recomp/win_main.c:
# beside Resident Evil Dead Aim.exe, shared by the launcher and bin\rda_jogo.exe) the F1 menu's lightest Internal
# resolution (recomp/menu_imgui.cpp, recomp/gsgl/gsgl_ponte.c):
#   resolucao_interna=1   the 3D scene at 1x (480p, the console's own size) instead of Automatic, which follows the window:
#                         its height / 448, up to 4x (2x on a 1080p screen: 1x is a quarter of its pixels)
# Anti-aliasing, HD textures, filters, frame rate, window, controls and every other line stay. Backup first
# (rda.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'Resident Evil Dead Aim.exe'
function Test-DaDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-DaDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'DeadAimPort', 'Dead Aim', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-DaDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_DEADAIM_DIR) { $env:SIGAME_DEADAIM_DIR } else { Find-DaDir }
if (-not (Test-DaDir $Dir)) {
    Write-Output '[FAIL] Dead Aim port not found (Resident Evil Dead Aim.exe). Extract the release first, then apply again.'
    exit 2
}
$Cfg = Join-Path $Dir 'config\rda.ini'
$Bak = "$Cfg.sigame.bak"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   rda.ini restored from the backup.'
        exit 0
    }
    Write-Output '[FAIL] No backup rda.ini.sigame.bak to restore.'
    exit 3
}

if (-not (Test-Path -LiteralPath $Cfg -PathType Leaf)) {
    Write-Output '[FAIL] config\rda.ini is missing: select your ISO in the launcher (it writes it), then apply again.'
    exit 2
}
if (Get-Process -Name 'rda_jogo' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Dir, [StringComparison]::OrdinalIgnoreCase) }) {
    Write-Output '[FAIL] Dead Aim is running: close it first (its F1 menu writes rda.ini).'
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
# key=value lines read with strncmp from the line start (win_main.c; the last line of a key wins).
$hit = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i].StartsWith('resolucao_interna=')) { $lines[$i] = 'resolucao_interna=1'; $hit = $true }
}
if (-not $hit) { $lines.Add('resolucao_interna=1') }
$out = ($lines -join $nl) + $nl
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
    [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

Write-Output '[SET]  Internal resolution 1x (480p, the console''s size) instead of Automatic (2x on a 1080p window)'
Write-Output '[OK]   SI LITE applied. Press Board, then F1 > Internal resolution shows 1x 480p.'
exit 0
