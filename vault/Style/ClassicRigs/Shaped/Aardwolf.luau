-- Aardwolf (shaped, 2026-11-28 rollout): Animals/Aardwolf.luau with the shaping pass. Quadruped template.
-- Species notes: slim little hyena relative - thin legs, front nearly straight, hind bent and crouched so the back
-- slopes from a raised shoulder to a lower rump; black stockings and feet; narrow tucked body; slim neck; small
-- head with a short pointed black muzzle; large pointed ears; bushy tail with a black tip.
-- Reads as itself by: the tall dark mane crest running the whole back and neck, a few bold black vertical stripes on
-- pale yellow, black lower legs, big POINTED ears (hyena: spots, round ears, heavy build).
local body = {
	-- low shoulder hump, narrowing upward
	{ "box", { 1.15, 0.6, 1.1 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base", name = "hump", bevel = 0.1,
		taper = { 0.8, 0.6, axis = "y" } },
	{ "box", { 0.8, 1.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "pale" },
}
-- tall mane crest of spikes along the whole back
for _, s in { { "hump", 0.3, 0.62 }, { "hump", -0.3, 0.6 }, { "body", 0.1, 0.58 }, { "body", -0.25, 0.54 }, { "body", -0.6, 0.48 } } do
	table.insert(body, { "box", { 0.22, s[3], s[3] }, on = s[1], face = "top", uv = { 0, s[2] }, sink = s[3] / 2, rot = { 45, 0, 0 }, color = "mane" })
end
-- bold black vertical stripes on the sides, ending above the rising belly
for _, u in { -0.62, -0.2, 0.22, 0.62 } do
	table.insert(body, { "box", { 0.16, 0.7, 0.14 }, on = "body", face = "right", uv = { u, 0.12 }, sink = 0.07, color = "black", mirror = true })
end
local legs = {
	{ "box", { 0.12, 0.4, 0.12 }, on = "leg", face = "right", uv = { 0, 0.2 }, sink = 0.05, color = "black" },
	{ "box", { 0.12, 0.4, 0.12 }, on = "leg", face = "left", uv = { 0, 0.2 }, sink = 0.05, color = "black" },
}

return {
	archetype = "Quadruped",
	name = "Aardwolf",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "C2A66C", pale = "E2D2A8", mane = "2A2218", black = "141010", white = "FFFFFF", hoof = "141010", ear = "6E5C3E" },
	body = { len = 3.0, w = 1.2, h = 1.2, tuck = 0.75 },
	leg = { len = 1.8, thick = 0.42, depth = 0.48, hoofH = 0.26, knee = true, kneeAt = 0.5, out = 0.06, inset = 0.3, shinColor = "black",
		shape = { taper = 0.55, flare = 1.38, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.82, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 18, hock = 19 } },
	neck = { len = 1.1, w = 0.68, d = 0.78, angle = 36, at = 0.42, inset = 0.06, taper = 0.86 },
	head = { w = 1.15, h = 0.95, len = 0.95, pitch = 8, up = 0.22, fwd = 0.32,
		muzzle = { w = 0.55, h = 0.45, len = 0.7, v = -0.32, sink = 0.28, color = "black", taper = { 0.7, { 1, 0.72 } } } },
	tail = { len = 1.2, thick = 0.5, angle = 30, at = 0.3, segments = 2, curve = 4, taper = 0.85, tuft = { thick = 0.6, len = 0.5, color = "black" } },
	add = {
		Body = body,
		Neck = {
			-- mane continues down the neck back (+z of the neck box is its back / top side)
			{ "box", { 0.2, 0.46, 0.46 }, { 0, 0.25, 0.4 }, "mane", rel = "neck", rot = { 45, 0, 0 } },
			{ "box", { 0.2, 0.46, 0.46 }, { 0, -0.2, 0.42 }, "mane", rel = "neck", rot = { 45, 0, 0 } },
		},
		Head = {
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.48 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.24, 0.16, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "mane", mat = "smooth" },
			-- large pointed ears with dark insides
			{ "box", { 0.6, 0.3, 0.85 }, on = "skull", face = "top", uv = { 0.6, -0.4 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.2, 0.5, axis = "y" } },
			{ "box", { 0.32, 0.45, 0.1 }, on = "ear", face = "front", uv = { 0, -0.3 }, sink = 0.04, color = "ear", mirror = true,
				taper = { 0.3, 1, axis = "y" } },
			{ "box", { 0.18, 0.4, 0.12 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.06, color = "mane" },
		},
		LegF = legs,
		LegB = legs,
	},
}
