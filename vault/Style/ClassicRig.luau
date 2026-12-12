--!nonstrict
-- ClassicRig (spike, 2026-11-26): builds a rigged blocky Classic Stud model from a spec table.
-- Spec space: model space in studs, ground at y = 0, front = -Z, right = +X, up = +Y.
--
-- spec = {
--   name = "Frog", material = "studs", scale = 0.7 (optional final size), palette = { base = "34C759", ... },
--   bones = {
--     { name = "Body", pivot = {x, y, z}, parts = { <part>, ... } },                  -- no parent: joined to RootPart
--     pivot may also be { on = "host", face = "front", uv = {u, v}, out = 0 }: a point on a face of a named box
--     { name = "Leg", parent = "Body", mirror = true, pivot = {...}, parts = {...} }, -- written for +X, builds LegR and LegL
--   },
-- }
-- part = { shape, size, at, color, rot = {rx, ry, rz}, mat = "smooth", name = "eye", rel = "eye", mirror = true, axis = "z", keep = true }
--   wedge at rot 0: flat bottom, vertical face at +Z (back), slope faces front-up (low edge at -Z).
--   shape: "box" | "wedge" | "corner" | "cyl" (size = {diameter, length}, axis x / y / z) | "ball" (size = {diameter})
--   rot: Roblox Orientation in degrees.  rel: at / rot are relative to that named part of the same bone.
--   on = "host", face = "front|back|top|bottom|right|left", uv = {u, v}: sits on that face of a named box of the
--     same bone (listed earlier), or of an unmirrored bone built before it. u, v run -1..1 across the face (u = host +X, or forward on side faces; v = up, or
--     forward on top / bottom). size is then {width, height, thickness}; sink = depth sunk into the host (0.05);
--     spin = degrees about the face normal. A "cyl" on a face stands along the normal unless axis is given. No `at` needed, and it follows the host when proportions change.
--   mirror (part level, in a bone that is not mirrored): also builds the copy at -X.
--   keep: stays a separate welded part in union mode (Neon and Glass always do).
--   taper = { 0.6, 0.6, axis = "-y" }: a box whose named end is smaller (or bigger) than the other: tapered legs,
--     necks, tails, hooves, snouts. See taperBox below for the axes and for one-sided tapers. One extra CSG op.
--   bevel = 0.12: chamfers the 12 edges of a box by that many studs (one extra CSG op; skipped on boxes thinner than 4x).
--     On a tapered box the chamfer follows the slanted edges and is cut in the taper's own CSG op.
local GS = game:GetService("GeometryService")
local R = {}
local bevelBox, taperBox

local MATS = {
	studs = { Enum.Material.Plastic, "Studs" },
	inlet = { Enum.Material.Plastic, "Inlet" },
	universal = { Enum.Material.Plastic, "Universal" },
	smooth = { Enum.Material.SmoothPlastic, "" },
	neon = { Enum.Material.Neon, "" },
	glass = { Enum.Material.Glass, "" },
}

local function ori(r)
	r = r or { 0, 0, 0 }
	return CFrame.fromOrientation(math.rad(r[1]), math.rad(r[2]), math.rad(r[3]))
end
local function mirT(t) return { -t[1], t[2], t[3] } end
local function mirR(r) return r and { r[1], -r[2], -r[3] } or nil end

