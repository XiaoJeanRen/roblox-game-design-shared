-- Springbok (v1, 2026-11-27, Opus batch): Quadruped template with knees. Small antelope: tan back, white belly,
-- bold dark brown band along each side, white face with a brown eye-to-mouth stripe, short lyre horns that rise
-- and curve inward at the tips.
local head = {
	-- white face plate on the skull front and a white muzzle
	{ "box", { 0.8, 0.6, 0.14 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white", name = "face" },
	{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
	-- eye on a pale patch, glint
	{ "box", { 0.3, 0.34, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.2 }, sink = 0.06, color = "white", name = "ring", mirror = true },
	{ "box", { 0.2, 0.24, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- brown stripe from eye to mouth corner
	{ "box", { 0.6, 0.14, 0.14 }, on = "skull", face = "right", uv = { 0.1, -0.3 }, sink = 0.08, color = "band", mirror = true },
	-- ears angled out
	{ "box", { 0.26, 0.34, 0.6 }, on = "skull", face = "right", uv = { -0.5, 0.6 }, sink = 0.1, rot = { 0, 0, 40 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.16, 0.22, 0.12 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.06, color = "white", mirror = true },
}
-- short horns: rise, then the upper rings tilt inward toward each other
local prev = nil
for i = 1, 6 do
	local ring = (i % 2 == 1)
	local thick = ring and 0.24 or 0.17
	if i == 6 then thick = 0.13 end
	local p = { "box", { thick, thick, ring and 0.16 or 0.2 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i >= 4 then p.rot = { 0, 0, 28 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.3, -0.25 }, 0.1, { 30, 0, -20 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Springbok",
	scale = 0.75,
	palette = { base = "9C6C3A", white = "F6F0E4", band = "3E2414", horn = "1E1814", ridge = "4A3C30", black = "100C0A", nose = "2A1E18", hoof = "2A221C" },
	body = { len = 3.2, w = 1.4, h = 1.5 },
	leg = { len = 2.2, thick = 0.44, knee = true, hoofH = 0.3, hind = { thick = 1.15, depth = 1.35, lean = 10 } },
	neck = { len = 1.4, w = 0.8, d = 0.9, angle = 25, at = 0.25 },
	head = { w = 0.95, h = 0.9, len = 1.1, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.66, h = 0.54, len = 0.5, v = -0.25, sink = 0.3 } },
	tail = { len = 0.5, thick = 0.2, angle = 25, at = 0.3, color = "band" },
	add = {
		Body = {
			-- bold dark brown band, white lower flank, white belly, white rump
			{ "box", { 2.8, 0.42, 0.14 }, on = "body", face = "right", uv = { 0, -0.3 }, sink = 0.07, color = "band", mirror = true },
			{ "box", { 2.6, 0.3, 0.12 }, on = "body", face = "right", uv = { 0, -0.75 }, sink = 0.06, color = "white", mirror = true },
			{ "box", { 1.0, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
			{ "box", { 0.9, 1.0, 0.14 }, on = "body", face = "back", uv = { 0, -0.1 }, sink = 0.07, color = "white" },
		},
		Neck = {
			{ "box", { 0.5, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.5 }, sink = 0.07, color = "white" },
		},
		Head = head,
	},
}
