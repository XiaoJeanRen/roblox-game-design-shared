---
type: guide
area: tools
updated: 2026-11-24
---

# Studio MCP Know-how

Practical rules for driving Roblox Studio from AI, learned in the Game-Design sandbox (2026-11-16/17). Read before any Studio work that needs screenshots, playtests, imports or moving assets between places. Open Cloud specifics: [[Open Cloud Tools]].

## Which MCP for what
| Need | Tool |
|---|---|
| Edit-mode Luau, bulk edits, building scenes | robloxstudio `execute_luau` (pass `instance_id`; ids change after reconnects, read them from `get_connected_instances`) |
| Insert an asset by id | Roblox_Studio `insert_asset` (`studio_id` from `list_roblox_studios`) |
| Playtests | robloxstudio `solo_playtest` + `eval_server_runtime` / `eval_client_runtime` |
| Screenshots | **Play-mode** playtest: robloxstudio `capture_screenshot`. Edit mode: Roblox_Studio `screen_capture` with camera position / look-at |
| Motion (animation jitter, tween easing, flicker, timing) | Roblox_Studio `screen_capture` in video mode during a playtest, or robloxstudio `capture_video`. Use only for motion; stills are cheaper |
| Labeled checkpoint of the place | Roblox_Studio `save_place` with a version-history note (Ctrl+S; never publishes; works on Team Create places) |
| Report a broken MCP tool to Roblox | Roblox_Studio `submit_feedback` (no source code or credentials; may send without asking, so say each time it was sent) |
| Moving instances between places | robloxstudio `export_rbxm` → `import_rbxm` |
| Open Cloud (uploads, products, settings) | see [[Open Cloud Tools]] |

## Screenshots
- **The Studio window must be visible and in front.** Restore and focus it first (PowerShell `ShowWindow(h, 9)` + `SetForegroundWindow`, and check `GetForegroundWindow`). Black frames or "no frame in N s" usually mean it's minimized or behind.
- **Play mode, not Run mode**, for in-game captures: Run mode has no player client, so there's nothing to capture. Move the character with `eval_server_runtime` (`Character:PivotTo`) and set the view with `eval_client_runtime` (`Camera.CameraType = Scriptable`, `Camera.CFrame = CFrame.lookAt(...)`).
- **Edit-mode captures look darker than the player's view** with the same lighting. Judge brightness from Play-mode captures.
- After teleporting into **freshly streamed content**, wait ~4 s: the first frame can be black except Neon surfaces while lighting is computed.
- robloxstudio `capture_screenshot` (CaptureService) leaves out `AlwaysOnTop = true` BillboardGuis; the same
  billboard with `AlwaysOnTop = false` shows (seen once, 2026-11-28, probed side by side). Use `false` for
  effects you need to check by capture, or check them by reading their properties.
- Edit-mode `screen_capture` can time out under load; take one capture at a time, not two in a row.
- A camera placed inside a wall or a test row gives a black or blocked image: check the camera position against the scene's bounds.
- Edit-mode `screen_capture` includes StarterGui ScreenGuis while `StarterGui.ShowDevelopmentGui` is true. In a place
  shared by several sessions, a ScreenGui left Enabled covers everyone's captures: keep test UI `Enabled = false`
  outside your own capture (UI topic: [[StarterGui UI Build Workflow]] "Checking the result").

