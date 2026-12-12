-- SabreTooth (v1, 2026-11-27, Opus batch): Quadruped template. Prehistoric cat built front-heavy: a 1-stud
-- shoulder block on the body top makes the shoulders clearly higher than the hips, thick front legs and slimmer
-- hind legs, a big square head with a cream muzzle and two very long white smooth sabre fangs hanging below the
-- jaw, small round ears, a short bobtail, and a tawny coat with faint brown stripes (no mane, no black stripes).
local body = {
	-- shoulder block over the front legs (top face: v = forward, third number = height)
	{ "box", { 2.2, 1.6, 1.0 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.1, color = "base", name = "hump" },
	{ "box", { 1.3, 3.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "light" },
}
-- faint short stripes on the hind half of the sides and across the hump (u = forward on side faces)
for _, u in { -0.15, 0.15, 0.45, 0.72 } do
	table.insert(body, { "box", { 0.2, 0.75, 0.14 }, on = "body", face = "right", uv = { u, 0.35 }, sink = 0.07, color = "stripe", mirror = true })
end
for _, v in { -0.3, 0.2 } do
	table.insert(body, { "box", { 1.6, 0.2, 0.14 }, on = "hump", face = "top", uv = { 0, v }, sink = 0.07, color = "stripe" })
end

return {
	archetype = "Quadruped",
	name = "SabreTooth",
	scale = 0.95,
	palette = { base = "9A6834", light = "E6D0AA", stripe = "7A4E22", nose = "3A2A22", fang = "FAF6EC", black = "15100C", white = "FFFFFF", hoof = "E6D0AA" },
	body = { len = 4.2, w = 2.3, h = 1.9 },
	leg = { len = 1.7, thick = 1.0, depth = 1.1, hoofH = 0.4, out = 0.12, hind = { thick = 0.85, depth = 0.95, lean = 8 } },
	neck = { len = 1.3, w = 1.7, d = 1.6, angle = 60, at = 0.45 },
	head = { w = 1.9, h = 1.6, len = 1.6, pitch = 5, up = 0.15, fwd = 0.35,
		muzzle = { w = 1.35, h = 0.85, len = 0.7, v = -0.4, sink = 0.3, color = "light" } },
	tail = { len = 1.15, thick = 0.5, angle = 120, at = 0.3, tuft = { thick = 0.56, len = 0.35, color = "stripe" } },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.5, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.55 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- two long sabre fangs hanging from the muzzle underside (bottom face: third number = hang length)
			{ "box", { 0.16, 0.22, 1.0 }, on = "muzzle", face = "bottom", uv = { 0.5, 0.7 }, sink = 0.05, color = "fang", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- heavy brow
			{ "box", { 1.5, 0.18, 0.2 }, on = "skull", face = "front", uv = { 0, 0.82 }, sink = 0.08, color = "stripe" },
			-- small round ears
			{ "box", { 0.45, 0.36, 0.34 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.1, color = "base", name = "ear", mirror = true },
			{ "box", { 0.26, 0.2, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "light", mirror = true },
		},
	},
}
