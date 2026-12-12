-- ClassicCSG (prototype): curved classic pieces built in Studio from CSG, every size from parameters.
-- One CSG brick template per shape (cached), then clones placed and coloured per instance.
-- Studio copy: ServerStorage.ClassicCSG. Use from the command bar / MCP: local M = require(game.ServerStorage.ClassicCSG:Clone())
local GS = game:GetService("GeometryService")
local M = {}
M.stats = {csg = 0, clones = 0}
local OPT = {CollisionFidelity = Enum.CollisionFidelity.Default, RenderFidelity = Enum.RenderFidelity.Precise, SplitApart = false}
local ROT = CFrame.Angles(0, 0, math.pi / 2)
local cache = {}

local function part(size, cf, shape)
	local p = Instance.new("Part")
	p.Anchored = true; p.Size = size; p.CFrame = cf
	if shape then p.Shape = shape end
	p.TopSurface = Enum.SurfaceType.Smooth; p.BottomSurface = Enum.SurfaceType.Smooth
	return p
end
local function style(p, tone)
	p.Material = Enum.Material.Plastic; p.MaterialVariant = tone[1]; p.Color = Color3.fromHex(tone[2])
end
M.part, M.style = part, style

-- Template: ring sector around local Y, centred on angle 0, half span s, mid height at origin.
local function template(rIn, rOut, s, h)
	local key = string.format("%.3f_%.3f_%.4f_%.3f", rIn, rOut, s, h)
	if cache[key] then return cache[key] end
	local outer = part(Vector3.new(h, 2 * rOut, 2 * rOut), ROT, Enum.PartType.Cylinder)
	local cut = {}
	if rIn > 0 then table.insert(cut, part(Vector3.new(h + 0.2, 2 * rIn, 2 * rIn), ROT, Enum.PartType.Cylinder)) end
	local B = 2 * rOut + 4
	for _, e in {{-s, -1}, {s, 1}} do
		local a, sg = e[1], e[2]
		local d = Vector3.new(math.cos(a), 0, math.sin(a)); local t = Vector3.new(-math.sin(a), 0, math.cos(a))
		table.insert(cut, part(Vector3.new(B, h + 0.4, B), CFrame.fromMatrix(t * (sg * B / 2), d, Vector3.yAxis)))
	end
	local u = GS:SubtractAsync(outer, cut, OPT)[1]
	assert(u, "empty CSG result " .. key)
	outer:Destroy(); for _, c in cut do c:Destroy() end
	u.Anchored = true; u.UsePartColor = true
	M.stats.csg += 1
	cache[key] = {u = u, off = u.CFrame}
	return cache[key]
end

-- Place one sector: ringCf = ring centre (axis = UpVector), angles a0..a1 (radians, span < pi), y = mid height offset.
function M.sector(parent, name, ringCf, rIn, rOut, a0, a1, h, y, tone)
	local T = template(rIn, rOut, (a1 - a0) / 2, h)
	local c = T.u:Clone()
	c.CFrame = ringCf * CFrame.new(0, y, 0) * CFrame.Angles(0, -(a0 + a1) / 2, 0) * T.off
	c.Name = name; style(c, tone); c.Parent = parent
	M.stats.clones += 1
	return c
end
local function box(parent, name, size, cf, tone)
	local p = part(size, cf); p.Name = name; style(p, tone); p.Parent = parent; return p
end

local STONE = {{"Inlet", "C4BEAE"}, {"Inlet", "99937F"}}
M.STONE = STONE

