-- Styracosaurus (v1, 2026-11-27, Opus batch): Quadruped template. Heavy green-brown horned dinosaur with one very
-- long ivory nose horn, no brow horns, an orange neck frill whose upper edge carries six long spikes fanning out,
-- short cheek spikes, a dark beak and a pale belly.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.24, 0.2, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "horn", mat = "smooth" })
end

local head = {
	-- frill: orange plate standing on the back of the skull, darker rim plate behind it
	{ "box", { 3.0, 0.45, 1.9 }, on = "skull", face = "top", uv = { 0, -0.75 }, sink = 0.3, color = "frill", name = "frill" },
	{ "box", { 3.4, 2.1, 0.2 }, on = "frill", face = "back", uv = { 0, 0.1 }, sink = 0.08, color = "rim", name = "rim" },
	-- one very long nose horn
	{ "box", { 0.42, 0.42, 1.9 }, on = "muzzle", face = "top", uv = { 0, 0.15 }, sink = 0.2, rot = { -18, 0, 0 }, color = "horn", mat = "smooth" },
	-- small bumps over the eyes (no brow horns)
	{ "box", { 0.4, 0.4, 0.22 }, on = "skull", face = "top", uv = { 0.5, 0.35 }, sink = 0.08, color = "base", mirror = true },
	-- short cheek spikes
	{ "box", { 0.26, 0.26, 0.6 }, on = "skull", face = "right", uv = { 0.35, -0.55 }, sink = 0.12, color = "horn", mat = "smooth", mirror = true },
	-- beak
	{ "box", { 1.0, 0.85, 0.45 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "beak", mat = "smooth" },
	-- eyes on the skull sides
	{ "box", { 0.38, 0.38, 0.1 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.18, 0.18, 0.1 }, on = "muzzle", face = "right", uv = { -0.5, 0.3 }, color = "black", mat = "smooth", mirror = true },
}
-- six long spikes on the frill's upper edge, fanning outward
for _, s in { { -0.82, 55 }, { -0.5, 32 }, { -0.17, 10 }, { 0.17, -10 }, { 0.5, -32 }, { 0.82, -55 } } do
	table.insert(head, { "box", { 0.3, 0.3, 1.6 }, on = "rim", face = "top", uv = { s[1], 0 }, sink = 0.45, rot = { 0, 0, s[2] }, color = "horn", mat = "smooth" })
end
-- dark spots on the frill front
for _, p in { { -0.55, 0.5 }, { 0.55, 0.5 } } do
	table.insert(head, { "box", { 0.4, 0.4, 0.12 }, on = "frill", face = "front", uv = p, sink = 0.06, color = "dark", mat = "smooth" })
end

local tail = {
	{ "box", { 0.7, 0.7, 1.2 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "base", name = "t2" },
	{ "box", { 0.42, 0.42, 0.8 }, on = "t2", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base" },
}

return {
	archetype = "Quadruped",
	name = "Styracosaurus",
	scale = 0.82,
	palette = { base = "4A4428", dark = "2A2616", belly = "B8A878", frill = "A8481C", rim = "7E3414", horn = "E6DAB8", beak = "2B2620", black = "120F0D", white = "FFFFFF", hoof = "36321E" },
	body = { len = 5.0, w = 2.8, h = 2.5, rump = true },
	leg = { len = 1.7, thick = 1.05, depth = 1.15, hoofH = 0.38 },
	neck = { len = 1.1, w = 2.0, d = 1.9, angle = 80, at = 0.05 },
	head = { w = 2.4, h = 2.1, len = 2.2, pitch = 12, up = 0.15, fwd = 0.4, muzzle = { w = 1.4, h = 1.1, len = 1.1, v = -0.25, sink = 0.3 } },
	tail = { len = 2.0, thick = 1.0, angle = 82, at = 0.3 },
	add = {
		Body = {
			{ "box", { 1.8, 3.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
		},
		Head = head,
		Tail = tail,
		LegF = nails,
		LegB = nails,
	},
}
