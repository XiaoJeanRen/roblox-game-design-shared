---
type: reference
---

# Food

Renders Roblox Studio models into **icon PNGs** with Blender, from a Studio plugin or the `food` CLI, and can upload
them. Source `<projects>\Food` (the original owner's private repo, a Traditional Chinese fork of twistedsignal/prism; not shared with this vault).
Full docs: its README. Not for game thumbnails / store icons: those use the `roblox-thumbnails` skill.

## How it works
Studio plugin ⇄ HTTP `127.0.0.1:47822` ⇄ backend running inside Blender (downloads assets, builds the mesh, renders).
Uploads go through Rat ([[Open Cloud Tools]]) with Rat's existing credentials.

## Owner (plugin)
Select models → tune camera / effects (outline, shadow, glow, color, depth, text) → **Render** (PNG) or **Upload**
(Decal; Food shows the image id for `ImageLabel.Image`). The **Templates** tab turns upload results into code
(e.g. `itemIcon` entries) and can insert them into a script above a `-- @food` line.

## AI (CLI)
Read `food agent instructions` / `food agent describe` first. Everything returns JSON (`--json`), progress on stderr.
```sh
food status --json
food models --query Crate --json
food presets --json
food render --path Workspace.Items.Crate --preset Inventory --size 1024 --output ./icons/crate.png --json
food upload --path Workspace.Items.Crate --creator group:<id> --output ./icons/crate.png --json
food batch batch.json --json
```
- Several Studio windows: `--session ID`; ambiguous names: `--target ID` from `models`; names with dots: `--path-json`.
- Exit codes: 0 ok, 1 failed / partial, 2 wait timeout. A timeout does not stop the job: check `food job JOB_ID --wait --json`;
  **never re-run an upload automatically**.
- Uploading publishes to Roblox: only when the owner asked.
- Backend offline → `food start`, `food logs`. Launcher: `%LOCALAPPDATA%\Food\bin\food.cmd`.
- `--path` reaches any service (e.g. `ReplicatedStorage.MinionModels.X`); the model does not need to be in Workspace.
- **Vertex-coloured meshes** (Blender plate meshes carry their palette in vertex colours): Food 1.0.0's plugin did
  not read them and rendered them white. Fixed 2026-12-08 in the source (`src/Serializer.luau` reads EditableMesh
  face colours; not committed or released yet). A changed plugin loads only after a **Studio restart**.
- `--settings` JSON breaks when passed through `cmd` (food.cmd from a shell / Node `shell: true`): call Food's
  python with `backend\cli.py` directly (food.cmd shows the path), or use `--settings-file`.
- Food frames a model by its size, not by how it looks from the camera: an end-on long body comes out small. For a
  set that should fill its squares, render once small, measure the drawn alpha box, re-render with `zoom`
  adjusted, then crop to a square (done once in one project).
- `outlineSize` and shadow offsets are pixels of the render size: render at 2x and scale down for an even outline.

## Related
- [[Tools]]
- [[Open Cloud Tools]]
