-- Walk check for shaped models (rollout 2026-11-28). Builds a temporary "parts" copy high in the air, plays the
-- archetype's walk through the whole loop and measures, against the copy's own ground plane:
--   drop  = largest drop below rest of any part that touches the ground at rest (within 0.1)
--   depth = deepest any part goes under the ground at any time
-- Limit 0.3 for both. The copy is destroyed afterwards.
-- Use: local W = load("ClassicRigs/Shaped/_walkcheck.luau"); local r = W(R, spec, x, z, parentFolder)
--      r.drop, r.depth, r.seq, r.worst (name of the part with the largest drop / depth)
local SEQ = { Quadruped = "QuadrupedWalk", QuadrupedS = "QuadrupedSWalk", Biped = "BipedWalk", BipedH = "BipedHWalk" }

local function lowY(p)
	local cf, h = p.CFrame, p.Size / 2
	local m = math.huge
	for _, sx in { -1, 1 } do
		for _, sy in { -1, 1 } do
			for _, sz in { -1, 1 } do
				m = math.min(m, (cf * Vector3.new(sx * h.X, sy * h.Y, sz * h.Z)).Y)
			end
		end
	end
	return m
end

return function(R, spec, x, z, parent)
	local Y = 300
	local tmp = Instance.new("Folder")
	tmp.Name = "_walkcheck_" .. tostring(spec.name)
	tmp.Parent = parent or workspace
	local ok, res = pcall(function()
		local model = R.build(spec, CFrame.new(x, Y, z), { parent = tmp, mode = "parts", outline = false })
		local arch = model:GetAttribute("Archetype") or spec.archetype
		local seqName = SEQ[arch]
		local ks = game.ReplicatedStorage.ClassicRigAnims:FindFirstChild(seqName or "")
		assert(ks, "no walk sequence for archetype " .. tostring(arch))
		local parts = {}
		for _, p in model:GetDescendants() do
			if p:IsA("BasePart") and p.Name ~= "RootPart" then
				table.insert(parts, { p = p, rest = lowY(p) - Y })
			end
		end
		local track = R.preview(model, ks, 0.001)
		local animator = model:FindFirstChildWhichIsA("AnimationController"):FindFirstChildWhichIsA("Animator")
		local drop, depth, worstD, worstP = 0, 0, "-", "-"
		local t = 0
		while t <= track.Length + 0.02 do
			for _, e in parts do
				local y = lowY(e.p) - Y
				if e.rest <= 0.1 and e.rest - y > drop then drop, worstD = e.rest - y, e.p.Name end
				if -y > depth then depth, worstP = -y, e.p.Name end
			end
			animator:StepAnimations(0.02)
			t += 0.02
		end
		return { drop = drop, depth = depth, seq = seqName, worst = worstD .. " / " .. worstP }
	end)
	tmp:Destroy()
	if not ok then error(res) end
	return res
end
