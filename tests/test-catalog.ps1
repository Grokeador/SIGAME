# Checks of presets\catalog.json: unique ids, every script exists, every Match is a valid regex, and the game cards
# below get the right preset (first catalog match, as Find-SIGamePreset does) or none. The cards are real game names
# seen on players' PCs, including the false matches fixed on 01/12 (Call of Duty, Team Fortress 2, Minecraft).
# Reads only, changes nothing on the PC, needs no admin.
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\test-catalog.ps1
$repo = Split-Path -Parent $PSScriptRoot
$fail = 0
function Fail { param([string]$Text) $script:fail++; "FAIL  $Text" }

$cat = @((Get-Content (Join-Path $repo 'presets\catalog.json') -Raw -Encoding UTF8 | ConvertFrom-Json).Presets)
$seen = @{}
foreach ($p in $cat) {
    $id = [string]$p.Id
    if (-not $id) { Fail 'a preset has no Id'; continue }
    if ($seen.ContainsKey($id)) { Fail "$id is in the catalog twice" }
    $seen[$id] = $true
    # Source may be empty only when the values come from the game's own settings file (mw4-si-fps: "// one of ...")
    foreach ($k in 'Game', 'Title', 'Script') { if (-not [string]$p.$k) { Fail "$id has no $k" } }
    if ($p.Script -and -not (Test-Path -LiteralPath (Join-Path $repo "presets\$($p.Script)"))) { Fail "$id script $($p.Script) is missing" }
    if ($p.Source -and [string]$p.Source -notmatch '^https://') { Fail "$id Source is not an https link" }
    if (-not ($p.Summary -and [string]$p.Summary.en)) { Fail "$id has no English Summary" }
    if ($p.Match) {
        try { [void][regex]::new([string]$p.Match) } catch { Fail "$id Match is not a valid regex: $($_.Exception.Message)" }
    }
}

function Get-FirstPreset {
    param([string]$Name, [string]$Exe, [string]$Folder)
    $hay = @($Name, $Exe, $Folder) -join ' | '
    foreach ($e in $cat) { if ($e.Match -and $hay -match [string]$e.Match) { return [string]$e.Id } }
    return ''
}

