# SI LITE - Metropolis Street Racer HD, Dreamcast PC port 1.1.0 by edremix (GPL-2.0, your own PAL CHD) - by SI NEWS, MIT.
# For integrated graphics, laptops and weak cards. Sets in data\graphics.json (beside Start-MSR.cmd and msr-recomp.exe,
# the file the port's own graphics launcher reads and writes, tools/Graphics-Start.ps1) the launcher's own lightest
# Quality preset, "Original", with the exact values the launcher puts on it:
#   Profile Original, Aspect 4:3, Resolution 640x480   instead of the launcher's default 1920x1080 (16:9)
#   AF16 off, SSAA off                                   16x anisotropic filtering and 4x supersampling (--anisotropy 1,
#                                                        --supersample 1; the author: SSAA raises GPU load and memory a lot)
#   HD off, MenuHD off, CarHD off                        no HD world, menu or vehicle texture packs (--set texture_pack=off,
#                                                        no --ui-texture-pack / --vehicle-texture-pack; the launcher's
#                                                        default loads the menu and vehicle packs)
# Your GPU choice, fullscreen, texture pack folder, rewind, cheats and every other key stay. Backup first
# (graphics.json.sigame.bak, or .sigame.new when there was no file); -Undo puts it back.
param(
    [switch]$Undo
)

function Test-MsrDir([string]$d) {
    return $d -and (Test-Path -LiteralPath (Join-Path $d 'msr-recomp.exe')) -and
        (Test-Path -LiteralPath (Join-Path $d 'Graphics-Start.ps1'))
}
function Find-MsrDir {
    $roots = @(, @((Join-Path $env:LOCALAPPDATA 'Programs\MSR-HD'), 0))
    foreach ($d in 'Downloads', 'Desktop', 'Documents', 'Games') { $roots += , @((Join-Path $env:USERPROFILE $d), 3) }
    foreach ($drv in [IO.DriveInfo]::GetDrives()) {
        if ($drv.DriveType -ne 'Fixed' -or -not $drv.IsReady) { continue }
        foreach ($d in 'Games', 'Jogos', 'Giochi', 'Juegos') { $roots += , @((Join-Path $drv.RootDirectory.FullName $d), 3) }
        $roots += , @($drv.RootDirectory.FullName, 1)
    }
    foreach ($r in $roots) {
        if (-not (Test-Path -LiteralPath $r[0])) { continue }
        if (Test-MsrDir $r[0]) { return $r[0] }
        if ($r[1] -lt 1) { continue }
        $hit = Get-ChildItem -LiteralPath $r[0] -Filter 'msr-recomp.exe' -File -Recurse -Depth $r[1] -ErrorAction SilentlyContinue |
            Where-Object { Test-MsrDir $_.DirectoryName } | Select-Object -First 1
        if ($hit) { return $hit.DirectoryName }
    }
    return $null
}

$Dir = if ($env:SIGAME_MSR_DIR) { $env:SIGAME_MSR_DIR } else { Find-MsrDir }
if (-not (Test-MsrDir $Dir)) {
    Write-Output '[FAIL] Metropolis Street Racer HD not found (msr-recomp.exe with Graphics-Start.ps1). Run Install.cmd from the setup first, then apply again.'
    exit 2
}
$Data = Join-Path $Dir 'data'
$Json = Join-Path $Data 'graphics.json'
$Bak = "$Json.sigame.bak"
$New = "$Json.sigame.new"

if ($Undo) {
    if (Test-Path -LiteralPath $Bak) {
        Copy-Item -LiteralPath $Bak -Destination $Json -Force
        Remove-Item -LiteralPath $Bak -Force
        Write-Output '[OK]   graphics.json restored from the backup.'
        exit 0
    }
    if (Test-Path -LiteralPath $New) {
        if (Test-Path -LiteralPath $Json) { Remove-Item -LiteralPath $Json -Force }
        Remove-Item -LiteralPath $New -Force
        Write-Output '[OK]   graphics.json removed: the launcher uses its defaults again.'
        exit 0
    }
    Write-Output '[FAIL] No backup graphics.json.sigame.bak to restore.'
    exit 3
}

if (Get-Process -Name 'msr-recomp' -ErrorAction SilentlyContinue) {
    Write-Output '[FAIL] Metropolis Street Racer HD is running: close it first.'
    exit 4
}

$had = Test-Path -LiteralPath $Json
$text = if ($had) { [IO.File]::ReadAllText($Json) } else { '' }
$cfg = $null
if ($had -and $text.Trim() -ne '') {
    try { $cfg = $text | ConvertFrom-Json -ErrorAction Stop } catch { $cfg = $null }
    if ($null -eq $cfg -or $cfg -isnot [pscustomobject]) {
        Write-Output '[FAIL] data\graphics.json is not valid JSON: open Start-MSR.cmd once and click Save and play, then apply again.'
        exit 5
    }
}
if ($null -eq $cfg) { $cfg = [pscustomobject]@{} }
if (-not $had -and -not (Test-Path -LiteralPath $Data)) { $null = New-Item -ItemType Directory -Path $Data -Force }
if (-not (Test-Path -LiteralPath $Bak) -and -not (Test-Path -LiteralPath $New)) {
    if ($had) { Copy-Item -LiteralPath $Json -Destination $Bak -Force }
    else { [IO.File]::WriteAllText($New, '') }
}

$was = if ($cfg.PSObject.Properties['Resolution']) { "$($cfg.Profile) $($cfg.Resolution)".Trim() } else { 'Custom 1920x1080' }
$set = [ordered]@{ Profile = 'Original'; Aspect = '4:3'; Resolution = '640x480'; AF16 = $false; SSAA = $false; HD = $false; MenuHD = $false; CarHD = $false }
foreach ($k in $set.Keys) {
    if ($cfg.PSObject.Properties[$k]) { $cfg.$k = $set[$k] } else { $cfg | Add-Member -NotePropertyName $k -NotePropertyValue $set[$k] }
}
$bytes = if ($had) { [IO.File]::ReadAllBytes($Json) } else { @() }
$bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
$out = ($cfg | ConvertTo-Json) + "`r`n"
if ($out -cne $text) { [IO.File]::WriteAllText($Json, $out, (New-Object System.Text.UTF8Encoding($bom))) }

Write-Output "[SET]  Quality preset Original: 640x480 4:3, no anisotropic filtering, no supersampling, no HD texture packs (was $was)"
Write-Output '[OK]   SI LITE applied. Open Start-MSR.cmd: Quality preset shows Original; click Save and play (close the launcher window first if it was open).'
exit 0
