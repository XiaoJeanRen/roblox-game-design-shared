---
type: map
---

# Roblox Updates

Map of what Roblox has shipped recently, read from the DevForum Updates category (Announcements, Release Notes, Luau)
twice a day by a scheduled task. AI training data lags behind Roblox: **before using a Roblox API, Studio MCP tool,
Open Cloud endpoint or Luau feature you are unsure of, read "Current knowledge" below.**

How it works: the task runs `node <user home>\.claude\devforum-digest\fetch.mjs`, which compares the forum and the
Creator Hub release-notes pages against its saved state and returns only new topics, new Roblox staff replies,
edited first posts, and release-note items that are new or went Pending → Live. Each run writes into that day's
digest note (`Roblox Updates/YYYY-MM-DD.md`) and updates the list below.
The fetch script and the scheduled task run on the original owner's machine and are not part of this vault: in a
shared copy these notes stop updating unless you set up your own task.

## Current knowledge
Short, merged list of changes that matter for our work (newest first). One line each: what changed, status, link.
Replace a line when its item changes (e.g. beta → full release); drop lines that stop mattering.

### Studio MCP & AI tools
- 2026-12-10 · Some Open Cloud permissions in Studio Assistant's MCP Permissions tab now apply to **every experience the account can access**, not just the open one (warning icon on hover) · Pending (750) · [link](https://create.roblox.com/docs/release-notes/release-notes-750)
- 2026-12-08 · Observability (Creator Hub → Monitoring → Observability → Sessions): per-session client logs + server logs, filter by place version / device memory / min FPS / events; Open Cloud client/server log APIs + Play Session Query API readable by AI via Studio MCP (enable in MCP Permissions) · Live · [link](https://devforum.roblox.com/t/observability-a-new-set-of-tools-to-debug-with-session-browser-client-logs-and-server-management/5022158)
- 2026-12-06 · MCP Permissions roadmap (staff): one saved permission preset coming; a default setting for all experiences; agent will be able to change MCP permissions itself; "allow all HTTPS domains" won't be offered · Planned · [link](https://devforum.roblox.com/t/studio-mcp-server-updates-more-open-cloud-access-and-avatar-item-validation/5014640/8)
- 2026-12-04 · Roblox_Studio MCP `open_cloud_invoke` now supports legacy Open Cloud scopes incl. **badges**; new scopes appear in MCP Permissions on release; analytics restored (re-save MCP Permissions if not); built-in skill `rbx-ugc-validation` fixes UGC avatar item validation errors · Live · [link](https://devforum.roblox.com/t/studio-mcp-server-updates-more-open-cloud-access-and-avatar-item-validation/5014640)
- 2026-12-02 · New `PluginService` to create/edit plugins, aimed at letting Assistant/MCP agents build game-specific plugins without Rojo · Pending (749) · [link](https://devforum.roblox.com/t/release-notes-for-749/5011481/6)
- 2026-11-24 · Roblox_Studio MCP: `screen_capture` records video in playtests; `save_place` saves (Ctrl+S, never publishes) with a version-history note, incl. Team Create; `submit_feedback` sends tool bug reports; publish-via-MCP planned · Live · [link](https://devforum.roblox.com/t/studio-mcp-server-updates-video-capture-saveplace-and-submitfeedback/4998177)
- 2026-11-24 · MCP Permissions settings get a Filter box; Assistant permissions remember preset (Safe/Balanced/Full access) · Pending (748) · [link](https://create.roblox.com/docs/release-notes/release-notes-748)

### Luau & engine APIs
- 2026-12-11 · CCL object abilities `Grab`/`Hold`/`Throw`/`OrientHeld`/`PositionHeld`/`TriggerHeld`: opt-in via tags `Holdable`/`NotHoldable`/`Throwable`/`TargetableByThrow`/`Orientable`/`Positionable`; `PrimaryGrip` (+`SecondaryGrip` = two hands) attachments; settings `Hold.PhysicalHold`, `Grab.ExclusiveHold`, Throw `ShowArc`/`LobAngle`/`MaxImpulse`/`UseAimCamera`; **needs `AuthorityMode = Server`** + beta "AvatarAbilities Character Controller Library" · Studio Beta · [link](https://devforum.roblox.com/t/studio-beta-grab-throw-and-use-objects-with-the-character-controller-library/5026502)
- 2026-12-10 · `SerializationService:SerializeValue`/`DeserializeValue` usable in experience scripts (datatypes/tables ↔ `buffer`); `ProximityPrompt.CollisionGroup` for the line-of-sight check; `Enum.ConnectionError.ServerOutOfMemory`; `DataModel.ClientMemoryPressureChanged` (not enabled yet); Luau analysis rejects `select` with a string other than `"#"` · Pending (750) · [link](https://create.roblox.com/docs/release-notes/release-notes-750)
- 2026-12-10 · Studio beta "Expanded Script Analysis": lute + roblox-api-lints findings in Script Analysis/Script Editor, "Fix All Issues" command · Studio Beta (750) · [link](https://create.roblox.com/docs/release-notes/release-notes-750)
- 2026-12-09 · IAS motion sensors: KeyCodes `RotationRate`/`PitchRate`/`YawRate`/`RollRate`/`PitchTilt`/`RollTilt`/`LinearAcceleration`/`Gravity`/`SpatialOrientation`, `Enum.InputActionType.CFrame`, `InputBinding:Recalibrate()`; replaces `UserInputService:GetDeviceRotation/...`; check `UserInputService.GyroscopeEnabled` · Early Access (sign-up, test places only) · [link](https://devforum.roblox.com/t/early-access-program-build-motion-controls-with-the-input-action-system/5023613)
- 2026-12-08 · Require-by-string **aliases**: ModuleScript named `.config` returns `{ luau = { aliases = { Packages = "./Packages" } } }`, then `require("@Packages/Signal")` anywhere below it; closest `.config` wins; `@self` only works directly in require calls (use `"./"` inside alias values); `.luaurc` not read in DataModel; autocomplete + type checking work; opt-in · Live · [link](https://devforum.roblox.com/t/require-by-string-aliases-now-available/5022154)
- 2026-12-04 · `Enum.ImageCombineType` adds Darken/Lighten/Difference/Screen/Overlay/HardLight/SoftLight + `Enum.ImageAlphaType` param on all `EditableImage` draw methods (SoftLight slow) · Live · [link](https://devforum.roblox.com/t/new-imagecombinetype-modes-for-editableimage/5014489)
- 2026-12-04 · `--!native` faster Instance access (+15%) and metamethod lookup (+17%) · Live (747) · [link](https://create.roblox.com/docs/release-notes/release-notes-747)
- 2026-12-03 · Next Generation Physics Solver: beta toggle + `Workspace.NextGenerationPhysicsSolver` (Enabled/Disabled/Default=Disabled); same APIs, deterministic, slower during beta; does NOT fix clipping/tunneling (separate fix in progress); live Phase 1 (date TBA) auto-switches places left on Enabled; odd behavior with adaptive timestepping → set `Workspace.PhysicsSteppingMethod = Fixed` (staff 2026-12-10) · Studio Beta · [link](https://devforum.roblox.com/t/studio-beta-next-generation-physics-solver-a-more-stable-foundation-for-physics/5012672)
- 2026-12-03 · `buffer.readvectorf32x2/x3`, `buffer.writevectorf32x2/x3` rolled back Live → Pending (747); buffer attributes (749) re-replicate whole buffer, 50-byte limit under NextReplicationGeneration · Pending · [link](https://create.roblox.com/docs/release-notes/release-notes-747)
- 2026-12-02 · **Avatar Joint Upgrade forced 2027-02-18**: R15 player avatars use `AnimationConstraint`+`BallSocketConstraint` (accessories `AccessoryRigidConstraint`), `StarterPlayer.AvatarJointUpgrade` removed; own Motor6D rigs untouched; procedural poses via `AnimationConstraint.Transform` in `RunService:BindToSimulation(fn, Enum.StepFrequency.Hz60)` · Deadline · [link](https://devforum.roblox.com/t/action-required-avatar-joint-upgrade-on-february-18/5011479)
- 2026-12-02 · Luau `@noinline` function attribute; `buffer` values in Instance attributes; `ControlState` instance for reliable client→server input; `Player:LoadCharacterBlocking()` deprecated → `LoadCharacterAsync()`; `TextChatCommand.MatchMode`/`DeliverMessage` · Pending (749) · [link](https://create.roblox.com/docs/release-notes/release-notes-749)
- 2026-11-25 · `AssetService:GetLatestAssetVersionUriAsync(uri)` returns a URI pinned to the asset's latest version · Live (745) · [link](https://create.roblox.com/docs/release-notes/release-notes-745)
- 2026-11-25 · Sound acoustic simulation: beta "Sounds Use Wiring" + `SoundService.AcousticSimulationEnabled`; per-sound `Sound.AcousticSimulationEnabled`; parts block audio via `AudioCanCollide`, tune with `PhysicalProperties.AudioAbsorption`; file-open bug fixed 2026-11-30 · Studio Beta (Studio only) · [link](https://devforum.roblox.com/t/studio-beta-sounds-support-acoustic-simulation-for-more-immersive-audio/5003368)
- 2026-11-24 · `Player:GetFriendsInServerAsync()` (Players) and `Player:GetFriendsInUniverseAsync()` (LocalPlayer only; {User, PlaceId, GameId=JobId}) · Full Release · [link](https://devforum.roblox.com/t/full-release-new-apis-to-get-users%E2%80%99-in-gamein-server-friends-lists/5002678)
- 2026-11-24 · Animation Graphs: State Machine + Luau Expression nodes; scripts only call `AnimationTrack:SetParameter` · Full Release · [link](https://devforum.roblox.com/t/full-release-state-machines-and-luau-expressions-in-animation-graphs/4997058)

### Studio & workflow
- 2026-12-09 · Draft Status (opt-in, needs asset privacy; Creator Hub → Settings → Advanced): Studio uploads become drafts players can't load until published in Asset Manager or by publishing the place; **script-loaded assets are not auto-published**; Studio Play publishes used drafts; only owning account publishes; Open Cloud `Create/Update Asset` publish immediately unless `"published": false`; default for all accounts early 2027; mesh/image/audio/video versioning Q1 2027; UGC items not covered (staff 2026-12-09) · Beta · [link](https://devforum.roblox.com/t/studio-beta-draft-status-keep-building-with-fewer-interruptions/5023769)
- 2026-11-24 · Copy as Json / paste JSON onto selection to batch-set properties (`$Attr`, `.Tag` keys); no descendants yet · Live · [link](https://devforum.roblox.com/t/copy-and-paste-instances-as-json-in-studio/4996012)
- 2026-11-24 · Asset Manager Omnisearch across all asset types with filters · Full Release · [link](https://devforum.roblox.com/t/full-release-search-every-asset-type-at-once-with-omnisearch-in-asset-manager/5001595)

### Open Cloud & monetization
- 2026-12-11 · Badges: `BadgeService:GetUserBadgesAsync(userId, ids)` (≤100 IDs, returns `BadgeId` + `AwardedDate` DateTime) replaces **deprecated** `CheckUserBadgesAsync` (shared limit 10+5×players/min); `GetBadgeInfoAsync` adds `AwardCount`/`PastDayAwardCount`/`Rarity`; Monitoring → Badge Service shows failing calls; icon optional on create; Open Cloud keys: `badge:read` (`GET /v1/badges/{id}`, `/v1/universes/{id}/badges`, `/v1/users/{id}/badges`, `/free-badges-quota`, `/v1/badges/metadata`), `badge:write` (reorder `PATCH /v1/universes/{id}/badges`), `badge:delete` · Full Release · [link](https://devforum.roblox.com/t/full-release-badges-updates-awarded-dates-rarity-stats-badges-insights-and-more/5026424)
- 2026-12-10 · Open Cloud Memory Store **Hash Maps**: `cloud/v2/universes/{id}/memory-store/hash-maps/{map}/items` Create/Get/Update/Delete/List Keys/Batch Get (≤200); scopes `memory-store.hash-map:read/write`; API key only, personal (not group) keys; live stores only, counts toward quotas; not from in-game HttpService · Live · [link](https://devforum.roblox.com/t/open-cloud-memory-stores-hash-map-is-now-available/5025268)
- 2026-12-04 · `MarketplaceService:PromptVIPServerPurchase(player)` creates + joins a new private server mid-game (enable private servers in Creator Dashboard; price from settings; can't join existing servers in-game yet; purchases made inside a private server don't credit the developer yet, staff 2026-12-07) · Live · [link](https://devforum.roblox.com/t/offer-private-servers-right-inside-your-game/5014427)
- 2026-12-04 · Inventory API (`inventory.roblox.com` v1/v2) accepts Open Cloud API keys (`x-api-key`, inventory:read); OAuth not yet available (staff 2026-12-05); not for in-game HttpService · Live · [link](https://devforum.roblox.com/t/open-cloud-auth-now-available-on-inventory-api/5014767)
- 2026-12-03 · Pass Free Trials live for players (one session per pass; opt in + metrics at Creator Hub → Monetization → Shop → Free Trials or Open Cloud): trial start fires `PromptGamePassPurchaseFinished` and `UserOwnsGamePassAsync`=true; use `MarketplaceService:GetPassOwnershipAsync(player, passId).Owned` before granting permanent rewards · Live · [link](https://devforum.roblox.com/t/introducing-pass-free-trials/4995943/21)

### Visuals, UI & avatar
- 2026-12-10 · `UIBlur` under a GuiObject in a ScreenGui blurs UI + 3D behind it; `Strength` Light/Medium/Heavy, `Color` tint, follows `UICorner`, `UIGradient` child grades it, works with StyleRules; parent needs `BackgroundTransparency` > 0; not in BillboardGui/SurfaceGui/inside CanvasGroup (no plans to add); ≤10 active blurs (≤1.5× screen area); frosted glass = UIBlur under a panel with semi-transparent white background (`Color`/`Transparency` multiply the blur, Frame background layers on top) · Studio Beta, not publishable yet · [link](https://devforum.roblox.com/t/studio-beta-uiblur/5025072)
- 2026-12-10 · `Lighting.AmbientOcclusionIntensity` (0 = AO off, default 1); `ColorCorrectionEffect.ColorLutContent` accepts `EditableImage` · Pending (750) · [link](https://create.roblox.com/docs/release-notes/release-notes-750)
- 2026-12-08 · Consistent Gameplay / Single Collider (R15) fixes: uniform `AssemblyMass`/`HipHeight`; new `BodyPartsCollidableOnDeath` and `TouchAndQueryDetectionMode` "Use hitbox" (`HitboxPart`, default for new games; hits never report Head/limbs, removed before `Died`); HRP no longer Touched/raycast-hit and falls through map on death; ragdolls need `Humanoid.EvaluateStateMachine=false`; CustomScale moves HRP in any game; Avatar Settings scripting API early 2027 · Live (rollout from 2026-12-07) · [link](https://devforum.roblox.com/t/improving-consistent-gameplay-in-avatar-settings/5022403)
- 2026-12-08 · Spawn Effects (Plus players' spawn/respawn animation) **on by default in every game**; disable per game in Studio File → Avatar Settings → Enable Spawn Effects; plays only via `Player:LoadCharacter()` (not `ApplyDescription`/`CreateHumanoidModel*`), skipped if spawning with a ForceField, parts carry attribute `RBX_spawnEffect` (staff 2026-12-08) · Live 2026-12-09 · [link](https://devforum.roblox.com/t/introducing-spawn-effects/5022561)
- 2026-12-08 · 2D hub: Orthographic Camera (`Camera.ProjectionType`, `Camera.OrthographicSize`), `AnimatedImage`, `ParticleEmitter2D`, Auto-Reimport all expected full release early 2027; 2D physics guide (images on Parts) · Studio Beta · [link](https://devforum.roblox.com/t/be-part-of-what%E2%80%99s-next-for-2d-on-roblox/5022211)
- 2026-12-03 · `AnimatedImage` asset (import Aseprite/GIF/sprite sheet/image series via 2D Animation tool) played by `AnimationPlayer` under an `ImageLabel` (`AnimationContent`, `"default"` clip); `AnimationClipProvider` runtime clip APIs; playback not synced across peers · Studio Beta, not publishable yet · [link](https://devforum.roblox.com/t/studio-beta-animatedimage-bring-your-2d-animations-to-roblox/5012654)
- 2026-12-03 · Terrain SDF + Virtual Texturing + Projected Decals, Fill Water and Mask tools · Early Access, no Team Create / no publish (test copies only) · [link](https://devforum.roblox.com/t/create-expansive-immersive-worlds-signed-distance-fields-virtual-texturing-and-projected-decals/5012799)
- 2026-12-05 · `ParticleEmitter`/`ParticleEmitter2D` Detail layer (`DetailEnabled`, `DetailContent`, `DetailScrollSpeedX/Y`...), Warp layer (`WarpEnabled`, `WarpContent`, `BaseWarpStrength`, `DetailWarpStrength`...) and `AlphaErosion` dissolve; flipbook-free VFX; Warp costs more, keep warp textures small · Studio Beta, not publishable yet · [link](https://devforum.roblox.com/t/studio-beta-particleemitter-secondary-detail-texture-warp-and-alpha-erosion-effects/5016333)
- 2026-12-09 · High-Fidelity Motion (Motion Matching + Root Motion, 150+ clips, crouch/strafe/landings): beta "AvatarAbilities Character Controller Library" → Avatar Settings → Movement → Motion System = High-Fidelity + `Workspace.UseFixedSimulation=Enabled` + `Workspace.PlayerScriptsUseInputActionSystem=Enabled` (required for all CCL); future template default but never forced on existing games (staff 2026-12-10); **ignores custom/player animations** (keep Classic Movement when we ship our own anims); no climb/swim; Team Create doesn't save the setting; all CCL anims now on Animation Graphs, not the Animate script · Studio Beta · [link](https://devforum.roblox.com/t/studio-beta-high-fidelity-motion-leveling-up-roblox-character-movement/5023799)
- 2026-12-10 · `Atmosphere.StartDistance` (studs; fog accumulates only beyond it, default 0 = old look; low hundreds for visible clear foreground; no perf cost; not legacy FogStart) · Live · [link](https://devforum.roblox.com/t/atmosphere-fog-can-now-start-away-from-the-camera/5025106)
- 2026-12-02 · Web Play public beta: anyone can play in Chrome (Win/macOS/Android, min spec), no per-game opt-out; no voice/video/haptics; UI may look blurry/missized; 2 GB memory cap (staff 2026-12-03) · Public Beta · [link](https://devforum.roblox.com/t/web-play-public-beta-now-rolling-out/5011667)
- 2026-11-25 · `ResampleMode = Enum.ResamplerMode.Pixelated` on `SurfaceAppearance`/`Decal`/`Texture` (not `MeshPart.TextureID`, terrain, MaterialVariant); uncompressed, no streaming; iOS fix in progress (staff, 2026-11-26) · Live · [link](https://devforum.roblox.com/t/keep-pixel-art-sharp-on-meshes-decals-and-textures/5003488)
- 2026-11-24 · `ColorCorrectionEffect.ColorLutContent`/`ColorLutIntensity` (1024x32 LUT grading); Realistic Light Attenuation Mode · Pending (748) · [link](https://create.roblox.com/docs/release-notes/release-notes-748)
- 2026-11-24 · `ParticleEmitter2D` UI particles under GuiObjects (`:Emit(n)`, flipbooks, EmissionMode) · Studio Beta, not publishable yet; crash fixes in latest Studio (2026-12-01) · [link](https://devforum.roblox.com/t/studio-beta-ui-particles/4996850)

## Digests
<!-- newest first -->
- [[2026-12-11]]
- [[2026-12-10]]
- [[2026-12-09]]
- [[2026-12-08]]
- [[2026-12-06]]
- [[2026-12-05]]
- [[2026-12-04]]
- [[2026-12-03]]
- [[2026-12-02]]
- [[2026-12-01]]
- [[2026-11-27]]
- [[2026-11-25]]
- [[2026-11-24]]

## Related
- [[Home]]
