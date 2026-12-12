-- Hyena (v1, 2026-11-27, Opus batch): Quadruped template with knees. Spotted hyena: sloping back (tall shoulder
-- block over a short low body, crouched hind legs leaning forward), sandy coat with solid dark spots, dark muzzle,
-- big round ears with dark insides, a scruffy dark mane of spikes from the head down over the shoulders, short tail
-- with a bushy dark tuft.
local body = {
	{ "box", { 1.5, 1.4, 0.8 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base", name = "shoulder" },
	{ "box", { 1.4, 1.0, 0.35 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "mid" },
}
-- scruffy mane: spikes along the shoulder and mid-back tops
for _, s in { { "shoulder", 0.45, 0.27 }, { "shoulder", -0.4, 0.29 }, { "mid", 0.2, 0.27 } } do
	table.insert(body, { "box", { 0.24, 0.7, 0.7 }, on = s[1], face = "top", uv = { 0, s[2] }, sink = s[3] + 0.08, rot = { 45, 0, 0 }, color = "mane" })
end
-- solid dark spots on the sides
for _, uv in { { -0.6, 0.3 }, { -0.15, 0.45 }, { 0.3, 0.25 }, { -0.4, -0.3 }, { 0.1, -0.2 }, { 0.6, -0.35 } } do
	table.insert(body, { "box", { 0.3, 0.3, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "dark", mirror = true })
end
for _, uv in { { -0.3, 0.2 }, { 0.4, -0.2 } } do
	table.insert(body, { "box", { 0.3, 0.3, 0.14 }, on = "shoulder", face = "right", uv = uv, sink = 0.07, color = "dark", mirror = true })
end
local legSpots = {
	{ "box", { 0.2, 0.2, 0.1 }, on = "leg", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Hyena",
	scale = 0.9,
	palette = { base = "A07A42", dark = "2A2018", mane = "3E2E1E", black = "100C08", white = "FFFFFF", ear = "3A2C20", hoof = "2A2018" },
	body = { len = 3.6, w = 1.7, h = 1.4, chest = true },
	leg = { len = 1.9, thick = 0.6, knee = true, hoofH = 0.35, hind = { thick = 1.1, depth = 1.3, lean = 18 } },
	neck = { len = 1.4, w = 1.2, d = 1.3, angle = 50, at = 0.45 },
	head = { w = 1.5, h = 1.35, len = 1.4, pitch = 10, up = 0.15, fwd = 0.3, muzzle = { w = 0.9, h = 0.75, len = 0.8, v = -0.3, sink = 0.3, color = "dark" } },
	tail = { len = 1.0, thick = 0.3, angle = 25, at = 0.3, tuft = { thick = 0.5, len = 0.6, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.26, 0.55, 0.55 }, on = "neck", face = "back", uv = { 0, 0.3 }, sink = 0.27, rot = { 45, 0, 0 }, color = "mane" },
			{ "box", { 0.26, 0.55, 0.55 }, on = "neck", face = "back", uv = { 0, -0.4 }, sink = 0.29, rot = { 45, 0, 0 }, color = "mane" },
			{ "box", { 0.3, 0.3, 0.12 }, on = "neck", face = "right", uv = { 0, 0 }, sink = 0.05, color = "dark", mirror = true },
		},
		Head = {
			{ "box", { 0.4, 0.28, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- big round ears, dark inside
			{ "box", { 0.72, 0.2, 0.72 }, on = "skull", face = "top", uv = { 0.55, -0.35 }, sink = 0.12, color = "base", name = "ear", mirror = true },
			{ "box", { 0.46, 0.46, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.02, color = "ear", mirror = true },
			-- mane tuft on the head top
			{ "box", { 0.22, 0.45, 0.45 }, on = "skull", face = "top", uv = { 0, -0.4 }, sink = 0.22, rot = { 45, 0, 0 }, color = "mane" },
			-- dark spots on the cheeks
			{ "box", { 0.2, 0.2, 0.1 }, on = "skull", face = "right", uv = { -0.3, 0.1 }, sink = 0.04, color = "dark", mirror = true },
		},
		LegF = legSpots,
		LegB = legSpots,
	},
}
