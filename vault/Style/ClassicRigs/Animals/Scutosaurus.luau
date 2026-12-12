-- Scutosaurus (v1, 2026-11-27, Opus batch): Quadruped template. Squat barrel-bodied Permian reptile: a wide deep
-- body on short thick legs tucked under it, a broad flat head with bony cheek horns and a bumpy snout, rows of
-- smooth bony studs along the back, a short tail. No shell and no tail club (Ankylosaurus): the bare barrel body
-- with separate studs and the wide flat cheek-horned head carry the read.
local head = {
	{ "box", { 0.34, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.62, 0.45 }, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.2, 0.2, 0.1 }, on = "eye", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "front", uv = { -0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- nostrils and mouth line
	{ "box", { 0.14, 0.12, 0.1 }, on = "muzzle", face = "front", uv = { 0.45, 0.4 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	-- bony cheek horns sticking out and down from the skull sides
	{ "box", { 0.38, 0.38, 0.6 }, on = "skull", face = "right", uv = { -0.2, -0.35 }, sink = 0.12, rot = { 0, 0, -25 }, color = "bone", mat = "smooth", mirror = true },
	{ "box", { 0.28, 0.28, 0.42 }, on = "skull", face = "right", uv = { 0.45, -0.5 }, sink = 0.1, rot = { 0, 0, -25 }, color = "bone", mat = "smooth", mirror = true },
	-- bumpy snout and brow knobs
	{ "box", { 0.24, 0.24, 0.2 }, on = "muzzle", face = "top", uv = { 0.35, 0.1 }, sink = 0.06, color = "bone", mat = "smooth", mirror = true },
	{ "box", { 0.22, 0.22, 0.18 }, on = "muzzle", face = "top", uv = { 0, 0.55 }, sink = 0.05, color = "bone", mat = "smooth" },
	{ "box", { 0.26, 0.26, 0.2 }, on = "skull", face = "top", uv = { 0.55, 0.5 }, sink = 0.07, color = "bone", mat = "smooth", mirror = true },
}

-- rows of bony studs on the back (top face: v = forward), middle row staggered
local body = {
	{ "box", { 1.8, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
}
for _, row in { { u = -0.5, off = 0 }, { u = 0, off = 0.17 }, { u = 0.5, off = 0 } } do
	for _, v in { -0.68, -0.34, 0, 0.34, 0.68 } do
		local vv = v + row.off
		if vv < 0.8 then
			table.insert(body, { "box", { 0.32, 0.32, 0.26 }, on = "body", face = "top", uv = { row.u, vv }, sink = 0.08, color = "bone", mat = "smooth" })
		end
	end
end
-- a row of side studs along each flank
for _, u in { -0.5, 0, 0.5 } do
	table.insert(body, { "box", { 0.28, 0.28, 0.2 }, on = "body", face = "right", uv = { u, 0.55 }, sink = 0.07, color = "bone", mat = "smooth", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Scutosaurus",
	scale = 0.85,
	palette = { base = "4A4A36", belly = "7E7A60", bone = "B0A684", pale = "E8E0C8", black = "100E0A", white = "F4F0E6", hoof = "2A2A1E" },
	body = { len = 3.8, w = 2.7, h = 2.1, rump = true },
	leg = { len = 1.0, thick = 0.8, depth = 0.85, hoofH = 0.3, out = -0.08, inset = 0.35, hind = { thick = 1.05, depth = 1.1, lean = 0 } },
	neck = { len = 0.9, w = 1.5, d = 1.3, angle = 75, at = 0.15 },
	head = { w = 2.0, h = 0.95, len = 1.3, pitch = 5, up = 0.2, fwd = 0.3, muzzle = { w = 1.4, h = 0.7, len = 0.55, v = -0.2, sink = 0.3 } },
	tail = { len = 1.4, thick = 0.55, angle = 80, at = 0.25 },
	add = { Body = body, Head = head },
}
