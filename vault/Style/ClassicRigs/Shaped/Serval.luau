-- Serval (shaped, 2026-11-28 rollout): Animals/Serval.luau with the shaping pass. Quadruped template.
-- Species notes: the longest legs of any cat for its size - front nearly straight, hind bent with a high hock;
-- small neat paws; slim body with a clear tuck; longer, more upright neck than other cats, small head held high;
-- short narrow muzzle; short tail in two pieces, black-ringed with a black tip.
-- Reads as itself by: huge upright oval ears (black backs with a white bar), stilt legs under a small body, bold
-- black spots that become stripes on the neck, the short ringed tail.
local head = {
	{ "box", { 0.26, 0.17, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- black tear line under each eye
	{ "box", { 0.08, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.75, -0.45 }, sink = 0.08, color = "black", mirror = true },
	-- white chin
	{ "box", { 0.46, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
	-- black stripes on the forehead
	{ "box", { 0.1, 0.6, 0.12 }, on = "skull", face = "top", uv = { 0.2, 0.1 }, sink = 0.06, color = "black", mirror = true },
	-- huge upright oval ears: narrowing a little to a blunt top, black back, white bar across the back
	{ "box", { 0.52, 0.2, 1.0 }, on = "skull", face = "top", uv = { 0.55, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true,
		taper = { 0.65, 1, axis = "y" } },
	{ "box", { 0.42, 0.72, 0.08 }, on = "ear", face = "back", uv = { 0, 0.05 }, sink = 0.03, color = "black", name = "earBack", mirror = true },
	{ "box", { 0.32, 0.12, 0.06 }, on = "earBack", face = "back", uv = { 0, 0.1 }, sink = 0.02, color = "white", mirror = true },
	{ "box", { 0.32, 0.6, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "pale", mirror = true },
}

-- spots on the flanks, clear of the rising rear belly
local body = {
	{ "box", { 0.8, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "pale" },
}
for _, s in { { -0.65, 0.35 }, { -0.2, 0.5 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { -0.45, -0.1 }, { 0.05, -0.1 }, { 0.5, -0.25 }, { 0.15, -0.5 } } do
	table.insert(body, { "box", { 0.28, 0.26, 0.12 }, on = "body", face = "right", uv = s, sink = 0.06, color = "black", mirror = true })
end
table.insert(body, { "box", { 0.26, 0.3, 0.12 }, on = "body", face = "top", uv = { 0.4, 0.2 }, sink = 0.06, color = "black", mirror = true })
table.insert(body, { "box", { 0.26, 0.3, 0.12 }, on = "body", face = "top", uv = { -0.4, -0.4 }, sink = 0.06, color = "black", mirror = true })

-- neck: spots merge into stripes running down the neck (tapered neck: short stripes, a bit deeper)
local neck = {
	{ "box", { 0.13, 0.7, 0.14 }, on = "neck", face = "right", uv = { -0.35, 0 }, sink = 0.09, color = "black", mirror = true },
	{ "box", { 0.13, 0.7, 0.14 }, on = "neck", face = "right", uv = { 0.35, 0.05 }, sink = 0.09, color = "black", mirror = true },
	{ "box", { 0.13, 0.7, 0.14 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.09, color = "black" },
}

local legs = {
	{ "box", { 0.18, 0.18, 0.1 }, on = "leg", face = "right", uv = { 0.1, 0.45 }, sink = 0.05, color = "black" },
	{ "box", { 0.16, 0.16, 0.1 }, on = "leg", face = "left", uv = { -0.1, 0.15 }, sink = 0.05, color = "black" },
}
local paws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(paws, { "box", { 0.13, 0.12, 0.13 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.065, color = "base" })
end

-- short tail chain (2 pieces 0.65 long, 0.34 / ~0.30 thick at their bases): black rings, black tip
local tail = {
	{ "box", { 0.4, 0.12, 0.4 }, { 0, -0.05, 0 }, "black", rel = "tail" },
	{ "box", { 0.36, 0.12, 0.36 }, { 0, 0.15, 0 }, "black", rel = "tail2" },
}

return {
	archetype = "Quadruped",
	name = "Serval",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "C4862E", pale = "F3E6C8", white = "FFFFFF", black = "141110", hoof = "A56E22" },
	body = { len = 3.0, w = 1.25, h = 1.2, tuck = 0.75 },
	leg = { len = 2.6, thick = 0.42, depth = 0.48, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.06, inset = 0.28,
		shape = { taper = 0.55, flare = 1.38, shoulder = 0.45, lean = -3, shinLean = 3, shinTaper = 0.82, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 15, hock = 18 } },
	neck = { len = 1.3, w = 0.72, d = 0.8, angle = 22, at = 0.3, inset = 0.06, taper = 0.85 },
	head = { w = 0.95, h = 0.85, len = 0.85, pitch = 5, up = 0.25, fwd = 0.3,
		muzzle = { w = 0.58, h = 0.4, len = 0.36, v = -0.3, sink = 0.18, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 1.1, thick = 0.34, angle = 40, at = 0.3, segments = 2, curve = -12, taper = 0.8, tuft = { thick = 0.32, len = 0.28, color = "black" } },
	add = {
		Body = body,
		Neck = neck,
		Head = head,
		LegF = legs,
		LegB = legs,
		ShinF = paws,
		ShinB = paws,
		Tail = tail,
	},
}
