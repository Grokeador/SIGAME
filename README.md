<p align="center"><img src="logo.png" width="140" alt="SIGAME logo"></p>

# SIGAME — one-click gaming optimizer for Windows 10 and 11

SIGAME scans your PC, finds your games and applies gaming tweaks with one click.
Every change is saved to a backup **before** it is made, and one button puts everything back.

It is plain PowerShell, nothing hidden. The only `.exe` is the optional `SIGAME.exe` in the release zip: a small
launcher built from [launcher/SIGAME.cs](launcher/SIGAME.cs) that starts `SI-GAME-AUTO.ps1`. Read every line before you run it.

Made for the **SI NEWS** YouTube channel ([@SINEWS-q5x](https://www.youtube.com/@SINEWS-q5x)):
SIGAME was rebuilt with AI from our first version into a fully automatic tool:
one click does everything.

## What it does

`SI-GAME-AUTO.bat` opens **SIGAME**: a diagnosis of your PC (hardware profile, applied tweaks, installed games)
and one button, **OTTIMIZZA**, that applies the whole hardware-adapted preset and optimizes every detected game.

Games are detected from Steam, Epic Games, Battle.net, EA app, Ubisoft Connect, Riot Games and GOG Galaxy,
and you can add any game by hand. Each game gets: high-performance GPU, fullscreen optimizations off,
high CPU priority, power throttling off and Auto-Boost.

## How to run it

1. Download the repo (green **Code** button → **Download ZIP**) and extract it.
2. Double-click `SI-GAME-AUTO.bat` and accept the administrator prompt.
   Or download `SIGAME-<version>.zip` from [Releases](https://github.com/Grokeador/SIGAME/releases), extract it and
   double-click `SIGAME.exe` (unsigned: SmartScreen may ask, **More info** → **Run anyway**).
3. SIGAME creates a **System Restore point** first, then shows the state of your PC.
4. Press **OTTIMIZZA**. Restart Windows when it asks.
5. Want everything back? Press **Undo all** (it reads `SI-GAME-backup.json`) or use the restore point.

Windows may say the script is from the internet: that is normal for any unsigned script.
Check it yourself on [VirusTotal](https://www.virustotal.com/) and read the code.

## ⚠️ Read this before you press OTTIMIZZA

The default mode of SIGAME is **Max FPS**. In this mode it also applies "hard" tweaks
that trade security or power saving for latency. They are all undone by **Undo all**, but you should know them:

- **CPU Spectre/Meltdown mitigations off** (`FeatureSettingsOverride = 3`) and
  **Virtualization-Based Security off**. Skipped automatically when Riot Vanguard or FACEIT is installed.
- **Game folders added to Microsoft Defender exclusions** (removed again by Undo all).
- Boot settings changed with `bcdedit` (`disabledynamictick`, `tscsyncpolicy`).
- Some unused services set to Manual, Windows Update paused while gaming, Fast Startup off.

If you do not want these, pick one of the other modes (for example **Streaming**) before pressing the button.

SIGAME does not promise a number of FPS: the gain depends on your PC. Measure before and after
with the built-in **live test** (timer, ping/jitter, free RAM).

## SI PRESETS: the extreme configs from our videos

The configs we build in the SI NEWS videos live in the `presets` folder (`presets/catalog.json` lists them).
When SIGAME finds one of those games, its card shows **SI PRESET**: one click backs up the game's config and applies it,
a second click offers **Undo**. **SI PRESETS** lists them all and new ones arrive by themselves at every start (or press **Check for new presets**).

| Preset | Game | What it does |
|---|---|---|
| SI REAL WORLD | Minecraft: RealWorldMC ([RealWorldMC](https://github.com/Teddy563/realworldmc), Fabric) | Writes the map keys its menu cannot show: mapRenderDistance 24000 (the hidden camera far plane, default 8000, cuts every tile past 8000 blocks even with Far = 24000), falloff 1200 (far tiles twice as sharp) and viewportHeight = your screen height, plus Far 24000 and Max tiles 2400 |
| SI TACTICAL | S.T.A.L.K.E.R. Anomaly / GAMMA ([modded exes 2026.10.11](https://github.com/themrdemonized/xray-monolith/releases/tag/2026.10.11)) | No crosshair, bullets along the barrel, NPCs with real ammo that run to cover and hunt you 2 min, plus 2 AI values past the menu limits read from the engine source (user.ltx) |
| SI ULTRA | Zelda: Tears of the Kingdom ([TotK PC Recomp](https://github.com/valentderah/totk-pc-recomp)) | Reads your monitor and GPU: 3D render scale up to the port's 4096-pixel scene on RTX x080/x090 and RX x800/x900 (213% on 1080p, the menu stops at 200%), 150% on RTX x060/x070, RX x600/x700 and Arc, 100% on other cards, the largest 16:9 game resolution for your screen (the menu stops at 3840x2160), frame limit at your refresh rate, shader prewarm on all CPU threads |
| SI ULTRAWIDE | Zelda: Tears of the Kingdom ([TotK PC Recomp](https://github.com/valentderah/totk-pc-recomp) v0.2.1+) | Reads your monitor: game resolution = your screen's exact shape (21:9, 32:9, 16:10 or any other size), aspect fit, 3D render scale set for your GPU (up to the port's 4096-pixel scene), frame limit at your refresh rate; for a size outside the F1 menu it runs the port's own HUD layout tool so the HUD is not stretched |
| SI ULTRA | Dragon Ball Z: Budokai Tenkaichi 3 ([Tenkaichi3Decomp](https://github.com/z3xox/Tenkaichi3Decomp)) | Reads your monitor, CPU and RAM: your monitor's exact shape (the F1 menu lists only five), internal resolution at least 2x your screen height, smooth motion 60/120/240 by your Hz, widescreen menus, texture packs on, hidden HD texture-pack memory raised to a quarter of your RAM, mod folders for textures, stages and songs |
| SI ULTRA | Call of Duty 4: Modern Warfare (Steam) | Profile configs past the options menu, inside the ranges the game registers: FPS cap = your monitor Hz, FOV 80, full-detail LOD and textures, 16x anisotropic, shadows on all 4 primary lights, AA by your video memory ([video](https://youtu.be/-xS9bcUC5oY)) |
| SI ULTRA | Resident Evil Requiem (REFramework) | REFramework keys outside the game menu, picked for your screen: vignette off, FOV 90 on 16:9, or the ultrawide fix with the HUD kept 16:9 on 21:9 and wider; needs REFramework (MIT) ([video](https://youtu.be/tUQ5TUy18rw)) |
| SI ULTRA | Subnautica 2 (Early Access, Unreal Engine 5) | Past the Cinematic preset in Engine.ini: higher texture filtering, upscale filter, foliage distance and sun shadow detail, texture pool sized to your video memory ([video](https://youtu.be/lMiqWHKCvYI)) |
| SI CO-OP | Hollow Knight: Silksong ([Silksong Co-op Mod](https://github.com/Nirok85/silksong-coop-mod)) | Writes the co-op keys the F10 menu cannot show: Preset = Custom (Medium resets the tick rate to 30 at every start), 60 Hz network sync (the engine maximum), full-mask revive, 10 s immunity after a revive, 10 reconnect attempts |
| SI LOCK | Fortnite (Epic Games, PC) | Keeps your graphics settings after updates: clears the read-only flag on GameUserSettings.ini (Epic's own fix), saves a copy and restores it when an update resets the file ([video](https://youtu.be/0H_UK2nKQOo)) |
| SI LITE | Terraria (PC) | For low-end PCs: writes 4 keys of Terraria's own config.json, as the official Terraria Wiki documents them ([source](https://terraria.wiki.gg/wiki/Config.json_settings)) |
| SI ULTRA | Call of Duty: Modern Warfare 2 (MW2 Recompiled native PC port) | Writes the port's own .env for your monitor: the launcher's resolution row that fits your screen, FPS limit = your refresh rate, FOV 90, 4x MSAA, 16x anisotropic, 2x shadows; your mods and network lines kept ([source](https://github.com/PaulCombal/mw2-recompiled/blob/master/launcher/src/settings.rs)) |
| SI ULTRA | The Legend of Zelda: Tears of the Kingdom (UltraTears native PC port) | Writes the port's own ultratears.cfg with its launcher's options: your screen's resolution and refresh rate, FSR 3.1 upscaling, borderless; your mods, cheats and language kept ([source](https://github.com/kuraeow/ultratears/blob/main/src/launcher/ui.cpp)) |
| SI ULTRA | Call of Duty 3 (CoD3Recomp native PC port) | Writes the port's own CoD3Recomp.ini (its F11/VIDEO menu file): borderless full screen, the picture in your window's shape (wide screens see more to the sides, HUD kept in the middle), 2048 shadow maps; a 21:9, 32:9 or 4096 you chose is kept, every other line stays. Undo puts your file back. |
| SI ULTRAWIDE | Mario Kart World (mkw-recomp native PC port) | Writes the port's own mkw.ini (its menu's file, also RecompLauncher's): full screen and Aspect ratio Window, the picture in your monitor's shape, so ultrawide screens see more of the course at the sides; a 21:9, 32:9 or 48:9 you chose is kept |
| SI LITE | Donkey Kong Bananza (dkb-pc-recomp native PC port) | For 4 GB cards and gaming laptops: writes the "Suggested settings" of the port's own 4 GB VRAM guide to dkb.ini: game display 1920x1080 (Bananza's own is 2880x1620) with the game's FSR and sharpness 40, cached textures released from 75 % of VRAM, GPU work in smaller parts, mailbox, borderless, frame rate on screen |
| SI LITE | Pokopia (Recompia native PC port) | For integrated graphics and entry laptops: writes the port's own "Laptop" preset to controls.ini (render scale 75%, 60 fps, anisotropy 4, default shadows, no anti-aliasing), starts the game borderless so the picture follows your screen, and turns FSR 3/DLSS/DLAA off as the port's README advises. Undo puts controls.ini back. |
| SI LITE | Xenoblade Chronicles 2 (xc2-ns2-recomp native PC port) | For mid-range cards and laptops: sets the F1 menu's own "Performance" render quality in nxrt.ini (the 3D at half the output height, 540p at 1080p, locked, then upscaled by TAAU or your upscaler) instead of the setup's native, and puts uncompressed textures back on High (a quarter of the video memory). Says when `[xc2] native_res` wins. Backup and Undo. | [render_quality.h](https://github.com/weile10000/xc2-ns2-recomp/blob/main/third_party/fefw-recomp/runtime/include/nxrt/render_quality.h) |
| SI LITE | GunValkyrie (GunValkyrie Recomp native PC port) | For integrated graphics, laptops and weak cards: writes to gvrecomp.ini what the port says is lighter: frame_rate=30 (README: "On a weak PC, a steady 30 fps" with the game at full speed), Lossless Scaling frame generation off (the 30 fps cap needs it off), vertex work on the GPU, 1x scale and MSAA off. Finds the settings folder the game uses (portable or user folder). Backup and Undo. | [overlay.c](https://github.com/wootbeer/gvrecomp/blob/main/src/gfx/overlay.c) |
| SI LITE | Shining Force Neo (PC port, Recomp) | For integrated graphics, laptops and weak cards: writes to options.ini the README's own "If the game runs slowly" list: Resolution Native, Frame rate 30, Contact shading off, Scene glow at Full resolution (the faster one). Every other line stays; asks for one first start when there is no options.ini yet (the game picks a profile from your card). Backup and Undo. | [README](https://github.com/Anyelou/ShiningForceNeo-Recomp#settings-guide) |
| SI LITE | Metal Gear Solid: The Twin Snakes (PC port, Recomp) | For integrated graphics, laptops and weak cards: writes to settings.ini the port's own first-start profile for a phone's GPU: Internal resolution 960p instead of the window's size, Ubershaders off (less GPU work; a new shader pops in for a few frames while it compiles), 4x MSAA and anisotropic filtering off. Every other line stays. Backup and Undo. | [settings.cpp](https://github.com/gminustwo/mgs-snakes/blob/main/src/runtime/settings.cpp) |
| SI LITE | Real Racing 3 (PC port) | For integrated graphics, laptops and weak cards: the release's rr3_pc.ini starts at Ultra with 16x anisotropic filtering; this writes the lowest the port's launcher offers: quality preset Low, render scale 75%, anisotropic filtering Off; port 1.5's MSAA, extended draw distance, FXAA/SMAA, texture upscale, sharpen and tonemap off, bilinear scaling (the launcher's resource usage reads Low). Every other line stays. Backup and Undo. | [config.cpp](https://github.com/PythonnXD/Real-Racing-3-PC-Port/blob/main/port/src/config.cpp) |
| SI LITE | Shadow Tower Abyss (STAR, PC Recomp) | For integrated graphics, laptops and weak cards: STAR starts on its STAR preset (3x resolution, FXAA, sharp shadows); this writes the lighter values the port offers: resolution 2x, FXAA off, sharp shadows off, shadows through walls as the game draws them. Every other line stays. Backup and Undo. | [options.cpp](https://github.com/crow15669/STAR-Shadow-Tower-Abyss-Recomp/blob/main/src/star/options.cpp) |
| SI LITE | Tom Clancy's Ghost Recon 2 (GR2-XBERecomp) | For integrated graphics, laptops and weak cards: render resolution 75% (the step under the default 100%); MSAA, SMAA, ambient occlusion off and grass distance 1x, the port's own defaults. Every other line stays. Backup and Undo. | [menu.cpp](https://github.com/PepperBelly01/GR2-XBERecomp/blob/main/runtime/app/menu.cpp) |
| SI LITE | 50 Cent: Bulletproof (PC Port) | For integrated graphics, laptops and weak cards: 3D render scale 75% (one step under the default 100%); SMAA off, anisotropic filtering as the game asks and CAS sharpening off, the port's own defaults. Every other line stays. Backup and Undo. | [settings.cpp](https://github.com/Atecep/50Cent-Bulletproof-PC-Port/blob/main/sdk/linux/runtime/app/settings.cpp) |
| SI LITE | Phantasy Star Nova (PC Recomp) | For integrated graphics, laptops and weak cards: Resolution 1x (the Vita's own 960 x 544), FSR 3.1 off, shadow edges Original, frame rate 30 (the game's own); FXAA stays. Every other line stays. Backup and Undo. | [overlay.cpp](https://github.com/aggc01/phantasy-star-nova-recomp/blob/main/runtime/ui/overlay.cpp) |
| SI LITE | Silent Hill (Silent Hill PC) | For integrated graphics, laptops and weak cards: Render Scale 50% (the port's own advice for weak PCs), MSAA off, the OpenGL renderer. Every other line stays. Start the game once first (config.cfg). Backup and Undo. | [config.cfg](https://github.com/keklick1337/silent-hill-pc/blob/master/assets/config.cfg) |
| SI LITE | Silent Hill: Downpour (DownpourRecomp) | For integrated graphics, laptops and weak cards: internal resolution 1x instead of the shipped 2x supersampling, the author's own "Best perf" setting. Every other line stays. Start the game once first (downpour.toml). Backup and Undo. | [resolution notes](https://github.com/LittleBitUA/DownpourRecomp/blob/main/docs/v1.0-resolution-scale-notes.md) |
| SI LITE | Warframe (PC) | For integrated graphics, laptops and weak cards: the WARFRAME Wiki's own EE.cfg keys at their cheapest value (bloom, depth of field, motion blur, grain, volumetric light, reflections off; shadows and particles low; auto-detect off so they stay). Only lines the game wrote change. Close Warframe first. Backup and Undo. | [WARFRAME Wiki](https://wiki.warframe.com/w/Settings/Config) |
| SI LITE | Tatsunoko vs. Capcom: Ultimate All-Stars (TvC Stars) | For integrated graphics, laptops and weak cards: internal resolution 1x, the Wii's own (scale=1 instead of 2x), and antialiasing off (msaa=1 instead of 4x), the port's own lightest values. Every other line stays. Start the game once first (tvc.ini). Backup and Undo. | [config.c](https://github.com/kensaiken/TvC-Stars/blob/main/runtime/config.c) |
| SI LITE | The Legend of Zelda: Tears of the Kingdom (Weeping of the Empire) | For integrated graphics, laptops and weak cards: the port's own Graphics preset Low (render resolution 0.8 with dynamic resolution, shadows, distances, grass and textures lowest, anisotropic filtering and anti-aliasing off), in settings.ini before the first frame. Every other line stays. Start the game once first. Backup and Undo. | [pc_settings.cpp](https://github.com/daniel-madrid-07/weeping-of-the-empire/blob/main/engine/runtime/pc_settings.cpp) |
| SI LITE | Jet Set Radio Future (JSRF-Recomp) | For integrated graphics, laptops and weak cards: internal resolution 640x480, the Xbox's own (RECOMP_GL_SCALE=1 instead of 2), and anisotropic filtering 2 instead of 16, the lightest values in the port's own jsrf.ini. Every other line stays; Steam launch options with the same names win over the file. Backup and Undo. | [jsrf.ini](https://github.com/Miggas/JSRF-Recomp/blob/main/jsrf_recomp/portable/jsrf.ini) |
| SI LITE | Super Mario RPG (SMRPG Recomp) | For integrated graphics, laptops and weak cards: internal resolution 50% of the display (the port's choice for slower machines), shadows at the game's own 2048 instead of 4096, the game's own texture filtering instead of 16x, no supersampling, SMAA, in larecomp.ini. Every other line stays. Press Save in the F1 menu once first. Backup and Undo. | [settings.c](https://github.com/ElKiro1311/smrpg-recompiled/blob/main/runtime/settings.c) |
| SI LITE | Gran Turismo 6 (GT6 Native) | For integrated graphics, laptops and weak cards: spectators off (the port's launcher: "for a higher frame rate"), internal resolution native 720p, no anti-aliasing or supersampling, mirror, glare and shadows as the game asks, replays at 30 fps (gt6-launcher.ini). |
| SI LITE | Hatsune Miku: Project DIVA extend (DivaExtendRecomp) | For integrated graphics, laptops and weak cards: internal resolution 1x (480x272, the port's own choice for modest PCs), the original 30 FPS (60 nearly doubles the graphics work), OpenGL renderer (game\data\settings.ini). |
| SI LITE | Metroid: Other M (Other M Recompiled) | For integrated graphics, laptops and weak cards: the port's own Steam Deck values - frame interpolation off (60 FPS), SMAA off, FSR on, render height 720 lines (1.5x). Every other line stays. Start the game once first (UserData\Config.toml). Backup and Undo. | [settings_overlay.cpp](https://github.com/gminustwo/otherm-recomp/blob/main/runtime/src/settings_overlay.cpp) |
| SI LITE | Demon's Souls (Regaliant) | For integrated graphics, laptops and weak cards: the port's own Low quality preset - Render Scale 67%, Geometry Detail Low (PS4 Pro), the sun's shadows to 25 m, Texture Filtering As Original. Shadows stay on; every other setting stays. Start the game once first (settings folder). Backup and Undo. | [presets.rs](https://github.com/SulphurS16/Regaliant/blob/main/crates/runtime/src/pcsettings/presets.rs) |
| SI LITE | NieR Re[in]carnation (NieR Reincarnation PC) | For weak graphics cards: the game's own Low quality - 540p, no effects, "the lightest on the GPU" (the launcher gives Best at 60 fps to any graphics card). Frame rate, renderer and every other setting stay. Start NieR.exe once first (settings.json). Backup and Undo. | [app.js](https://github.com/AllenWalkerED/nier-reincarnation-pc/blob/master/launcher/ui/app.js) |
| SI LITE | Luigi's Mansion 2 HD (LM2 Recomp) | For integrated graphics and weak cards: the lightest values of the port's own Graphics menu - Resolution 50% ("for slower machines"), Dynamic resolution off, Anti-aliasing off, Ambient occlusion off, Shadows 0.5x ("faster with blockier edges"). Window, upscaler, frame rate and controls stay; a missing lm2recomp.ini is created. Backup and Undo. | [menu.mm](https://github.com/williamlavant7-dev/LM2-Recomp/blob/main/runtime/ui/menu.mm) |
| SI LITE | Orbitals (Orbitals PC Recomp) | For handhelds, integrated graphics and weak cards: the port's own Performance graphics preset for the active launcher profile - 3D at 1280x720 (2 x 640x720 in co-op), HUD and final picture at the output size, same effects as High (the authors measured +13 % on a Steam Deck in co-op). Frame rate, window, upscaling, controls and other profiles stay. Backup and Undo. | [GRAPHICS_SETTINGS.md](https://github.com/Dimi-Sama/OrbitalsPCRecomp/blob/main/GRAPHICS_SETTINGS.md) |
| SI LITE | Kid Icarus: Uprising (Uprising Recompiled) | For integrated graphics, laptops and weak cards: the values the port itself picks at first start for its lightest GPUs - Internal resolution 2x (480p), Anisotropic filtering 4x, Frame interpolation off (integrated graphics otherwise get 3x, 8x and interpolation). Renderer, FPS limit, window, controls and HUD stay. Backup and Undo. | [lib.rs](https://github.com/Angle-Brackets/UprisingRecompiled/blob/main/zakuro/crates/zakuro/src/lib.rs) |
| SI LITE | Paper Mario: The Origami King (OrigamiRecomp) | For integrated graphics, laptops and weak cards: the graphics of the port's own Steam Deck Performance preset - Handheld mode (3D at 1152 x 648 instead of 1600 x 900; the authors measured the tiled lighting pass at 14 -> 7.4 ms), SMAA off, anisotropic filtering 2x. Frame rate, resolution, upscaler, controls and mods stay. Backup and Undo. | [settings.c](https://github.com/gminustwo/origamirecomp/blob/main/runtime/settings.c) |
| SI LITE | Super Mario 3D World + Bowser's Fury (3DNewWorld) | For integrated graphics, laptops and weak cards: the graphics of the port's own Steam Deck 60 fps preset - resolution 75 % (only over Match; a lighter choice stays), SMAA off, anisotropic filtering 2x. Frame rate, upscaler, controls and mods stay. Backup and Undo. | [settings.c](https://github.com/gminustwo/3dnew-world/blob/main/runtime/settings.c) |
| SI LITE | Ratchet & Clank (rnc-pc) | For integrated graphics, laptops and weak cards: the two lighter values the port documents - shadow quality low (1024 shadow map instead of the game's 1792) and ambient occlusion off (its GPU pass skipped), in the save folder's settings.ini. Resolution, upscaler, frame rate and the other effects stay. Backup and Undo. | [settings.example.ini](https://github.com/YAPhoa/rnc-pc/blob/master/settings.example.ini) |
| SI LITE | Time Crisis II, Time Crisis 3 and Crisis Zone (Crisis Launcher) | For integrated graphics, laptops and weak cards: the Quick Menu's lightest Display resolution, ORIG - the console's 640 x 448 (1x) instead of DESK, which the launcher writes at the first Play and which scales up to fill the screen (3x on 1080p), in each game's tc3_settings.ini. Window mode, V-Sync, picture, crosshair and controls stay. Backup and Undo. | [tc3_settings.h](https://github.com/projectedan/CrisisLauncher/blob/main/games/tc3/src/game/tc3_settings.h) |
| SI LITE | Persona 2: Innocent Sin and Eternal Punishment (Persona2-PSP-Recomp) | For integrated graphics, laptops and weak cards: the F1 menu's Internal resolution one step down, 2x (960 x 544, the size of the port's default window) instead of its default 3x (1440 x 816) - 44% of the pixels for the 3D - in p2_config.ini beside the built game and in its AppData copy. Renderer, HD textures, frame generation, upscaling and frame rate stay. Backup and Undo. | [p2_sdl_host.hpp](https://github.com/Saumayd/Persona2-PSP-Recomp/blob/main/profiles/p2_common/host/p2_sdl_host.hpp) |
| SI LITE | Grand Theft Auto IV (reliberty) | For integrated graphics, laptops and weak cards: three PC settings to their lighter choice in config.toml (%APPDATA%\reliberty, or beside reliberty.exe in portable mode): Anisotropic filtering Off (the game's own filtering) instead of 16x, Shadow filtering off (one shadow map texel per tap instead of four) and the edge blend anti-aliasing off. Render resolution (already 1280 x 720), frame rate and V-Sync stay. Backup and Undo. | [config_def.h](https://github.com/azhvibes/reliberty/blob/main/src/user/config_def.h) |
| SI LITE | Resident Evil: Dead Aim (dead-aim-pc-port) | For integrated graphics, laptops and weak cards: the F1 menu's Internal resolution at 1x (480p, the console's own size) instead of Automatic, which follows the window (its height / 448, up to 4x: 2x on a 1080p screen, so 1x is a quarter of its pixels), in config/rda.ini. Anti-aliasing, HD textures, filters and frame rate stay. Backup and Undo. | [gsgl_ponte.c](https://github.com/haaisexyz/dead-aim-pc-port-public/blob/main/recomp/gsgl/gsgl_ponte.c) |
| SI LITE | Paper Mario: The Thousand-Year Door (TTYDRecomp) | For integrated graphics, laptops and weak cards: texture filtering 4x (the value of the author's own Steam Deck Performance preset) instead of the default 16x, and Resolution 75% of the display (upscaled with the default FSR 1) instead of match, in user/ttydrecomp.ini. Game resolution, anti-aliasing, frame rate and controls stay. Backup and Undo. | [settings.c](https://github.com/gminustwo/ttydrecomp/blob/main/runtime/settings.c) |
| SI LITE | Monster Hunter XX / Generations (xx-native) | For integrated graphics, laptops and weak cards: the 3D resolution at 50% instead of the default 100% (2x the 3DS's 400 x 240 on a 1080p window instead of 5x, 16% of the pixels) and the shadows off, as the port's own Low-end mode does, in mh4u-app.ini beside MHXX.exe. Window, V-Sync, upscale filter, controls and saves stay. Backup and Undo. | [app_settings.h](https://github.com/khorne-hub/xx-native/blob/main/app_native/app_settings.h) |
| SI LITE | Dead or Alive 1 Ultimate / 2 Ultimate / 3 / Xtreme Beach Volleyball (DOA PC native port) | For integrated graphics, laptops and weak cards: the PC SETTINGS resolution 720P instead of the default 3 X ORIGINAL (1440 lines, a quarter of the pixels) and shadow maps at 2x their Xbox size instead of 4x, in hayabusa.ini beside the DOA PC launcher. Anti-aliasing, frame rate, window, V-Sync, controls and saves stay. Backup and Undo. | [settings.cpp](https://github.com/akirahayabusa/DOA123x-xbox-collection-pc-native-port/blob/main/loader/src/settings.cpp) |
| SI LITE | Sonic the Hedgehog 4: Episode I (Sonic 4 Recompiled) | For integrated graphics, laptops and weak cards: the launcher's own Performance graphics preset (1280 x 720, PS3 video 720p, anisotropic filtering off) instead of the default Balanced (1920 x 1080, anisotropic 4x), in [global_graphics] of launcher_config.toml. Display mode, present mode, audio, controls and installed games stay. Backup and Undo. | [config.rs](https://github.com/GustavoCaruzoGoncalves/sonic-4-episode-1-definitive-edition-recompiled/blob/main/launcher/src/config.rs) |
| SI LITE | Sega GT Online (Sega GT Online PC recompilation) | For integrated graphics, laptops and weak cards: in [graphics] of settings.ini, render resolution 2x (1280 x 960) instead of the default 5x (3200 x 2400), and HDR, motion blur, depth of field, ambient occlusion, volumetric light and screen-space reflections off. Upscaler, frame limit, shadows, materials, HD textures, wheel and online stay. Backup and Undo. | [settings.defaults.ini](https://github.com/PanosK92/sega_gt_online_recompilation/blob/main/settings.defaults.ini) |
| SI LITE | Dynasty Warriors 8: Xtreme Legends (DW8XL PC Port) | For integrated graphics, laptops and weak cards: in UserData\dw8xl.ini the game engine at 60 FPS instead of the default 120 (half the frames to draw) and the game's depth of field off. Render resolution, display mode, upscaler, controls and DLC stay. Backup and Undo. | [sanctuary_settings.cpp](https://github.com/worrycloud23/dw8xl-pc-port/blob/main/gpu/shim/sanctuary_settings.cpp) |
| SI LITE | MotorStorm: Arctic Edge (MotorStorm AE PS2 Recomp) | For integrated graphics, laptops and weak cards: in launcher_config.json beside MotorStormLauncher.exe the resolution 1x (Native) instead of the default 2x (HD), anisotropic filtering off instead of 16x, the launcher's Visual Enhancements (1.1x FOV, 1.5x draw distance) and High-Quality Reflections off. FPS cap, window mode, backend, AA, FSR and textures stay. Backup and Undo. | [LauncherConfig.cs](https://github.com/KushagraSingh78/MotorStormAEPS2Recomp/blob/main/launcher/Models/LauncherConfig.cs) |
| SI LITE | Tom Clancy's Splinter Cell: Blacklist (Project Blacklist 360) | For integrated graphics, laptops and weak cards: in settings.ini (%LOCALAPPDATA%\BlacklistRecomp) the recomp's own F1 preset Low with a fixed 1280 x 720 internal resolution: the console's shadow map, haze off, anti-aliasing, anisotropic filtering and sharpening off. Frame rate, window, field of view, bloom, depth of field and controls stay. Backup and Undo. | [overlay.cpp](https://github.com/760hdz-creator/Project-Blacklist-360/blob/main/runtime/src/overlay.cpp) |
| SI LITE | Xenoblade Chronicles: Definitive Edition (xc1de-ns2-recomp native PC port) | For mid-range cards and laptops: sets the F1 menu's own "Performance" render quality in nxrt.ini (the 3D at half the output height, 540p at 1080p, locked, then upscaled by TAAU or your upscaler) instead of the setup's native, and puts uncompressed textures back on High (a quarter of the video memory). Says when `[xc1de] native_res` wins. Backup and Undo. | [render_quality.h](https://github.com/MorpheusCode117/xc1de-ns2-recomp/blob/main/third_party/fefw-recomp/runtime/include/nxrt/render_quality.h) |
| SI LITE | Need for Speed III: Hot Pursuit (NFS3 native Windows port) | For integrated graphics, laptops and old cards: sets in the port's USER\port.txt the race resolution to 1280x720 instead of auto (the monitor's own, 3840x2160 on a 4K screen), multisample anti-aliasing off instead of 4 samples and anisotropic filtering off instead of 16x. Mipmaps, wheels, rumble and language stay. Backup and Undo. | [core.c](https://github.com/Buyukcaglar/NFS3/blob/main/src/runtime/core.c) |
| SI LITE | Def Jam Vendetta (Def Jam Vendetta Remix native port) | For integrated graphics, laptops and weak cards: sets in the launcher's launcher.cfg the two render lines of its own HANDHELD SETTINGS, 720p detail (scale 3) instead of "4K + smoother edges" (scale 10, 5120 x 4480) and medium texture sharpening instead of strong. Still fitted to your screen; display, aspect, hi-res packs, controls and sound stay. Says when the software renderer is chosen. Backup and Undo. | [launcher.cpp](https://github.com/mechplaysgames/Def-Jam-Vendetta-Remix-Public/blob/main/tools/launcher/launcher.cpp) |
| SI LITE | Phantasy Star Online Episode III: C.A.R.D. Revolution (Caelum native port) | For integrated graphics, laptops and weak cards: sets in caelum.ini two rows of the port's own Options, internal resolution 1x (what the port itself picks for Auto on a low-power GPU) instead of Auto, which follows the window size (about 2.25x in a 1080p window), and 60 fps instead of Unlimited (interpolated frames; the game itself stays at 30 Hz). Effects stay as you chose; disc, controls and every other row stay. Backup and Undo. | [pso_launcher.cpp](https://github.com/theanine3D/Caelum/blob/main/caelum/gfx/pso_launcher.cpp) |
| SI LITE | Sakura Wars: So Long, My Love (Sakura Wars V native port) | For integrated graphics, laptops and weak cards: sets in sakurawars5.ini the port's own Internal resolution row to 1x, the Wii's 640x480, instead of Automatic (the smallest multiple that covers the picture, 3x in a 1080p fullscreen). Still scaled to your window; text edges, backend, volumes and every other line stay. Backup and Undo. | [options.md](https://github.com/johnnydcat/sakura-wars-v-pc-port/blob/main/docs/options.md) |
| SI LITE | Road Rash (rr95 source port) | For integrated graphics, laptops and old processors: sets in rr95.ini (beside rr95.exe and in Documents\rr95) FPS Limit 60 instead of 120, so local races run the game's own 60 Hz instead of the port's native 120 Hz mode. Resolution, picture, controls and every other line stay. Backup and Undo. | [SETTINGS.md](https://github.com/xzyxzy/rr95/blob/main/docs/SETTINGS.md) |
| SI LITE | GoldenEye 007 (GoldenEye Uplink port) | For integrated graphics, laptops and old cards: sets in data\ge007.ini a 60 fps cap instead of Auto (the display's rate, up to 240 with frame interpolation), plus the port's own lighter values that it writes by itself only on Intel HD 400-605 and Atom/Celeron GPUs: draw and detail (LOD) distance 100 instead of 200 percent and MSAA off instead of 2x. Field of view, textures, controls and every other line stay. Backup and Undo. | [video.c](https://github.com/Joshspeakman/goldeneye-uplink/blob/main/port/src/video.c) |
| SI LITE | Good Job! (Good Job Recomp port) | For integrated graphics, laptops and old cards: sets in goodjob.ini (beside goodjobrecomp.exe) the internal resolution .50x instead of Match display: the game renders at half of the window's own size and the port scales it up with its upscaler (AMD FSR 1 by default on Windows). Frame rate (30 fps as on the Switch), aspect, controls and every other line stay. Backup and Undo. | [output_scale.c](https://github.com/sumeriangod/goodjobrecomp/blob/main/runtime/nvn/output_scale.c) |
| SI LITE | God of War II (God of War II Recompiled port) | For integrated graphics, laptops and old cards: sets in pc_settings.ini (beside gow2_launcher.exe) texture filtering Fast instead of Auto (Accurate on Windows, the PS2's own filter rebuilt in the shader): textures are filtered by the graphics card itself, which the port's launcher calls quicker, for weak graphics cards. Your disc, antialiasing, render size and every other line stay. Backup and Undo. | [gpu_bridge.cpp](https://github.com/almost-drowned-rat/ps2recomp-option-p/blob/main/host/src/gpu_bridge.cpp) |
| SI LITE | Mobile Suit Gundam Extreme VS. Maxi Boost ON (Robot vs exMBO port) | For integrated graphics, laptops and old cards: sets in exmbo.ini (beside exMBO-Launcher.exe) render resolution 720p instead of native 1080p: the port applies its own Resolution Patch - 720p, which renders the 3D scene, menus and HUD at 1280x720. Frame rate, upscaler, V-Sync, controls and every other line stay. Backup and Undo. | [graphics_options.rs](https://github.com/azlekayn/Robot-vs-exMBO/blob/main/crates/port-core/src/steps/graphics_options.rs) |
| SI LITE | Cities: Skylines II (PC) | Turns off Depth of Field, Volumetrics and Motion Blur in the game's Settings.coc, as Paradox's own performance guide advises ([source](https://support.paradoxplaza.com/hc/en-us/articles/14648080779538-Cities-Skylines-2-Our-Guide-to-Optimizing-Performance)) |
| SI LITE | Bayonetta Origins: Cereza and the Lost Demon (PC Recomp) | For integrated graphics, laptops and weak cards: graphics profile low, the author's measured set for a weak or integrated GPU (resolution scale 0.5, the game's own texture filtering, vsync clock). Every other line stays. Backup and Undo. | [gfx_options.c](https://github.com/Zexyen/storybook/blob/main/runtime/gfx_options.c) |
| SI LITE | Metropolis Street Racer HD (Dreamcast PC Port) | For integrated graphics, laptops and weak cards: the port launcher's own Quality preset Original (640x480 4:3, no anisotropic filtering, no supersampling, no HD world, menu or vehicle texture packs). GPU choice, fullscreen, rewind and cheats stay. Backup and Undo. | [Graphics-Start.ps1](https://github.com/edremix/Metropolis-Street-Racer-HD-PC-Port-by-edremix/blob/main/tools/Graphics-Start.ps1) |
| SI LITE | The Legend of Zelda: A Link Between Worlds (ALBW PC Recomp) | For integrated graphics, laptops and weak cards: 3D resolution 1x (400 x 240, as on 3DS) instead of Match the screen, the lower fixed multiple the author gives for slower graphics cards. Display, vsync, texture packs, audio and controls stay. Backup and Undo. | [albw_menu.cpp](https://github.com/LinkFarore/ALBW-PC-Recomp/blob/main/runtime/albw/albw_menu.cpp) |
| SI LITE | Gran Turismo 4 ReGPU (native PC port) | For integrated graphics, laptops and weak CPUs: the PS2's own 60 Hz car physics instead of 360 Hz (the author: higher rates cost CPU time and run races uncapped), internal resolution 1x (640 x 448), no frame interpolation, sharp UI off. Resolution, wheel, camera and saves stay. Backup and Undo. | [launcher Graphics page](https://github.com/zer0ducksgiven/Gran-Turismo-4-ReGPU/blob/main/launcher/GT4Launcher/wwwroot/index.html) |
| SI LITE | Viewtiful Joe (Recompful Joe PC recomp) | For integrated graphics, laptops and weak cards: resolution 1x (original, the GameCube's 640 x 480) instead of Auto, which renders 3x on a 1080p screen, and anisotropic filtering off. Aspect, fullscreen, VSync, frame limit, controls and saves stay. |
| SI LITE | Sengoku BASARA: Sanada Yukimura-den (native PC port) | For integrated graphics, laptops and 8 GB PCs: the launcher's own Low / Smooth preset (720p with FSR 1, 60 fps limit, 2x anisotropic, no sharpening, Low-Memory Mode) instead of Balanced, native 1080p with 8x anisotropic. Game folder, window mode, cheats, DLC and saves stay. |
| SI LITE | Spider-Man 2 (WebBug2 native Xbox port) | For integrated graphics, laptops and weak cards: RecompLauncher's own Resolution 720 (960 x 720, 1.5x the Xbox) and Texture filtering Off in sm2.ini instead of the default 1440 lines (1920 x 1440) with 8x anisotropic. Anti-aliasing, 60 fps, window, widescreen, camera, controls and language stay. |
| SI FLAGS | Roblox (app from roblox.com) | Writes only Fast Flags from Roblox's official allowlist into Roblox's own ClientAppSettings.json: grass off and MSAA off; on Intel-only graphics also the lowest texture quality |
| SI UE | TEKKEN 8 (PC, Unreal Engine 5) | Writes five Epic engine lines into TEKKEN 8's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI UE | Demon Slayer -Kimetsu no Yaiba- The Hinokami Chronicles (PC, Unreal Engine 4) | Writes five Epic engine lines into The Hinokami Chronicles's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI UE | Taxi Life: A City Driving Simulator (PC, Unreal Engine 5) | Writes five Epic engine lines into Taxi Life's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI UE | Chivalry 2 (PC, Unreal Engine 4) | Writes five Epic engine lines into Chivalry 2's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI UE | Insurgency: Sandstorm (PC, Unreal Engine 4) | Writes five Epic engine lines into Insurgency: Sandstorm's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI UE | SILENT HILL: Townfall (PC, Unreal Engine 5) | Writes five Epic engine lines into SILENT HILL: Townfall's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI UE | Hello Neighbor (PC, Unreal Engine 4) | Writes five Epic engine lines into Hello Neighbor's own Engine.ini (your user folder, [SystemSettings]): motion blur, depth of field, chromatic aberration and film grain off, only ever cheaper |
| SI LITE | Killzone Shadow Fall (Killzone Shadow Fall OWL port) | For integrated graphics, laptops and old cards: the launcher's own Low preset in user\settings.ini - upscale quality Performance (the scene drawn smaller and brought up by FSR/DLSS), anisotropic filtering x4, LOD distance 75 (the preset its Auto picks for cards under 6 GB). Resolution, display and controls stay. Backup and Undo. | [graphics_options.py](https://github.com/buser2/killzone-shadowfall-owl/blob/main/scripts/graphics_options.py) |
| SI LITE | The Legend of Zelda: A Link Between Worlds (A Link Between Screens port) | For integrated graphics, laptops and old cards: the author's Minimum video preset in [native] of user\albw\settings.ini - 3D resolution 2x (800 x 480) instead of 4x, linear filter instead of FSR 1, power saving on. Display, vsync, audio and controls stay. Backup and Undo. | [overlay.h](https://github.com/gminustwo/albs/blob/main/src/albw/overlay.h) |
| SI LITE | Mega Man 8 (Mega Man 8 Recomp) | For integrated graphics, laptops and old cards: the launcher's DISPLAY switch High resolution off in [video] of launcher.ini - polygons drawn at the Saturn's own resolution instead of the window's; Widescreen goes off with it (it needs High resolution). Disc image, other switches and controllers stay. Backup and Undo. | [description.cpp](https://github.com/desmou/MM8Recomp/blob/main/satrecomp/launcher/src/description.cpp) |
| SI LITE | Sunset Riders (Sunset Riders port) | For integrated graphics, laptops and old PCs: the lightest picture in ssriders.ini (beside ssriders.exe) - pixels sharp, no CRT overlay or smoothing, and WIDE off, the board's own 288 columns with no extra map columns drawn each frame. Window, vsync, sound and difficulty stay. Backup and Undo. | [settings.c](https://github.com/cheviman/sunset-port/blob/main/console/settings.c) |
| SI COMFIG | Team Fortress 2 (Steam) | Installs mastercomfig 9.100.1 (MIT, by mastercoms, official release, SHA-256 checked) in tf\custom, as its install page says: your autoexec and class configs move to tf\cfg\overrides so they keep running, and the preset is picked for your graphics card (NVIDIA/AMD = high, Intel only = low, else medium) |
| SI ULTRA | Monster Hunter Wilds (PC) | Edits Monster Hunter Wilds' own config.ini, with lines players share on Steam and ResetEra: render threads matched to your CPU, render thread priority, and a texture bias past the menu's limit from 12 GB of VRAM ([video](https://youtu.be/x0C1z71Xsvo)) |
| SI ULTRA | Hogwarts Legacy (PC) | Writes the Engine.ini block Hogwarts Legacy players share on Steam into the game's own file, with the texture pool set to half of YOUR video memory instead of someone else's number, then locks the file read-only because players report the game removes added lines ([video](https://youtu.be/rzeTd5c47A0)) |
| SI ULTRA | VRChat (PC) | Writes VRChat's own config.json, the file VRChat does not create and the app menu does not show: particle limiter on with VRChat's recommended limits, a bigger and longer cache sized by your free disk space, 8K camera, 4K F12 screenshots, first-person steadycam FOV 70 ([video](https://youtu.be/E_vquJ9h6rM)) |
| SI ULTRA | Lost Skies (PC) | Lost Skies runs on Unity: this edits the game's boot.config (graphics jobs, garbage collector time per frame) and Unity's own registry keys (full screen window, your monitor's resolution), and tells Windows to use the high performance GPU ([video](https://youtu.be/obudSasMbmI)) |
| SI ULTRA | Assetto Corsa Competizione (PC) | Writes ten hidden lines into Assetto Corsa Competizione's own Engine.ini, keys shared by ACC players: blur, reflections, lens and translucency effects, only ever cheaper ([video](https://youtu.be/53JINoqdhpY)) |
| SI ULTRA | F1 25 (PC) | Edits F1 25's own hardware_settings_config.xml, only the values the F1-25-RE-Optimization author lists as not clamped by the graphics preset ([video](https://youtu.be/0NeXIq4mEPY)) |
| SI ULTRA | Zelda: Ocarina of Time 3D ([Ocarina ReTuned](https://github.com/OTPR26/Ocarina-ReTuned)) | Saves a user preset with 23 graphics values at the highest the port's own code accepts, plus Link run/roll +20% and camera 150% |
| SI ULTRA | Rayman 3 HD ([Rayman 3 HD Recompiled](https://github.com/MysteriousAeon/rayman3-hd-recompiled)) | Writes two engine keys the port's Settings app does not show, at the highest value its runtime accepts: 16x anisotropic filtering (default 4x) and FXAA Extreme; sets Rendering resolution 2160p |
| SI ULTRA | Marvel Ultimate Alliance 1 / Gold / 2 ([Marvel Ultimate Alliance Recompiled](https://github.com/saulob/marvel-ultimate-alliance-bundle-recompiled)) | Reads your monitor: render resolution at least 2x your screen's height (up to the 4x limit) scaled down with AMD CAS sharpening, a hidden option the launcher does not show; 16x texture filtering, your monitor's aspect ratio |

## FPS: before and after, with a verdict

The **FPS** button on a game card measures the running game for 60 seconds with
[PresentMon](https://github.com/GameTechDev/PresentMon) (Intel, open source MIT; downloaded once from its official
release after you say yes, SHA-256 checked). SIGAME shows:

- **average FPS**, **1% low** and **0.1% low** (0.1% low only with 1,000 frames or more);
- the **slowest frame** in ms and the **stutters**: frames slower than 2x the median frame;
- the previous measure of the same game and a **verdict**: FASTER, SLOWER, mixed or **no real change**.
  A change under 3% in average and in 1% low is not counted as a change;
- the best of your last measures of that game (up to 10 are kept) and the SI PRESETS that were active;
- the **bottleneck**: GPU, CPU (or an FPS cap / V-Sync) or balanced, from PresentMon's GPU busy time against the
  frame time (GPU busy 90% of the frame or more = GPU, 70% or less = CPU or cap);
- **input to photon** in ms (PresentMon's MsAllInputToPhotonLatency, median), when you pressed keys or clicked during
  the measure;
- a **result card** (PNG, 1200x630) with the measured numbers and the verdict, saved in `Pictures\SIGAME` and copied
  to the clipboard: paste it in Discord or Reddit with Ctrl+V.

**Automatic measure.** The first time you press PLAY, SIGAME asks whether to measure every game you start with PLAY.
If YES, it waits 90 s for the game to load, measures 60 s with no popup over the game, then shows a short tray notice
(numbers and verdict) and saves the result card. The FPS button keeps working as before.
If a game got slower, SIGAME offers to Undo the presets added since the last measure only after you close the game.

**Hotkey Ctrl+Shift+F10.** Press it inside the game, at the exact moment you want to test (a fight, a busy town):
SIGAME measures 60 s of the running game from your list, with no popup, and shows the result in a tray notice.
PresentMon must be there already (press FPS in SIGAME once).

**SLOWER after a preset? One-click Undo.** If the verdict is SLOWER and an SI PRESET was applied between the two
measures, SIGAME asks whether to put your original config back (the preset's own Undo). Nothing is undone without
your YES. Then restart the game and measure again: presets change config files the game reads at start.

Measure in the same place of the game before and after a preset or a tweak. The numbers are yours: SIGAME does not
promise a number of FPS.

A verdict needs a steady capture. SIGAME cuts every capture in four parts of time and looks how far the average and the 1% low move between them with nothing changed. When that is more than 3%, a before/after difference must be bigger than that movement to count; otherwise the verdict says that no real change can be told and asks you to measure again in the same scene.

## GUARD: tells you when Windows puts a setting back

A Windows update, a driver update or another tool can turn a tweak off without a word. After every **OTTIMIZZA**
SIGAME keeps the list of the tweaks that were really active (`SI-GAME-guard.json`). At every start it reads them again:
the ones that are no longer active are named in the status line, in the tray and in `SI-GAME.log`, and one press on the
optimize button applies them again. The guard only reads; **Undo all** deletes its list.

## Tests

`tests/test-pro.ps1` checks the FPS statistics, the verdict and the GUARD with made-up data. It needs no administrator
rights and changes nothing on the PC: `powershell -NoProfile -ExecutionPolicy Bypass -File tests	est-pro.ps1`.

## Request a game

No SI PRESET for your game yet, or SIGAME does not see it? Press **REQUEST** on its card or **Request a game / Feedback**,
write the game and what you want (more FPS, graphics past the menu limits, ultrawide/144 Hz, faster loading...)
and press SEND. The most requested games get the next SI PRESETS.

## Anonymous stats (you can turn them off)

To choose which games get the next SI PRESETS, SIGAME sends SI NEWS anonymous stats. A line under the games list
says so, with a **Turn off** link (or set `"Telemetry": false` in `SI-GAME-community.json`). What is sent:

- once a week: the **names and stores of the games** SIGAME found, CPU and GPU model, RAM in GB, Windows build,
  SIGAME version and language;
- a game you add by hand (its name, exe file name and folder name), a REQUEST you send, a SI PRESET applied or failed.

Never sent: an id of any kind, file paths, your user name or PC name, files, serial numbers. The data goes to a
SI NEWS server on Cloudflare that stores only the country (from Cloudflare, not your IP address) and is read only
by SI NEWS. A REQUEST you send yourself goes out even with the stats off.

## Updates

SIGAME updates itself at every start, in the background (the window never waits for the network).
It reads `version.json`, downloads the app scripts listed there from this repo, checks the SHA-256 of every file
against `version.json`, keeps the old scripts in `SI-GAME-update-backup` and restarts; the status bar then says
which version it updated to. If a file does not match, nothing is changed. New SI PRESETS are downloaded at every
start too: they are only files, nothing runs before you press **APPLY**. Offline = SIGAME starts as usual.
**Check for new presets** does the same check on demand and asks first.
Offline, the check is skipped silently.

## Files SIGAME writes next to itself

`SI-GAME.log` (what it did), `SI-GAME-backup.json` (original values, used by Undo),
`SI-GAME-measures.json` (before/after measures), `SI-GAME-fps.json` (your FPS measures),
`SI-GAME-guard.json` (the tweaks active after the last optimize), `SI-GAME-boost.json` (your games),
`SI-GAME-community.json` (stats on/off, the week of the last report, applied presets, last update check),
`SI-GAME-update-backup` (the scripts replaced by an update), `SI-GAME-history.jsonl` (your play sessions, only
while AUTO-BOOST is on), `SI-GAME-saves` (save backups made before a SI PRESET, the newest 3 per game).

## Recommended Gaming & Local AI Hardware

Looking for tested budget controllers (zero-drift Hall-Effect), Mini PCs, or GPUs for 4K 120 FPS gaming and local AI? Check the official **SI NEWS Hardware Guide**: [sinews-gear-hub.sinews.workers.dev](https://sinews-gear-hub.sinews.workers.dev/?topic=gaming) • YouTube: [@SINEWS-q5x](https://www.youtube.com/@SINEWS-q5x).

## Licence

SIGAME is released under the MIT License (see [LICENSE](LICENSE)). It is provided "as is", without warranty:
you run it on your own PC at your own risk, so keep the restore point.
