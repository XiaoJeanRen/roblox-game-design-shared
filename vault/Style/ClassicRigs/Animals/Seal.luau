-- Seal (v1, 2026-11-27): Swimmer template, up-down swim. Grey torpedo body with dark spots and a pale belly, round
-- dog-like head on a short neck line with big dark eyes facing forward, a pale muzzle with a black nose and pale
-- whisker rods, front flippers as the side fins, the two hind flippers together as the level forked fluke.
local body = {}
local spots = {
	{ "right", { 0.6, 0.4 } }, { "right", { 0.15, -0.1 } }, { "right", { -0.35, 0.45 } }, { "right", { -0.7, 0.0 } },
	{ "left", { 0.5, 0.1 } }, { "left", { 0.0, 0.5 } }, { "left", { -0.5, -0.05 } }, { "left", { -0.75, 0.5 } },
	{ "top", { 0.4, 0.5 } }, { "top", { -0.45, 0.1 } }, { "top", { 0.3, -0.4 } }, { "top", { -0.2, -0.75 } },
}
for i, s in spots do
	local size = (i % 2 == 0) and 0.24 or 0.32
	table.insert(body, { "box", { size, size, 0.12 }, on = "body", face = s[1], uv = s[2], sink = 0.06, color = "spot" })
end
local head = {
	-- big dark eyes on the front of the round head
	{ "box", { 0.42, 0.46, 0.09 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "front", uv = { 0.35, 0.45 }, color = "shine", mat = "smooth", mirror = true },
	{ "box", { 0.3, 0.2, 0.12 }, on = "snout", face = "front", uv = { 0, 0.5 }, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.08, 0.09 }, on = "snout", face = "front", uv = { 0, -0.45 }, color = "black", mat = "smooth" },
	{ "box", { 1.0, 0.8, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" },
}
-- whiskers: short pale rods sticking out of the muzzle sides, splayed
for _, w in { { 0.15, 20 }, { -0.25, -15 } } do
	table.insert(head, { "box", { 0.05, 0.05, 0.45 }, on = "snout", face = "right", uv = { 0.45, w[1] }, sink = 0.04, rot = { w[2], 0, 0 }, color = "whisker", mat = "smooth", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Seal",
	scale = 0.85,
	swim = "updown",
	palette = { base = "564F48", spot = "2A2622", belly = "B3A999", muzzle = "7E766C", flipper = "47423D", whisker = "EFEAE0", black = "0B0A09", shine = "FFFFFF" },
	body = { len = 3.4, w = 1.8, h = 1.7, float = 1.0, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.3, w = 1.6, h = 1.5, up = 0.18,
		snout = { len = 0.5, w = 0.9, h = 0.6, v = -0.4, sink = 0.3, color = "muzzle" } },
	tail = { len = 1.2, w = 1.3, h = 1.1, up = -0.05, seg2 = { len = 0.6, w = 0.8, h = 0.6 } },
	fluke = { span = 1.9, len = 1.0, t = 0.2, level = true, fork = 25, color = "flipper" },
	fin = { len = 0.9, w = 0.6, t = 0.2, at = 0.25, v = -0.7, droop = 40, sweep = 25, color = "flipper" },
	add = { Body = body, Head = head },
}
