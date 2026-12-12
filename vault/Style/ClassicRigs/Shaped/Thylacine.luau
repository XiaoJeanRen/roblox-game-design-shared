-- Thylacine (shaped, 2026-11-28 rollout): Animals/Thylacine.luau with the shaping pass. Quadruped template.
-- Species notes: dog-shaped marsupial - front legs nearly straight with a slight brace; hind legs only mildly bent
-- with a long low heel (the hock sits close to the ground); narrow body with a mild tuck; short neck, head over the
-- chest; long narrow snout tapering to a small black nose; short round ears; a stiff thick tail that runs straight
-- out from the body, thick at the base and tapering like a kangaroo's.
-- Reads as itself by: bold dark stripes across the rear back and the tail base, the stiff tapering level tail,
-- long thin snout with pale chin, short round ears (jackal / hyena: bushy tails, big ears).
local head = {
	{ "box", { 0.24, 0.18, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.34, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "pale", name = "eyepatch", mirror = true },
	{ "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- pale chin under the snout (the muzzle underside stays flat after the taper)
	{ "box", { 0.4, 0.75, 0.16 }, on = "muzzle", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "pale" },
	-- short round ears, pinkish inside
	{ "box", { 0.4, 0.18, 0.42 }, on = "skull", face = "top", uv = { 0.55, -0.4 }, sink = 0.06, color = "base", name = "ear", mirror = true,
		bevel = 0.06, taper = { 0.75, 0.8, axis = "y" } },
	{ "box", { 0.24, 0.24, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "pink", mirror = true },
}

-- bold dark stripes over the rear half of the back (wrap over the top, end down the flanks)
local body = {
	{ "box", { 0.7, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "pale" },
}
for _, z in { 0.15, 0.55, 0.95, 1.35 } do
	table.insert(body, { "box", { 1.38, 0.7, 0.2 }, { 0, 0.3, z }, "stripe", rel = "body" })
end

-- tail chain: 2 pieces 1.2 long, 0.6 -> 0.38 -> 0.24 thick (local +y = base end); rings sized to the taper
local tail = {
	{ "box", { 0.6, 0.16, 0.6 }, { 0, 0.32, 0 }, "stripe", rel = "tail" },
	{ "box", { 0.56, 0.16, 0.56 }, { 0, 0.02, 0 }, "stripe", rel = "tail" },
	{ "box", { 0.51, 0.16, 0.51 }, { 0, -0.28, 0 }, "stripe", rel = "tail" },
}

-- dark toes on the paws
local paws = {}
for _, u in { -0.55, 0.55 } do
	table.insert(paws, { "box", { 0.16, 0.12, 0.14 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.06, color = "stripe" })
end

return {
	archetype = "Quadruped",
	name = "Thylacine",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "9A7446", pale = "D8C3A0", stripe = "2A1D14", black = "141110", white = "FFFFFF", pink = "B9837A", hoof = "5A4432" },
	body = { len = 3.4, w = 1.3, h = 1.2, tuck = 0.85 },
	leg = { len = 1.6, thick = 0.45, depth = 0.5, hoofH = 0.24, knee = true, kneeAt = 0.45, out = 0.08, inset = 0.3,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 7 } },
	neck = { len = 0.9, w = 0.72, d = 0.8, angle = 34, at = 0.3, inset = 0.06, taper = 0.88 },
	head = { w = 1.0, h = 0.85, len = 0.95, pitch = 3, up = 0.22, fwd = 0.32,
		muzzle = { w = 0.5, h = 0.42, len = 0.95, v = -0.32, sink = 0.15, taper = { 0.75, { 1, 0.8 } } } },
	tail = { len = 2.0, thick = 0.6, angle = 96, at = 0.32, segments = 2, curve = 0, taper = 0.4 },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		ShinF = paws,
		ShinB = paws,
	},
}
