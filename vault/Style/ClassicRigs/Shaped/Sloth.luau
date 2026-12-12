-- Sloth (shaped, 2026-11-28 rollout): Animals/Sloth.luau with the shaping pass. Quadruped template.
-- Species notes: three-toed sloth on the ground - long thin limbs set wide, front legs hardly bent, hind bent,
-- small feet; three long pale claws on each front foot curving forward and down (held off the ground), two short
-- ones behind; low body with a hunched back; small round head on a short low neck; flat face, tiny muzzle;
-- almost no tail.
-- Reads as itself by: the pale face disc with dark eye stripes, the long curved front claws, the hunched shaggy
-- grey-brown body (giant sloth: huge, brown, heavy rump, no face mask).
local head = {
	-- pale face disc, dark eye stripes on it, eyes on the stripes
	{ "box", { 0.78, 0.62, 0.12 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "face", name = "faceplate" },
	{ "box", { 0.32, 0.14, 0.1 }, on = "faceplate", face = "front", uv = { 0.5, 0.35 }, sink = 0.03, rot = { 0, 0, -12 }, color = "stripe", name = "stripe", mirror = true },
	{ "box", { 0.12, 0.12, 0.09 }, on = "stripe", face = "front", uv = { 0.2, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.2, 0.12, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
	-- shaggy crown
	{ "box", { 0.7, 0.5, 0.18 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.08, color = "tuft" },
}

local body = {
	-- hunched back: a block over the middle of the back narrowing to the top
	{ "box", { 1.5, 0.36, 1.7 }, { 0, 0.78, 0.05 }, "base", rel = "body", bevel = 0.12, taper = { 0.8, 0.5, axis = "y" } },
	{ "box", { 0.9, 1.3, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "tuft" },
	-- shaggy fur tufts on the back and sides, staggered
	{ "box", { 0.6, 0.5, 0.2 }, on = "body", face = "top", uv = { 0.32, 0.55 }, sink = 0.08, color = "tuft" },
	{ "box", { 0.5, 0.55, 0.22 }, on = "body", face = "top", uv = { -0.32, -0.6 }, sink = 0.1, color = "tuft" },
	{ "box", { 0.5, 0.4, 0.14 }, on = "body", face = "right", uv = { 0.15, 0.2 }, sink = 0.06, color = "tuft", mirror = true },
	{ "box", { 0.5, 0.4, 0.16 }, on = "body", face = "right", uv = { -0.3, -0.1 }, sink = 0.08, color = "tuft", mirror = true },
}

-- front feet: three long claws reaching forward from high on the foot, each ending in a tip bending down
local shinF = {}
for i, u in { -0.5, 0, 0.5 } do
	local nm = "claw" .. i
	table.insert(shinF, { "box", { 0.1, 0.12, (i == 2) and 0.46 or 0.4 }, on = "hoof", face = "front", uv = { u, 0.45 }, sink = 0.06, color = "claw", mat = "smooth", name = nm })
	table.insert(shinF, { "box", { 0.09, 0.22, 0.1 }, on = nm, face = "front", uv = { 0, -0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.6, 0.4, axis = "-y" } })
end
local shinB = {}
for _, u in { -0.3, 0.3 } do
	table.insert(shinB, { "box", { 0.09, 0.1, 0.24 }, on = "hoof", face = "front", uv = { u, 0.3 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Sloth",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "6A5C4C", tuft = "8E7E68", face = "D6CCB4", stripe = "2E241C", claw = "E6DCC4", black = "120E0B", hoof = "4E4236" },
	body = { len = 2.6, w = 1.7, h = 1.3, tuck = 0.85 },
	leg = { len = 1.3, thick = 0.52, depth = 0.56, hoofH = 0.4, knee = true, kneeAt = 0.55, out = 0.25, inset = 0.18,
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.45, lean = 4, shinLean = -2, shinTaper = 0.85, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 14, hock = 10 } },
	neck = { len = 0.6, w = 0.75, d = 0.75, angle = 55, at = 0.25, taper = 0.9 },
	head = { w = 1.0, h = 0.9, len = 0.85, pitch = 0, up = 0.15, fwd = 0.2,
		muzzle = { w = 0.5, h = 0.4, len = 0.3, color = "face", v = -0.25, sink = 0.15, taper = { 0.85, { 1, 0.85 } } } },
	tail = { len = 0.35, thick = 0.3, angle = 60, at = 0.35 },
	add = { Body = body, Head = head, ShinF = shinF, ShinB = shinB },
}
