# Grounded five-player probe research

## Status

A read-only Lua discovery probe is present at `scripts/main.lua`. It does not verify a Grounded lobby capacity point and does not change any property or call a capacity setter. No executable 5-player prototype is included.

The available evidence does not identify a Grounded lobby/session-creation UFunction or a player-capacity parameter that can be safely logged or changed.

## User-reported observations

- User reports that UE4SS is active and Lua mods run on the PC Game Pass copy with Xbox app build `2.4.428.0` and Grounded main-menu version `1.4.7.4815 REL`.
- User reports PC-to-PC play with some mods.
- User reports problems with some mods in cross-platform play.

These are user observations, not independent repository verification or test results. They establish no evidence that the lobby supports five players.

## Confirmed repository and official-source facts

- UE4SS documents `RegisterHook` for existing UFunctions and `RemoteUnrealParam:Get()`/`Set()` for hook parameters.
  - https://docs.ue4ss.com/lua-api/global-functions/registerhook.html
  - https://docs.ue4ss.com/lua-api/classes/remoteunrealparam.html
- UE4SS documents `StaticFindObject`, `FindAllOf`, `NotifyOnNewObject`, and UObject property reads/writes for inspecting objects found at runtime.
  - https://docs.ue4ss.com/lua-api/global-functions/staticfindobject.html
  - https://docs.ue4ss.com/lua-api/global-functions/findallof.html
  - https://docs.ue4ss.com/lua-api/global-functions/notifyonnewobject.html
  - https://docs.ue4ss.com/lua-api/classes/uobject.html
- The official UE4SS Grounded `MemberVariableLayout.ini` identifies these layouts for its stated target `Grounded 1.4.7.4815, UE 4.27.2`:
  - `AGameModeBase.GameSession = 0x290`
  - `AGameMode.NumPlayers = 0x2E8`
  - https://raw.githubusercontent.com/UE4SS-RE/RE-UE4SS/main/assets/CustomGameConfigs/Grounded/MemberVariableLayout.ini
- The official Grounded `VTableLayout.ini` lists generic Unreal Engine `AGameModeBase` and `AGameMode` entries, including session, login, logout, and player-count functions. It does not identify Grounded-specific lobby/session creation or a maximum-host capacity parameter.
  - https://raw.githubusercontent.com/UE4SS-RE/RE-UE4SS/main/assets/CustomGameConfigs/Grounded/VTableLayout.ini
- UE4SS custom-game-config documentation warns that configs may be out of date.
  - https://docs.ue4ss.com/custom-game-configs.html

## Unknowns and hypotheses

- Unknown until directly identified: the exact Grounded host-side UFunction or Blueprint event that creates/configures the lobby/session.
- Unknown until directly logged: the parameter or object member that holds the configured lobby capacity.
- Unknown: whether any suspected value is enforced by the Unreal session object, console/network stack, or another service boundary.
- Unknown: whether PC host capacity can be raised to five.
- Unknown: whether Xbox or PlayStation clients can join a five-player PC-hosted lobby.
- Hypothesis only: `AGameModeBase.GameSession`, generic Unreal player-count fields, or generic login/logout hooks might expose relevant state. None is verified as a lobby-capacity setter or host-session-capacity hook.

## Why no cap-changing script is included

No documented Grounded-specific lobby/session creation function or capacity value has been established. A script using guessed names or copying a hook from another Unreal game would not be verifiable and would not meet this probe's purpose.

## Runtime evidence needed before any probe or prototype

1. Record the exact PC Game Pass main-menu version and Xbox app build.
2. Use a disposable test world, not the main/shared world.
3. Establish a reliable save recovery or rollback method before any runtime test.
4. Capture UE4SS SDK/object/function output and a clean UE4SS log.
5. Identify the exact host-side class and UFunction or Blueprint event that runs when a host lobby/session is created.
6. Log the input parameter(s) and relevant object property values at that call boundary.
7. Show that changing the suspected capacity value changes only the lobby capacity and is read back consistently before a fifth player joins.
8. Reproduce on the exact same UE4SS version and Grounded executable build in a disposable session before any mutation is attempted.

If those steps do not identify a verified function and capacity value, the probe remains research-only.

## Test statuses

- PC Game Pass UE4SS/Lua runtime: User-reported working
- PC-to-PC play with mods: User-reported working
- Problems in cross-platform play with some mods: User-reported
- PC Game Pass lobby/player-cap function identification: Not tested
- Five-player probe: Source-only implementation; runtime Not tested
- Experimental 5-player prototype: Not tested
- Four-player baseline: Not tested
- Fifth-player test: Not tested
- Xbox compatibility: Not tested
- PlayStation compatibility: Not tested