-- Arch: cf = ground centre, span along RightVector, depth along LookVector.
function M.arch(parent, cf, o)
	local span, thick, depth, leg = o.span, o.thick or 1.6, o.depth or 2, o.leg or 0
	local tones = o.tones or STONE
	local m = Instance.new("Model"); m.Name = o.name or "Arch"; m.Parent = parent
	local rIn = span / 2; local rOut = rIn + thick
	local n = o.seg or math.max(3, math.floor(math.pi * (rIn + thick / 2) / (o.block or 1.8) / 2) * 2 + 1)
	local ring = cf * CFrame.new(0, leg, 0) * CFrame.Angles(-math.pi / 2, 0, 0)
	for i = 0, n - 1 do
		M.sector(m, "Voussoir", ring, rIn, rOut, math.pi * i / n, math.pi * (i + 1) / n, depth, 0, tones[i % 2 + 1])
	end
	if leg > 0 then
		local courses = math.max(1, math.floor(leg / (o.course or 1.6) + 0.5)); local ch = leg / courses
		for sx = -1, 1, 2 do
			for j = 0, courses - 1 do
				box(m, "Leg", Vector3.new(thick, ch, depth), cf * CFrame.new(sx * (rIn + thick / 2), ch * (j + 0.5), 0), tones[(j + (sx > 0 and 1 or 0)) % 2 + 1])
			end
		end
	end
	return m
end

-- Round wall / tower: cf = ground centre, radius = wall centre line, angles in degrees (0..360 = full ring).
function M.roundWall(parent, cf, o)
	local R, thick, height = o.radius, o.thick or 1.6, o.height
	local a0, a1 = math.rad(o.a0 or 0), math.rad(o.a1 or 360)
	local tones = o.tones or STONE
	local full = math.abs((a1 - a0) - 2 * math.pi) < 1e-6
	local m = Instance.new("Model"); m.Name = o.name or "RoundWall"; m.Parent = parent
	local rIn, rOut = R - thick / 2, R + thick / 2
	local n = math.max(1, math.floor(R * (a1 - a0) / (o.block or 3) + 0.5))
	if full and n % 2 == 1 then n += 1 end
	local s = (a1 - a0) / n
	local courses = math.max(1, math.floor(height / (o.course or 1.5) + 0.5)); local ch = height / courses
	for j = 0, courses - 1 do
		local y = ch * (j + 0.5); local shift = (j % 2 == 1) and s / 2 or 0
		if full then
			for i = 0, n - 1 do
				M.sector(m, "Brick", cf, rIn, rOut, a0 + shift + s * i, a0 + shift + s * (i + 1), ch, y, tones[(i + j) % 2 + 1])
			end
		else
			local cuts = {a0}
			if shift > 0 then table.insert(cuts, a0 + shift) end
			for i = 1, n - 1 do table.insert(cuts, a0 + shift + s * i) end
			table.insert(cuts, a1)
			for i = 1, #cuts - 1 do
				M.sector(m, "Brick", cf, rIn, rOut, cuts[i], cuts[i + 1], ch, y, tones[(i + j) % 2 + 1])
			end
		end
	end
	if o.merlons then
		local mh = o.merlonH or 1.2
		for i = 0, n - 1, 2 do
			M.sector(m, "Merlon", cf, rIn, rOut, a0 + s * i, a0 + s * (i + 1), mh, height + mh / 2, tones[2])
		end
	end
	return m
end

-- Path turtle: start cf on the centre line at ground (LookVector = forward). Steps: {"S", length} or {"L"/"R", radius, degrees}.
function M.path(parent, cf, o)
	local w, t, cw, ch = o.width or 4, o.thick or 0.3, o.curbW or 0, o.curbH or 0.25
	local slab = o.slab or 3
	local tones = o.tones or {{"Inlet", "E8CF85"}, {"Inlet", "D4B86A"}}
	local curbTone = o.curbTone or {"Inlet", "A3A3A3"}
	local inner = w - 2 * cw
	local m = Instance.new("Model"); m.Name = o.name or "Path"; m.Parent = parent
	local k = 0
	for _, st in o.steps do
		if st[1] == "S" then
			local L = st[2]; local n = math.max(1, math.floor(L / slab + 0.5)); local l = L / n
			for i = 0, n - 1 do
				local c = cf * CFrame.new(0, 0, -l * (i + 0.5))
				box(m, "Slab", Vector3.new(inner, t, l), c * CFrame.new(0, t / 2, 0), tones[k % 2 + 1]); k += 1
				if cw > 0 then
					for sx = -1, 1, 2 do box(m, "Curb", Vector3.new(cw, t + ch, l), c * CFrame.new(sx * (w - cw) / 2, (t + ch) / 2, 0), curbTone) end
				end
			end
			cf = cf * CFrame.new(0, 0, -L)
		else
			local R, A = st[2], math.rad(st[3]); local left = st[1] == "L"
			local n = math.max(1, math.floor(R * A / slab + 0.5)); local s = A / n
			local ring = cf * CFrame.new(left and -R or R, 0, 0)
			local base = left and -A or math.pi
			for i = 0, n - 1 do
				local b0, b1 = base + s * i, base + s * (i + 1)
				M.sector(m, "Slab", ring, R - inner / 2, R + inner / 2, b0, b1, t, t / 2, tones[k % 2 + 1]); k += 1
				if cw > 0 then
					M.sector(m, "Curb", ring, R + inner / 2, R + w / 2, b0, b1, t + ch, (t + ch) / 2, curbTone)
					M.sector(m, "Curb", ring, R - w / 2, R - inner / 2, b0, b1, t + ch, (t + ch) / 2, curbTone)
				end
			end
			if left then cf = ring * CFrame.Angles(0, A, 0) * CFrame.new(R, 0, 0)
			else cf = ring * CFrame.Angles(0, -A, 0) * CFrame.new(-R, 0, 0) end
		end
	end
	return m, cf
