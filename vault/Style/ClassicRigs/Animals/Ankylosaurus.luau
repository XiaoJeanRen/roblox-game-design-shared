-- Ankylosaurus (v1, 2026-11-27, Opus batch): Quadruped template. Very wide, very low tank: tan skin under a wide
-- dark-brown armour shell that overhangs the body, rows of pale bony bumps on the shell, pale side spikes along both
-- edges, short thick legs, wide flat head with small corner horns and a dark beak, long tail ending in a big club.
local body, tail = {}, {}

-- armour shell over the body top, wider than the body
table.insert(body, { "box", { 4.3, 4.6, 0.6 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.1, color = "shell", name = "shell" })
table.insert(body, { "box", { 3.2, 3.4, 0.35 }, on = "shell", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "shell2" })
-- bony bumps: staggered rows on the lower shell rim and on the top step
for row = 0, 4 do
	local v = -0.8 + row * 0.4
	for _, u in { -0.85, 0.85 } do
		table.insert(body, { "box", { 0.5, 0.5, 0.32 }, on = "shell", face = "top", uv = { u, v + ((u > 0) and 0.1 or -0.1) }, sink = 0.05, color = "bump", mat = "smooth" })
	end
end
for row = 0, 3 do
	local v = -0.72 + row * 0.48
	local us = (row % 2 == 0) and { -0.55, 0, 0.55 } or { -0.28, 0.28 }
	for _, u in us do
		table.insert(body, { "box", { 0.5, 0.5, 0.32 }, on = "shell2", face = "top", uv = { u, v }, sink = 0.05, color = "bump", mat = "smooth" })
	end
end
-- side spikes along the shell edge (diamonds seen from the top)
for _, u in { -0.7, -0.2, 0.3, 0.75 } do
	table.insert(body, { "box", { 0.75, 0.4, 0.75 }, on = "shell", face = "right", uv = { u, 0 }, sink = 0.375, rot = { 0, 45, 0 }, color = "bump", mat = "smooth", mirror = true })
end
table.insert(body, { "box", { 2.6, 3.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- tail: back face up, bottom face is the far end; club at the end
for _, v in { 0.5, 0.0, -0.5 } do
	table.insert(tail, { "box", { 0.34, 0.3, 0.26 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.05, color = "bump", mat = "smooth" })
end
table.insert(tail, { "box", { 1.6, 0.9, 1.2 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "bump", mat = "smooth", name = "club" })
table.insert(tail, { "box", { 0.5, 0.5, 0.4 }, on = "club", face = "right", uv = { 0, 0 }, sink = 0.1, color = "bump", mirror = true })

local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.22, 0.18, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "bump", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Ankylosaurus",
	scale = 1.0,
	palette = { base = "9A8058", shell = "4E3A26", bump = "D8C9A0", belly = "C9B48A", beak = "2A2018", black = "120F0D", white = "FFFFFF", hoof = "6E5A3C" },
	body = { len = 5.0, w = 3.8, h = 1.5, color = "shell" },
	leg = { len = 1.0, thick = 0.95, depth = 1.0, hoofH = 0.35, out = 0.15, color = "base" },
	neck = { len = 0.9, w = 1.7, d = 1.1, angle = 90, at = 0.0, color = "base" },
	head = { w = 2.2, h = 1.1, len = 1.5, color = "base", pitch = 0, up = 0.05, fwd = 0.3, muzzle = { w = 1.5, h = 0.55, len = 0.5, v = -0.2, sink = 0.2, color = "beak" } },
	tail = { len = 3.0, thick = 0.75, angle = 94, at = 0.25 },
	add = {
		Body = body,
		Head = {
			-- small horns at the back corners of the flat skull, pointing out and back
			{ "box", { 0.3, 0.3, 0.5 }, on = "skull", face = "right", uv = { -0.65, 0.5 }, sink = 0.1, color = "bump", mat = "smooth", mirror = true },
			{ "box", { 0.28, 0.28, 0.4 }, on = "skull", face = "right", uv = { -0.65, -0.45 }, sink = 0.1, color = "bump", mat = "smooth", mirror = true },
			-- armour cap on the head
			{ "box", { 1.8, 1.0, 0.2 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "shell" },
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.65, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Tail = tail,
		LegF = nails,
		LegB = nails,
	},
}
