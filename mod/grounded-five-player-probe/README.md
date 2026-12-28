# Grounded five-player discovery probe

This source-only UE4SS Lua probe does not change gameplay or lobby capacity. It logs discovered game-mode, session, and generic Unreal session/player UFunction activity using documented UE4SS Lua APIs.

The available repository evidence does not verify a Grounded-specific lobby/session creation function or a player-capacity property. The probe deliberately contains no capacity setter and no speculative 5-player modification.

UE4SS/Lua runtime is **User-reported working** on the user's PC Game Pass copy. That report is not independent repository verification. All runtime results are **Not tested**.

Any future PC-to-PC test must use a newly created disposable world and never the main/shared world. No Game Pass save-restore path is established, so residual save risk must be made clear before testing.
