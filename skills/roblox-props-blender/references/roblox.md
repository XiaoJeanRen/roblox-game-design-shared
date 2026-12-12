# Roblox side: upload, placement, limits

## Official Roblox Blender plugin

- Add-on module `roblox-blender-plugin`, operators `bpy.ops.rbx.*`, state in
  `bpy.context.window_manager.rbx` (`is_logged_in`, `creator`, `creators`,
  `num_objects_uploading`, `upload_statuses`).
- `rbx.upload()` exports the selected objects to FBX (`path_mode=COPY`,
  `embed_textures=True`, axis -Z forward / Y up, preference `export_scale`) and
  uploads **each selected object as its own Model asset**, named after the
  object. Select exactly the one joined export object.
- After success, the object gets the custom property `Roblox Package ID` (the
  plugin's name for the asset id; it is the id you insert into Studio). The
  next upload of an object with that property creates a **new version of the
  same asset**. Copies made with `obj.copy()` inherit the property. Delete it on
  any copy that should become its own asset, or you will overwrite the original.
- Calling the operator from MCP: the plugin reads the selection from every
  OUTLINER and VIEW_3D area **except the current one** (`selected_ids` per
  area). Overriding into the 3D view therefore hides the selection, and `poll()`
  fails with "context is incorrect". Select the object in the view layer (never
  `bpy.ops.outliner.select_all` from a script: it crashed Blender 5.2 after a join), and run the operator from the OUTLINER area (so a stale outliner highlight is skipped and only the 3D view's selection counts). Older note: the operator with `window` plus a third area such as
  PROPERTIES. `scripts/upload_roblox.py` does this and checks exactly what the
  plugin will upload before uploading.
- Size: 1 Blender metre arrives as about 1 stud. Scale the mesh data in Blender
  (`mesh.transform(Matrix.Scale(s, 4))`, for the export object and the parts
  collection alike) so the uploaded asset is already game-sized.
- Uploading is async. The plugin's event loop only runs between MCP calls, so
  start the upload, wait about 45 s outside Blender (a shell sleep), then read the
  object's `Roblox Package ID`. Do not poll `upload_statuses` (it crashed Blender).
- Uploading publishes to the user's or group's account. Confirm the asset name
  and creator before the first upload.

## Placing an asset (plain copies, no PackageLink)

The owner does not use PackageLink or AutoUpdate. Placed props are plain copies.

- Insert by id from Studio MCP: `InsertService:LoadAsset(id)` in `execute_luau`
  (returns a Model wrapping the asset's Model) or the `insert_asset` tool. Both
  give a copy without a PackageLink. Loading ~90 assets in one call takes about a
  minute; give the call an `operation_id` and recover it with `get_request_status`.
- Uploaded meshes arrive with `Anchored = false`. Anchor every BasePart after
  inserting, or hidden (CanCollide off) parts fall out of the world.
- A placed copy never changes when Blender uploads a new version. After a
  re-upload, insert the id again and swap the copy (see below).
- Scale in Blender so the asset is the right size as uploaded; avoid scaling
  placed copies in Studio.

## What arrives in Studio

- `insert_asset(assetId)` gives a Model containing one MeshPart with a
  SurfaceAppearance (ColorMap, RoughnessMap, MetalnessMap; NormalMap if the FBX
  had one). The plugin's export plus Roblox's importer builds this from the
  Principled BSDF image inputs automatically.
- Size comes in at the Blender size in studs (1 m → 1 stud). Find the game's
  target size from its existing template or config, and say which one you used.
  Bake that size in Blender before upload (see above). Use `Model:ScaleTo()`
  only on throwaway comparison copies.
- To replace an inserted version: remember the old model's pivot and scale,
  insert the new asset, `ScaleTo`, `PivotTo`, check that the SurfaceAppearance
  ids changed (otherwise you got the old version), then destroy the old model.
- For screenshots, `selection view` can end up inside nearby large objects. If
  so, raycast from a few candidate positions and set
  `workspace.CurrentCamera.CFrame = CFrame.lookAt(pos, target)` from a clear one.

## Limits that shape the asset

- SurfaceAppearance textures are capped at 1024. Palette textures sidestep this.
- One MeshPart up to 20k triangles. A hand-held prop at 4–8k is comfortable.
- MeshParts are single-sided (`DoubleSided` false by default). The inverted-hull
  outline relies on this.
- Many MeshParts per prop costs instances and draw calls. Join to one mesh.
  Mesh reuse (several MeshParts sharing one MeshId) only helps for separate
  instances of a whole prop, not for parts inside one prop.
- `Highlight`: silhouette only, at most 31 visible at once, shows through walls
  unless `DepthMode = Occluded`. Use it for hover or selection, not as an art
  style.

## Template swap is a separate decision

Uploading and placing a comparison copy in Workspace does not change the game.
Replacing the game's template (and any tool or prefab derived from it) changes
gameplay assets. Ask before doing it.
