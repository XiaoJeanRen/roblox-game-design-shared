-- Okapi (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Dark chocolate body, long neck held
-- forward, pale cream face with a dark nose, big dark ears, two short horn nubs, white legs with dark zebra bands
-- on the upper legs and white bands across the rump, thin tail with a dark tuft.
local body = {}
-- white rump stripes on the body sides (rear third; u is forward on side faces)
for i, v in { 0.55, 0.15, -0.25, -0.65 } do
	local w = 1.4 - i * 0.12
	table.insert(body, { "box", { w, 0.22, 0.14 }, on = "body", face = "right", uv = { (-1.85 + w / 2) / 2, v }, sink = 0.07, color = "white", mirror = true })
end
-- white bands across the back face
for _, v in { 0.4, -0.05, -0.5 } do
	table.insert(body, { "box", { 1.5, 0.22, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "white" })
end

local function bands(w, d)
	local t = {}
	for i = 0, 2 do
		table.insert(t, { "box", { w, 0.2, d }, { 0, 0.6 - i * 0.4, 0 }, "base", rel = "leg" })
	end
	return t
end

return {
	archetype = "Quadruped",
	name = "Okapi",
	scale = 0.9,
	palette = { base = "2A160C", white = "F2ECE0", face = "D2B48A", black = "120D0A", hoof = "2A2018", ear = "4A2A18" },
	body = { len = 4.0, w = 1.9, h = 1.8 },
	leg = { len = 2.4, thick = 0.68, depth = 0.8, color = "white", hoofH = 0.4, hind = { thick = 1.05, depth = 1.1, lean = 0 } },
	neck = { len = 2.3, w = 1.15, d = 1.25, angle = 40, at = 0.25 },
	head = { w = 1.4, h = 1.3, len = 1.6, pitch = 25, up = 0.2, fwd = 0.3, color = "face", muzzle = { w = 1.0, h = 0.85, len = 0.8, v = -0.2, sink = 0.3 } },
	tail = { len = 1.2, thick = 0.24, angle = 15, at = 0.3, tuft = { thick = 0.38, len = 0.45, color = "black" } },
	add = {
		Body = body,
		LegF = bands(0.8, 0.92),
		LegB = bands(0.84, 1.0),
		Head = {
			-- dark nose and forehead band
			{ "box", { 0.7, 0.4, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.9, 1.0, 0.14 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "base" },
			-- eyes
			{ "box", { 0.34, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- big ears out to the sides
			{ "box", { 0.3, 0.85, 1.0 }, on = "skull", face = "right", uv = { -0.4, 0.6 }, sink = 0.1, rot = { 0, 0, 30 }, color = "ear", name = "ear", mirror = true },
			{ "box", { 0.55, 0.6, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.07, color = "face", mirror = true },
			-- short horn nubs
			{ "box", { 0.24, 0.24, 0.45 }, on = "skull", face = "top", uv = { 0.45, -0.35 }, sink = 0.05, color = "ear", mat = "smooth", mirror = true },
		},
	},
}
