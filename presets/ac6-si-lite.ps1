# SI LITE - Ace Combat 6: Fires of Liberation, GracemeriaRecomp native PC port 1.1.4 (Dipshet/GracemeriaRecomp, GPL-3.0) - by SI NEWS, MIT.
# For integrated graphics, laptops and mid-range cards. Writes to ac6_settings.toml what the settings overlay (F4 >
# Graphics > Preset) writes when you pick its own "Performance" preset: "Reduced resolution with FSR 3.1 Quality
# upscaling, no MSAA, 8x anisotropic filtering" (GracemeriaRecomp/src/ui/overlay.cpp kPresets):
#   [graphics] aa = "fsr", fsr_quality = "quality" (the 3D at 0.67x, upscaled by FSR 3.1), msaa = "1" (off; the
#              console's is 2x), anisotropic_override = 8
# and, like the overlay, every other setting the presets own back to its default (kPresetKeys: [display]
# render_resolution, [graphics] lod_scale, deband, dof_fix, sdr_10bit, ambient_occlusion, film_grain, vignette,
# chromatic_aberration, motion_blur, bloom, planar_reflection): their lines go. Display, frame rate and the rest stay.
# ac6_settings.toml sits next to the game (README "Where are my saves and settings?"; AC6_SETTINGS can point elsewhere,
# src/settings.cpp Load). Written like settings.cpp SaveLines: the key's line in its section is replaced (its comment
# after the value kept), or added after the section's last line (the section made when missing); a line back to its
# default goes, or is commented out again when an older file's help line ("#   ...") follows it; a section left empty
# goes. Every other line and the line ends stay. Backup first (ac6_settings.toml.sigame.bak, or .sigame.new when there
# was no file); -Undo puts it back. An AC6_* environment variable wins over the file (settings.cpp): the script says so.
param(
    [switch]$Undo
)

function Test-Ac6Dir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'AceCombat6.exe'))
}
function Find-Ac6Dir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'GracemeriaRecomp', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-Ac6Dir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'AceCombat6.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_AC6_DIR) { $env:SIGAME_AC6_DIR } else { Find-Ac6Dir }
if (-not (Test-Ac6Dir $Dir)) {
    Write-Output '[FAIL] Ace Combat 6 recompiled not found (AceCombat6.exe). Extract GracemeriaRecomp first, then apply again.'
    exit 2
}
$Ini = if ($env:AC6_SETTINGS) { $env:AC6_SETTINGS } else { Join-Path $Dir 'ac6_settings.toml' }
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   ac6_settings.toml restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   ac6_settings.toml removed: the game writes a fresh one at its next start.'
        exit 0
    }
    Write-Output '[FAIL] No backup ac6_settings.toml.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'AceCombat6' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Ace Combat 6 is running: close it first (the F4 overlay writes ac6_settings.toml).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force } else { [IO.File]::WriteAllText($New, '') }
}

# Lines as SaveLines splits them: on \n, a \r at the end dropped, the text after the last \n is the last line.
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { '' }
$crlf = $text.Contains("`r`n")
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`n")) { $lines.Add($l.TrimEnd("`r")) }
if (-not $had) { $lines.Clear() }

