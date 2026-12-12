-- Shrew (shaped, 2026-11-28 rollout): Animals/Shrew.luau with the shaping pass. Quadruped template.
-- Joints and ends: tiny stubby legs (front straight, hind slightly bent), small pink feet; round fluffy body with a
-- domed back; almost no neck; very long narrow snout tapering in two steps to a bare pink tip and dark nose;
-- tiny bead eyes; small round ears pressed to the head; long thin furred tail.
-- Reads as itself by: the smallest animal of the batch, the very long pointed pink-tipped snout, bead eyes and
-- hidden ears (rat: big ears, pink ringed tail, hunched; elephant shrew: long legs, big eyes and ears).
local head = {
	-- bare pink snout tip on the tapered muzzle, dark nose on its end
	{ "box", { 0.2, 0.24, 0.38 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "pink", name = "tip",
		taper = { 0.6, { 1, 0.55 }, axis = "-z" } },
	{ "box", { 0.13, 0.1, 0.08 }, on = "tip", face = "front", uv = { 0, -0.3 }, sink = 0.04, color = "nose", mat = "smooth" },
	-- whiskers
	{ "box", { 0.05, 0.05, 0.5 }, on = "muzzle", face = "right", uv = { 0.3, 0 }, sink = 0.22, color = "dark", mat = "smooth", mirror = true },
	-- tiny bead eyes on the head sides
	{ "box", { 0.15, 0.15, 0.08 }, on = "skull", face = "right", uv = { 0.55, 0.3 }, sink = 0.03, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.06, 0.06, 0.07 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	-- small round ears pressed to the head, half hidden in fur
	{ "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { -0.35, 0.4 }, sink = 0.05, color = "earc", mirror = true, bevel = 0.05 },
}

local toes = {}
for _, u in { -0.5, 0.5 } do
	table.insert(toes, { "box", { 0.09, 0.07, 0.1 }, on = "hoof", face = "front", uv = { u, 0.2 }, sink = 0.04, color = "nose", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Shrew",
	scale = 0.5,
	bevel = 0.12,
	palette = { base = "5E4E40", belly = "A89684", pink = "E89AA2", nose = "C25C78", earc = "C88A86", tailc = "7A6656", dark = "2E2620", black = "0E0C0A", white = "FFFFFF", hoof = "E89AA2" },
	body = { len = 2.5, w = 1.5, h = 1.3, tuck = 0.88 },
	leg = { len = 0.38, thick = 0.4, depth = 0.45, hoofH = 0.18, knee = true, kneeAt = 0.5, out = 0.06, inset = 0.25,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.65, w = 0.9, d = 0.85, angle = 62, at = 0.15, inset = 0.04, taper = 0.9 },
	head = { w = 1.1, h = 0.9, len = 0.95, pitch = 6, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.6, h = 0.48, len = 1.25, v = -0.2, sink = 0.15, taper = { 0.35, { 1, 0.4 } } } },
	tail = { len = 1.9, thick = 0.18, angle = 92, at = 0.2, segments = 3, curve = -4, taper = 0.55, color = "tailc" },
	add = {
		Body = {
			-- round fluffy back
			{ "box", { 1.3, 0.3, 2.1 }, { 0, 0.73, 0.05 }, "base", rel = "body", bevel = 0.1, taper = { 0.8, 0.7, axis = "y" } },
			{ "box", { 1.0, 1.3, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "belly" },
		},
		Head = head,
		ShinF = toes,
		ShinB = toes,
	},
}
