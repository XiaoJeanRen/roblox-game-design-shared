-- Manatee (v1, 2026-11-27): Swimmer template, up-down swim. Fat warm-grey barrel body, small head with a big blunt
-- paler muzzle covered in whisker dots (no tusks), tiny eyes, two short paddle flippers and one big round flat tail
-- paddle (a level plate plus a longer narrower plate to round its corners).
local head = {
	{ "box", { 0.22, 0.22, 0.09 }, on = "skull", face = "right", uv = { 0.4, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	-- nostrils on top of the muzzle
	{ "box", { 0.2, 0.14, 0.09 }, on = "snout", face = "top", uv = { 0.35, 0.6 }, color = "black", mat = "smooth", mirror = true },
	-- mouth line under the muzzle
	{ "box", { 0.8, 0.14, 0.09 }, on = "snout", face = "bottom", uv = { 0, 0.3 }, color = "mouth", mat = "smooth" },
}
-- whisker dots on the front of the muzzle (staggered rows)
for row = 0, 2 do
	for i = -2, 2 do
		local u = i * 0.34 + ((row % 2 == 1) and 0.17 or 0)
		if math.abs(u) < 0.8 then
			table.insert(head, { "box", { 0.09, 0.09, 0.09 }, on = "snout", face = "front", uv = { u, 0.5 - row * 0.4 }, color = "whisker", mat = "smooth" })
		end
	end
end
return {
	archetype = "Swimmer",
	name = "Manatee",
	scale = 0.85,
	swim = "updown",
	palette = { base = "564D43", muzzle = "7B6F60", dark = "3B342D", whisker = "2E2A26", black = "0E0C0A", shine = "FFFFFF", mouth = "3A322C" },
	body = { len = 4.4, w = 2.9, h = 2.5, float = 0.9 },
	head = { len = 1.3, w = 1.9, h = 1.7, up = -0.05,
		snout = { len = 0.7, w = 1.7, h = 1.2, v = -0.25, sink = 0.3, color = "muzzle" } },
	tail = { len = 1.4, w = 2.1, h = 1.5, up = 0.05 },
	fluke = { span = 2.6, len = 1.9, t = 0.3, level = true, fork = 0, color = "dark" },
	fin = { len = 1.3, w = 0.8, t = 0.22, at = 0.2, v = -0.6, droop = 40, sweep = 15, color = "dark" },
	add = {
		Head = head,
		Tail = {
			-- rounds the paddle: narrower, longer plate through the middle
			{ "box", { 1.7, 0.26, 2.6 }, { 0, 0, 0.3 }, "dark", rel = "fluke" },
		},
	},
}