function Test-KeyLine([string]$line, [string]$key) {
    $m = [regex]::Match($line, '^[ \t]*(#)?[ \t]*' + [regex]::Escape($key) + '[ \t]*=')
    if (-not $m.Success) { return $null }
    return [bool]$m.Groups[1].Success
}
function Set-Line([string]$sec, [string]$key, [string]$value, [string]$def) {
    $header = "[$sec]"
    $s = $lines.Count
    for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -ceq $header) { $s = $i } }
    if ($s -eq $lines.Count -and -not $value) { return }
    if ($s -eq $lines.Count) {
        if ($lines.Count -and $lines[$lines.Count - 1]) { $lines.Add('') }
        $lines.Add($header); $s = $lines.Count - 1
    }
    $at = $lines.Count; $end = $lines.Count
    for ($i = $s + 1; $i -lt $lines.Count; $i++) {
        if ($lines[$i].StartsWith('[')) { $end = $i; break }
        $c = Test-KeyLine $lines[$i] $key
        if ($null -ne $c -and ($at -eq $lines.Count -or -not $c)) { $at = $i }
    }
    if (-not $value) {
        if ($at -eq $lines.Count -or (Test-KeyLine $lines[$at] $key)) { return }
        if ($at + 1 -lt $lines.Count -and $lines[$at + 1].StartsWith('#   ')) { $lines[$at] = "# $key = $def"; return }
        $lines.RemoveAt($at)
        $e = $s + 1
        while ($e -lt $lines.Count -and -not $lines[$e].StartsWith('[')) { $e++ }
        $empty = $true
        for ($i = $s + 1; $i -lt $e; $i++) { if ($lines[$i].Trim(" `t")) { $empty = $false } }
        if ($empty) {
            $from = $s
            while ($from -gt 0 -and -not $lines[$from - 1]) { $from-- }
            $lines.RemoveRange($from, $e - $from)
        }
        return
    }
    if ($at -lt $lines.Count) {
        $old = $lines[$at]; $comment = ''
        $eq = $old.IndexOf('='); $close = $old.LastIndexOfAny([char[]]'"]')
        $from = if ($close -gt $eq) { $close } else { $eq }
        $hash = $old.IndexOf('#', $from)
        if ($hash -gt $eq) {
            $sp = $hash
            while ($sp -gt $eq + 1 -and ($old[$sp - 1] -eq ' ' -or $old[$sp - 1] -eq "`t")) { $sp-- }
            $comment = $old.Substring($sp)
        }
        $lines[$at] = "$key = $value$comment"
        return
    }
    $ins = $end
    while ($ins -gt $s + 1 -and -not $lines[$ins - 1]) { $ins-- }
    $lines.Insert($ins, "$key = $value")
}

# The Performance preset: section, key, value as TOML, default as TOML ("" value = back to the default).
$rows = @(
    @('display', 'render_resolution', '', '1'),
    @('graphics', 'aa', '"fsr"', '"off"'),
    @('graphics', 'fsr_quality', '"quality"', '"native"'),
    @('graphics', 'msaa', '"1"', '"console"'),
    @('graphics', 'anisotropic_override', '8', '0'),
    @('graphics', 'lod_scale', '', '1'),
    @('graphics', 'deband', '', '0'),
    @('graphics', 'dof_fix', '', 'false'),
    @('graphics', 'sdr_10bit', '', 'false'),
    @('graphics', 'ambient_occlusion', '', '"0"'),
    @('graphics', 'film_grain', '', '0'),
    @('graphics', 'vignette', '', '0'),
    @('graphics', 'chromatic_aberration', '', '0'),
    @('graphics', 'motion_blur', '', '0'),
    @('graphics', 'bloom', '', '"console"'),
    @('graphics', 'planar_reflection', '', 'false')
)
foreach ($r in $rows) { Set-Line $r[0] $r[1] $r[2] $r[3] }

$nl = if ($crlf) { "`r`n" } else { "`n" }
[IO.File]::WriteAllText($Ini, ($lines -join $nl), (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  Performance preset: aa = fsr, fsr_quality = quality (0.67x), msaa off, anisotropic 8x'
Write-Output '[SET]  render scale 1, level of detail 1, effects (AO, bloom, reflections, blur, grain, 10-bit) back to the defaults'
$envs = @('AC6_RENDER_SCALE', 'AC6_AA', 'AC6_FSR_QUALITY', 'AC6_MSAA', 'AC6_ANISO_OVERRIDE') | Where-Object { [Environment]::GetEnvironmentVariable($_) }
if ($envs) { Write-Output "[INFO] $($envs -join ', ') set in your environment: it wins over the file. Remove it to use Performance." }
$full = [IO.Path]::GetFullPath($Dir)
foreach ($p in $env:ProgramFiles, ${env:ProgramFiles(x86)}, [Environment]::GetFolderPath('MyDocuments'), [Environment]::GetFolderPath('Desktop')) {
    if ($p -and $full.StartsWith($p.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase)) {
        Write-Output '[INFO] The game is in Program Files, Documents or Desktop: the port''s README says not to install it there (where Windows blocks writing, the game keeps no saves or settings). Use a folder you own, like C:\Games\GracemeriaRecomp.'
        break
    }
}
Write-Output '[OK]   SI LITE applied. Start Ace Combat 6: F4 > Graphics shows the PERFORMANCE preset.'
exit 0