end

-- Barrel roof: cf = centre of the roof base at eave height, ridge along LookVector. A round wall on its side
-- (0..180 degrees), so tiles bond like bricks. Options: span (inner width), length, thick, tile (width), row (length).
-- gable = true closes both ends with semicircular brick walls: gableInset (from the roof end, default 0.5 = overhang),
-- gableThick, gableCourse, gableBlock, gableTones. Edge bricks are a box intersected with the gable circle
-- (radius = span / 2 + 0.05, so they bite into the roof instead of sharing its inner surface); inner bricks are Parts.
function M.barrelRoof(parent, cf, o)
	local ring = cf * CFrame.new(0, 0, o.length / 2) * CFrame.Angles(-math.pi / 2, 0, 0)
	local thick = o.thick or 0.7
	local m = M.roundWall(parent, ring, {name = o.name or "BarrelRoof", radius = o.span / 2 + thick / 2, thick = thick,
		height = o.length, a0 = 0, a1 = 180, block = o.tile or 2, course = o.row or 2,
		tones = o.tones or {{"Inlet", "D4503F"}, {"Inlet", "8F3226"}}})
	for _, b in m:GetChildren() do b.Name = "Tile" end
	if o.gable then
		local r = o.span / 2 + 0.05
		local gt, inset = o.gableThick or 0.6, o.gableInset or 0.5
		local block = o.gableBlock or 2
		local tones = o.gableTones or {{"Inlet", "CC8F52"}, {"Inlet", "A8713E"}}
		local courses = math.max(1, math.floor(r / (o.gableCourse or 1) + 0.5)); local ch = r / courses
		for sz = -1, 1, 2 do
			local g = cf * CFrame.new(0, 0, sz * (o.length / 2 - inset - gt / 2))
			for j = 0, courses - 1 do
				local y0, y1 = ch * j, ch * (j + 1)
				local hw = math.sqrt(math.max(0, r * r - y0 * y0))
				local hwTop = math.sqrt(math.max(0, r * r - y1 * y1))
				local n = math.max(1, math.floor(2 * hw / block + 0.5)); local s = 2 * hw / n
				local cuts = {-hw}
				if j % 2 == 1 and n > 1 then table.insert(cuts, -hw + s / 2) end
				for i = 1, n - 1 do table.insert(cuts, -hw + s * i + ((j % 2 == 1) and s / 2 or 0)) end
				table.insert(cuts, hw)
				for i = 1, #cuts - 1 do
					local xa, xb = cuts[i], cuts[i + 1]
					if xb - xa > 0.05 then
						local bcf = g * CFrame.new((xa + xb) / 2, (y0 + y1) / 2, 0)
						local p = part(Vector3.new(xb - xa, y1 - y0, gt), bcf)
						if math.max(math.abs(xa), math.abs(xb)) > hwTop then
							local cyl = part(Vector3.new(gt + 0.2, 2 * r, 2 * r), g * CFrame.Angles(0, math.pi / 2, 0), Enum.PartType.Cylinder)
							local u = GS:IntersectAsync(p, {cyl}, OPT)[1]
							p:Destroy(); cyl:Destroy()
							assert(u, "empty gable brick")
							u.Anchored = true; u.UsePartColor = true; p = u
							M.stats.csg += 1
						end
						p.Name = "Gable"; style(p, tones[(i + j) % 2 + 1]); p.Parent = m
					end
				end
			end
		end
	end
	return m
