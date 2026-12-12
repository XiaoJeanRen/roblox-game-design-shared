-- Builds KeyframeSequences in Studio from the JSON that scripts/bake_r15.py wrote.
-- Run with the robloxstudio MCP's execute_luau in edit mode, with serve.mjs serving the folder that holds the JSON.
-- Edit FILE and SPEC, then send the whole file as the code.
--   only      which parts the animation moves (nil = all). Parts left out get weight 0, so whatever else is
--             playing (the avatar's idle and walk) keeps them.
--   markers   { [frame index in the bake] = "Name" }: a KeyframeMarker for AnimationTrack:GetMarkerReachedSignal.
-- Result: ServerStorage.<FOLDER> holds the sequences (the source to export and upload); a copy in
-- ReplicatedStorage.<FOLDER>Preview is for the playtest preview only: delete it after the upload.
local FILE = "MyAnims.json"
local FOLDER = "GearAnimBuild"
local ARM_R = { RightUpperArm = true, RightLowerArm = true, RightHand = true }
local UPPER = { UpperTorso = true, Head = true, RightUpperArm = true, RightLowerArm = true, RightHand = true,
	LeftUpperArm = true, LeftLowerArm = true, LeftHand = true }
local SPEC = {
	{ name = "Staff_Hold", from = "Staff_Hold", only = ARM_R, loop = true, priority = Enum.AnimationPriority.Idle },
	{ name = "Staff_Cast", from = "Staff_Cast", only = nil, loop = false, priority = Enum.AnimationPriority.Action, markers = { [9] = "Hit" } },
	{ name = "Staff_CastUpper", from = "Staff_Cast", only = UPPER, loop = false, priority = Enum.AnimationPriority.Action, markers = { [9] = "Hit" } },
}

local H = game:GetService("HttpService")
local data = H:JSONDecode(H:GetAsync("http://127.0.0.1:34912/" .. FILE .. "?t=" .. os.clock(), true))
local PARENT = { LowerTorso = "HumanoidRootPart", UpperTorso = "LowerTorso", Head = "UpperTorso" }
for _, s in { "Left", "Right" } do
	PARENT[s .. "UpperArm"] = "UpperTorso"; PARENT[s .. "LowerArm"] = s .. "UpperArm"; PARENT[s .. "Hand"] = s .. "LowerArm"
	PARENT[s .. "UpperLeg"] = "LowerTorso"; PARENT[s .. "LowerLeg"] = s .. "UpperLeg"; PARENT[s .. "Foot"] = s .. "LowerLeg"
end

local function build(spec)
	local seq = Instance.new("KeyframeSequence")
	seq.Name, seq.Loop, seq.Priority = spec.name, spec.loop, spec.priority
	for i, k in data[spec.from] do
		local kf = Instance.new("Keyframe")
		kf.Time = k.t
		local made = {}
		-- a Pose sits inside its parent part's Pose, up to HumanoidRootPart, whether or not the parent is animated
		local function pose(part)
			if made[part] then return made[part] end
			local p = Instance.new("Pose")
			p.Name, p.EasingStyle = part, Enum.PoseEasingStyle.Linear
			local v = k.poses[part]
			if v and (not spec.only or spec.only[part]) then
				-- only the root joint moves; every other joint just turns (their baked positions are rounding noise)
				local at = if part == "LowerTorso" then Vector3.new(v[1], v[2], v[3]) else Vector3.zero
				p.CFrame = CFrame.new(at.X, at.Y, at.Z, v[4], v[5], v[6], v[7], v[8], v[9], v[10], v[11], v[12])
				p.Weight = 1
			else
				p.Weight = 0
			end
			made[part] = p
			p.Parent = if PARENT[part] then pose(PARENT[part]) else kf
			return p
		end
		for part in k.poses do
			if not spec.only or spec.only[part] then pose(part) end
		end
		local marker = spec.markers and spec.markers[i - 1]
		if marker then
			local m = Instance.new("KeyframeMarker")
			m.Name, m.Parent = marker, kf
			kf.Name = marker
		end
		kf.Parent = seq
	end
	return seq
end

local SS, RS = game:GetService("ServerStorage"), game:GetService("ReplicatedStorage")
for _, where in { { SS, FOLDER }, { RS, FOLDER .. "Preview" } } do
	local old = where[1]:FindFirstChild(where[2])
	if old then old:Destroy() end
end
local folder = Instance.new("Folder")
folder.Name, folder.Parent = FOLDER, SS
local out = {}
for _, spec in SPEC do
	local seq = build(spec)
	seq.Parent = folder
	table.insert(out, ("%s: %d keys"):format(seq.Name, #seq:GetChildren()))
end
local preview = folder:Clone()
preview.Name, preview.Parent = FOLDER .. "Preview", RS
return table.concat(out, " | ")
