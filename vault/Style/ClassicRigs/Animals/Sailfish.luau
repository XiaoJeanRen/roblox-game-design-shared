-- Sailfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Sleek bright-blue back, silver belly, pale
-- vertical bars on the flanks, a long thin spear bill, a huge tall sail running along most of the back (dark blue
-- with rows of darker spots), a thin crescent tail on a narrow stalk. Differs from Swordfish by the long low-to-high
-- spotted sail (Swordfish: short tall wedge) and the brighter blue.
local body = {
	{ "box", { 0.2, 3.4, 2.2 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.06, color = "sail", name = "sail" },
}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	for _, v in { 0.55, 0.05, -0.45 } do
		table.insert(body, { "box", { 0.26, 0.26, 0.09 }, on = "sail", face = "right", uv = { u + (v > 0 and 0.1 or 0), v }, color = "spot", mirror = true })
	end
end
for _, u in { -0.6, -0.25, 0.1, 0.45 } do
	table.insert(body, { "box", { 0.14, 0.55, 0.09 }, on = "body", face = "right", uv = { u, 0.4 }, color = "bar", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Sailfish",
	scale = 0.85,
	palette = { base = "2A68C0", belly = "C8D0D8", sail = "1E3C8C", spot = "0C1638", bar = "8CC4EE", bill = "2C3440", fin = "1E3C8C", black = "111418", white = "F4F6F8" },
	body = { len = 4.0, w = 1.1, h = 1.5, float = 1.6, belly = { color = "belly", h = 0.45 } },
	head = { len = 1.4, w = 1.0, h = 1.3, up = 0.0,
		snout = { len = 0.4, w = 0.4, h = 0.35, v = -0.4, sink = 0.3, color = "belly" } },
	tail = { len = 1.4, w = 0.7, h = 0.8, seg2 = { len = 0.8, w = 0.35, h = 0.4 } },
	fin = { len = 1.1, w = 0.35, t = 0.12, at = 0.12, v = -0.5, droop = 40, sweep = 45, color = "fin" },
	add = {
		Body = body,
		Tail2 = {
			-- crescent tail: two thin lobes swept far back, plus a small hub
			{ "box", { 0.14, 2.2, 0.45 }, { 0, 0.75, 0.95 }, "fin", rel = "tail2", rot = { 52, 0, 0 }, name = "fluke" },
			{ "box", { 0.14, 2.2, 0.45 }, { 0, -0.75, 0.95 }, "fin", rel = "tail2", rot = { -52, 0, 0 } },
			{ "box", { 0.18, 0.5, 0.4 }, { 0, 0, 0.45 }, "fin", rel = "tail2" },
		},
		Head = {
			{ "box", { 0.18, 0.18, 2.6 }, on = "skull", face = "front", uv = { 0, 0.1 }, sink = 0.3, color = "bill", mat = "smooth", name = "bill" },
			{ "box", { 0.46, 0.46, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.28, 0.28, 0.08 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.9, 1.0, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" },
		},
	},
}
