-- Moose (v1, 2026-11-27, Opus batch): Quadruped template with knees. Tall dark-brown bull moose: long pale knee
-- legs, big shoulder hump, short thick neck, long droopy muzzle with an overhanging nose, throat bell, huge flat
-- palmate antlers out to the sides with short tines on the rim, stubby tail.
local head = {
	-- overhanging upper lip / nose
	{ "box", { 1.25, 0.55, 0.35 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "base", name = "lip" },
	{ "box", { 0.24, 0.2, 0.08 }, on = "lip", face = "front", uv = { 0.5, 0.1 }, color = "black", mat = "smooth", mirror = true },
	-- eyes on the sides of the head, high and forward
	{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "right", uv = { 0.55, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0.45, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- throat bell
	{ "box", { 0.45, 0.6, 0.9 }, on = "skull", face = "bottom", uv = { 0, -0.2 }, sink = 0.1, color = "dark" },
	-- ears out to the sides
	{ "box", { 0.35, 0.45, 0.6 }, on = "skull", face = "right", uv = { -0.6, 0.6 }, sink = 0.1, rot = { 0, 0, 25 }, color = "base", mirror = true },
	-- antlers: a short beam, then a wide flat palm tilted up and out, tines on its outer rim
	{ "box", { 0.4, 0.4, 0.5 }, on = "skull", face = "top", uv = { 0.55, -0.4 }, sink = 0.1, color = "antler", mat = "smooth", name = "beam", mirror = true },
	{ "box", { 1.7, 0.24, 1.7 }, on = "beam", face = "right", uv = { 0, 0.4 }, sink = 0.1, rot = { 0, 0, 14 }, color = "antler", mat = "smooth", name = "palm", mirror = true },
}
for _, u in { -0.75, -0.25, 0.25, 0.75 } do
	table.insert(head, { "box", { 0.22, 0.24, 0.45 }, on = "palm", face = "right", uv = { u, 0 }, sink = 0.05, color = "antler", mat = "smooth", mirror = true })
end
for _, u in { -0.6, 0.6 } do
	table.insert(head, { "box", { 0.22, 0.4, 0.24 }, on = "palm", face = "top", uv = { 0.8, u }, sink = 0.05, color = "antler", mat = "smooth", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Moose",
	scale = 0.95,
	palette = { base = "3E2414", dark = "24140A", leg = "8C6E50", antler = "D3BE91", black = "120D0A", white = "FFFFFF", hoof = "241C16" },
	body = { len = 4.6, w = 2.3, h = 2.4 },
	leg = { len = 3.1, thick = 0.78, knee = true, color = "leg", hoofH = 0.4, hind = { thick = 1.1, depth = 1.3, lean = 12 } },
	neck = { len = 1.7, w = 1.5, d = 1.6, angle = 55, at = 0.25 },
	head = { w = 1.6, h = 1.5, len = 1.6, pitch = 25, up = 0.2, fwd = 0.3, muzzle = { w = 1.35, h = 1.25, len = 1.5, v = -0.15, sink = 0.25 } },
	tail = { len = 0.6, thick = 0.4, angle = 120, at = 0.3 },
	add = {
		Body = {
			-- shoulder hump
			{ "box", { 1.9, 1.5, 0.75 }, on = "body", face = "top", uv = { 0, 0.4 }, sink = 0.1, color = "base" },
			{ "box", { 1.4, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "dark" },
		},
		Head = head,
	},
}
