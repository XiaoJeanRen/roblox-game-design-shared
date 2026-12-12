-- ManedWolf (shaped, 2026-11-28 rollout): Animals/ManedWolf.luau with the shaping pass. Quadruped template.
-- Species notes: "fox on stilts" - very long thin legs, red thighs with black stockings from the knee down, front
-- nearly straight, hind only mildly bent; short fox body with a tuck; neck held fairly upright; long narrow muzzle
-- with a black lower half; very large upright ears; bushy tail with a white tip.
-- Reads as itself by: the stilt legs (longest legs of the batch by far), black mane strip down the neck back and
-- over the shoulders, red-orange coat, white tail tip and throat (jackal: black saddle, shorter legs).
local body = {
	{ "box", { 0.75, 1.3, 0.2 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.08, color = "black", name = "mane", bevel = 0.08 },
	{ "box", { 0.32, 1.1, 0.16 }, on = "body", face = "top", uv = { 0, -0.15 }, sink = 0.07, color = "black" },
	{ "box", { 0.85, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "pale" },
}
for _, v in { 0.3, -0.3 } do
	table.insert(body, { "box", { 0.22, 0.46, 0.46 }, on = "mane", face = "top", uv = { 0, v }, sink = 0.23, rot = { 45, 0, 0 }, color = "black" })
end

return {
	archetype = "Quadruped",
	name = "ManedWolf",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "C8561C", black = "15110E", pale = "F2EDE4", hoof = "15110E", amber = "E0A030", white = "FFFFFF", inner = "E8C8A8" },
	body = { len = 3.5, w = 1.35, h = 1.3, tuck = 0.8 },
	leg = { len = 3.5, thick = 0.44, depth = 0.5, hoofH = 0.28, knee = true, kneeAt = 0.62, out = 0.08, inset = 0.32, shinColor = "black",
		shape = { taper = 0.62, flare = 1.25, shoulder = 0.32, lean = -3, shinLean = 2, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 11, hock = 13 } },
	neck = { len = 1.5, w = 0.8, d = 0.9, angle = 32, at = 0.32, inset = 0.06, taper = 0.85 },
	head = { w = 1.3, h = 1.1, len = 1.2, pitch = 5, up = 0.22, fwd = 0.32,
		muzzle = { w = 0.66, h = 0.52, len = 1.25, v = -0.4, sink = 0.25, taper = { 0.65, { 1, 0.7 } } } },
	tail = { len = 1.9, thick = 0.58, angle = 30, at = 0.32, segments = 3, curve = 5, taper = 0.82, tuft = { thick = 0.56, len = 0.5, color = "pale" } },
	add = {
		Body = body,
		Neck = {
			-- black mane strip down the back of the neck, standing proud
			{ "box", { 0.5, 1.5, 0.36 }, { 0, 0.05, 0.42 }, "black", rel = "neck", bevel = 0.08 },
			{ "box", { 0.6, 0.95, 0.2 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.13, color = "pale" },
		},
		Head = {
			-- black lower jaw and nose
			{ "box", { 0.68, 1.15, 0.2 }, on = "muzzle", face = "bottom", uv = { 0, 0.05 }, sink = 0.08, color = "black" },
			{ "box", { 0.32, 0.24, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.42 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.22, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- very large upright ears, pale inside
			{ "box", { 0.8, 0.42, 1.35 }, on = "skull", face = "top", uv = { 0.5, -0.3 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				taper = { 0.2, 0.45, axis = "y" } },
			{ "box", { 0.44, 0.7, 0.12 }, on = "ear", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "inner", mirror = true,
				taper = { 0.25, 1, axis = "y" } },
			{ "box", { 0.85, 0.55, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
		},
		Tail = {
			{ "box", { 0.8, 0.9, 0.8 }, { 0, 0, 0 }, "base", rel = "tail2", bevel = 0.12 },
		},
	},
}