-- spec -> flat list of bones, mirrored bones and parts expanded
local function expand(spec)
	local mirroredBone = {}
	for _, b in spec.bones do mirroredBone[b.name] = b.mirror or false end
	local bones = {}
	local gsize = {} -- box sizes of named parts in earlier, unmirrored bones: `on` may reach across bones
	for _, b in spec.bones do
		local sides = b.mirror and { { "R", false }, { "L", true } } or { { "", false } }
		local partMirrored = {}
		for _, p in b.parts do if p.name and p.mirror then partMirrored[p.name] = true end end
		for _, s in sides do
			local suffix, flip = s[1], s[2]
			local parent = b.parent
			if parent and mirroredBone[parent] then parent = parent .. (b.mirror and suffix or "R") end
			local nb = { name = b.name .. suffix, parent = parent, pivot = b.pivot, parts = {}, shared = not b.mirror }
			local lsize = {} -- local box size of each named part, for `on`
			for _, p in b.parts do
				local shape = p[1] or p.shape
				local at, rot, size, axis, relName = p[3] or p.at, p.rot, p[2] or p.size, p.axis, p.rel
				local isBox = shape ~= "ball" and shape ~= "cyl"
				if p.on then
					local hs = lsize[p.on] or gsize[p.on]
					if not hs then error(("%s: on = '%s' must name a box listed earlier (same bone, or an unmirrored bone built before it)"):format(b.name, p.on)) end
					local s = size
					local thick = (shape == "ball") and s[1] or (shape == "cyl") and s[2] or s[3]
					local o = thick / 2 - (p.sink or 0.05)
					local u, v = p.uv and p.uv[1] or 0, p.uv and p.uv[2] or 0
					local hx, hy, hz = hs[1] / 2, hs[2] / 2, hs[3] / 2
					local face, spin = p.face or "front", p.spin or 0
					if face == "front" or face == "back" then
						at = { u * hx, v * hy, (face == "front" and -1 or 1) * (hz + o) }
						if isBox then size = { s[1], s[2], s[3] } end
						axis, rot = p.axis or "z", rot or { 0, 0, spin }
					elseif face == "top" or face == "bottom" then
						at = { u * hx, (face == "top" and 1 or -1) * (hy + o), -v * hz }
						if isBox then size = { s[1], s[3], s[2] } end
						axis, rot = p.axis or "y", rot or { 0, spin, 0 }
					else
						at = { (face == "right" and 1 or -1) * (hx + o), v * hy, -u * hz }
						if isBox then size = { s[3], s[2], s[1] } end
						axis, rot = p.axis or "x", rot or { spin, 0, 0 }
					end
					relName = p.on
				end
				if p.name and isBox then lsize[p.name] = size end
				local copies = (p.mirror and not b.mirror) and { false, true } or { false }
				for _, pf in copies do
					local f = flip ~= pf
					table.insert(nb.parts, {
						def = p,
						size = size,
						axis = axis,
						at = f and mirT(at) or at,
						rot = f and mirR(rot) or rot,
						name = p.name and (p.name .. (pf and "_m" or "")),
						rel = relName and (relName .. ((pf and partMirrored[relName]) and "_m" or "")),
					})
				end
			end
			-- pivot: {x, y, z} in model space, or { on = host, face, uv, out } = a point on a host face
			local pv = b.pivot
			if pv.on then
				local hs = lsize[pv.on] or gsize[pv.on]
				if not hs then error(("%s: pivot on = '%s' not found"):format(b.name, pv.on)) end
				local u, v, o = pv.uv and pv.uv[1] or 0, pv.uv and pv.uv[2] or 0, pv.out or 0
				local hx, hy, hz = hs[1] / 2, hs[2] / 2, hs[3] / 2
				local face, at = pv.face or "front", nil
				if face == "front" or face == "back" then at = { u * hx, v * hy, (face == "front" and -1 or 1) * (hz + o) }
				elseif face == "top" or face == "bottom" then at = { u * hx, (face == "top" and 1 or -1) * (hy + o), -v * hz }
				else at = { (face == "right" and 1 or -1) * (hx + o), v * hy, -u * hz } end
				nb.pivot = { rel = pv.on, at = flip and mirT(at) or at }
			elseif flip then
				nb.pivot = mirT(pv)
			end
			if not b.mirror then for k, v in lsize do gsize[k] = v end end
			table.insert(bones, nb)
		end
	end
	return bones
end

local function makePart(def, spec, fp)
	local shape, size = def[1] or def.shape, fp.size or def[2] or def.size
	local inst, extra = nil, CFrame.identity
	if shape == "wedge" then
		inst = Instance.new("WedgePart")
		inst.Size = Vector3.new(size[1], size[2], size[3])
	elseif shape == "corner" then
		inst = Instance.new("CornerWedgePart")
		inst.Size = Vector3.new(size[1], size[2], size[3])
	elseif shape == "cyl" then
		inst = Instance.new("Part")
		inst.Shape = Enum.PartType.Cylinder
		inst.Size = Vector3.new(size[2], size[1], size[1])
		local axis = fp.axis or def.axis or "y"
		if axis == "y" then extra = CFrame.Angles(0, 0, math.rad(90)) elseif axis == "z" then extra = CFrame.Angles(0, math.rad(90), 0) end
	elseif shape == "ball" then
		inst = Instance.new("Part")
		inst.Shape = Enum.PartType.Ball
		inst.Size = Vector3.new(size[1], size[1], size[1])
	else
		inst = Instance.new("Part")
		inst.Size = Vector3.new(size[1], size[2], size[3])
	end
	local mat = MATS[def.mat or spec.material or "studs"]
	inst.Material = mat[1]
	inst.MaterialVariant = mat[2]
	local col = def[4] or def.color
	local hex = (spec.palette and spec.palette[col]) or col
	if type(hex) ~= "string" or not hex:match("^%x%x%x%x%x%x$") then error("unknown colour '" .. tostring(col) .. "' (not in palette, not a 6-digit hex)") end
	inst.Color = Color3.fromHex(hex)
	inst.TopSurface, inst.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
	inst.Anchored, inst.CanCollide, inst.Massless = false, false, true
	inst.Name = def.name or shape
	local loose = def.keep or mat[1] == Enum.Material.Neon or mat[1] == Enum.Material.Glass
	return inst, extra, loose
