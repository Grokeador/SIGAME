# SI LITE - Real Racing 3, Real Racing 3 PC Port 1.5.1 (PythonnXD/Real-Racing-3-PC-Port, GPL-3.0) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. The release's rr3_pc.ini starts at the top: quality_preset=ultra,
# anisotropy=16 (port/rr3_pc.ini). This writes the lowest the port's launcher offers (port/src/configurator.cpp), every
# graphics line the launcher counts in its own "resource usage" (config.cpp EstimateGraphicsResourceScore) at the value
# it counts as 0, so the launcher's Graphics page shows Low:
#   quality_preset=low            the game's own Low preset ("Native RR3 quality presets (Low, Medium, High, Ultra)", README)
#   render_scale=0.75             75%, the launcher's lowest render scale (kScaleChoices: 75% to 200%)
#   anisotropy=1                  Off (the release has 16x)
#   msaa_samples=0                MSAA off
#   extended_draw_distance=false  the game's own draw distance
#   aa_mode=off                   no FXAA/SMAA pass (also turns off the older fxaa=true line, config.cpp)
#   scaling_filter=bilinear       plain scaling instead of bicubic, Lanczos or FSR
#   texture_upscale=off           no Sharpen/2x texture upscaling
#   sharpen=0                     no CAS sharpening
#   tonemap=off                   no ACES/filmic tonemap
# These are also the port's defaults (port/src/config.h) except the first three; window, frame rate, field of view,
# gamma, contrast, vibrance and keys stay.
# Keys as port/src/config.cpp reads them (key=value, any section). Every other line stays. rr3_pc.ini sits next to rr3_pc.exe (config.cpp ResolveDefaultConfigPath). Backup first
# (rr3_pc.ini.sigame.bak, or .sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

$Exe = 'rr3_pc.exe'
function Test-RrDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d $Exe))
}
function Find-RrDir {
    $roots = @()
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'RealRacing3-PC-Port', 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-RrDir $r[0]) { return $r[0] }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter $Exe -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_RR3_DIR) { $env:SIGAME_RR3_DIR } else { Find-RrDir }
if (-not (Test-RrDir $Dir)) {
    Write-Output '[FAIL] Real Racing 3 PC Port not found (rr3_pc.exe). Extract the release zip first, then apply again.'
    exit 2
}
$Ini = Join-Path $Dir 'rr3_pc.ini'
$Bak = "$Ini.sigame.bak"
$New = "$Ini.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Ini -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   rr3_pc.ini restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Ini) { Remove-Item -LiteralPath $Ini -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   rr3_pc.ini removed: the port uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup rr3_pc.ini.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'rr3_pc' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Real Racing 3 PC Port is running: close it first (its launcher writes rr3_pc.ini).'
    exit 4
}

$had = Test-Path -LiteralPath $Ini
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Ini -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}
$text = if ($had) { [IO.File]::ReadAllText($Ini) } else { "[graphics]`n" }
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = New-Object System.Collections.Generic.List[string]
foreach ($l in ($text -split "`r?`n")) { $lines.Add($l) }
$endNl = $lines.Count -gt 1 -and $lines[$lines.Count - 1] -eq ''
if ($endNl) { $lines.RemoveAt($lines.Count - 1) }

# key, its older name (config.cpp also reads "quality"), value
$rows = @(
    @('quality_preset', 'quality', 'low'),
    @('render_scale', '', '0.75'),
    @('anisotropy', '', '1'),
    @('msaa_samples', '', '0'),
    @('extended_draw_distance', '', 'false'),
    @('aa_mode', '', 'off'),
    @('scaling_filter', '', 'bilinear'),
    @('texture_upscale', '', 'off'),
    @('sharpen', '', '0'),
    @('tonemap', '', 'off')
)
foreach ($r in $rows) {
    $hit = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $m = [regex]::Match($lines[$i], '^[ \t]*([^=#\[]*?)[ \t]*=')
        if ($m.Success -and ($m.Groups[1].Value -ceq $r[0] -or ($r[1] -and $m.Groups[1].Value -ceq $r[1]))) { $lines[$i] = "$($r[0])=$($r[2])"; $hit = $true }
    }
    if (-not $hit) {
        # after the [graphics] header when there is one, else at the end
        $at = -1
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i].Trim() -eq '[graphics]') { $at = $i + 1; break } }
        if ($at -ge 0) { $lines.Insert($at, "$($r[0])=$($r[2])") } else { $lines.Add("$($r[0])=$($r[2])") }
    }
}
$out = ($lines -join $nl) + $(if ($endNl -or -not $had) { $nl } else { '' })
[IO.File]::WriteAllText($Ini, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Output '[SET]  quality_preset=low, render_scale=0.75 (75%), anisotropy=1 (Off): the lowest the launcher offers'
Write-Output '[SET]  MSAA, extended draw distance, FXAA/SMAA, texture upscale, sharpen and tonemap off, bilinear scaling'
Write-Output '[OK]   SI LITE applied. Open rr3_pc.exe: the launcher shows Low, 75% and Off, and resource usage Low.'
exit 0
