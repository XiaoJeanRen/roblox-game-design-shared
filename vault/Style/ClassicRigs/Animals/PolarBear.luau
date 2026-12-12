-- PolarBear (v1, 2026-11-27, Opus batch): Quadruped template. Not a recoloured Bear: long low body with high
-- hindquarters (no shoulder hump), long forward-reaching neck, small narrow head with a long muzzle and a big black
-- nose, tiny ears, cream-white fur with a warmer shade on the paws and belly, dark claws.
local claws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.16, 0.18, 0.16 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "PolarBear",
	scale = 1.0,
	palette = { base = "EADFBF", shade = "BBA270", black = "120D0A", white = "FFFFFF", claw = "3A332C", hoof = "D2C39C" },
	body = { len = 5.2, w = 2.4, h = 2.3, rump = true },
	leg = { len = 1.9, thick = 1.1, depth = 1.25, hoofH = 0.42 },
	neck = { len = 2.3, w = 1.5, d = 1.6, angle = 80, at = 0.05 },
	head = { w = 1.6, h = 1.35, len = 1.6, pitch = 15, up = 0.15, fwd = 0.3, muzzle = { w = 1.05, h = 0.8, len = 1.1, v = -0.3, sink = 0.3 } },
	tail = { len = 0.5, thick = 0.5, angle = 110, at = 0.3 },
	add = {
		Body = {
			-- high hindquarters
			{ "box", { 2.2, 1.8, 0.45 }, on = "body", face = "top", uv = { 0, -0.5 }, sink = 0.05, color = "base" },
			{ "box", { 1.5, 3.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "shade" },
		},
		Head = {
			{ "box", { 0.62, 0.4, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.46, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, color = "black", mat = "smooth" },
			{ "box", { 0.32, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- tiny round ears set far apart
			{ "box", { 0.45, 0.35, 0.35 }, on = "skull", face = "top", uv = { 0.72, -0.35 }, sink = 0.1, color = "base", name = "ear", mirror = true },
			{ "box", { 0.25, 0.2, 0.14 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "shade", mirror = true },
		},
		LegF = claws,
		LegB = claws,
	},
}