end

-- Tapers a block: the end named by tp.axis ("y" top, "-y" bottom, "-z" front, "z" back, "x" right, "-x" left;
-- default "y") is scaled by tp[1] across and tp[2] the other way, the opposite end keeps the full size.
-- A factor above 1 widens that end instead (the given size is always the bounding box). A factor may be a pair to
-- scale the two sides separately: axis y / -y: { x = {left, right}, z = {front, back} }; axis z / -z:
-- { x, y = {bottom, top} }; axis x / -x: { y = {bottom, top}, z = {front, back} }. One SubtractAsync per piece.
local AXQ = {
	["y"] = CFrame.identity, ["-y"] = CFrame.Angles(math.pi, 0, 0),
	["z"] = CFrame.Angles(math.pi / 2, 0, 0), ["-z"] = CFrame.Angles(-math.pi / 2, 0, 0),
	["x"] = CFrame.Angles(0, 0, -math.pi / 2), ["-x"] = CFrame.Angles(0, 0, math.pi / 2),
}
function taperBox(inst, tp, parent, chamfer)
	local axis = tp.axis or "y"
	local Q = AXQ[axis] or error("taper axis " .. tostring(axis))
	local s = inst.Size
	local w, h, d
	if axis == "y" or axis == "-y" then w, h, d = s.X, s.Y, s.Z elseif axis == "z" or axis == "-z" then w, h, d = s.X, s.Z, s.Y else w, h, d = s.Y, s.X, s.Z end
	local function pair(v) if type(v) == "table" then return v[1], v[2] end return v, v end
	local a1, a2 = pair(tp[1] or 1)
	local b1, b2 = pair(tp[2] or 1)
	local xn, xp, zn, zp
	if axis == "y" then xn, xp, zn, zp = a1, a2, b1, b2
	elseif axis == "-y" then xn, xp, zn, zp = a1, a2, b2, b1
	elseif axis == "z" then xn, xp, zn, zp = a1, a2, b2, b1
	elseif axis == "-z" then xn, xp, zn, zp = a1, a2, b1, b2
	elseif axis == "x" then xn, xp, zn, zp = a2, a1, b1, b2
	else xn, xp, zn, zp = a1, a2, b1, b2 end
	local T = (w + h + d) * 2
	local cutters = {}
	local function cut(center, rot, size)
		local p = Instance.new("Part")
		p.Size, p.CFrame = size, inst.CFrame * Q * CFrame.new(center) * rot
		p.Color, p.Material, p.MaterialVariant = inst.Color, inst.Material, inst.MaterialVariant
		p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
		p.Parent = parent
		table.insert(cutters, p)
	end
	local function ends(f, half) if f < 1 then return half, half * f end return half / f, half end
	local function sideX(f, sgn)
		if math.abs(f - 1) < 1e-3 then return end
		local bh, th = ends(f, w / 2)
		local al = math.atan2(bh - th, h)
		local nrm = Vector3.new(sgn * math.cos(al), math.sin(al), 0)
		cut(Vector3.new(sgn * (bh + th) / 2, 0, 0) + nrm * (T / 2), CFrame.Angles(0, 0, sgn * al), Vector3.new(T, h * 4, d * 4))
	end
	local function sideZ(f, sgn)
		if math.abs(f - 1) < 1e-3 then return end
		local bh, th = ends(f, d / 2)
		local be = math.atan2(bh - th, h)
		local nrm = Vector3.new(0, math.sin(be), sgn * math.cos(be))
		cut(Vector3.new(0, 0, sgn * (bh + th) / 2) + nrm * (T / 2), CFrame.Angles(-sgn * be, 0, 0), Vector3.new(w * 4, h * 4, T))
	end
	sideX(xn, -1) sideX(xp, 1) sideZ(zn, -1) sideZ(zp, 1)
	if chamfer then
		-- chamfer the 12 edges of the tapered block in the same subtract: one cutter per edge, its face on the
		-- plane through the edge that is turned halfway between the two faces meeting there
		local function face(f, half, sgn, isX)
			local bh, th = ends(f, half)
			local ang = math.atan2(bh - th, h)
			local n = isX and Vector3.new(sgn * math.cos(ang), math.sin(ang), 0) or Vector3.new(0, math.sin(ang), sgn * math.cos(ang))
			return { n = n, b = bh, t = th }
		end
		local X = { [-1] = face(xn, w / 2, -1, true), [1] = face(xp, w / 2, 1, true) }
		local Z = { [-1] = face(zn, d / 2, -1, false), [1] = face(zp, d / 2, 1, false) }
		local function edge(mid, n1, n2)
			local n = (n1 + n2).Unit
			local p = mid + n * (T / 2 - chamfer * 0.7)
			local c = Instance.new("Part")
			c.Size, c.CFrame = Vector3.new(T, T, T), inst.CFrame * Q * CFrame.lookAt(p, p + n)
			c.Color, c.Material, c.MaterialVariant = inst.Color, inst.Material, inst.MaterialVariant
			c.TopSurface, c.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
			c.Parent = parent
			table.insert(cutters, c)
		end
		local up, dn = Vector3.new(0, 1, 0), Vector3.new(0, -1, 0)
		for _, sg in { -1, 1 } do
			edge(Vector3.new(sg * X[sg].t, h / 2, (Z[1].t - Z[-1].t) / 2), up, X[sg].n)
			edge(Vector3.new(sg * X[sg].b, -h / 2, (Z[1].b - Z[-1].b) / 2), dn, X[sg].n)
			edge(Vector3.new((X[1].t - X[-1].t) / 2, h / 2, sg * Z[sg].t), up, Z[sg].n)
			edge(Vector3.new((X[1].b - X[-1].b) / 2, -h / 2, sg * Z[sg].b), dn, Z[sg].n)
			for _, sz in { -1, 1 } do
				edge(Vector3.new(sg * (X[sg].b + X[sg].t) / 2, 0, sz * (Z[sz].b + Z[sz].t) / 2), X[sg].n, Z[sz].n)
			end
		end
	end
	if #cutters == 0 then return inst end
	local ok, res = pcall(function()
		return GS:SubtractAsync(inst, cutters, { CollisionFidelity = Enum.CollisionFidelity.Box, RenderFidelity = Enum.RenderFidelity.Precise, SplitApart = false })
	end)
	for _, p in cutters do p:Destroy() end
	if not ok or not res[1] then error(res) end
	local out = res[1]
	out.UsePartColor = false
	out.Name = inst.Name
	out.Anchored, out.CanCollide, out.Massless = false, false, true
	out.Parent = parent
	inst:Destroy()
	return out
