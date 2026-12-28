# Research-only UE4SS compatibility test plan

## Current conclusion

UE4SS is active and Lua mods run on the repository owner's PC Game Pass copy according to their report. That observation is not independent repository verification, and official UE4SS sources do not provide an official PC Game Pass/Xbox app compatibility statement or a larger-player/cross-platform result. Obsidian's Grounded support article says Xbox manages Windows Store/Xbox PC Game Pass saves and offers an in-game export for Steam. It does not establish a save-recovery path back into the Game Pass version.

UE4SS and Lua runtime on the PC Game Pass copy are **User-reported working** by the repository owner. This is an observation, not independent repository verification. PC-to-PC play with some mods is also **User-reported working**; problems with some mods in cross-platform play are **User-reported**. The player-cap function, four-player baseline, fifth-player attempt, multiplayer/player-limit tests, and platform-compatibility tests remain **Not tested** until direct test evidence is recorded.

The player-cap function identification, lobby probe, four-player baseline, fifth-player test, and Xbox/PlayStation compatibility are **Not tested**. This plan is research-only; no commands, installs, or game-file changes were performed while preparing it.

## User-reported observations

- UE4SS is active and Lua mods run on the PC Game Pass copy using Xbox app build `2.4.428.0` and Grounded main-menu version `1.4.7.4815 REL`: **User-reported working**.
- PC-to-PC play works with some mods: **User-reported working**.
- Some mods have problems in cross-platform play: **User-reported**.

These observations do not establish a fifth-player lobby, cross-platform compatibility, or a safe player-capacity change.

## Version identity

- Xbox app build: `2.4.428.0`
- Grounded version shown on the PC Game Pass main menu: `1.4.7.4815 REL` (recorded separately from the Xbox app build).
- UE4SS Grounded config target: `1.4.7.4815` (UE 4.27.2).

The displayed version's numeric portion matches the UE4SS config target. This does not establish UE4SS compatibility with the PC Game Pass copy or support for more than four players or cross-platform multiplayer.

## Verified facts and unknowns

| Topic | What the official sources establish |
|---|---|
| Framework scope | UE4SS describes general UE4/UE5 support and cautions that it is not plug-and-play for every game. This is not per-game compatibility. |
| Grounded config | The UE4SS repository contains Grounded-specific config assets. Its `UE4SS-settings.ini` sets Unreal Engine major/minor to 4.27. This does not identify a Grounded product build or storefront. |
| Config freshness | UE4SS warns custom configs may be out of date as games or UE4SS change. |
| Game Pass / Xbox app | UE4SS/Lua runtime is **User-reported working** on the PC Game Pass/Xbox app copy. No independent repository verification or official UE4SS support statement was found. |
| Build 2.4.428.0 | UE4SS/Lua runtime on Xbox app build `2.4.428.0` is **User-reported working**. No official compatibility statement was found. |
| Install changes | UE4SS's basic/developer method documents putting UE4SS files in the game executable directory. Its docs also describe proxy-DLL loading (including `dwmapi.dll`) and a manual-injection option. These methods alter or interact with the game's install/runtime loading; none is confirmed for this Game Pass copy. Manual injection is excluded here: no steps or recommendation. |
| Permissions/security | The UE4SS docs reviewed do not instruct users to change ACLs, take ownership, or disable protections. Xbox-specific install-folder permissions were not established. Do not change permissions or protections. |
| Grounded saves | Obsidian's [save-file support article](https://support.obsidian.net/article/61-where-are-the-save-game-files-stored) says Windows Store/Xbox PC Game Pass saves are managed by Xbox and players cannot access them directly. It says Continue Game offers an option to export a save for Steam. |
| Save recovery | The article does not document importing or restoring that Steam export back into the Game Pass version. Steam export therefore does not establish a Game Pass backup-and-restore path. A reliable recovery approach remains unknown. The retrieved article did not show a last-updated date. |

## Gated plan

