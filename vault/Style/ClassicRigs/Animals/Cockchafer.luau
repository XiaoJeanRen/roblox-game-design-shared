-- Cockchafer (v1, 2026-11-27): Flyer template, May bug in flight. Chunky dark brown beetle, rust-brown hard wing
-- cases lifted up and out at an angle (static raw boxes in add.Body), pale flight wings spread under them (the Wing
-- bone, so they flap), fan-shaped feelers (three small plates per side), white diamond marks along the body sides,
-- a pointed rust abdomen tip and three pairs of hanging legs.
local body = {
	-- hard wing cases, lifted up and out
	{ "box", { 0.8, 0.16, 1.75 }, { 0.62, 0.66, 0.15 }, "rust", rel = "body", rot = { 0, 0, 35 } },
	{ "box", { 0.8, 0.16, 1.75 }, { -0.62, 0.66, 0.15 }, "rust", rel = "body", rot = { 0, 0, -35 } },
}
-- white marks along the body sides
for _, u in { -0.05, -0.45, -0.85 } do
	table.insert(body, { "box", { 0.24, 0.24, 0.1 }, on = "body", face = "right", uv = { u, -0.35 }, sink = 0.05, spin = 45, color = "white", mirror = true })
end
-- three pairs of hanging legs
for _, v in { 0.55, 0.1, -0.35 } do
	table.insert(body, { "box", { 0.12, 0.12, 0.6 }, on = "body", face = "bottom", uv = { 0.6, v }, sink = 0.05, color = "leg", mat = "smooth", mirror = true })
end

local head = {
	-- eyes: pale ring, black pupil, glint
	{ "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.3 }, sink = 0.05, color = "cream", mat = "smooth", name = "ring", mirror = true },
	{ "box", { 0.14, 0.14, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.05, 0.05, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
}
-- fan feelers: a short stalk and three plates spread like a fan, per side
for _, sx in { 1, -1 } do
	table.insert(head, { "box", { 0.07, 0.07, 0.4 }, { sx * 0.25, -0.15, -0.45 }, "leg", rel = "skull", mat = "smooth" })
	for _, a in { -40, 0, 40 } do
		local r = math.rad(a * sx + sx * 25)
		table.insert(head, { "box", { 0.06, 0.38, 0.14 }, { sx * 0.25 + math.sin(r) * 0.2, -0.15 + math.cos(r) * 0.2, -0.62 }, "leg", rel = "skull",
			rot = { 0, 0, -(a * sx + sx * 25) }, mat = "smooth" })
	end
end

return {
	archetype = "Flyer",
	name = "Cockchafer",
	scale = 0.9,
	palette = { base = "2A1E18", rust = "8E4E24", wing = "DCCDAA", leg = "6A4024", white = "F4F0E6", cream = "E6D8B8", black = "0C0A08" },
	body = { len = 2.2, w = 1.4, h = 1.0, float = 2.8 },
	head = { len = 0.6, w = 0.9, h = 0.7, up = 0.05 },
	wing = { span = 2.4, chord = 1.1, t = 0.08, at = 0.5, v = 0.7, color = "wing" },
	tail = { len = 0.7, w = 0.6, t = 0.4, up = -0.1, color = "rust" },
	add = { Body = body, Head = head },
}
