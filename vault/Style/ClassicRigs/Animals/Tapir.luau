-- Tapir (v1, 2026-11-27, Opus batch): Quadruped template. Malayan tapir: stocky black body, head and legs with a
-- white saddle wrapped round the back half, a heavy drooping head with a short trunk-like snout that hangs down at
-- the tip, round ears with white rims, small eyes and a stub tail.
local claws = {}
for _, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.22, 0.14, 0.18 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "toe", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Tapir",
	scale = 0.9,
	palette = { base = "2C2828", white = "F2F0EA", toe = "8A8078", hoof = "33302E", eye = "5A3A26", nose = "3E3A38" },
	body = { len = 4.0, w = 2.2, h = 2.0 },
	leg = { len = 1.15, thick = 0.85, depth = 0.9, hoofH = 0.3, out = 0.05, inset = 0.25 },
	neck = { len = 1.0, w = 1.5, d = 1.6, angle = 72, at = 0.15 },
	head = { w = 1.25, h = 1.1, len = 1.2, pitch = 20, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.7, h = 0.6, len = 1.35, v = -0.2, sink = 0.2 } },
	tail = { len = 0.6, thick = 0.4, angle = 30, at = 0.3 },
	add = {
		Body = {
			-- white saddle: a box wrapped round the back half of the body
			{ "box", { 2.28, 2.08, 2.34 }, { 0, 0, 0.85 }, "white", rel = "body" },
		},
		Head = {
			-- drooping trunk tip under the snout front, dark nose end
			{ "box", { 0.62, 0.36, 0.5 }, on = "muzzle", face = "bottom", uv = { 0, 0.62 }, sink = 0.08, color = "base", name = "trunk" },
			{ "box", { 0.5, 0.26, 0.12 }, on = "trunk", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- small eyes with a glint
			{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- round ears with white rims
			{ "box", { 0.5, 0.26, 0.5 }, on = "skull", face = "top", uv = { 0.6, -0.6 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.56, 0.32, 0.1 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.04, color = "white", mirror = true },
		},
		LegF = claws,
		LegB = claws,
	},
}
