# Checks of the tweak table: unique ids, required fields, valid registry entries and the text in every language.
# Reads only, changes nothing on the PC, needs no admin.
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\test-tweaks.ps1
$repo = Split-Path -Parent $PSScriptRoot
foreach ($m in '00-core', '01-registry', '02-tweaks', '03-features', '04-state', '05-engine', '13-tweaktext', '15-lang') {
    . (Join-Path $repo "modules\$m.ps1") 2>$null
}
$fail = 0
function Fail { param([string]$Text) $script:fail++; "FAIL  $Text" }

$tweaks = @(Get-SITweakTable)
$langs = 'it', 'pt-BR', 'es', 'de', 'fr', 'ja', 'ko', 'zh-Hans', 'ru', 'hi'
$seen = @{}
foreach ($t in $tweaks) {
    $id = [string]$t.Id
    if (-not $id) { Fail 'a tweak has no Id'; continue }
    if ($seen.ContainsKey($id)) { Fail "$id is in the table twice" }
    $seen[$id] = $true
    $showOnly = $t.Contains('ShowOnly') -and $t.ShowOnly
    $fields = if ($showOnly) { 'Name', 'Description', 'Source' } else { 'Name', 'Description', 'Source', 'OnText', 'OffText' }
    foreach ($k in $fields) {
        if (-not ($t.Contains($k) -and [string]$t[$k])) { Fail "$id has no $k" }
    }
    $hasReg = $t.Contains('Registry') -and $t.Registry
    $hasState = $t.Contains('StateScript') -and $t.StateScript
    $hasSvc = $t.Contains('Services') -and $t.Services
    $hasRegScript = $t.Contains('RegistryScript') -and $t.RegistryScript
    if (-not ($hasReg -or $hasState -or $hasSvc -or $hasRegScript)) { Fail "$id has no Registry, RegistryScript, Services or StateScript, so its state cannot be read" }
    if ($hasReg) {
        foreach ($e in $t.Registry) {
            if (-not ([string]$e.Path -like 'HKLM:*' -or [string]$e.Path -like 'HKCU:*')) { Fail "$id registry path '$($e.Path)' is not HKLM: or HKCU:" }
            if (-not [string]$e.Name) { Fail "$id has a registry entry without Name" }
        }
    }
    foreach ($l in $langs) {
        if (-not ($script:SITweakText[$l] -and $script:SITweakText[$l].$id)) { Fail "$id has no name/description in $l" }
        if (-not $showOnly -and -not ($script:SITweakStateText[$l] -and $script:SITweakStateText[$l].$id)) { Fail "$id has no on/off text in $l" }
    }
}
# Window and HUD texts: every language has the same keys as English and the same {0} placeholders
# (a missing {n} would show the raw template, an extra one breaks -f). The HUD table is read from the main
# script's source (parsed, not run), the same way the app builds it.
$pe = $null; $pt = $null
$ast = [Management.Automation.Language.Parser]::ParseFile((Join-Path $repo 'SI-GAME-AUTO.ps1'), [ref]$pt, [ref]$pe)
$hudAst = $ast.Find({ param($n) $n -is [Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -eq '$script:SIHudText' }, $true)
$hud = Invoke-Expression $hudAst.Right.Extent.Text
foreach ($l in @($script:SIHudTextMore.Keys)) { $hud[$l] = $script:SIHudTextMore[$l] }
foreach ($pair in @(@('window', $script:SIText), @('hud', $hud))) {
    $tab = $pair[1]; $en = $tab['en']
    foreach ($l in $langs) {
        if (-not $tab[$l]) { Fail "$($pair[0]) texts: no $l table"; continue }
        foreach ($k in @($en.Keys)) {
            if (-not $tab[$l].Contains($k)) { Fail "$($pair[0]) text $k missing in $l"; continue }
            $want = ([regex]::Matches([string]$en[$k], '\{\d\}') | ForEach-Object Value | Sort-Object -Unique) -join ''
            $got = ([regex]::Matches([string]$tab[$l][$k], '\{\d\}') | ForEach-Object Value | Sort-Object -Unique) -join ''
            if ($want -ne $got) { Fail "$($pair[0]) text $k in $l has placeholders '$got', English '$want'" }
        }
        foreach ($k in @($tab[$l].Keys)) { if (-not $en.Contains($k)) { Fail "$($pair[0]) text $k in $l is not in English" } }
    }
}
"tweaks $($tweaks.Count), languages $($langs.Count), failures $fail"
if ($fail) { exit 1 }
