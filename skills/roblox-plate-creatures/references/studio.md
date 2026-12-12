# Studio snippets for plate creatures

All run with the **robloxstudio** MCP (`execute_luau` in edit mode, `eval_client_runtime` /
`eval_server_runtime` in a playtest). Pass `instance_id` from `get_connected_instances` on every call. Start
`node <skill>/scripts/serve.mjs <exports folder>` first for anything that calls `get(...)`.

## Assemble an uploaded creature (edit mode)

```lua
local H = game:GetService("HttpService")
local function get(f) return H:GetAsync("http://127.0.0.1:34912/" .. f .. "?t=" .. os.clock(), true) end
local A = loadstring(get("assemble.luau"))()
local folder = workspace:FindFirstChild("CreaturePilot") or Instance.new("Folder")
folder.Name, folder.Parent = "CreaturePilot", workspace
local old = folder:FindFirstChild("ExampleQuadruped") if old then old:Destroy() end
local model, info = A.build(ASSET_ID, get("ExampleQuadruped_v1.json"), CFrame.new(X, 0, Z),
	{ parent = folder, name = "ExampleQuadruped", archetype = "Quadruped" })
local _, size = model:GetBoundingBox()
return ("meshParts %d tris %d size %s warnings: %s"):format(info.meshParts, info.tris, tostring(size), table.concat(info.warnings, "; "))
```

- `CFrame.new(X, 0, Z)` is the point on the ground under the creature; its front faces -Z. Pick a clear patch
  (check what is in Workspace first; in a game place stay away from zones and bases).
- `GetBoundingBox` over-reports a creature with turned pieces (it boxes each turned MeshPart); `report(objs)`
  in Blender gives the true size.
- A template for game or playtest use: `model:Clone()` into a folder of your own under ReplicatedStorage. Do not
  put it in the game's live model folder until the owner says so.
- The place needs the `Studs` MaterialVariant in MaterialService (ask before adding it to a game place).
- Freshly uploaded meshes load a moment after assembly: a capture taken at once can miss a head or an ear. Wait
  a few seconds, or capture again, before deciding something is missing.

## Compare scene (edit mode): new beside current beside a player

Space everything by the creature's own length `L` (studs, from `report`), in a row along X, so the same
snippet suits an 8-stud common and a 30-stud boss.

```lua
local L = 8.6                                   -- the new creature's longest side
local show = workspace.CreaturePilot
local cur = game.ReplicatedStorage.Models.ExampleQuadruped:Clone()   -- the current version from the game's model folder, a copy
cur.Name, cur.Parent = "Current", show
local cf, size = cur:GetBoundingBox()
cur:PivotTo(cur:GetPivot() + (Vector3.new(X - (L * 0.6 + size.X / 2 + 2), size.Y / 2, Z) - cf.Position))
local d = Instance.new("Model") d.Name = "PlayerSize"   -- 5 studs tall
local function p(s, pos, c) local q = Instance.new("Part") q.Anchored, q.Size, q.Position, q.Color = true, s, pos, c q.Material = Enum.Material.SmoothPlastic q.Parent = d end
local o = Vector3.new(X + L * 0.6 + 3, 0, Z)
p(Vector3.new(2, 2, 1), o + Vector3.new(0, 3, 0), Color3.fromRGB(40, 90, 200))
p(Vector3.new(2, 2, 1), o + Vector3.new(0, 1, 0), Color3.fromRGB(60, 60, 60))
p(Vector3.new(1.2, 1.2, 1.2), o + Vector3.new(0, 4.6, 0), Color3.fromRGB(240, 200, 150))
d.Parent = show
```

Capture with Roblox_Studio `screen_capture`: camera about 1.3 x the row's width away, 30 degrees off the
creatures' front (they face -Z, so the camera sits at a smaller Z and +X is on the LEFT of the picture), a
little above the tallest head, looking at the middle of the row. Check that
the dummy does not stand in front of a creature. One capture per message. For the back, move the camera to the
+Z side; that view is backlit (the edit-mode sun comes from the front), so it shows shapes, not colours.

