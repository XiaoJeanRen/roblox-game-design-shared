-- Helicoprion (v1, 2026-11-27): Swimmer template, side-to-side swim. Prehistoric shark-like fish, warm grey body
-- with a pale belly, gill slits, a tall dorsal wedge, a shark tail (long upper lobe, short lower lobe, built in
-- add.Tail2). The lower jaw (own bone) reaches past the blunt snout and carries the round "buzz-saw" tooth whorl:
-- an upright bone disc with white teeth round its rim and an inner ring, standing up in the mouth, clear from the side.
local jaw = {
	{ "cyl", { 1.3, 0.16 }, { 0, 0.45, -0.6 }, "whorl", rel = "jaw", axis = "x", name = "whorl" },
}
-- outer ring of teeth (upper and front part of the circle) and a smaller inner ring: the spiral
for _, a in { -20, 15, 50, 85, 120, 155, 190 } do
	local r = math.rad(a)
	table.insert(jaw, { "box", { 0.24, 0.2, 0.2 }, { 0, 0.45 + 0.65 * math.sin(r), -0.6 - 0.65 * math.cos(r) }, "tooth", rel = "jaw", rot = { 45 + a, 0, 0 }, mat = "smooth" })
end
for _, a in { 30, 100, 170 } do
	local r = math.rad(a)
	table.insert(jaw, { "box", { 0.2, 0.14, 0.14 }, { 0, 0.45 + 0.34 * math.sin(r), -0.6 - 0.34 * math.cos(r) }, "tooth", rel = "jaw", rot = { 45 + a, 0, 0 }, mat = "smooth" })
end
local head = {
	{ "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.45, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
	{ "box", { 1.12, 1.1, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" },
}
for _, u in { -0.45, -0.65, -0.85 } do
	table.insert(head, { "box", { 0.08, 0.5, 0.09 }, on = "skull", face = "right", uv = { u, -0.05 }, color = "gill", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Helicoprion",
	scale = 0.9,
	palette = { base = "5C5A54", belly = "CEC6B4", gill = "34322E", whorl = "6A5638", tooth = "F6F4EC", fin = "4C4A44", black = "111418", white = "F4F6F8" },
	body = { len = 4.2, w = 1.4, h = 1.6, float = 1.8, belly = { color = "belly", h = 0.4 } },
	head = { len = 1.6, w = 1.3, h = 1.3, up = 0.05,
		jaw = { len = 1.9, w = 1.0, h = 0.45, fwd = 0.55, color = "belly" } },
	tail = { len = 1.6, w = 0.9, h = 1.0, seg2 = { len = 0.8, w = 0.45, h = 0.5 } },
	fin = { len = 1.3, w = 0.6, t = 0.14, at = 0.15, v = -0.6, droop = 35, sweep = 35, color = "fin" },
	dorsal = { h = 1.1, len = 1.1, t = 0.18, at = 0.4, shape = "wedge", spin = 180, color = "fin" },
	add = {
		Head = head,
		Jaw = jaw,
		Tail2 = {
			-- shark tail: long upper lobe, short lower lobe
			{ "box", { 0.16, 2.0, 0.6 }, { 0, 0.8, 0.85 }, "fin", rel = "tail2", rot = { 48, 0, 0 }, name = "fluke" },
			{ "box", { 0.16, 1.0, 0.5 }, { 0, -0.45, 0.6 }, "fin", rel = "tail2", rot = { -40, 0, 0 } },
		},
	},
}
