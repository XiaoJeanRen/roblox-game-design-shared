-- Bison (shaped, 2026-11-28 rollout): Animals/Bison.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a huge lighter-brown wool cape over the front half with a tall shoulder hump sloping down to
-- small dark short-haired hindquarters; a big low nose-down head buried in wool (forelock, long dark beard); short
-- black horns curving out, up and in to a point; long wool on the front thighs.
-- Joints and ends: front legs nearly straight, hind Z (stifle forward, hock back), short thick legs on dark sloped
-- cloven hooves; neck almost hidden in the cape, head hung low in front of the chest; thin tail with a dark tuft.
-- End-piece pass (2026-11-28): the shaggy front is 3 masses that follow the body (cape + hump + chest fringe; head
-- wool = forelock + beard; leg wool following the thigh taper down to the knee), hooves split into two toes,
-- 3-piece curved horns, a tuft growing out of the tail tip.
local L = { len = 1.6, thick = 0.95, depth = 1.0, hoofH = 0.4, kneeAt = 0.55, taper = 0.68, flare = 1.35, shoulder = 0.42,
	shinTaper = 0.8, hoofSlope = 0.75 }
local BH = 2.2
local HIND = { thick = 0.88, depth = 0.95, lean = 10, hock = 10 }

-- cloven hoof: two toes in the hoof colour, a 0.1 gap between them, reaching 0.1 ahead of the hoof's lower front
-- and sloped like it, so the front shows a real split (a line on a near-black hoof does not read)
local function cloven(mt, md)
	local sw = L.thick * mt - 0.06
	local sd = L.depth * md * L.flare * L.taper - 0.06
	local st = math.max(sw, sd) * L.shinTaper
	local hw, hd = st + 0.2, st + 0.26 -- the template's hoof box
	local tw, th, td = (hw - 0.1) / 2, 0.3, 0.55
	local list = {}
	for _, sx in { -1, 1 } do
		table.insert(list, { "box", { tw, th, td }, { sx * (tw / 2 + 0.05), -L.hoofH / 2 + th / 2, -hd / 2 + td / 2 - 0.1 }, "hoof", rel = "hoof",
			bevel = 0.06, taper = { 1, { 0.5, 1 }, axis = "y" } })
	end
	return list
end

-- long wool on the front thigh: a sleeve that follows the thigh's taper (+0.09 a side) from under the cape down to
-- the knee, slightly narrower at the bottom
local function legWool()
	local top = L.len + BH * L.shoulder
	local len = (top - L.len * L.kneeAt) / math.cos(math.rad(2)) + 0.1
	local d0 = L.depth * L.flare
	local function f(y) return 1 - (1 - L.taper) * (0.5 - y / len) end
	local y0, y1 = -0.7, 0.45
	local dTop, dBot = d0 * f(y1) + 0.18, d0 * f(y0) + 0.18
	return { { "box", { L.thick + 0.18, y1 - y0, dTop }, { 0, (y0 + y1) / 2, 0 }, "wool", rel = "leg", bevel = 0.1,
		taper = { 0.92, dBot / dTop, axis = "-y" } } }
end

