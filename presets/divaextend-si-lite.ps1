# SI LITE - Hatsune Miku: Project DIVA extend, DivaExtendRecomp PC port (abdiCobos/DivaExtendRecomp, MIT, built from
# your own ISO) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Written in game\data\settings.ini
# under the folder with DivaExtendRecomp.exe, the file the launcher's Options write and the game reads at start
# (src/host/settings.c: "key = value" lines, '#' ';' lines skipped, exact key names, the last line wins). The port's own
# notes in that file:
#   escala = 1        ("Resolucion interna, de 1 a 8 veces la de la PSP (480x272). 1 para equipos modestos";
#                      default 2)
#   60fps = 0         (the original 30 FPS: 60 is "experimental; casi duplica el trabajo de la grafica")
#   renderizador = gl (OpenGL 3.3, "recomendado"; software is "sin GPU, mas lento")
# Window, smoothing, VSync, FPS counter, volume, language, controls and every other line stay, line ends and BOM too.
# Close the game and the launcher first (the launcher writes settings.ini). Backup first (settings.ini.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

function Test-DivaDir([string]$d) {
    return $d -and ((Test-Path -LiteralPath (Join-Path $d 'DivaExtendRecomp.exe')) -or
        (Test-Path -LiteralPath (Join-Path $d 'build\game\diva_extend.exe')))
}
function Find-DivaDir {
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
        if (Test-DivaDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'DivaExtendRecomp.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_DIVA_DIR) { $env:SIGAME_DIVA_DIR } else { Find-DivaDir }
if (-not (Test-DivaDir $Dir)) {
    Write-Output '[FAIL] DivaExtendRecomp not found (DivaExtendRecomp.exe). Unzip the release, open DivaExtendRecomp.exe and prepare the game first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'game\data\settings.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup settings.ini.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Ini -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   settings.ini restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] game\data\settings.ini not found: open DivaExtendRecomp.exe, open Options once, close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'DivaExtendRecomp', 'diva_launcher', 'diva_extend' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] The game or its launcher is running: close both first (the launcher writes settings.ini).'
    exit 4
}

$want = [ordered]@{
    'escala'       = '1'
    '60fps'        = '0'
    'renderizador' = 'gl'
}

$text = [IO.File]::ReadAllText($Ini)
$bytes = [IO.File]::ReadAllBytes($Ini)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# the port's parser: trimmed line, '#' ';' skipped, key and value trimmed around the first '=', exact names
$keys = @($want.Keys)
$was = @{}
for ($i = 0; $i -lt $lines.Count; $i++) {
    $s = $lines[$i].Trim()
    if ($s -eq '' -or $s[0] -eq '#' -or $s[0] -eq ';') { continue }
    $eq = $s.IndexOf('=')
    if ($eq -lt 0) { continue }
    $k = $s.Substring(0, $eq).Trim()
    if (-not ($keys -ccontains $k)) { continue }
    $was[$k] = $s.Substring($eq + 1).Trim()
    $lines[$i] = "$k = $($want[$k])"
}
foreach ($k in $want.Keys) { if (-not $was.ContainsKey($k)) { $lines.Add("$k = $($want[$k])") } }
$out = ($lines -join $nl) + $(if ($endNl -or $text -eq '') { $nl } else { '' })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$ws = if ($was.ContainsKey('escala')) { $was['escala'] } else { 'not set (2)' }
Write-Output "[SET]  Internal resolution 1x (480x272), the port's choice for modest PCs (was $ws)"
Write-Output '[SET]  The original 30 FPS (60 nearly doubles the graphics work), OpenGL renderer'
Write-Output '[OK]   SI LITE applied. Open DivaExtendRecomp.exe: Options shows these values. Press Play.'
exit 0
