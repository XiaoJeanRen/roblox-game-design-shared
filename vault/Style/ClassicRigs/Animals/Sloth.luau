-- Sloth (v1, 2026-11-27, Opus batch): Quadruped template. Three-toed sloth on the ground: a low shaggy grey-brown
-- body with lighter fur tufts, long thick front legs (fur sleeves on the front legs, legs set wide), three long pale
-- claws on every front foot, a small round head with a pale face, dark eye stripes and a dark nose, almost no tail.
local head = {
	-- pale face disc, dark eye stripes on it, eyes on the stripes
	{ "box", { 0.78, 0.62, 0.12 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "face", name = "faceplate" },
	{ "box", { 0.3, 0.14, 0.1 }, on = "faceplate", face = "front", uv = { 0.5, 0.35 }, sink = 0.03, rot = { 0, 0, -12 }, color = "stripe", name = "stripe", mirror = true },
	{ "box", { 0.12, 0.12, 0.09 }, on = "stripe", face = "front", uv = { 0.2, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.2, 0.12, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
	-- shaggy crown
	{ "box", { 0.7, 0.5, 0.18 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.08, color = "tuft" },
}

local body = {
	{ "box", { 0.9, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "tuft" },
	-- shaggy fur tufts on the back and sides, staggered
	{ "box", { 0.7, 0.6, 0.2 }, on = "body", face = "top", uv = { 0.25, 0.25 }, sink = 0.08, color = "tuft" },
	{ "box", { 0.6, 0.7, 0.24 }, on = "body", face = "top", uv = { -0.25, -0.2 }, sink = 0.1, color = "tuft" },
	{ "box", { 0.5, 0.4, 0.14 }, on = "body", face = "right", uv = { 0.15, 0.2 }, sink = 0.06, color = "tuft", mirror = true },
	{ "box", { 0.5, 0.4, 0.16 }, on = "body", face = "right", uv = { -0.3, -0.1 }, sink = 0.08, color = "tuft", mirror = true },
}

-- front legs: fur sleeve over the upper leg, three long pale claws reaching forward from the foot
local legF = {
	{ "box", { 0.68, 0.8, 0.72 }, { 0, 0.3, 0 }, "base", rel = "leg" },
}
for i, u in { -0.32, 0, 0.32 } do
	table.insert(legF, { "box", { 0.09, 0.1, 0.55 + (i == 2 and 0.1 or 0) }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.05 + i * 0.01, color = "claw", mat = "smooth" })
end
local legB = {}
for i, u in { -0.3, 0.3 } do
	table.insert(legB, { "box", { 0.09, 0.1, 0.3 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.05 + i * 0.01, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Sloth",
	scale = 0.9,
	palette = { base = "6A5C4C", tuft = "8E7E68", face = "D6CCB4", stripe = "2E241C", claw = "E6DCC4", black = "120E0B", hoof = "4E4236" },
	body = { len = 2.6, w = 1.7, h = 1.3 },
	leg = { len = 1.3, thick = 0.56, depth = 0.6, hoofH = 0.25, out = 0.25 },
	neck = { len = 0.6, w = 0.8, d = 0.8, angle = 70, at = 0.3 },
	head = { w = 1.0, h = 0.9, len = 0.85, pitch = 0, up = 0.2, fwd = 0.2, muzzle = { w = 0.5, h = 0.4, len = 0.3, color = "face", v = -0.25, sink = 0.15 } },
	tail = { len = 0.3, thick = 0.3, angle = 30, at = 0.3 },
	add = { Body = body, Head = head, LegF = legF, LegB = legB },
}
