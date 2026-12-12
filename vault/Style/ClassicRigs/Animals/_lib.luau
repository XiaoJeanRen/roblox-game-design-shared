--!nonstrict
-- Classic animal library layout (2026-11-27). Served as ClassicRigs/Animals/_lib.luau.
-- The library is Workspace.ClassicAnimals in the place "UI and Classic Design": one model per animal on a grid.
--   slot 1 is at (700, 0, -300); 10 slots per row along +X; rows go along -Z; one cell is 16 x 16 studs.
--   Models face +Z (yaw 180), so someone standing in front of row 1 (z > -300) sees the faces.
--   A giant takes span x span cells (span = 2 -> 32 x 32 studs): its slot is the cell nearest slot 1, and it also
--   covers slot + 1, slot + 10, slot + 11. A span never wraps past the end of a row.
-- The list of animals is ClassicRigs/Animals/_index.luau: { { name = "Dog", slot = 1 }, { name = "Whale", slot = 12, span = 2 }, ... }.
-- One spec file per animal: ClassicRigs/Animals/<Name>.luau (file name = model name = index name).
--
-- Usage (robloxstudio execute_luau, Edit):
--   local H = game:GetService("HttpService")
--   local function load(f) return assert(loadstring(H:GetAsync("http://127.0.0.1:34911/" .. f .. "?t=" .. os.clock(), true), f))() end
--   local R, L = load("ClassicRig.luau"), load("ClassicRigs/Animals/_lib.luau")
--   local model, report = L.buildAt(R, load, "Dog", 1)          -- (re)builds Dog in slot 1 from its file
--   return report .. "\n" .. L.cam(model, "front")              -- camera numbers for screen_capture
local L = {}

L.folderName = "ClassicAnimals"
L.origin = Vector3.new(700, 0, -300)
L.cell, L.perRow, L.yaw = 16, 10, 180

function L.folder()
	local f = workspace:FindFirstChild(L.folderName)
	if not f then
		f = Instance.new("Folder")
		f.Name = L.folderName
		f.Parent = workspace
	end
	return f
end

-- Ground point at the middle of the slot's cell block.
function L.slotPos(slot, span)
	span = span or 1
	local col, row = (slot - 1) % L.perRow, math.floor((slot - 1) / L.perRow)
	local off = (span - 1) * L.cell / 2
	return L.origin + Vector3.new(col * L.cell + off, 0, -(row * L.cell + off))
end

-- slot number -> name of the animal that covers it
function L.taken(index)
	local t = {}
	for _, e in index do
		local span = e.span or 1
		for dr = 0, span - 1 do
			for dc = 0, span - 1 do t[e.slot + dc + dr * L.perRow] = e.name end
		end
	end
	return t
end

-- First slot where a span x span block is free.
function L.nextSlot(index, span)
	span = span or 1
	local t, s = L.taken(index), 1
	while true do
		local ok = (s - 1) % L.perRow + span <= L.perRow
		if ok then
			for dr = 0, span - 1 do
				for dc = 0, span - 1 do
					if t[s + dc + dr * L.perRow] then ok = false end
				end
			end
		end
		if ok then return s end
		s += 1
	end
end

-- Builds (or rebuilds) one animal in its slot from ClassicRigs/Animals/<name>.luau. Returns model, report, stats, hits.
-- The report is one line: counts, size, warnings, coplanar scan, and "TOO BIG" when it does not fit its cells.
function L.buildAt(R, load, name, slot, span, file)
	span = span or 1
	local folder = L.folder()
	local old = folder:FindFirstChild(name)
	if old then old:Destroy() end
	local spec = R.resolve(load(file or ("ClassicRigs/Animals/" .. name .. ".luau")), load)
	local origin = CFrame.new(L.slotPos(slot, span)) * CFrame.Angles(0, math.rad(L.yaw), 0)
	local model, stats = R.build(spec, origin, { parent = folder, name = name })
	model:SetAttribute("Slot", slot)
	model:SetAttribute("Span", span)
	local hits = R.zscan(stats.boxes)
	local _, size = model:GetBoundingBox()
	local report = ("%s slot=%d span=%d primitives=%d baseParts=%d csg=%d size=(%.1f, %.1f, %.1f) warnings=[%s] zscan=[%s]"):format(
		name, slot, span, stats.primitives, stats.baseParts, stats.csg, size.X, size.Y, size.Z,
		table.concat(stats.warnings, "; "), table.concat(hits, "; "))
	if math.max(size.X, size.Z) > span * L.cell - 2 then
		report ..= " TOO BIG for its cells: lower scale or give it a bigger span"
	end
	-- lowest point of any part (the bounding box is model-aligned and does not show a tail or wing under the ground)
	local low, lowName = math.huge, ""
	-- measured on the source boxes recorded before unions and scale (exact for boxes; wedges and round parts are not checked)
	for _, b in stats.boxes do
		local h = b.size / 2
		for _, sx in { 1, -1 } do for _, sy in { 1, -1 } do for _, sz in { 1, -1 } do
			local y = (b.cf * Vector3.new(h.X * sx, h.Y * sy, h.Z * sz)).Y
			if y < low then low, lowName = y, b.bone .. "." .. b.name end
		end end end
	end
	if low < -0.06 then report ..= (" BELOW GROUND by %.2f spec units (%s): shorten or raise it"):format(-low, lowName) end
	return model, report, stats, hits
end

-- Camera numbers for Roblox_Studio screen_capture, relative to where the model faces.
-- view: "front" (3/4 front, default) | "face" (close on the head) | "side" | "back" (3/4 back) | "top"
function L.cam(model, view)
	local root = model.PrimaryPart
	local f, r = root.CFrame.LookVector, root.CFrame.RightVector
	local cf, s = model:GetBoundingBox()
	local c = cf.Position
	local d = math.max(s.X, s.Y, s.Z) * 0.95 + 1.5
	local up = Vector3.new(0, 1, 0)
	local pos, look = nil, c
	if view == "side" then
		pos = c + r * d + up * (d * 0.15)
	elseif view == "back" then
		pos = c - f * (d * 0.85) - r * (d * 0.5) + up * (d * 0.3)
	elseif view == "top" then
		pos = c + up * (d * 1.1) + f * (d * 0.25)
	elseif view == "face" then
		local head = model:FindFirstChild("Head", true)
		look = head and head.Position or c
		local hd = (head and head.Size.Magnitude or s.Magnitude * 0.5) * 1.6 + 2
		pos = look + f * hd + r * (hd * 0.35) + up * (hd * 0.15)
	else
		pos = c + f * (d * 0.85) + r * (d * 0.5) + up * (d * 0.3)
	end
	return ("camera_position=[%.1f, %.1f, %.1f] look_at_position=[%.1f, %.1f, %.1f]"):format(pos.X, pos.Y, pos.Z, look.X, look.Y, look.Z)
end

-- Freezes the archetype's Walk at time t (default 0 = widest stride) for a screenshot. L.rest(R, model) undoes it.
function L.walk(R, model, t)
	local arch = model:GetAttribute("Archetype")
	local anims = game:GetService("ReplicatedStorage"):FindFirstChild("ClassicRigAnims")
	local ks = arch and anims and anims:FindFirstChild(arch .. "Walk")
	if not ks then return "no Walk sequence for archetype " .. tostring(arch) end
	R.preview(model, ks, t or 0)
	return "walk frozen at t=" .. tostring(t or 0)
end

function L.rest(R, model)
	R.rest(model)
end

return L
