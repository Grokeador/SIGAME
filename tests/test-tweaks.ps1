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
"tweaks $($tweaks.Count), languages $($langs.Count), failures $fail"
if ($fail) { exit 1 }