end

-- Chamfers all 12 edges of a block by c studs: one IntersectAsync with three 45-degree prisms.
function bevelBox(inst, c, parent)
	local s, r2 = inst.Size, math.sqrt(2)
	local function prism(size, rot)
		local p = Instance.new("Part")
		p.Size, p.CFrame = size, inst.CFrame * rot
		p.Color, p.Material, p.MaterialVariant = inst.Color, inst.Material, inst.MaterialVariant
		p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
		p.Parent = parent
		return p
	end
	local aZ, aX, aY = (s.X / 2 + s.Y / 2 - c) * r2, (s.Y / 2 + s.Z / 2 - c) * r2, (s.X / 2 + s.Z / 2 - c) * r2
	local cutters = {
		prism(Vector3.new(aZ, aZ, s.Z + 1), CFrame.Angles(0, 0, math.rad(45))),
		prism(Vector3.new(s.X + 1, aX, aX), CFrame.Angles(math.rad(45), 0, 0)),
		prism(Vector3.new(aY, s.Y + 1, aY), CFrame.Angles(0, math.rad(45), 0)),
	}
	local ok, res = pcall(function()
		return GS:IntersectAsync(inst, cutters, { CollisionFidelity = Enum.CollisionFidelity.Box, RenderFidelity = Enum.RenderFidelity.Precise, SplitApart = false })
	end)
	for _, p in cutters do p:Destroy() end
	if not ok or not res[1] then error(res) end
	local out = res[1]
	out.UsePartColor = false
	out.Name = inst.Name
	out.Anchored, out.CanCollide, out.Massless = false, false, true
	out.Parent = parent
	inst:Destroy()
	return out
end