end

-- Dome block template: spherical shell piece between heights y0..y1 (sphere centre at origin), angles -s..s
-- around Y (s = nil: full ring, used for the cap).
local function domeTemplate(rIn, rOut, y0, y1, s)
	local key = string.format("dome_%.3f_%.3f_%.3f_%.3f_%s", rIn, rOut, y0, y1, s and string.format("%.4f", s) or "full")
	if cache[key] then return cache[key] end
	local outer = part(Vector3.new(2 * rOut, 2 * rOut, 2 * rOut), CFrame.new(), Enum.PartType.Ball)
	local B = 2 * rOut + 4
	local cut = {part(Vector3.new(2 * rIn, 2 * rIn, 2 * rIn), CFrame.new(), Enum.PartType.Ball),
		part(Vector3.new(B, B, B), CFrame.new(0, y0 - B / 2, 0))}
	if y1 < rOut then table.insert(cut, part(Vector3.new(B, B, B), CFrame.new(0, y1 + B / 2, 0))) end
	if s then
		for _, e in {{-s, -1}, {s, 1}} do
			local a, sg = e[1], e[2]
			local d = Vector3.new(math.cos(a), 0, math.sin(a)); local t = Vector3.new(-math.sin(a), 0, math.cos(a))
			table.insert(cut, part(Vector3.new(B, B, B), CFrame.fromMatrix(t * (sg * B / 2), d, Vector3.yAxis)))
		end
	end
	local u = GS:SubtractAsync(outer, cut, OPT)[1]
	assert(u, "empty CSG result " .. key)
	outer:Destroy(); for _, c in cut do c:Destroy() end
	u.Anchored = true; u.UsePartColor = true
	M.stats.csg += 1
	cache[key] = {u = u, off = u.CFrame}
	return cache[key]
end

-- Dome: cf = sphere centre on the base plane. Options: radius (outer), thick, bands, block (target block width),
-- checker (alternate tones). Bands split at equal latitude steps; blocks per band shrink toward the top; odd bands
-- are shifted half a block (bond); the top band is one cap piece.
function M.dome(parent, cf, o)
	local rOut, thick, bands = o.radius, o.thick or 0.8, o.bands or 4
	local rIn = rOut - thick
	local tones = o.tones or {{"Inlet", "5A8CE6"}, {"Inlet", "2E55A8"}}
	local m = Instance.new("Model"); m.Name = o.name or "Dome"; m.Parent = parent
	for b = 0, bands - 1 do
		local y0 = rOut * math.sin(math.pi / 2 * b / bands)
		local y1 = rOut * math.sin(math.pi / 2 * (b + 1) / bands)
		if b == bands - 1 then
			local T = domeTemplate(rIn, rOut, y0, rOut + 1, nil)
			local c = T.u:Clone(); c.CFrame = cf * T.off; c.Name = "Cap"; style(c, tones[b % 2 + 1]); c.Parent = m
			M.stats.clones += 1
		else
			local rMid = (rOut - thick / 2) * math.cos(math.pi / 2 * (b + 0.5) / bands)
			local n = math.max(4, math.floor(2 * math.pi * rMid / (o.block or 3) / 2 + 0.5) * 2)
			local s = math.pi / n
			local T = domeTemplate(rIn, rOut, y0, y1, s)
			local shift = (b % 2 == 1) and s or 0
			for i = 0, n - 1 do
				local c = T.u:Clone()
				c.CFrame = cf * CFrame.Angles(0, -(2 * s * i + shift), 0) * T.off
				c.Name = "Block"
				style(c, tones[(o.checker == false) and (b % 2 + 1) or ((i + b) % 2 + 1)]); c.Parent = m
				M.stats.clones += 1
			end
		end
	end
	return m
end
return M
