# SI LITE - Jet Set Radio Future, JSRF-Recomp native PC port (Miggas/JSRF-Recomp, MIT, your own game dump) - by SI
# NEWS, MIT. For integrated graphics, laptops and weak cards. The port ships jsrf.ini with RECOMP_GL_SCALE=2 (1280x960)
# and RECOMP_GL_ANISO=16 (jsrf_recomp/portable/jsrf.ini). The file's own comments list the lightest values:
#   RECOMP_GL_SCALE=1   ("Internal resolution: 1 = 640x480", the Xbox's own)
#   RECOMP_GL_ANISO=2   ("Anisotropic filtering: 2, 4, 8 or 16")
# Anti-aliasing and MSAA stay as the file has them (off by default); [draw distance] is not touched (the file: "Don't
# change anything here"). jsrf.ini sits next to jsrf_recomp.exe in the game folder (README section 6; main.c
# ini_load: NAME=value lines, ';' '#' '[' lines skipped, names without case, the last line wins). Every active line of
# the two names is set, a missing one goes under [display]; every other line stays, line ends and BOM too.
# Steam launch options or a .bat that set the same names win over the file (main.c). Close the game and the
# launcher's Settings tab first. Backup first (jsrf.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-JsrfDir([string]$d) { return $d -and (Test-Path -LiteralPath (Join-Path $d 'jsrf_recomp.exe')) }
function Find-JsrfDir {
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
        if (Test-JsrfDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'jsrf_recomp.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_JSRF_DIR) { $env:SIGAME_JSRF_DIR } else { Find-JsrfDir }
if (-not (Test-JsrfDir $Dir)) {
    Write-Output '[FAIL] JSRF-Recomp not found (jsrf_recomp.exe). Build the game with the launcher first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'jsrf.ini'
$Bak = "$Ini.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup jsrf.ini.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Ini -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   jsrf.ini restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Ini)) {
    Write-Output '[FAIL] jsrf.ini not found next to jsrf_recomp.exe: copy the default one from source\jsrf_recomp\portable next to it, then apply again.'
    exit 2
}
if (Get-Process -Name 'jsrf_recomp', 'jsrf_launcher' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Jet Set Radio Future or its launcher is running: close both first (the launcher''s Settings tab writes jsrf.ini).'
    exit 4
}

$text = [IO.File]::ReadAllText($Ini)
$bytes = [IO.File]::ReadAllBytes($Ini)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$want = [ordered]@{ 'RECOMP_GL_SCALE' = '1'; 'RECOMP_GL_ANISO' = '2' }
$was = @{}
$disp = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    $t = $lines[$i].Trim()
    if ($t -ieq '[display]') { $disp = $i; continue }
    # the port's parser: skip empty, ';' '#' '[' lines; name trimmed before the first '=', compared without case
    if (-not $t -or $t[0] -in ';', '#', '[') { continue }
    $eq = $t.IndexOf('=')
    if ($eq -lt 0) { continue }
    $k = $t.Substring(0, $eq).Trim().ToUpperInvariant()
    if (-not $want.Contains($k)) { continue }
    $was[$k] = (($t.Substring($eq + 1) -split '\s;', 2)[0]).Trim()
    $lines[$i] = "$k=$($want[$k])"
}
$add = @($want.Keys | Where-Object { -not $was.ContainsKey($_) } | ForEach-Object { "$_=$($want[$_])" })
if ($add.Count) {
    if ($disp -ge 0) { $lines.InsertRange($disp + 1, [string[]]$add) }
    else { $lines.Add('[display]'); $lines.AddRange([string[]]$add) }
}
$out = ($lines -join $nl) + $(if ($endNl -or $text -eq '') { $nl } else { '' })
if ($out -cne $text) {
    if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    [IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($bom)))
}

$ws = if ($was['RECOMP_GL_SCALE']) { $was['RECOMP_GL_SCALE'] } else { 'not set' }
$wa = if ($was['RECOMP_GL_ANISO']) { $was['RECOMP_GL_ANISO'] } else { 'not set' }
Write-Output "[SET]  Internal resolution 640x480, the Xbox's own: RECOMP_GL_SCALE=1 (was $ws)"
Write-Output "[SET]  Anisotropic filtering at the file's lowest: RECOMP_GL_ANISO=2 (was $wa)"
Write-Output '[INFO] Steam launch options or a .bat that set these names win over jsrf.ini: remove them there.'
Write-Output '[OK]   SI LITE applied. Start the game from the launcher: its Settings tab shows the new values.'
exit 0
