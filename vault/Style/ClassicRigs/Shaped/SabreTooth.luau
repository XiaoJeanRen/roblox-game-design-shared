-- SabreTooth (shaped, 2026-11-28 rollout): Animals/SabreTooth.luau with the shaping pass. Quadruped template.
-- Species notes: Smilodon, built front-heavy - massive front legs nearly straight with a brace, slimmer hind legs
-- bent; broad paws; sloping back from a high shoulder hump down to low hips (strong tuck); thick neck, big square
-- head carried over the chest; deep blunt muzzle; very short bobtail.
-- Reads as itself by: two long white smooth sabre fangs tapering to points below the jaw, the shoulder hump and
-- sloping back, the bobtail, faint brown stripes on a plain tawny coat (no mane, no black stripes).
local body = {
	-- shoulder hump over the front legs, narrowing upward so the back slopes off it
	{ "box", { 2.2, 1.7, 0.9 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.12, color = "base", name = "hump", bevel = 0.14,
		taper = { 0.85, 0.65, axis = "y" } },
	{ "box", { 1.3, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "light" },
	{ "box", { 1.4, 0.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "light" },
}
-- faint short stripes on the hind half of the sides (u = forward on side faces) and across the hump top
for _, u in { -0.75, -0.45, -0.15, 0.15 } do
	table.insert(body, { "box", { 0.2, 0.7, 0.14 }, on = "body", face = "right", uv = { u, 0.38 }, sink = 0.07, color = "stripe", mirror = true })
end
for _, v in { -0.25, 0.25 } do
	table.insert(body, { "box", { 1.5, 0.18, 0.14 }, on = "hump", face = "top", uv = { 0, v }, sink = 0.07, color = "stripe" })
end

local paws = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(paws, { "box", { 0.3, 0.24, 0.2 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.09, color = "base" })
end

return {
	archetype = "Quadruped",
	name = "SabreTooth",
	scale = 0.95,
	bevel = 0.14,
	palette = { base = "9A6834", light = "E6D0AA", stripe = "7A4E22", nose = "3A2A22", fang = "FAF6EC", black = "15100C", white = "FFFFFF", hoof = "9A6834" },
	body = { len = 4.2, w = 2.3, h = 1.9, tuck = 0.7 },
	leg = { len = 1.7, thick = 1.0, depth = 1.1, hoofH = 0.42, knee = true, kneeAt = 0.5, out = 0.14, inset = 0.45,
		shape = { taper = 0.62, flare = 1.45, shoulder = 0.5, lean = -5, shinLean = 3, shinTaper = 0.82, hoofSlope = 0.85 },
		hind = { thick = 0.85, depth = 0.95, lean = 16, hock = 18 } },
	neck = { len = 1.2, w = 1.4, d = 1.3, angle = 30, at = 0.4, inset = 0.08, taper = 0.88 },
	head = { w = 1.9, h = 1.6, len = 1.6, pitch = 5, up = 0.2, fwd = 0.35,
		muzzle = { w = 1.35, h = 0.85, len = 0.7, v = -0.4, sink = 0.3, color = "light", taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 1.0, thick = 0.5, angle = 115, at = 0.3, tuft = { thick = 0.54, len = 0.3, color = "stripe" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.9, 0.8, 0.18 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.11, color = "light" },
		},
		Head = {
			{ "box", { 0.48, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "nose", mat = "smooth" },
			{ "box", { 0.1, 0.3, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "nose", mat = "smooth" },
			-- two long sabre fangs hanging from the muzzle underside, tapering to a point (bottom face: third number = hang length)
			{ "box", { 0.2, 0.26, 1.05 }, on = "muzzle", face = "bottom", uv = { 0.5, 0.6 }, sink = 0.08, color = "fang", mat = "smooth", mirror = true,
				taper = { 0.3, 0.4, axis = "-y" } },
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- heavy brow
			{ "box", { 1.5, 0.18, 0.2 }, on = "skull", face = "front", uv = { 0, 0.82 }, sink = 0.08, color = "stripe" },
			-- small round ears
			{ "box", { 0.45, 0.32, 0.34 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.7, 0.75, axis = "y" } },
			{ "box", { 0.24, 0.18, 0.08 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.04, color = "light", mirror = true },
		},
		ShinF = paws,
		ShinB = paws,
	},
}