# Name, exe file name, folder name, expected preset Id ('' = no preset)
$cards = @(
    @('Call of Duty', 'cod.exe', 'Call of Duty', 'mw4-si-fps'),
    @('Call of Duty HQ', 'cod.exe', 'Call of Duty', 'mw4-si-fps'),
    @('Call of Duty: Black Ops II', 't6mp.exe', 'Call of Duty Black Ops II', ''),
    @('Call of Duty: Black Ops', 'BlackOps.exe', 'Call of Duty Black Ops', ''),
    @('Call of Duty 4: Modern Warfare', 'iw3mp.exe', 'Call of Duty 4', 'cod4-si-ultra'),
    @('Team Fortress 2', 'tf_win64.exe', 'Team Fortress 2', 'tf2-si-comfig'),
    @('Team Fortress 2 Classified', 'tf2classified.exe', 'Team Fortress 2 Classified', ''),
    @('Minecraft Launcher', 'MinecraftLauncher.exe', 'Minecraft Launcher', 'minecraft-si-fps'),
    @('Prism Launcher', 'prismlauncher.exe', 'PrismLauncher', 'minecraft-si-fps'),
    @('Minecraft for Windows', 'Minecraft.Windows.exe', 'Microsoft.MinecraftUWP_8wekyb3d8bbwe', ''),
    @('Minecraft Dungeons', 'Dungeons.exe', 'Minecraft Dungeons', ''),
    @('Cities: Skylines II', 'Cities2.exe', 'Cities Skylines II', 'cs2-si-lite'),
    @('Cities: Skylines', 'Cities.exe', 'Cities_Skylines', ''),
    @('Terraria', 'Terraria.exe', 'Terraria', 'terraria-si-lite'),
    @("Garry's Mod", 'gmod.exe', 'GarrysMod', ''),
    @('Geometry Dash', 'GeometryDash.exe', 'Geometry Dash', ''),
    @('mw2', 'mw2-launcher.exe', 'mw2-v0.9.2-windows', 'mw2-si-ultra'),
    @('Call of Duty: Modern Warfare 2 Campaign Remastered', 'MW2CR.exe', 'Modern Warfare 2 Campaign Remastered', ''),
    @('The Legend of Zelda: Tears of the Kingdom', 'totk.exe', 'totk-pc-recomp', 'totk-si-ultra'),
    @('Weeping of the Empire', 'TotK Launcher.exe', 'Weeping of the Empire', 'woe-si-lite'),
    @('Tears of the Kingdom', 'UltraTears Launcher.exe', 'UltraTears-0.4.0-windows-x86_64', 'ultratears-si-ultra'),
    @('Call of Duty 3', 'CoD3SP_s.exe', 'CoD3Recomp', 'cod3-si-ultra'),
    @('CoD3SP_s', 'CoD3SP_s.exe', 'Games', 'cod3-si-ultra'),
    @('Call of Duty: Black Ops III', 'BlackOps3.exe', 'Call of Duty Black Ops III', ''),
    @('Mario Kart World', 'mkw.exe', 'mkw-recomp-0.1.21-windows-x64', 'mkw-si-ultrawide'),
    @('mkw', 'mkw.exe', 'Games', 'mkw-si-ultrawide'),
    @('Donkey Kong Bananza', 'dkb.exe', 'DKB-Recomp', 'dkb-si-lite'),
    @('dkb', 'dkb.exe', 'Games', 'dkb-si-lite'),
    @('Pokopia', 'Recompia.exe', 'Recompia', 'pkp-si-lite'),
    @('pkp', 'pkp.exe', 'Games', 'pkp-si-lite'),
    @('Xenoblade Chronicles 2', 'xc2_boot.exe', 'xc2-ns2-recomp', 'xc2-si-lite'),
    @('xc2-launcher', 'xc2-launcher.exe', 'Games', 'xc2-si-lite'),
    @('Xenoblade Chronicles 3', 'yuzu.exe', 'yuzu', ''),
    @('GunValkyrie Recomp', 'GunValkyrieRecomp.exe', 'GunValkyrieRecomp', 'gunvalkyrie-si-lite'),
    @('GunValkyrie', 'GunValkyrieRecomp.exe', 'Games', 'gunvalkyrie-si-lite'),
    @('Shining Force Neo', 'ShiningForceNeo.exe', 'ShiningForceNeo', 'sfneo-si-lite'),
    @('Twin Snakes Recomp', 'mgs_snakes.exe', 'TwinSnakesRecomp', 'twinsnakes-si-lite'),
    @('Real Racing 3 PC Port', 'rr3_pc.exe', 'RealRacing3-PC-Port', 'rr3-si-lite'),
    @('Shadow Tower Abyss Recomp', 'STAR.exe', 'STAR', 'star-si-lite'),
    @('Ghost Recon 2 XBE Recomp', 'GhostRecon2.exe', 'GhostRecon2', 'gr2-si-lite'),
    @('50 Cent Bulletproof PC Port', 'Bulletproof.exe', 'Bulletproof', '50cent-si-lite'),
    @('Phantasy Star Nova Recomp', 'Phantasy Star Nova.exe', 'Phantasy Star Nova', 'nova-si-lite'),
    @('Silent Hill PC', 'SilentHillPC.exe', 'SilentHillPC', 'shpc-si-lite'),
    @('Silent Hill: Downpour', 'PlayDownpour.exe', 'DownpourRecomp-v1.1.8', 'dpour-si-lite'),
    @('downpour', 'downpour.exe', 'DownpourRecomp', 'dpour-si-lite'),
    @('Warframe', 'Warframe.x64.exe', 'Warframe', 'wf-si-lite'),
    @('TvC Stars', 'tvc.exe', 'TvC_Stars', 'tvc-si-lite'),
    @('Tatsunoko vs. Capcom: Ultimate All-Stars', 'tvc.exe', 'Games', 'tvc-si-lite'),
    @('Some Game', 'tvctool.exe', 'Games', ''),
    @('Jet Set Radio Future', 'jsrf_recomp.exe', 'jsrf', 'jsrf-si-lite'),
    @('Some Game', 'jsrf_recomp.exe', 'jsrf', 'jsrf-si-lite'),
    @('Jet Set Radio', 'jetsetradio.exe', 'Jet Set Radio', ''),
    @('Super Mario RPG', 'smrpg-recomp.exe', 'SMRPG Recomp', 'smrpg-si-lite'),
    @('Some Game', 'smrpg-recomp.exe', 'game', 'smrpg-si-lite'),
    @('Gran Turismo 6', 'GT6.exe', 'GT6 Native', 'gt6-si-lite'),
    @('Some Game', 'GT6.exe', 'gt6', 'gt6-si-lite'),
    @('Gran Turismo 4', 'gt4pc.exe', 'GT4 ReGPU', 'gt4-si-lite'),
    @('Hatsune Miku: Project DIVA extend', 'DivaExtendRecomp.exe', 'DivaExtendRecomp', 'divaextend-si-lite'),
    @('Some Game', 'diva_extend.exe', 'game', 'divaextend-si-lite'),
    @('Hatsune Miku: Project DIVA Mega Mix+', 'DivaMegaMix.exe', 'Project DIVA Mega Mix+', ''),
    @('Super Mario Bros. Wonder', 'smbw.exe', 'Games', ''),
    @('Weeping of the Empire', 'totk.exe', 'WeepingOfTheEmpire', 'woe-si-lite'),
    @('Insurgency: Sandstorm', 'InsurgencyClient-Win64-Shipping.exe', 'sandstorm', 'sandstorm-si-ue'),
    @('SILENT HILL: Townfall', 'Townfall.exe', 'SILENT HILL Townfall', 'townfall-si-ue'),
    @('Hello Neighbor Alpha 1', 'HelloNeighbor.exe', 'Hello Neighbor Alpha 1', 'hn-si-ue'),
    @('Hello Neighbor Pre-Alpha', 'HelloNeighbor.exe', 'Games', 'hn-si-ue'),
    @('Hello Neighbor 2', 'HelloNeighbor2.exe', 'Hello Neighbor 2', ''),
    @('Storybook', 'storybook-launcher.exe', 'Storybook-v0.1.4-windows-x86_64', 'cereza-si-lite'),
    @('storybook-game', 'storybook-game.exe', 'prebuilt', 'cereza-si-lite'),
    @('Killzone Shadow Fall OWL', 'Killzone Shadow Fall OWL.exe', 'KillzoneShadowFall-OWL-1.0.3-windows', 'kzsf-si-lite'),
    @('KillzoneShadowFall', 'KillzoneShadowFall.exe', 'bin', 'kzsf-si-lite'),
    @('A Link Between Screens', 'alinkbetweenscreens.exe', 'alinkbetweenscreens-0.0.3-windows-x64', 'albs-si-lite'),
    @('The Legend of Zelda: A Link Between Worlds', 'alinkbetweenscreens.exe', 'Games', 'albs-si-lite'),
    @('albs-direct', 'albs-direct.exe', 'Games', 'albs-si-lite'),
    @('Mega Man 8 Recomp', 'megaman8-launcher.exe', 'Mega-Man-8-Recomp-v0.1.4-Windows-x64', 'mm8-si-lite'),
    @('megaman8', 'megaman8.exe', 'Games', 'mm8-si-lite'),
    @('Sunset Riders', 'ssriders.exe', 'ssriders-windows-x64', 'sunset-si-lite'),
    @('ssriders', 'ssriders.exe', 'Games', 'sunset-si-lite'),
    @('Bayonetta Origins: Cereza and the Lost Demon', 'storybook-launcher.exe', 'Games', 'cereza-si-lite'),
    @('Bayonetta 3', 'Bayonetta3.exe', 'Games', ''),
    @('Metropolis Street Racer', 'msr-recomp.exe', 'MSR-HD', 'msr-si-lite'),
    @('MSR HD', 'Graphics-Start.ps1', 'MSR-HD', 'msr-si-lite'),
    @('Midnight Club: Street Racing', 'mcsr.exe', 'Midnight Club', ''),
    @('The Legend of Zelda: A Link Between Worlds', 'albw.exe', 'ALBW-PC-Recomp-v0.9.2', 'albw-si-lite'),
    @('albw', 'albw.exe', 'Games', 'albw-si-lite'),
    @('The Legend of Zelda: Spirit Tracks', 'SpiritTracks.exe', 'Games', ''),
    @('Gran Turismo 4 ReGPU', 'gt4pc.exe', 'GT4 ReGPU', 'gt4-si-lite'),
    @('gt4pc', 'gt4pc.exe', 'Games', 'gt4-si-lite'),
    @('Viewtiful Joe', 'Recompful Joe.exe', 'RecompfulJoe-1.1-windows-x64', 'vj-si-lite'),
    @('Recompful Joe', 'Recompful Joe.exe', 'Games', 'vj-si-lite'),
    @('Okami HD', 'okami.exe', 'Games', ''),
    @('Sengoku BASARA Sanada Yukimura-den', 'yukimura-core.exe', 'Basara-Yukimura-den-Win-v1.0.0', 'basara-si-lite'),
    @('yukimura-core', 'yukimura-core.exe', 'bin', 'basara-si-lite'),
    @('Sengoku Basara 4 Sumeragi', 'basara4.exe', 'Games', ''),
    @('Spider-Man 2', 'sm2.exe', 'WebBug2', 'sm2-si-lite'),
    @('SM2Launcher', 'SM2Launcher.exe', 'Games', 'sm2-si-lite'),
    @("Marvel's Spider-Man 2", 'Spider-Man2.exe', 'Marvels Spider-Man 2', ''),
    @('Gran Turismo 7', 'GT7.exe', 'Games', ''),
    @('Other M Recompiled', 'MetroidOtherM.exe', 'OtherMRecompiled', 'otherm-si-lite'),
    @('Regaliant', 'regaliant.exe', 'Regaliant', 'regaliant-si-lite'),
    @('NieR Reincarnation PC', 'NieR.exe', 'NieR-Reincarnation-PC', 'nierrein-si-lite'),
    @('LM2 Recomp', 'lm2recomp.exe', 'LM2 Recomp', 'lm2recomp-si-lite'),
    @('Orbitals', 'Orbitals.exe', 'OrbitalsPCRecomp-0.1.7.3-windows-x64', 'orbitals-si-lite'),
    @('Uprising Recompiled', 'uprising-recompiled.exe', 'uprising-recompiled-windows-x64', 'uprising-si-lite'),
    @('OrigamiRecomp', 'origamirecomp.exe', 'OrigamiRecomp', 'origami-si-lite'),
    @('3DNewWorld', '3dnewworld.exe', '3DNewWorld', '3dnewworld-si-lite'),
    @('rnc-pc', 'rnc-pc.exe', 'rnc-pc-v1.0.2-windows-x64', 'rnc-si-lite'),
    @('CrisisLauncher', 'CrisisLauncher.exe', 'CrisisLauncher-1.3.0-windows-x64', 'crisis-si-lite'),
    @('Persona2Recompiler', 'p2is.exe', 'Persona2-PSP-Recompiler-v1.2-win64', 'p2-si-lite'),
    @('reliberty', 'reliberty.exe', 'reliberty-builder-v0.9.0-windows-x64', 'gta4-si-lite'),
    @('DeadAimPort', 'Resident Evil Dead Aim.exe', 'DeadAimPort-alpha-1.2.0', 'deadaim-si-lite'),
    @('TTYDRecomp', 'ttydrecomp.exe', 'TTYDRecomp-v0.0.1-windows', 'ttyd-si-lite'),
    @('MHXX', 'MHXX.exe', 'MHXX-PC-1.0.2.6', 'mhxx-si-lite'),
    @('Dead or Alive 3', 'Dead or Alive 3.exe', 'doa-pc-1.0.2-win32', 'doa-si-lite'),
    @('Sonic 4 Episode I', 'Sonic4RecompLauncher.exe', 'Sonic4RecompLauncher_Windows_x64_v0.1.0-alpha.5', 'sonic4-si-lite'),
    @('Sega GT Online', 'sega_gt_online_windows.exe', 'sega_gt_online', 'segagt-si-lite'),
    @('Dynasty Warriors 8 Xtreme Legends', 'DW8XL.exe', 'DW8XL', 'dw8xl-si-lite'),
    @('MotorStorm Arctic Edge', 'msae_recomp.exe', 'msae_recomp', 'msae-si-lite'),
    @('Splinter Cell Blacklist', 'blacklist.exe', 'blacklist', 'blacklist-si-lite'),
    @('Xenoblade Chronicles DE Recomp', 'xc1de_boot.exe', 'xc1de-ns2-recomp', 'xc1de-si-lite'),
    @('xc1de-launcher', 'xc1de-launcher.exe', 'Games', 'xc1de-si-lite'),
    @('Need for Speed III: Hot Pursuit', 'nfs3.exe', 'NFS3', 'nfs3-si-lite'),
    @('nfs3', 'nfs3.exe', 'Ports', 'nfs3-si-lite'),
    @('Need for Speed: Hot Pursuit Remastered', 'NFS11Remastered.exe', 'Need for Speed Hot Pursuit Remastered', ''),
    @('Def Jam Vendetta Remix', 'DefJamLauncher.exe', 'defjam-vendetta-windows-x86_64', 'defjam-si-lite'),
    @('ps2EntryRunner', 'ps2EntryRunner.exe', 'Def Jam Vendetta', 'defjam-si-lite'),
    @('Def Jam: Fight for NY', 'DefJam.exe', 'Games', ''),
    @('Phantasy Star Online Episode III: C.A.R.D. Revolution', 'Caelum.exe', 'Caelum-windows-x64', 'pso3-si-lite'),
    @('Caelum', 'Caelum.exe', 'Caelum', 'pso3-si-lite'),
    @('Phantasy Star Online: Blue Burst', 'psobb.exe', 'PSOBB', ''),
    @('Sakura Wars: So Long, My Love', 'sakurawars5.exe', 'Sakura Wars V', 'sw5-si-lite'),
    @('sakurawars5', 'sakurawars5.exe', 'SakuraWarsV', 'sw5-si-lite'),
    @('Sakura Wars (2019)', 'SakuraWars.exe', 'Games', ''),
    @('Road Rash', 'rr95.exe', 'rr95-1.0.0-win32-full', 'rr95-si-lite'),
    @('rr95', 'rr95.exe', 'rr95', 'rr95-si-lite'),
    @('Road Redemption', 'RoadRedemption.exe', 'Games', ''),
    @('GoldenEye 007', 'ge007.x86_64.exe', 'GoldenEye 007', 'ge007-si-lite'),
    @('GoldenEye Uplink', 'GoldenEye Launcher.exe', 'goldeneye-uplink', 'ge007-si-lite'),
    @('GoldenEye Rogue Agent', 'GoldenEye.exe', 'Games', ''),
    @('Good Job!', 'goodjobrecomp.exe', 'GoodJobRecomp', 'goodjob-si-lite'),
    @('Good Job', 'goodjobrecomp.exe', 'Games', 'goodjob-si-lite'),
    @('Good Job Simulator', 'GoodJobSim.exe', 'Games', ''),
    @('God of War II Recompiled', 'gow2_launcher.exe', 'GoW2-windows-x86_64', 'gow2-si-lite'),
    @('God of War II', 'gow2.exe', 'data', 'gow2-si-lite'),
    @('God of War', 'GoW.exe', 'Games', ''),
    @('God of War Ragnarok', 'GoWR.exe', 'Games', ''),
    @('Robot vs exMBO', 'exMBO-Launcher.exe', 'Robot-vs-exMBO-windows', 'exmbo-si-lite'),
    @('Mobile Suit Gundam Extreme VS. Maxi Boost ON', 'exmbo.exe', 'bin', 'exmbo-si-lite'),
    @('Gundam Breaker 4', 'GB4.exe', 'Games', ''),
    @('ACE COMBAT 7', 'Ace7Game.exe', 'Steam', ''),
    @('Pokemon Legends Z-A', 'Ryujinx.exe', 'Ryujinx', ''),
    @('Donkey Kong Country Returns HD', 'DKCR.exe', 'Games', ''),
    @('MKWii', 'Dolphin.exe', 'Dolphin', ''),
    @('Mario Kart 8 Deluxe', 'Ryujinx.exe', 'Ryujinx', ''),
    @('Among Us', 'Among Us.exe', 'Among Us', '')
)
foreach ($c in $cards) {
    $got = Get-FirstPreset -Name $c[0] -Exe $c[1] -Folder $c[2]
    if ($got -ne $c[3]) { Fail "'$($c[0])' gets '$got', expected '$($c[3])'" }
}

# every preset finds its own game name as the stores show it (the "Game" field without the bracket), so a
# Steam name like "Insurgency: Sandstorm" never misses its card again. Exempt: presets for a fan port that must
# match the port, not the original game (the original is not a PC game, or another preset owns that name).
$portOnly = 'mw2-si-ultra', 'ultratears-si-ultra', 'shpc-si-lite', 'otherm-si-lite', 'gta4-si-lite', 'goodjob-si-lite',
    'gow2-si-lite', 'sm2-si-lite', 'woe-si-lite', 'albs-si-lite', 'mm8-si-lite'
foreach ($p in $cat) {
    if (-not $p.Match -or $portOnly -contains [string]$p.Id) { continue }
    $g = ([string]$p.Game -replace '\s*\(.*\)\s*$', '')
    if ($g -notmatch [string]$p.Match) { Fail "$($p.Id) does not match its own game name '$g'" }
}

"$(@($cat).Count) presets, $(@($cards).Count) game cards, $fail failed"
if ($fail) { exit 1 }
exit 0
