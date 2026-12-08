# SI LITE - Road Rash (Windows 95), rr95 1.0.0 enhanced source port (xzyxzy/rr95, AGPL-3.0, your own game files) - by
# SI NEWS, MIT. For integrated graphics, laptops and old processors. Sets in rr95.ini, the port's own settings file
# (beside rr95.exe, or rr95\rr95.ini in your Documents: docs/SETTINGS.md), one row of its [Display] table:
#   frame_limit = 60   FPS Limit 60 in local races instead of 120; the port's own note: "30 or 60: original 60 Hz;
#                      120: native 120 Hz" (src/settings/settings_schema.c), so the race simulation goes back to the
#                      game's own 60 Hz instead of running at 120 Hz
# Read like the port (src/settings/settings_ini.c): [section] and key = value, names trimmed, capitals ignored, lines
# starting with ; or # skipped. The key changes on its own lines or goes at the end of [Display] (made when missing);
# every other line stays, line ends as they were. Both files are set when both exist. Backup first (rr95.ini.sigame.bak);
# -Undo puts it back.
param(
    [switch]$Undo
)

function Find-Rr95Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Path -LiteralPath (Join-Path $r[0] 'rr95.ini')) { if (Test-Path -LiteralPath (Join-Path $r[0] 'rr95.exe')) { return $r[0] } }
        foreach ($hit in (Get-ChildItem -LiteralPath $r[0] -Filter 'rr95.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue)) {
            if (Test-Path -LiteralPath (Join-Path $hit.DirectoryName 'rr95.ini')) { return $hit.DirectoryName }
        }
    }
    return $null
}

$Dir = if ($env:SIGAME_RR95_DIR) { $env:SIGAME_RR95_DIR } else { Find-Rr95Dir }
$Docs = if ($env:SIGAME_RR95_DOCS) { $env:SIGAME_RR95_DOCS } else { Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'rr95' }
$cfgs = @()
if ($Dir -and (Test-Path -LiteralPath (Join-Path $Dir 'rr95.exe')) -and (Test-Path -LiteralPath (Join-Path $Dir 'rr95.ini'))) { $cfgs += (Join-Path $Dir 'rr95.ini') }
if ($Docs -and (Test-Path -LiteralPath (Join-Path $Docs 'rr95.ini'))) { $cfgs += (Join-Path $Docs 'rr95.ini') }
if (-not $cfgs) {
    Write-Output '[FAIL] rr95 not found (rr95.ini beside rr95.exe or in Documents\rr95): start rr95.exe once with your Road Rash folder (it writes rr95.ini), close it, then apply again.'
    exit 2
}

if ($Undo) {
    $done = 0
    foreach ($Cfg in $cfgs) {
        $Bak = "$Cfg.sigame.bak"
        if (Test-Path -LiteralPath $Bak) {
            Copy-Item -LiteralPath $Bak -Destination $Cfg -Force
            Remove-Item -LiteralPath $Bak -Force
            Write-Output "[OK]   $Cfg restored from the backup."
            $done++
        }
    }
    if ($done) { exit 0 }
    Write-Output '[FAIL] No backup rr95.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'rr95' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] rr95 is running: close it first (it saves rr95.ini).'
    exit 4
}

$sec = 'Display'; $k = 'frame_limit'; $v = '60'
foreach ($Cfg in $cfgs) {
    $Bak = "$Cfg.sigame.bak"
    $bytes = [IO.File]::ReadAllBytes($Cfg)
    $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $text = [IO.File]::ReadAllText($Cfg)
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
    if ($lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq '') { $lines.RemoveAt($lines.Count - 1) }

    $cur = ''; $hit = $false; $last = -1; $head = -1; $was = ''
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if (-not $t -or $t.StartsWith(';') -or $t.StartsWith('#')) { continue }
        if ($t.StartsWith('[')) {
            $c = $t.IndexOf(']'); $cur = if ($c -gt 0) { $t.Substring(1, $c - 1).Trim() } else { '' }
            if ($cur -eq $sec) { $head = $i }
            continue
        }
        if ($cur -ne $sec) { continue }
        $last = $i
        $eq = $t.IndexOf('=')
        if ($eq -lt 0 -or $t.Substring(0, $eq).Trim() -ne $k) { continue }
        $was = ($t.Substring($eq + 1) -replace '\s[;#].*$', '').Trim()
        $lines[$i] = "$k = $v"; $hit = $true
    }
    if (-not $hit) {
        if ($last -lt 0) { $last = $head }
        if ($last -ge 0) { $lines.Insert($last + 1, "$k = $v") }
        else {
            if ($lines.Count -and $lines[$lines.Count - 1].Trim()) { $lines.Add('') }
            $lines.Add("[$sec]"); $lines.Add("$k = $v")
        }
    }
    $out = ($lines -join $nl) + $nl
    if ($out -cne $text) {
        if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
        [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
    }
    $w = if ($was) { $was } else { '120' }
    Write-Output "[SET]  FPS Limit 60, the game's own 60 Hz races (was $w): $Cfg"
}
Write-Output '[OK]   SI LITE applied. Start rr95.exe: it reads rr95.ini at start.'
exit 0
