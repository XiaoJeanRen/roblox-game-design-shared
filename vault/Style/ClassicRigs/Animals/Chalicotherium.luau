-- Chalicotherium (v1, 2026-11-27, Opus batch): Quadruped template with knees. Extinct clawed browser: long
-- horse-like head, back that slopes steeply from a tall shoulder block (stacked blocks) down to low hips, thick
-- front legs with big curved smooth claws, short crouched hind legs, grey-brown coat with darker rump stripes.
local body = {
	{ "box", { 1.9, 1.5, 1.3 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "base", name = "shoulder" },
	{ "box", { 1.8, 0.8, 0.9 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "mid" },
	{ "box", { 0.3, 0.7, 0.7 }, on = "shoulder", face = "top", uv = { 0, 0.1 }, sink = 0.3, rot = { 45, 0, 0 }, color = "dark" },
}
-- faint darker vertical stripes on the rump (back of the body side)
for _, u in { -0.85, -0.6, -0.35 } do
	table.insert(body, { "box", { 0.14, 1.0, 0.14 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.07, color = "dark", mirror = true })
end
-- big curved claws on the front feet: a block forward plus a down-hooked tip
local claws = {}
for i, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.2, 0.22, 0.5 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth", name = "claw" .. i })
	table.insert(claws, { "box", { 0.18, 0.2, 0.15 }, on = "claw" .. i, face = "bottom", uv = { 0, 0.6 }, sink = 0.02, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Chalicotherium",
	scale = 1.0,
	palette = { base = "5A4A3A", dark = "362A20", claw = "C4B89C", black = "120E0A", white = "FFFFFF", hoof = "3A3028", nose = "2A221B" },
	body = { len = 3.8, w = 2.0, h = 1.6, chest = true },
	leg = { len = 2.0, thick = 0.8, knee = true, hoofH = 0.4, hind = { thick = 1.0, depth = 1.2, lean = 22 } },
	neck = { len = 1.6, w = 1.2, d = 1.3, angle = 40, at = 0.7 },
	head = { w = 1.3, h = 1.3, len = 1.8, pitch = 20, up = 0.2, fwd = 0.3, muzzle = { w = 1.0, h = 0.9, len = 1.1, v = -0.25, sink = 0.3 } },
	tail = { len = 0.7, thick = 0.3, angle = 25, at = 0.3 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.22, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, color = "nose", mat = "smooth", mirror = true },
			{ "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- horse-like upright ears
			{ "box", { 0.3, 0.25, 0.55 }, on = "skull", face = "top", uv = { 0.55, -0.6 }, sink = 0.1, color = "base", mirror = true },
		},
		ShinF = claws,
	},
}
