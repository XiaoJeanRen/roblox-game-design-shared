-- Macrauchenia (v1, 2026-11-27, Opus batch): Quadruped template. Extinct camel-like animal on long legs with a long
-- upright neck, a short drooping trunk on the nose, three-toed feet, a sandy body with wide pale vertical stripes
-- on the flanks, small ears and a short tufted tail.
local head = {
	-- short drooping trunk
	{ "box", { 0.34, 0.32, 0.7 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.15, rot = { -45, 0, 0 }, color = "base", name = "trunk" },
	{ "box", { 0.28, 0.28, 0.12 }, on = "trunk", face = "front", uv = { 0, 0 }, sink = 0.05, color = "dark", mat = "smooth" },
	-- eyes on the skull sides
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "right", uv = { -0.15, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- small ears
	{ "box", { 0.22, 0.16, 0.34 }, on = "skull", face = "top", uv = { 0.6, -0.6 }, sink = 0.05, color = "base", mirror = true },
	-- pale chin
	{ "box", { 0.4, 0.5, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "pale" },
}

-- wide pale vertical stripes on the flanks (u = forward on side faces)
local body = {}
for _, u in { -0.7, -0.25, 0.2, 0.65 } do
	table.insert(body, { "box", { 0.5, 1.05, 0.14 }, on = "body", face = "right", uv = { u, 0.05 }, sink = 0.07, color = "pale", mirror = true })
end

-- three toes on each foot
local toes = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(toes, { "box", { 0.16, 0.18, 0.16 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "toe", mat = "smooth" })
end

local tail = {
	{ "box", { 0.33, 0.3, 0.33 }, { 0, -0.45, 0 }, "dark", rel = "tail" },
}

return {
	archetype = "Quadruped",
	name = "Macrauchenia",
	scale = 0.85,
	palette = { base = "86643A", pale = "E2D0A8", dark = "3A2A1A", toe = "2E241A", black = "121010", white = "FFFFFF", hoof = "6A5030" },
	body = { len = 3.6, w = 1.6, h = 1.6 },
	leg = { len = 2.6, thick = 0.5, depth = 0.55, hoofH = 0.3, out = 0.06 },
	neck = { len = 2.4, w = 0.75, d = 0.8, angle = 20, at = 0.3 },
	head = { w = 0.85, h = 0.75, len = 1.0, pitch = 10, up = 0.15, fwd = 0.3, muzzle = { w = 0.6, h = 0.5, len = 0.4, v = -0.2, sink = 0.15 } },
	tail = { len = 0.9, thick = 0.25, angle = 25, at = 0.3 },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		LegF = toes,
		LegB = toes,
	},
}