## Still pose check (edit mode): the walk's extreme, without a playtest

```lua
local m = workspace.CreaturePilot.ExampleQuadruped:Clone() m.Name = "Pose" m.Parent = workspace.CreaturePilot
m:PivotTo(m:GetPivot() + Vector3.new(0, 0, 40))
local pose = { LegFR = 28, LegBL = 28, LegFL = -28, LegBR = -28 }
for _, j in m:GetDescendants() do
	if j:IsA("Motor6D") and pose[j.Name] then j.C0 = j.C0 * CFrame.Angles(math.rad(pose[j.Name]), 0, 0) end
end
```

Destroy the copy afterwards.

## Walking show (playtest): new and old walking in circles, shared animations

(For the owner's look. The per-creature check after registering, with numbers for feet, attack and downed, is
playbook section 7 step 9, not these snippets.)

Start `solo_playtest`, move the player with `eval_server_runtime`
(`Players:GetPlayers()[1].Character:PivotTo(CFrame.lookAt(Vector3.new(X, 4, Z + 80), Vector3.new(X, 4, Z)))`),
then on the client:

```lua
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Rig = require(RS:FindFirstChild("ClassicRigAnimator", true))   -- the project's copy of the vault module
local centre, list = Vector3.new(X, 0, Z), {}
local function add(template, radius, phase, speed)
	local m = template:Clone()
	for _, d in m:GetDescendants() do if d:IsA("BasePart") then d.Anchored = d == m.PrimaryPart d.CanCollide = false end end
	m.Parent = workspace
	local cf, size = m:GetBoundingBox()
	Rig.attach(m)   -- Idle / Walk chosen from the Archetype attribute
	table.insert(list, { m = m, r = radius, ph = phase, sp = speed, y = m.PrimaryPart.Position.Y - (cf.Position.Y - size.Y / 2) })
end
for i = 0, 2 do add(RS.CreaturePilot.ExampleQuadruped, 30, i * math.pi * 2 / 3, 0.3) end
add(RS.Models.ExampleQuadruped, 10, 0, 0.5)   -- the game's model folder
local t = 0
RunService.Heartbeat:Connect(function(dt)
	t += dt
	for _, e in list do
		local a = t * e.sp + e.ph
		local pos = centre + Vector3.new(math.cos(a) * e.r, e.y, math.sin(a) * e.r)
		e.m:PivotTo(CFrame.lookAt(pos, pos + Vector3.new(-math.sin(a), 0, math.cos(a))))
	end
end)
```

`speed` is angular (radians per second), so ground speed = speed x radius: for a hopper make that equal to its
stride per loop (4 x `Model:GetScale()` studs every 0.7 s), or the feet slide; a flyer needs no ground match.
Radius: at least 1.3 x the creature's longest side. Everything spawned in a playtest disappears on stop. A
contact sheet (`capture_screenshot` with `frames`, `grid`) samples about 0.9 s apart whatever `interval_ms`
says, so it shows poses, not the motion of a 0.8 s walk cycle: use it to confirm legs move and nothing is
detached, then ask the owner to look. Leave the playtest running for them and say so; stop it and `serve.mjs`
once they have judged.

## Cost of an army (playtest)

Measure with `Stats.SceneDrawcallCount`, `Stats.SceneTriangleCount`, `Stats.RenderGPUFrameTime` and
`Stats.RenderCPUFrameTime` (both in seconds) averaged over about 5 s on `RenderStepped`: baseline, then N of the
old model walking, then N of the new one, from a fixed Scriptable camera.

Draw calls and triangles are valid any time. **Frame times and fps are only valid while the Studio window is
in front** (Studio throttles to 15 fps otherwise), and bringing it to the front from a tool call usually fails.
What worked: arm the measurement on the client so it starts by itself once it sees 50+ fps for a full second,
then ask the owner to click the Studio window and keep it in front for half a minute.
