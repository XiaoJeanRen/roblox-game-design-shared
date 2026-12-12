-- Glyptodon (v1, 2026-11-27, Opus batch): Quadruped template. Prehistoric giant armadillo: a huge high round dome
-- shell (four stacked steps over the back plus deep side skirts) covered in raised pale bony tiles placed by loop,
-- dark skin, small head with an armoured skull cap, short thick legs and a thick armoured tail with dark rings.
local body, tail, claws = {}, {}, {}

-- dome: wide rim, then smaller steps stacked on top
local steps = { { "shell1", 4.2, 5.0, 0.9 }, { "shell2", 3.4, 4.2, 0.8 }, { "shell3", 2.4, 3.0, 0.65 }, { "shell4", 1.2, 1.8, 0.45 } }
for i, s in steps do
	table.insert(body, { "box", { s[2], s[3], s[4] }, on = (i == 1) and "body" or steps[i - 1][1], face = "top", uv = { 0, 0 }, sink = 0.1, color = "shell", name = s[1] })
end
-- deep side skirts down the flanks
table.insert(body, { "box", { 4.8, 2.0, 0.3 }, on = "body", face = "right", uv = { 0, 0.1 }, sink = 0.1, color = "shell", name = "skirt", mirror = true })

-- bony tiles: staggered grids on the skirts, the rim sides and the step tops
for r, v in { -0.55, 0.05, 0.6 } do
	local off = (r % 2 == 0) and 0.15 or 0
	for _, u in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.75 } do
		local uu = u + off
		if math.abs(uu) <= 0.8 then
			table.insert(body, { "box", { 0.45, 0.42, 0.14 }, on = "skirt", face = "right", uv = { uu, v }, sink = 0.05, color = "tile", mirror = true })
		end
	end
end
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(body, { "box", { 0.5, 0.4, 0.14 }, on = "shell1", face = "right", uv = { u, 0 }, sink = 0.05, color = "tile", mirror = true })
end
for _, st in { { "shell2", { -0.7, -0.25, 0.2, 0.65 }, { -0.6, 0, 0.6 } }, { "shell3", { -0.5, 0.1, 0.65 }, { -0.5, 0.5 } }, { "shell4", { -0.4, 0.4 }, { 0 } } } do
	for r, v in st[2] do
		for _, u in st[3] do
			local uu = (r % 2 == 0) and u * 0.6 or u
			table.insert(body, { "box", { 0.42, 0.42, 0.14 }, on = st[1], face = "top", uv = { uu, v }, sink = 0.05, color = "tile" })
		end
	end
end

-- armoured tail rings (tail local y runs along it)
for _, y in { -0.75, -0.15, 0.45 } do
	table.insert(tail, { "box", { 1.03, 0.22, 1.03 }, { 0, y, 0 }, "band", rel = "tail" })
end
for _, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.2, 0.18, 0.22 }, on = "hoof", face = "front", uv = { u, -0.25 }, sink = 0.05, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Glyptodon",
	scale = 1.3,
	palette = { base = "4A3A2E", shell = "86613C", tile = "B9925F", band = "4E3420", hoof = "2C221A", black = "0E0B09", white = "FFFFFF", claw = "EDE2CA" },
	body = { len = 4.6, w = 3.6, h = 2.4 },
	leg = { len = 0.9, thick = 1.05, depth = 1.1, hoofH = 0.35, out = 0.15, inset = 0.3 },
	neck = { len = 0.8, w = 1.3, d = 1.2, angle = 88, at = -0.15 },
	head = { w = 1.6, h = 1.3, len = 1.3, pitch = 8, up = 0.15, fwd = 0.35,
		muzzle = { w = 1.15, h = 0.8, len = 0.45, v = -0.3, sink = 0.2 } },
	tail = { len = 2.2, thick = 0.95, angle = 100, at = 0.25, color = "shell" },
	add = {
		Body = body,
		Head = {
			-- armoured skull cap with tiles
			{ "box", { 1.4, 1.0, 0.24 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.08, color = "shell", name = "cap" },
			{ "box", { 0.42, 0.36, 0.14 }, on = "cap", face = "top", uv = { -0.5, 0 }, sink = 0.05, color = "tile" },
			{ "box", { 0.42, 0.36, 0.14 }, on = "cap", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "tile" },
			{ "box", { 0.4, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.26, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
		},
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
