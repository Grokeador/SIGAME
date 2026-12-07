# SI LITE - Persona 2: Innocent Sin and Eternal Punishment, Persona2-PSP-Recomp v1.2 (Saumayd/Persona2-PSP-Recomp, MIT,
# your own disc dumps) - by SI NEWS, MIT. For integrated graphics, laptops and weak cards. Sets in p2_config.ini
# (profiles/p2_common/host/p2_sdl_host.cpp: beside p2is.exe / p2ep.exe, which the launcher builds under
# %LOCALAPPDATA%\Persona2Recompiler\Games, and the copy in %APPDATA%\Persona2Recomp\Persona2; the game reads the newer
# one and writes both) the F1 menu's Internal resolution one step down:
#   internal_scale=2    2x (960 x 544), the size of the port's default window, instead of its default 3x (1440 x 816):
#                       44% of the pixels for the 3D
# Renderer, HD textures, frame generation, upscaling, frame rate, window, controls and every other line stay. Backup
# first (p2_config.ini.sigame.bak); -Undo puts it back.
param(
    [switch]$Undo
)

$Work = if ($env:SIGAME_P2_DIR) { $env:SIGAME_P2_DIR } else { Join-Path $env:LOCALAPPDATA 'Persona2Recompiler' }
$Pref = if ($env:SIGAME_P2_PREF) { $env:SIGAME_P2_PREF } else { Join-Path $env:APPDATA 'Persona2Recomp\Persona2' }
$Games = Join-Path $Work 'Games'
$Exes = @()
if (Test-Path -LiteralPath $Games -PathType Container) {
    $Exes = @(Get-ChildItem -LiteralPath $Games -Recurse -Depth 3 -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -in 'p2is.exe', 'p2ep.exe' })
}
if (-not $Exes.Count) {
    Write-Output '[FAIL] No Persona 2 build found (p2is.exe or p2ep.exe). Build the game in Persona2Recompiler.exe first, then apply again.'
    exit 2
}
$Dirs = @($Exes | ForEach-Object { $_.DirectoryName } | Select-Object -Unique) + @($Pref)

if ($Undo) {
    $done = 0
    foreach ($d in $Dirs) {
        $b = Join-Path $d 'p2_config.ini.sigame.bak'
        if (Test-Path -LiteralPath $b) {
            Copy-Item -LiteralPath $b -Destination (Join-Path $d 'p2_config.ini') -Force
            Remove-Item -LiteralPath $b -Force
            $done++
        }
    }
    if ($done) {
        Write-Output "[OK]   p2_config.ini restored from the backup ($done file(s))."
        exit 0
    }
    Write-Output '[FAIL] No backup p2_config.ini.sigame.bak to restore.'
    exit 3
}

$Cfgs = @($Dirs | ForEach-Object { Join-Path $_ 'p2_config.ini' } | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf })
if (-not $Cfgs.Count) {
    Write-Output '[FAIL] p2_config.ini is missing: start the game once (it writes its settings), close it, then apply again.'
    exit 2
}
if (Get-Process -Name 'p2is', 'p2ep' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Persona 2 is running: close it first (it writes p2_config.ini when settings change).'
    exit 4
}

foreach ($Cfg in $Cfgs) {
    $Bak = "$Cfg.sigame.bak"
    $bytes = [IO.File]::ReadAllBytes($Cfg)
    $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $text = [IO.File]::ReadAllText($Cfg)
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
    $endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
    if ($endNl) { $lines.RemoveAt($lines.Count - 1) }
    # key=value lines (load_config: the text before the first '=', trimmed; the last line of a key wins).
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*internal_scale\s*=') { $lines[$i] = 'internal_scale=2'; $hit = $true }
    }
    if (-not $hit) { $lines.Add('internal_scale=2') }
    $out = ($lines -join $nl) + $nl
    if ($out -cne $text) {
        if (-not (Test-Path -LiteralPath $Bak)) { Copy-Item -LiteralPath $Cfg -Destination $Bak -Force }
        [IO.File]::WriteAllText($Cfg, $out, (New-Object System.Text.UTF8Encoding($bom)))
    }
}

Write-Output "[SET]  Internal resolution 2x (960 x 544) instead of 3x (1440 x 816) ($($Cfgs.Count) file(s))"
Write-Output '[OK]   SI LITE applied. Start the game: F1 menu shows Internal resolution 2x (960x544).'
exit 0