-- Coplanar-face scan on the boxes recorded by R.build (stats.boxes, before unions and scale). Boxes only:
-- wedges, corner wedges, cylinders and balls are not scanned.
-- Reports pairs of boxes that share a face plane facing the same way and overlap there:
--   cross-bone pairs are real Z-fighting; same-bone pairs with different colours give an arbitrary colour in the union.
function R.zscan(boxes)
	local hits = {}
	local function faces(b)
		local list, cf, h = {}, b.cf, b.size / 2
		local ax = { cf.XVector, cf.YVector, cf.ZVector }
		local he = { h.X, h.Y, h.Z }
		for i = 1, 3 do
			local j, k = i % 3 + 1, (i + 1) % 3 + 1
			for _, sgn in { 1, -1 } do
				table.insert(list, { n = ax[i] * sgn, p = cf.Position + ax[i] * (he[i] * sgn), u = ax[j], v = ax[k], hu = he[j], hv = he[k] })
			end
		end
		return list
	end
	local fs = {}
	for i, b in boxes do fs[i] = faces(b) end
	for i = 1, #boxes do
		for j = i + 1, #boxes do
			local a, b = boxes[i], boxes[j]
			local sameBone = a.bone == b.bone
			local sameCol = a.color == b.color
			if not (sameBone and sameCol) and not a.tapered and not b.tapered and (a.cf.Position - b.cf.Position).Magnitude < (a.size.Magnitude + b.size.Magnitude) / 2 then
				for _, fa in fs[i] do
					for _, fb in fs[j] do
						if fa.n:Dot(fb.n) > 0.9995 and math.abs((fb.p - fa.p):Dot(fa.n)) < 0.005 then
							local minU, maxU, minV, maxV = math.huge, -math.huge, math.huge, -math.huge
							for _, su in { 1, -1 } do
								for _, sv in { 1, -1 } do
									local q = fb.p + fb.u * (fb.hu * su) + fb.v * (fb.hv * sv) - fa.p
									local qu, qv = q:Dot(fa.u), q:Dot(fa.v)
									minU, maxU, minV, maxV = math.min(minU, qu), math.max(maxU, qu), math.min(minV, qv), math.max(maxV, qv)
								end
							end
							local ou = math.min(maxU, fa.hu) - math.max(minU, -fa.hu)
							local ov = math.min(maxV, fa.hv) - math.max(minV, -fa.hv)
							if ou > 0.05 and ov > 0.05 then
								table.insert(hits, ("%s %s.%s x %s.%s (%.2f x %.2f)"):format(sameBone and "union-colour" or "ZFIGHT", a.bone, a.name, b.bone, b.name, ou, ov))
							end
						end
					end
				end
			end
		end
	end
	return hits
end

-- A free place for the next build: beside everything already in the folder (along +X), on the ground.
-- room = the longest side you expect the new model to have, in studs after scale (default 10).
function R.nextSpot(folder, room)
	local maxX, z, any = -math.huge, 0, false
	for _, c in folder:GetChildren() do
		if c:IsA("Model") then
			local cf, size = c:GetBoundingBox()
			maxX = math.max(maxX, cf.Position.X + size.Magnitude / 2)
			z, any = cf.Position.Z, true
		end
	end
	if not any then return nil end
	return Vector3.new(maxX + (room or 10) / 2 + 4, 0, z)
end

-- A model file is either a full spec or { archetype = "Quadruped", ... } parameters for ClassicRigs/<archetype>.luau.
-- load(path) must return the evaluated file.
function R.resolve(def, load)
	if def.archetype then return load("ClassicRigs/" .. def.archetype .. ".luau").make(def) end
	return def
end

