# Studio snippets for held gear

All with the **robloxstudio** MCP, `instance_id` from `get_connected_instances` on every call. Replace the
names in capitals.

## 1. Game template from an assembled item (edit mode)

After `assemble.luau` (skill `roblox-plate-creatures`, `references/studio.md`) built the item into
`workspace.CreaturePilot`. An assembled model is a rig (anchored `RootPart`, Motor6D, AnimationController); a
held item needs none of that, only its parts and the point the hand holds.

```lua
local NAME = "ExampleStaff"
local ASSET_ID = 0
local src = workspace.CreaturePilot[NAME]
local joint = src.RootPart:FindFirstChildOfClass("Motor6D") -- the one bone: its pivot is the grip
local grip = joint.Part1.CFrame * joint.C1
local gear = game.ReplicatedStorage:FindFirstChild("PlayerGear") or Instance.new("Folder")
gear.Name, gear.Parent = "PlayerGear", game.ReplicatedStorage
local old = gear:FindFirstChild(NAME) if old then old:Destroy() end
local m = src:Clone()
local handle = m:FindFirstChildWhichIsA("MeshPart") -- the bone's own mesh; the other kinds are welded under it
m.RootPart:Destroy()
local ac = m:FindFirstChildOfClass("AnimationController") if ac then ac:Destroy() end
for _, d in m:GetDescendants() do
	if d:IsA("BasePart") then
		d.Anchored, d.Massless, d.CanCollide, d.CanQuery, d.CanTouch = false, true, false, false, false
	end
end
m.PrimaryPart = handle
local a = Instance.new("Attachment")
a.Name, a.CFrame, a.Parent = "Grip", handle.CFrame:ToObjectSpace(grip), handle
m:SetAttribute("AssetId", ASSET_ID)
m.Parent = gear
src:Destroy()
return tostring(a.CFrame)
```

The `Grip` attachment keeps the item's own axes: Y along the item (towards its head), -Z its face.

## 2. Preview before uploading animations (playtest, client)

`build_keyframes.luau` left the sequences in `ReplicatedStorage.<FOLDER>Preview`. Start a solo playtest, then
with `eval_client_runtime`:

```lua
local Players, RS = game:GetService("Players"), game:GetService("ReplicatedStorage")
local KSP = game:GetService("KeyframeSequenceProvider")
local char = Players.LocalPlayer.Character or Players.LocalPlayer.CharacterAdded:Wait()
local animator = char:WaitForChild("Humanoid"):WaitForChild("Animator")
_G.T = {}
for _, s in RS.GearAnimBuildPreview:GetChildren() do
	local a = Instance.new("Animation")
	a.AnimationId = KSP:RegisterKeyframeSequence(s) -- a temporary id, Studio only
	_G.T[s.Name] = animator:LoadAnimation(a)
end
-- freeze a track on one frame and look from the front-right (side = true: from the right)
_G.Show = function(name, frame, side)
	for _, t in _G.T do t:Stop(0) end
	local t = _G.T[name]
	t:Play(0, 1, 0)
	t.TimePosition = frame / 24
	local cam, root = workspace.CurrentCamera, char.HumanoidRootPart.CFrame
	cam.CameraType = Enum.CameraType.Scriptable
	local at = root.Position + Vector3.new(0, 1, 0)
	local dir = if side then root.RightVector * 11 else root.LookVector * 9 + root.RightVector * 5
	cam.CFrame = CFrame.lookAt(at + dir + Vector3.new(0, 1.5, 0), at)
end
return "ready"
```

If the game does not hold the item yet, clone the template into the character and join it first (the same
lines as `examples/StaffController.luau`, `giveStaff`).

Then check **in numbers**, because a screenshot of an odd avatar is hard to read. For the frames that matter
(rest, wind-up, the hit, the recovery), after `_G.Show(name, frame, true)` and a short wait, print in the root's
space (`root.CFrame:PointToObjectSpace`): the item's head, the hand, `LowerTorso`, and the item's face
direction. Forward is -Z, up +Y, the character's right +X. A thrust must send the item's head to a clearly
more negative Z; the hold must leave the item upright (its head well above the hand).

## 3. Export and upload

Stop the playtest. `export_rbxm` one sequence per file from `ServerStorage.<FOLDER>` (an Animation upload is
an `.rbxm` holding exactly one KeyframeSequence), then:

```
rat --json asset upload --path <file.rbxm> --type Animation --name "<Name>" --description "<...>" --creator group:<game owner>
```

The creator must be the game's owner (a group game only plays animations owned by that group). Delete
`ReplicatedStorage.<FOLDER>Preview`; keep `ServerStorage.<FOLDER>` as the source.