1. **Read-only verification:** Keep the Xbox app build `2.4.428.0` separate from the Grounded main-menu version `1.4.7.4815 REL`. Its numeric portion matches the UE4SS Grounded config target `1.4.7.4815`, but this is not compatibility evidence. UE4SS/Lua runtime is **User-reported working**; do not inspect or modify protected install contents and do not treat the report as repository verification.
2. **Track A — optional Steam feasibility test:** If the friend chooses to allow it, assess UE4SS only on their separate Steam copy, with an independent Steam save, a disposable test world (never the main/shared world), and a reliable recovery or rollback method established before any runtime test. A Steam save export is not assumed to be restorable to Game Pass. The Steam/UE4SS result would apply only to that Steam copy; it would not prove PC Game Pass/Xbox app compatibility or compatibility with the Game Pass build. PC-to-PC play with mods is **User-reported working**; the player-cap identification, baseline, and fifth-player test remain **Not tested**.
3. **Track B — Game Pass test:** UE4SS/Lua runtime is **User-reported working** on this copy. No reliable Game Pass save-restore path is established. Testing is limited to PC-to-PC connectivity. Before testing a player-cap change, create a newly created disposable world and never use the main/shared world; make the residual save risk explicit to the tester. Establish a four-player baseline before attempting a fifth PC player. Obsidian documents exporting a save for Steam, but does not document restoring that export to Game Pass; do not treat the export as a backup-and-restore route.
4. **Rollback checklist:** For the Steam track, keep the test separate from Game Pass saves and verify an independent save-recovery method before any future runtime test. For the Game Pass track, no Game Pass save-restore path is established, so use only a newly created disposable world and make the residual save risk clear before testing. Record only test-added files/configuration if a future supported test is authorized. Do not manually remove or alter protected package files. Do not take ownership, alter ACLs, disable protections, use an injector, or bypass platform controls.
5. **Compatibility evidence:** PC Game Pass UE4SS/Lua runtime and PC-to-PC play with mods are user-reported, not independent repository verification. A fifth-player result requires a disposable-world four-player baseline and direct successful joining by a fifth PC player. Xbox and PlayStation joining require separate tests. None of these specific test categories is established by the existing user reports.

## Test status

- PC Game Pass UE4SS/Lua runtime: User-reported working
- PC-to-PC play with mods: User-reported working
- Cross-platform problems with some mods: User-reported
- Player-cap function identification: Not tested
- Five-player lobby probe: Source-only implementation; runtime Not tested
- Experimental 5-player prototype: Not tested
- Four-player baseline: Not tested
- Fifth-player test: Not tested
- Xbox compatibility: Not tested
- PlayStation compatibility: Not tested
- Multiplayer test: Not tested
- Player-limit test: Not tested

## Official sources

- [UE4SS project page](https://github.com/UE4SS-RE/RE-UE4SS)
- [UE4SS documentation](https://docs.ue4ss.com/)
- [UE4SS installation guide](https://docs.ue4ss.com/installation-guide.html)
- [UE4SS custom-game-config documentation](https://docs.ue4ss.com/custom-game-configs.html)
- [UE4SS Grounded config assets](https://github.com/UE4SS-RE/RE-UE4SS/tree/main/assets/CustomGameConfigs/Grounded)
- [Grounded UE4SS settings file](https://raw.githubusercontent.com/UE4SS-RE/RE-UE4SS/main/assets/CustomGameConfigs/Grounded/UE4SS-settings.ini)
- [Obsidian Support: Where are the save game files stored?](https://support.obsidian.net/article/61-where-are-the-save-game-files-stored)
- [Xbox Support: manage Xbox app for Windows games](https://support.xbox.com/en-US/help/games-apps/game-setup-and-play/manage-xbox-app-for-windows-games)
- [Xbox Support: Xbox app for Windows FAQ](https://support.xbox.com/en-US/help/games-apps/game-setup-and-play/xbox-app-for-windows-faq)
- [Microsoft Learn: package identity overview](https://learn.microsoft.com/en-us/windows/apps/desktop/modernize/package-identity-overview) — generic Windows package documentation, not evidence about Grounded or mod support.

The Xbox Support links served an application shell during research, so relevant article text could not be verified from them. No Xbox-specific support claim is based on those links.
