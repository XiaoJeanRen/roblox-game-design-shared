-- Wombat (v1, 2026-11-27, Opus batch): Quadruped template. A short, very stocky grey-brown block on short thick
-- legs, a wide square head sitting low on the front, a big flat dark nose pad across the muzzle, small round ears,
-- small eyes, pale claws, and no visible tail (no Tail bone).
local claws = {}
for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.13, 0.12, 0.22 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Wombat",
	scale = 0.9,
	palette = { base = "564232", light = "9A8470", nose = "1E1816", black = "120E0C", white = "FFFFFF", claw = "E8DCC8", hoof = "4A3C30" },
	body = { len = 3.2, w = 2.5, h = 2.0 },
	leg = { len = 0.55, thick = 0.85, depth = 0.9, hoofH = 0.3, out = 0.15, inset = 0.2 },
	neck = { len = 0.8, w = 1.8, d = 1.4, angle = 80, at = 0.05 },
	head = { w = 2.3, h = 1.6, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.6, h = 0.9, len = 0.45, v = -0.35, sink = 0.25 } },
	add = {
		Body = {
			{ "box", { 1.6, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "light" },
		},
		Head = {
			-- big flat nose pad covering most of the muzzle front
			{ "box", { 0.95, 0.42, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "light", name = "patch", mirror = true },
			{ "box", { 0.2, 0.2, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- small round ears
			{ "box", { 0.42, 0.36, 0.3 }, on = "skull", face = "top", uv = { 0.72, -0.4 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.24, 0.2, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "light", mirror = true },
		},
		LegF = claws,
		LegB = claws,
	},
}