local head = {
	-- head wool: forelock (a mound narrowing upward) and the long dark beard hanging under the chin
	{ "box", { 1.8, 1.3, 0.6 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.12, color = "wool", bevel = 0.12, taper = { 0.8, 0.7, axis = "y" } },
	{ "box", { 1.1, 1.0, 1.2 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.12, color = "dark", bevel = 0.1, taper = { 0.7, 0.6, axis = "-y" } },
	-- nostrils and eyes (pale rim so they read on the dark face)
	{ "box", { 0.22, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.2 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.4, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.05 }, color = "rim", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.24, 0.26, 0.08 }, on = "eye", face = "front", uv = { -0.15, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.09, 0.09, 0.06 }, on = "pupil", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	-- short dark horns, a 3-piece curve: out of the skull side, bending up, then up and in to a point
	{ "box", { 0.38, 0.38, 0.42 }, on = "skull", face = "right", uv = { -0.1, 0.62 }, sink = 0.08, color = "horn", mat = "smooth", name = "horn", mirror = true },
	{ "box", { 0.32, 0.32, 0.36 }, on = "horn", face = "top", uv = { 0.45, 0 }, sink = 0.1, rot = { 0, 0, -25 }, color = "horn", mat = "smooth",
		name = "horn2", mirror = true, taper = { 0.85, 0.85, axis = "y" } },
	{ "box", { 0.27, 0.27, 0.42 }, on = "horn2", face = "top", uv = { 0, 0 }, sink = 0.08, rot = { 0, 0, 35 }, color = "horn", mat = "smooth",
		mirror = true, taper = { 0.2, 0.2, axis = "y" } },
	-- small ears under the horns
	{ "box", { 0.5, 0.26, 0.4 }, on = "skull", face = "right", uv = { -0.55, 0.15 }, sink = 0.08, color = "wool", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Bison",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "2E1C10", wool = "5C3A20", dark = "24160D", horn = "1A1512", rim = "6E5A48", black = "110C09", white = "FFFFFF", hoof = "1E1611" },
	body = { len = 5.0, w = 2.4, h = BH, tuck = 0.85 },
	leg = { len = L.len, thick = L.thick, depth = L.depth, hoofH = L.hoofH, knee = true, kneeAt = L.kneeAt, out = 0.05, inset = 0.3,
		shape = { taper = L.taper, flare = L.flare, shoulder = L.shoulder, lean = -2, shinLean = 1, shinTaper = L.shinTaper, hoofSlope = L.hoofSlope },
		hind = HIND },
	neck = { len = 1.1, w = 1.9, d = 2.0, angle = 80, at = 0.0, inset = 0.02, taper = 0.9, color = "wool" },
	head = { w = 2.1, h = 2.0, len = 1.6, pitch = 25, up = 0.05, fwd = 0.35, color = "wool",
		muzzle = { w = 1.6, h = 1.0, len = 0.65, v = -0.35, sink = 0.3, color = "base", taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 1.3, thick = 0.25, angle = 18, at = 0.3, segments = 2, curve = -4, taper = 0.75 },
	add = {
		Body = {
			-- shaggy cape over the front half; it narrows toward the rear (back end 0.85) so it runs into the
			-- smaller hindquarters instead of ending as a box on a box
			{ "box", { 3.0, 2.7, 2.7 }, { 0, -0.05, -1.25 }, "wool", rel = "body", name = "cape", bevel = 0.14, taper = { 0.85, 0.85, axis = "z" } },
			-- tall shoulder hump: steep at the front, a long slope down toward the rump
			{ "box", { 2.6, 2.6, 1.3 }, on = "cape", face = "top", uv = { 0, 0.05 }, sink = 0.16, color = "wool", bevel = 0.14,
				taper = { 0.75, { 0.8, 0.15 }, axis = "y" } },
			-- darker fringe hanging under the chest
			{ "box", { 2.2, 1.6, 0.5 }, on = "cape", face = "bottom", uv = { 0, 0.2 }, sink = 0.12, color = "dark", bevel = 0.1, taper = { 0.85, 0.7, axis = "-y" } },
		},
		LegF = legWool(),
		Head = head,
		ShinF = cloven(1, 1),
		ShinB = cloven(HIND.thick, HIND.depth),
		-- tail tuft: one dark mass growing out of the tip (narrow top = the stalk end), blunt bevelled bottom;
		-- tail2 is 1.3 / 2 + 0.2 = 0.85 long, its tip at y = -0.425
		Tail = { { "box", { 0.42, 0.75, 0.38 }, { 0, -0.6, 0 }, "dark", rel = "tail2", bevel = 0.08, taper = { 0.5, 0.55, axis = "y" } } },
	},
}