## Playtests
- **Run mode** works directly in the edit DataModel and reverts everything on stop. Use it for quick server logic (equip tests). Runtime rebuilds joints there too (e.g. preview welds on a Humanoid model are replaced).
- **Play mode** has a client (needed for captures, camera, client measurements). Changes made during the playtest revert on stop: write fixes to files and re-apply in edit mode.
- The place uses **streaming**: the client only holds nearby content. Wait until the expected instances exist on the client before measuring or capturing.
- `eval_client_runtime` / `eval_server_runtime` time out after **25 s**. For longer work, `task.spawn` it, write results to `_G`, and read them in a later call: a second call with `wait_until = "_G.result"` and `timeout_s` up to 300 waits for it and returns the value.
- When a second Studio connects to the robloxstudio MCP mid-session (another session's place), calls without `instance_id` fail as ambiguous: pass `instance_id` on every call from the start.
- **Studio throttles rendering when its window isn't in front** (15 fps, inflated GPU times), so keep it in the foreground for any measurement. FPS is capped at 60, so use `Stats.RenderGPUFrameTime` for cost.

## Inserting uploaded assets
- `insert_asset` brings group assets in as **packages**: delete the `PackageLink`s for plain copies.
- **Orientation is not reliable.** Multi-mesh FBX uploads arrived with parts at (0, 180, 0), and later inserts came in at an arbitrary yaw. Don't assume either: measure the parts in their own frame, then set every part to orientation 0 (front -Z) and place the bounding-box bottom centre where wanted. Do this **while the parts are anchored and unwelded**; turning welded parts drags them (and anything welded to them). `GetBoundingBox()` returns the pivot's rotation, so a turn built from it can cancel itself out.
- Set `WorldPivot` to the bottom centre on prepared source models so `PivotTo` placement is simple.
- robloxstudio `preview_asset` failed on Creator Store materials where Roblox_Studio `insert_asset` worked
  (unverified, seen once).

## Building scenes by script
- Scripts live on disk (`3D-Tests/Scenes/*.luau`). Serve the folder on localhost (`python -m http.server 34911 --bind 127.0.0.1`, run in the background, stop it afterwards; if `python` is only the Windows Store stub, as on the owner's PC on 2026-11-24, use the Node server in [[StarterGui UI Build Workflow]] "Loading builder files from disk", UI topic), then run `loadstring(HttpService:GetAsync("http://127.0.0.1:34911/<file>", true))()` through robloxstudio `execute_luau`. A script can load others the same way (e.g. the Z-fight check, the light-events Script source).
- Lighting is **global per place**: one preset at a time (a lighting script takes the preset name from a global set before loading).
- **No Z-fighting:** run `zfight_check.luau` with `ZF_FIX = true`, **looping until it reports 0** (shrinking one part can create a new pair with a third). Key dedupe on part objects, not names. Never build a floor flush with the Baseplate (its grid texture z-fights through). It only checks axis-aligned block Parts; MeshParts and rotated parts need `coplanar_report` in Blender.
- `GetPartsInPart` is useless for overlap checks on ring or concave MeshParts (it uses the convex-hull collision shape).
- A Part scene can sit off the Baseplate (e.g. on Terrain water); check the Baseplate's size first.
- Roblox_Studio `segment_mesh` replaces the source part: run it only on a throwaway copy. It failed ("Bad
  Request") on any MeshPart with a texture and worked only after `TextureID` was cleared, and it splits by meaning
  (names like "vest", "pouch"), not by material, so it is no way to split a mesh per material (seen 2026-11-16).

## Moving assets between places
- Both places must be connected to the **robloxstudio** plugin at the same time. If one doesn't appear in `get_connected_instances`, the owner disconnects and reconnects the plugin in that window.
- `export_rbxm` (several instance paths into one file) → `import_rbxm` into the target folder. Compare descendant counts by class afterwards; a runtime-only `Humanoid.Status` may be missing, which is fine.
- Keep a group asset-library place (see [[Material Library]]); project archives go under `ServerStorage.<Project>`.

## Changelog
- 2026-12-12: segment_mesh line extended with the findings of the deleted Tripo Material Split note.
- 2026-11-30: `wait_until` for long runtime checks; always pass `instance_id`.
- 2026-11-17: Created from the Game-Design sandbox sessions (gear playtests, scene tests, archive).
- 2026-11-24: sandbox-only details generalized; added segment_mesh and preview_asset notes from 3D notes.
- 2026-11-24: added video capture, `save_place` checkpoints and `submit_feedback` (Roblox_Studio MCP update, see [[Roblox Updates]]).

## Related
- [[Tools]]
- [[Open Cloud Tools]]
- [[Atmosphere Workflow]]: scene tests (Visual Style)
- [[Wearable Gear Workflow]]: equip playtests (3D & Gear)