-- opts: mode = "union" (default; one UnionOperation per bone) | "parts"; outline = false to skip the Highlight; name
function R.build(spec, origin, opts)
	opts = opts or {}
	local t0 = os.clock()
	local mode = opts.mode or spec.mode or "union"
	local model = Instance.new("Model")
	model.Name = opts.name or spec.name
	local root = Instance.new("Part")
	root.Name, root.Size, root.Transparency = "RootPart", Vector3.new(1, 1, 1), 1
	root.Anchored, root.CanCollide = true, false
	root.CFrame = origin * CFrame.new(0, 0.5, 0)
	root.Parent = model
	model.PrimaryPart = root
	if spec.archetype then model:SetAttribute("Archetype", spec.archetype) end -- read by ClassicRigAnimator in a game
	model.Parent = opts.parent or workspace

	local boneParts, stats = {}, { primitives = 0, csg = 0, warnings = {}, boxes = {} }
	-- The stud look comes from MaterialVariants that must exist in this place's MaterialService.
	local wanted = MATS[spec.material or "studs"][2]
	if wanted ~= "" and not game:GetService("MaterialService"):FindFirstChild(wanted) then
		table.insert(stats.warnings, "MaterialService has no '" .. wanted .. "' variant: copy it from the UI and Classic Design place or the model shows plain plastic")
	end
	local gnamed = {} -- frames of named parts in unmirrored bones, for `on` / `rel` / pivots across bones
	for _, b in expand(spec) do
		local named, solid, loose = {}, {}, {}
		for _, fp in b.parts do
			local inst, extra, isLoose = makePart(fp.def, spec, fp)
			local base = fp.rel and (named[fp.rel] or gnamed[fp.rel]) or origin
			if fp.rel and not (named[fp.rel] or gnamed[fp.rel]) then table.insert(stats.warnings, b.name .. ": rel '" .. fp.rel .. "' not found") end
			local cf = base * CFrame.new(fp.at[1], fp.at[2], fp.at[3]) * ori(fp.rot)
			inst.CFrame = cf * extra
			if fp.name then named[fp.name] = cf end
			inst.Parent = model
			if inst:IsA("Part") and inst.Shape == Enum.PartType.Block then
				local tp = fp.def.taper
				table.insert(stats.boxes, { bone = b.name, name = fp.name or ("#" .. (#solid + #loose + 1)), cf = inst.CFrame, size = inst.Size, color = inst.Color, tapered = tp ~= nil })
				local c = fp.def.bevel
				if tp then
					local ok, res = pcall(taperBox, inst, tp, model, (c and c > 0 and math.min(inst.Size.X, inst.Size.Y, inst.Size.Z) >= c * 4) and c or nil)
					stats.csg += 1
					if ok and res then inst = res else table.insert(stats.warnings, b.name .. ": taper failed (" .. tostring(res) .. ")") end
				elseif c and c > 0 and math.min(inst.Size.X, inst.Size.Y, inst.Size.Z) >= c * 4 then
					local ok, res = pcall(bevelBox, inst, c, model)
					stats.csg += 1
					if ok and res then inst = res else table.insert(stats.warnings, b.name .. ": bevel failed (" .. tostring(res) .. ")") end
				end
			end
			table.insert(isLoose and loose or solid, inst)
			stats.primitives += 1
		end
		-- A union takes one material (the main part's), so solids are grouped by material and each group is
		-- unioned on its own. The group of the bone's first part becomes the bone part; the others are welded to it.
		local groups, order = {}, {}
		for _, p in solid do
			local key = p.Material.Name .. "/" .. p.MaterialVariant
			if not groups[key] then groups[key] = {} table.insert(order, key) end
			table.insert(groups[key], p)
		end
		local main, extras = nil, {}
		for gi, key in order do
			local list = groups[key]
			local piece, rest = list[1], {}
			for i = 2, #list do table.insert(rest, list[i]) end
			if mode == "union" and #list > 1 then
				local ok, res = pcall(function()
					return GS:UnionAsync(list[1], rest, {
						CollisionFidelity = Enum.CollisionFidelity.Box,
						RenderFidelity = Enum.RenderFidelity.Precise,
						SplitApart = false,
					})
				end)
				stats.csg += 1
				if ok and res[1] then
					piece = res[1]
					piece.UsePartColor = false
					piece.Anchored, piece.CanCollide, piece.Massless = false, false, true
					piece.Name = (gi == 1) and b.name or list[1].Material.Name
					piece.Parent = model
					for _, sp in list do sp:Destroy() end
					rest = {}
				else
					table.insert(stats.warnings, b.name .. ": union failed, kept parts (" .. tostring(res) .. ")")
				end
			end
			if gi == 1 then main = piece else table.insert(extras, piece) end
			for _, r in rest do table.insert(extras, r) end
		end
		main.Name = b.name
		local function weldTo(p)
			if p == main then return end
			p.Parent = main
			local w = Instance.new("Weld") -- not WeldConstraint: Studio draws those as green lines over the model
			w.Part0, w.Part1 = main, p
			w.C0 = main.CFrame:ToObjectSpace(p.CFrame)
			w.Parent = p
		end
		for _, p in extras do weldTo(p) end
		for _, p in loose do weldTo(p) end

		local parentPart = b.parent and boneParts[b.parent] or root
		if b.parent and not boneParts[b.parent] then table.insert(stats.warnings, b.name .. ": parent bone '" .. b.parent .. "' not built yet") end
		local pivotCF
		if b.pivot.rel then
			local host = named[b.pivot.rel] or gnamed[b.pivot.rel]
			pivotCF = CFrame.new((host * CFrame.new(b.pivot.at[1], b.pivot.at[2], b.pivot.at[3])).Position) * origin.Rotation
		else
			pivotCF = origin * CFrame.new(b.pivot[1], b.pivot[2], b.pivot[3])
		end
		if b.shared then for k, v in named do gnamed[k] = v end end
		local m = Instance.new("Motor6D")
		m.Name = b.name
		m.Part0, m.Part1 = parentPart, main
		m.C0, m.C1 = parentPart.CFrame:ToObjectSpace(pivotCF), main.CFrame:ToObjectSpace(pivotCF)
		m.Parent = parentPart
		boneParts[b.name] = main
	end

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

	-- Final size: specs are written at a comfortable size, scale sets how many studs show on the model.
	local scale = opts.scale or spec.scale
	if scale and scale ~= 1 then
		model:ScaleTo(scale)
		model:PivotTo(origin * CFrame.new(0, 0.5 * scale, 0))
	end

	local n = 0
	for _, d in model:GetDescendants() do if d:IsA("BasePart") then n += 1 end end
	stats.baseParts, stats.instances, stats.seconds = n, #model:GetDescendants(), os.clock() - t0
	return model, stats
end

-- Edit-mode pose check: pose = { BoneName = {rx, ry, rz} } in degrees about the bone pivot; nil = rest pose.
function R.pose(model, pose)
	for _, m in model:GetDescendants() do
		if m:IsA("Motor6D") then
			local rest = m:GetAttribute("RestC0") or m.C0
			m:SetAttribute("RestC0", rest)
			local r = pose and pose[m.Name]
			m.C0 = r and rest * ori(r) or rest
		end
	end
end

-- Animation definition -> KeyframeSequence.
-- def = { length = 0.8, loop = true, priority = "Movement", keys = { { t = 0, Body = {rx, ry, rz, px, py, pz}, LegFR = {28}, ... }, ... } }
-- A bone is keyed only in the keyframes that name it (Cubic InOut between its keys). hierarchy = { Bone = "ParentBone" };
-- top bones have parent "RootPart". Pose axes are the model axes at rest (joint frames are not rotated):
-- +rx = swing forward / look up, +ry = turn left, +rz = roll.
function R.keyframeSequence(def, name, hierarchy)
	local ks = Instance.new("KeyframeSequence")
	ks.Name = name
	ks.Loop = def.loop ~= false
	ks.Priority = Enum.AnimationPriority[def.priority or "Core"]
	for _, key in def.keys do
		local kf = Instance.new("Keyframe")
		kf.Time = key.t
		local poses = {}
		local function pose(bone)
			if poses[bone] then return poses[bone] end
			local p = Instance.new("Pose")
			p.Name = bone
			p.Weight = 0
			poses[bone] = p
			if bone == "RootPart" then p.Parent = kf else p.Parent = pose(hierarchy[bone] or "RootPart") end
			return p
		end
		for bone, v in key do
			if bone ~= "t" then
				local p = pose(bone)
				p.Weight = 1
				p.CFrame = CFrame.new(v[4] or 0, v[5] or 0, v[6] or 0) * CFrame.fromOrientation(math.rad(v[1] or 0), math.rad(v[2] or 0), math.rad(v[3] or 0))
				p.EasingStyle = Enum.PoseEasingStyle.Cubic
				p.EasingDirection = Enum.PoseEasingDirection.InOut
			end
		end
		kf.Parent = ks
	end
	return ks
end

-- Smooth copy of a sequence, for publishing (2026-12-06). R.keyframeSequence eases Cubic InOut between every two
-- keys, so every bone stops at every key and an action with 5-8 keys reads as segmented. This runs one monotone
-- cubic curve through each bone's keys (rotation as a rotation vector, so angles up to 180 degrees are safe):
-- the motion passes a key without stopping unless the key is a turning point or a hold, never overshoots, and
-- hits every key exactly. Sampled `rate` times a second (default 30) plus the original key times, Linear easing.
-- Publish the copy, keep the sparse one for editing: R.smoothSequence(R.keyframeSequence(def, name, hierarchy)).
function R.smoothSequence(ks, rate)
	local perSecond = rate or 30
	local function tangents(t, v, loop)
		local n = #t
		local m = table.create(n, 0)
		if n < 2 then return m end
		local h, d = {}, {}
		for i = 1, n - 1 do
			h[i] = t[i + 1] - t[i]
			d[i] = (v[i + 1] - v[i]) / h[i]
		end
		local function tan(h0, d0, h1, d1)
			if d0 * d1 <= 0 then return 0 end -- a turning point or a hold: the motion really stops here
			local w1, w2 = 2 * h1 + h0, h1 + 2 * h0
			return (w1 + w2) / (w1 / d0 + w2 / d1)
		end
		for i = 2, n - 1 do m[i] = tan(h[i - 1], d[i - 1], h[i], d[i]) end
		if loop and n > 2 then
			local e = tan(h[n - 1], d[n - 1], h[1], d[1])
			m[1], m[n] = e, e
		end
		return m
	end
	local function eval(t, v, m, at)
		local n = #t
		if at <= t[1] then return v[1] end
		if at >= t[n] then return v[n] end
		local i = 1
		while t[i + 1] < at do i += 1 end
		local h = t[i + 1] - t[i]
		local s = (at - t[i]) / h
		local s2, s3 = s * s, s * s * s
		return (2 * s3 - 3 * s2 + 1) * v[i] + (s3 - 2 * s2 + s) * h * m[i] + (-2 * s3 + 3 * s2) * v[i + 1] + (s3 - s2) * h * m[i + 1]
	end
	local parentOf, chan, times, length = {}, {}, {}, 0
	for _, kf in ks:GetKeyframes() do
		length = math.max(length, kf.Time)
		table.insert(times, kf.Time)
		for _, p in kf:GetDescendants() do
			if p:IsA("Pose") then
				parentOf[p.Name] = if p.Parent:IsA("Pose") then p.Parent.Name else nil
				if p.Weight > 0 then
					local c = chan[p.Name] or {}
					chan[p.Name] = c
					local axis, angle = p.CFrame:ToAxisAngle()
					local r = if angle < 1e-6 then Vector3.zero else axis * angle
					table.insert(c, { kf.Time, r.X, r.Y, r.Z, p.CFrame.X, p.CFrame.Y, p.CFrame.Z })
				end
			end
		end
	end
	local curves = {}
	for bone, c in chan do
		table.sort(c, function(a, b) return a[1] < b[1] end)
		local t = {}
		for i, k in c do t[i] = k[1] end
		local cs = {}
		for ch = 2, 7 do
			local v = {}
			for i, k in c do v[i] = k[ch] end
			cs[ch - 1] = { v = v, m = tangents(t, v, ks.Loop) }
		end
		curves[bone] = { t = t, cs = cs }
	end
	local set = {}
	for _, at in times do set[math.floor(at * 1000 + 0.5)] = true end
	for i = 0, math.ceil(length * perSecond) do set[math.floor(math.min(i / perSecond, length) * 1000 + 0.5)] = true end
	local list = {}
	for ms in set do table.insert(list, ms) end
	table.sort(list)
	local out = Instance.new("KeyframeSequence")
	out.Name = ks.Name
	out.Loop = ks.Loop
	out.Priority = ks.Priority
	for _, ms in list do
		local at = ms / 1000
		local kf = Instance.new("Keyframe")
		kf.Time = at
		local poses = {}
		local function pose(bone)
			if poses[bone] then return poses[bone] end
			local p = Instance.new("Pose")
			p.Name = bone
			p.Weight = 0
			poses[bone] = p
			local parent = parentOf[bone]
			p.Parent = if parent then pose(parent) else kf
			return p
		end
		for bone, cv in curves do
			local p = pose(bone)
			p.Weight = 1
			local x = {}
			for ch = 1, 6 do x[ch] = eval(cv.t, cv.cs[ch].v, cv.cs[ch].m, at) end
			local r = Vector3.new(x[1], x[2], x[3])
			local rot = if r.Magnitude < 1e-6 then CFrame.identity else CFrame.fromAxisAngle(r.Unit, r.Magnitude)
			p.CFrame = CFrame.new(x[4], x[5], x[6]) * rot
			p.EasingStyle = Enum.PoseEasingStyle.Linear
		end
		kf.Parent = out
	end
	return out
end

-- Studio-only preview through the real Animator: freezes the animation at time t (edit mode), or plays it (t = nil).
function R.preview(model, ks, t)
	local id = game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(ks)
	local anim = Instance.new("Animation")
	anim.AnimationId = id
	local animator = model:FindFirstChildWhichIsA("AnimationController"):FindFirstChildWhichIsA("Animator")
	for _, tr in animator:GetPlayingAnimationTracks() do tr:Stop(0) end
	local track = animator:LoadAnimation(anim)
	local waited = 0
	while track.Length == 0 and waited < 3 do waited += task.wait() end -- a newly registered sequence loads a moment later
	if t then
		track:Play(0, 1, 1)
		animator:StepAnimations(math.max(t, 0.001)) -- edit mode: time only advances through StepAnimations
	else
		track:Play(0.1)
	end
	return track
end

-- Motion check in one screenshot: copies of the model in a line along its forward axis, each frozen at one of the
-- given times of the animation (first time nearest the original, later ones ahead of it). Look at it from the side.
-- Returns the copies; destroy them afterwards.
function R.strip(model, ks, times, spacing)
	local out = {}
	for i, t in times do
		local c = model:Clone()
		c.Name = model.Name .. "_t" .. tostring(t)
		c.Parent = model.Parent
		c:PivotTo(model:GetPivot() * CFrame.new(0, 0, -i * spacing))
		R.preview(c, ks, t)
		table.insert(out, c)
	end
	return out
end

-- Back to the rest pose after an edit-mode preview.
function R.rest(model)
	local animator = model:FindFirstChildWhichIsA("AnimationController"):FindFirstChildWhichIsA("Animator")
	for _, tr in animator:GetPlayingAnimationTracks() do tr:Stop(0) end
	for _, m in model:GetDescendants() do if m:IsA("Motor6D") then m.Transform = CFrame.identity end end
	-- A non-zero step with no track playing is what puts the parts back; a zero step or setting Transform alone
	-- leaves them where the last pose put them.
	pcall(function() animator:StepAnimations(0.05) end)
end

-- Copies of the model in a row at the given yaws, for one screenshot from the -Z side (yaw 0 = front view).
function R.turnaround(model, yaws, spacing)
	local out = {}
	for i, yaw in yaws do
		local c = model:Clone()
		c.Name = model.Name .. "_view" .. yaw
		c.Parent = model.Parent
		c:PivotTo(model:GetPivot() * CFrame.new(i * spacing, 0, 0) * CFrame.Angles(0, math.rad(yaw), 0))
		table.insert(out, c)
	end
	return out
end

return R
