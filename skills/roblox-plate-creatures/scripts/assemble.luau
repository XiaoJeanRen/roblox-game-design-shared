-- Assembles an uploaded plate creature (skill roblox-plate-creatures, scripts/plates.py) into a rig. Studio edit mode:
--   local A = loadstring(HttpService:GetAsync("http://127.0.0.1:34912/assemble.luau", true))()
--   local model, info = A.build(assetId, manifestJsonString, originCFrame, { parent = folder, name = "ExampleQuadruped", archetype = "Quadruped" })
-- The manifest gives, per mesh: bone, kind (studs / smooth / neon), the bone pivot, the piece's frame and the
-- centre of its geometry in that frame (Blender axes). Blender (x, y, z) -> Roblox (-x, z, y).
local A = {}

local function conv(v) return Vector3.new(-v[1], v[3], v[2]) end
local function convFrame(f) -- rows of a Blender 3x3 -> CFrame rotation (R' = C R C^T)
	local function col(j) return conv({ f[1][j], f[2][j], f[3][j] }) end
	local cx, cy, cz = col(1), col(2), col(3) -- images of Blender x, y, z
	-- Roblox x = -Bx, y = Bz, z = By
	return CFrame.fromMatrix(Vector3.zero, -cx, cz, cy)
end

A.MATERIALS = {
	studs = function(p) p.Material = Enum.Material.Plastic p.MaterialVariant = "Studs" end,
	smooth = function(p) p.Material = Enum.Material.SmoothPlastic end,
	neon = function(p) p.Material = Enum.Material.Neon end,
}

function A.build(assetId, manifestJson, origin, opts)
	opts = opts or {}
	local manifest = game:GetService("HttpService"):JSONDecode(manifestJson)
	local src = game:GetObjects("rbxassetid://" .. tostring(assetId))[1]
	local model = Instance.new("Model")
	model.Name = opts.name or src.Name
	local root = Instance.new("Part")
	root.Name, root.Size, root.Transparency = "RootPart", Vector3.new(1, 1, 1), 1
	root.Anchored, root.CanCollide = true, false
	root.CFrame = origin * CFrame.new(0, 0.5, 0)
	root.Parent = model
	model.PrimaryPart = root
	if opts.archetype then model:SetAttribute("Archetype", opts.archetype) end
	local warnings, tris = {}, 0
	local bones, order = {}, {} -- bone name -> { main, pivot, parent }
	for _, e in manifest do
		local part = src:FindFirstChild(e.name, true)
		if not part then
			table.insert(warnings, "missing mesh " .. e.name)
			continue
		end
		local want = conv(e.size)
		want = Vector3.new(math.abs(want.X), math.abs(want.Y), math.abs(want.Z))
		if (part.Size - want).Magnitude > 0.05 then
			table.insert(warnings, ("%s size %s, expected %s (import turned it?)"):format(e.name, tostring(part.Size), tostring(want)))
		end
		part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery, part.Massless = false, false, false, false, true
		part.Color = Color3.new(1, 1, 1)
		A.MATERIALS[e.kind](part)
		part.CFrame = origin * convFrame(e.frame) * CFrame.new(conv(e.centre))
		tris += e.tris
		local b = bones[e.bone]
		if not b then
			b = { pivot = conv(e.pivot), parent = e.parent, extras = {} }
			bones[e.bone] = b
			table.insert(order, e.bone)
		end
		if e.piece == e.bone and e.kind == "studs" and not b.main then b.main = part else table.insert(b.extras, part) end
	end
	for _, name in order do -- a bone without a studs main piece: promote its first extra
		local b = bones[name]
		if not b.main then b.main = table.remove(b.extras, 1) end
		b.main.Name = name
		b.main.Parent = model
		for i, p in b.extras do
			p.Name = p.Name:gsub("^.-_", "")
			p.Parent = b.main
			local w = Instance.new("Weld")
			w.Part0, w.Part1 = b.main, p
			w.C0 = b.main.CFrame:ToObjectSpace(p.CFrame)
			w.Parent = p
		end
	end
	local done = {}
	local function joint(name)
		if done[name] then return end
		done[name] = true
		local b = bones[name]
		local parentPart = root
		if b.parent ~= "" then
			if bones[b.parent] then joint(b.parent) parentPart = bones[b.parent].main
			else table.insert(warnings, name .. ": parent bone " .. b.parent .. " missing") end
		end
		local pivotCF = origin * CFrame.new(b.pivot)
		local m = Instance.new("Motor6D")
		m.Name = name
		m.Part0, m.Part1 = parentPart, b.main
		m.C0, m.C1 = parentPart.CFrame:ToObjectSpace(pivotCF), b.main.CFrame:ToObjectSpace(pivotCF)
		m.Parent = parentPart
	end
	for _, name in order do joint(name) end
	if opts.outline ~= false then
		local h = Instance.new("Highlight")
		h.Name = "Outline"
		h.FillTransparency, h.OutlineTransparency = 1, 0
		h.OutlineColor = Color3.new(0, 0, 0)
		h.DepthMode = Enum.HighlightDepthMode.Occluded
		h.Parent = model
	end
	local ac = Instance.new("AnimationController")
	Instance.new("Animator").Parent = ac
	ac.Parent = model
	model.Parent = opts.parent or workspace
	src:Destroy()
	local n = 0
	for _, d in model:GetDescendants() do if d:IsA("MeshPart") then n += 1 end end
	return model, { meshParts = n, tris = tris, warnings = warnings }
end

return A
