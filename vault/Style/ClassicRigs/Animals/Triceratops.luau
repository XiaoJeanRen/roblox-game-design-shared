-- Triceratops (v1, 2026-11-27, Opus batch): Quadruped template. Heavy olive body with a pale belly, short thick
-- legs with pale nails, big low head with a tall upright bony frill behind it (orange rim, dark spots), two long
-- ivory brow horns leaning forward, a short nose horn, dark smooth beak, thick stepped tail.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.26, 0.22, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "horn", mat = "smooth" })
end

local head = {
	-- frill: tall plate standing on the back of the skull top, orange rim plate behind it
	{ "box", { 4.2, 0.5, 2.5 }, on = "skull", face = "top", uv = { 0, -0.75 }, sink = 0.3, color = "base", name = "frill" },
	{ "box", { 4.7, 2.75, 0.2 }, on = "frill", face = "back", uv = { 0, 0.12 }, sink = 0.08, color = "rim", name = "rim" },
	-- brow horns: long, leaning forward
	{ "box", { 0.38, 0.38, 2.2 }, on = "skull", face = "top", uv = { 0.5, 0.25 }, sink = 0.35, rot = { -38, 0, 0 }, color = "horn", mat = "smooth", mirror = true },
	-- short nose horn on the muzzle top
	{ "box", { 0.36, 0.36, 0.7 }, on = "muzzle", face = "top", uv = { 0, 0.2 }, sink = 0.1, color = "horn", mat = "smooth" },
	-- beak on the muzzle front
	{ "box", { 1.1, 0.9, 0.5 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak" },
	-- eyes on the skull sides
	{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- nostril
	{ "box", { 0.2, 0.2, 0.1 }, on = "muzzle", face = "right", uv = { -0.5, 0.3 }, color = "black", mat = "smooth", mirror = true },
}
-- dark spots on the frill front
for _, p in { { -0.6, 0.45 }, { 0.6, 0.45 }, { -0.25, 0.7 }, { 0.25, 0.7 } } do
	table.insert(head, { "box", { 0.45, 0.45, 0.12 }, on = "frill", face = "front", uv = p, sink = 0.06, color = "dark", mat = "smooth" })
end

-- tail: thick base, two stepped boxes toward the tip (tail bottom face = far end)
local tail = {
	{ "box", { 0.75, 0.75, 1.3 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "base", name = "t2" },
	{ "box", { 0.45, 0.45, 0.9 }, on = "t2", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base" },
}

return {
	archetype = "Quadruped",
	name = "Triceratops",
	scale = 0.84,
	palette = { base = "55602F", dark = "333B1C", belly = "C2B07A", rim = "D0662A", horn = "EDE3C8", beak = "2B2620", black = "120F0D", white = "FFFFFF", hoof = "3E4622" },
	body = { len = 5.4, w = 3.0, h = 2.7, rump = true },
	leg = { len = 1.8, thick = 1.15, depth = 1.25, hoofH = 0.4 },
	neck = { len = 1.1, w = 2.2, d = 2.0, angle = 80, at = 0.05 },
	head = { w = 2.6, h = 2.3, len = 2.5, pitch = 12, up = 0.15, fwd = 0.4, muzzle = { w = 1.5, h = 1.2, len = 1.1, v = -0.25, sink = 0.3 } },
	tail = { len = 2.0, thick = 1.1, angle = 82, at = 0.3 },
	add = {
		Body = {
			{ "box", { 2.0, 4.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
		},
		Head = head,
		Tail = tail,
		LegF = nails,
		LegB = nails,
	},
}
