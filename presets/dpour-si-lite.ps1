# SI LITE - Silent Hill: Downpour, DownpourRecomp 1.1.8 (LittleBitUA/DownpourRecomp, BSD-3-Clause, your own game
# disc) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. The port ships 2x supersampling
# (resolution_scale = 2, the README's downpour.toml defaults); the author's own table "Recommended settings"
# (docs/v1.0-resolution-scale-notes.md) gives "Best perf, soft picture" = resolution_scale 1 with fxaa and fsr3,
# which are already the shipped defaults. So this sets the internal resolution to 1x, written the way the port's own
# F4 overlay writes it (rexglue-sdk-dpour src/ui/overlay/simple_settings_overlay.cpp: the same value in all three):
#   resolution_scale = 1, draw_resolution_scale_x = 1, draw_resolution_scale_y = 1   (allowed: 1, 2, 3)
# downpour.toml sits next to the executable (README); the runtime reads top-level keys only (keys under a [table]
# get the table name in front, src/core/cvar.cpp ApplyTomlTable), so ours go before the first [table]. Every other
# line stays, line ends and BOM as they were. Start the game once first (the launcher writes downpour.toml and
# picks the right render path for your GPU). Backup first (downpour.toml.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-DownpourDir([string]$d) {
    return $d -and ((Test-Path -LiteralPath (Join-Path $d 'downpour.exe')) -or
        (Test-Path -LiteralPath (Join-Path $d 'PlayDownpour.exe')))
}
function Find-DownpourDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-DownpourDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'PlayDownpour.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_DPOUR_DIR) { $env:SIGAME_DPOUR_DIR } else { Find-DownpourDir }
if (-not (Test-DownpourDir $Dir)) {
    Write-Output '[FAIL] DownpourRecomp not found (PlayDownpour.exe or downpour.exe). Extract the release first, then apply again.'
    exit 2
}
$Toml = Join-Path $Dir 'downpour.toml'
$Bak = "$Toml.sigame.bak"

if ($Undo) {
    if (-not (Test-Path -LiteralPath $Bak)) { Write-Output '[FAIL] No backup downpour.toml.sigame.bak to restore.'; exit 3 }
    Copy-Item -LiteralPath $Bak -Destination $Toml -Force
    Remove-Item -LiteralPath $Bak -Force
    Write-Output '[OK]   downpour.toml restored from the backup.'
    exit 0
}

if (-not (Test-Path -LiteralPath $Toml)) {
    Write-Output '[FAIL] downpour.toml not found: start the game once with PlayDownpour.exe, close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'downpour', 'PlayDownpour' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Silent Hill: Downpour or its launcher is running: close both first (they write downpour.toml).'
    exit 4
}

if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Toml -Destination $Bak -Force }
$text = [IO.File]::ReadAllText($Toml)
$bytes = [IO.File]::ReadAllBytes($Toml)
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$nl = if ($text.Contains("`r`n") -or $text -eq '') { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
if ($text -ne '') { foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) } }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

$keys = 'resolution_scale', 'draw_resolution_scale_x', 'draw_resolution_scale_y'
$was = @{}
$firstTable = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    $t = $lines[$i].Trim(" `t")
    if ($t.StartsWith('[')) { $firstTable = $i; break }
    if ($t -match '^([A-Za-z0-9_]+)\s*=\s*(.*)$' -and $keys -contains $Matches[1]) {
        $k = $Matches[1]
        $was[$k] = ($Matches[2] -replace '\s*#.*$', '').Trim()
        $lines[$i] = "$k = 1"
    }
}
$add = @($keys | Where-Object { -not $was.ContainsKey($_) } | ForEach-Object { "$_ = 1" })
if ($add.Count) {
    if ($firstTable -lt 0) { $lines.AddRange([string[]]$add) } else { $lines.InsertRange($firstTable, [string[]]$add) }
}
$out = ($lines -join $nl) + $(if ($endNl) { $nl } else { '' })
if ($out -cne $text) { [IO.File]::WriteAllText($Toml, $out, (New-Object System.Text.UTF8Encoding($bom))) }

$w = if ($was['resolution_scale']) { $was['resolution_scale'] } else { '2, the shipped default' }
Write-Output "[SET]  Internal resolution 1x: resolution_scale, draw_resolution_scale_x and _y = 1 (was $w)"
Write-Output '[OK]   SI LITE applied. Start the game with PlayDownpour.exe: its F4 settings overlay shows the lowest resolution scale.'
exit 0
