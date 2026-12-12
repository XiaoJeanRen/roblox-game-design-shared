-- Scutosaurus (shaped, 2026-11-28 rollout): Animals/Scutosaurus.luau with the shaping pass. Quadruped template,
-- semi-sprawling.
-- Reads as itself by: big bony cheek flanges sticking out and down from a broad flat head, each tipped with knobs;
-- warty armour (many small pale rounded knobs scattered over the back, flanks and head); a squat round barrel body
-- with a domed back; short thick pillar legs. No shell, no tail club, no spikes (Ankylosaurus).
-- Joints and ends: vertical graviportal column legs (pareiasaur rule, owner 2026-11-28; splay removed), broad round
-- feet with three blunt claws; very short neck; blunt wide snout; short tail thinning to a point.
local function wart(list, host, face, u, v, s)
	table.insert(list, { "box", { s, s, s * 0.75 }, on = host, face = face, uv = { u, v }, sink = 0.06, color = "bone", mat = "smooth",
		taper = { 0.55, 0.55, axis = (face == "top") and "y" or "x" } })
end

local head = {
	{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.35 }, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", name = "pupil", mirror = true },
	-- nostrils and mouth line on the blunt snout
	{ "box", { 0.14, 0.12, 0.1 }, on = "muzzle", face = "front", uv = { 0.45, 0.4 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	-- flat armour cap on the skull
	{ "box", { 1.7, 1.1, 0.14 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.06, color = "dark" },
}
-- bony cheek flanges: broad plates sticking out and down from the skull sides, narrowing outward, knob on the tip
-- (left and right written separately: x tapers do not mirror)
for _, side in { { "right", "x", 1 }, { "left", "-x", -1 } } do
	table.insert(head, { "box", { 1.0, 0.75, 0.6 }, on = "skull", face = side[1], uv = { -0.15, -0.45 }, sink = 0.1, color = "belly", name = "flange" .. side[1],
		taper = { { 0.3, 0.75 }, 0.5, axis = side[2] } })
	table.insert(head, { "box", { 0.3, 0.3, 0.3 }, on = "skull", face = side[1], uv = { 0.35, -0.6 }, sink = 0.08, color = "bone", mat = "smooth",
		taper = { 0.5, 0.5, axis = side[2] } })
end
-- warts on the head top and snout
for _, p in { { 0.5, 0.45 }, { -0.5, 0.45 }, { 0.6, -0.5 }, { -0.6, -0.5 } } do wart(head, "skull", "top", p[1], p[2], 0.24) end
for _, p in { { 0.35, 0.1 }, { -0.35, 0.1 } } do wart(head, "muzzle", "top", p[1], p[2], 0.2) end

-- body: domed back layer, warts scattered over the dome and the flanks
local body = {
	{ "box", { 1.8, 2.8, 0.16 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.08, color = "belly" },
	{ "box", { 2.3, 3.3, 0.45 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.08, color = "base", name = "dome", bevel = 0.12,
		taper = { 0.75, 0.8, axis = "y" } },
}
for row, u in { -0.55, -0.2, 0.2, 0.55 } do
	for _, v in { -0.6, -0.2, 0.2, 0.6 } do
		local vv = v + ((row % 2 == 0) and 0.18 or -0.02)
		if vv < 0.72 then wart(body, "dome", "top", u, vv, 0.28) end
	end
end
for _, p in { { -0.65, 0.5 }, { -0.25, 0.6 }, { 0.15, 0.5 }, { 0.55, 0.6 }, { -0.45, 0.1 }, { 0.35, 0.1 }, { -0.05, 0.25 } } do
	wart(body, "body", "right", p[1], p[2], 0.26)
	table.insert(body, { "box", { 0.26, 0.26, 0.2 }, on = "body", face = "left", uv = { p[1], p[2] }, sink = 0.06, color = "bone", mat = "smooth",
		taper = { 0.55, 0.55, axis = "-x" } })
end

local claws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.16, 0.16, 0.22 }, on = "hoof", face = "front", uv = { u, 0.35 }, sink = 0.09, color = "pale", mat = "smooth",
		taper = { 0.55, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Scutosaurus",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "4A4A36", dark = "3A3A2A", belly = "7E7A60", bone = "B0A684", pale = "E8E0C8", black = "100E0A", white = "F4F0E6", hoof = "2A2A1E" },
	body = { len = 3.8, w = 2.7, h = 2.0, tuck = 0.88 },
	-- graviportal pillar legs (owner 2026-11-28): pareiasaur class, vertical columns, no splay
	leg = { len = 1.0, thick = 1.25, depth = 1.3, hoofH = 0.32, out = 0.15, inset = 0.35, knee = true, kneeAt = 0.75,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.4, lean = 0, shinLean = 0, shinTaper = 0.96, hoofSlope = 0.65 },
		hind = { thick = 1.05, depth = 1.05, lean = 0, hock = 0 } },
	neck = { len = 0.8, w = 1.5, d = 1.2, angle = 80, at = 0.1, inset = 0.03, taper = 0.92 },
	head = { w = 2.0, h = 0.95, len = 1.35, pitch = 5, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.45, h = 0.7, len = 0.5, v = -0.2, sink = 0.25, taper = { 0.88, { 1, 0.8 } } } },
	tail = { len = 1.5, thick = 0.6, angle = 78, at = 0.2, segments = 2, curve = 6, taper = 0.4 },
	add = { Body = body, Head = head, ShinF = claws, ShinB = claws },
}
