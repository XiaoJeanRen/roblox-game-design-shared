-- Anglerfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Round dark body and a head bigger than it,
-- a huge underbite mouth (hinged Jaw bone) with long smooth needle teeth up from the jaw and down from the upper lip,
-- a lure stalk arching forward over the head with a neon glowing tip, tiny pale eyes, small fins and tail.
local head = {
	-- upper lip (template snout), dark mouth inside
	{ "box", { 2.2, 0.32, 0.06 }, on = "skull", face = "front", uv = { 0, -0.83 }, color = "mouth", mat = "smooth" },
	-- tiny pale eyes high on the head
	{ "box", { 0.28, 0.28, 0.09 }, on = "skull", face = "right", uv = { 0.45, 0.45 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", mirror = true },
	-- lure: stalk up from the skull, an arm forward, a drop down, a neon bulb
	{ "box", { 0.14, 0.14, 1.3 }, on = "skull", face = "top", uv = { 0, 0.2 }, sink = 0.05, color = "lure", mat = "smooth", name = "stalk" },
	{ "box", { 0.14, 0.14, 1.2 }, on = "stalk", face = "front", uv = { 0, 0.9 }, sink = 0.07, color = "lure", mat = "smooth", name = "arm" },
	{ "box", { 0.14, 0.14, 0.45 }, on = "arm", face = "bottom", uv = { 0, 0.88 }, sink = 0.07, color = "lure", mat = "smooth", name = "drop" },
	{ "box", { 0.44, 0.44, 0.44 }, on = "drop", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "glow", mat = "neon" },
}
-- upper needle teeth hanging from the underside of the upper lip
for i = -2, 2 do
	table.insert(head, { "box", { 0.12, 0.12, 0.6 }, on = "snout", face = "bottom", uv = { i * 0.42 + 0.1, 0.6 }, sink = 0.05, color = "tooth", mat = "smooth" })
end
-- lower needle teeth standing up along the front edge of the jaw, staggered against the upper row
local jaw = {}
for i = -2, 2 do
	table.insert(jaw, { "box", { 0.12, 0.12, 0.85 }, on = "jaw", face = "top", uv = { i * 0.4 - 0.1, 0.88 }, sink = 0.05, color = "tooth", mat = "smooth" })
end
for s = -1, 1, 2 do -- two more along each side of the jaw
	table.insert(jaw, { "box", { 0.12, 0.12, 0.5 }, on = "jaw", face = "top", uv = { s * 0.88, 0.45 }, sink = 0.05, color = "tooth", mat = "smooth" })
end
table.insert(jaw, { "box", { 1.8, 1.4, 0.1 }, on = "jaw", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "belly" })

return {
	archetype = "Swimmer",
	name = "Anglerfish",
	scale = 0.8,
	palette = { base = "2B2422", belly = "5C4B44", mouth = "8A1F28", tooth = "F2F0E6", eye = "D7E3DC", black = "0A0B0D",
		lure = "4A3C37", glow = "D6FF4F" },
	body = { len = 2.4, w = 2.2, h = 2.4, float = 1.3, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.8, w = 2.6, h = 2.3, up = 0.05,
		snout = { len = 0.6, w = 2.2, h = 0.6, v = -0.4, sink = 0.4 },
		jaw = { len = 2.0, w = 2.4, h = 0.95, fwd = 0.38 } },
	tail = { len = 0.9, w = 1.0, h = 1.1 },
	fluke = { span = 1.5, len = 0.7, t = 0.15, fork = 0 },
	fin = { len = 0.6, w = 0.5, t = 0.12, at = 0.3, v = -0.3, droop = 30, sweep = 30 },
	dorsal = { h = 0.45, len = 0.6, t = 0.15, at = 0.7 },
	add = { Head = head, Jaw = jaw },
}
