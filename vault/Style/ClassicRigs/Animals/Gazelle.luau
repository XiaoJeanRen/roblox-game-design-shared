-- Gazelle (v1, 2026-11-27, Opus batch): Quadruped template with knees. Thomson's gazelle: small and slight, sandy
-- back, bold black band along each side above a white lower flank and belly, white rump framed by black edges,
-- busy black tail, white eye rings with a dark cheek stripe, short ridged horns that sweep back then tip forward.
local head = {
	{ "box", { 0.34, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.5, 0.26, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	-- white eye patch, black eye on it, glint
	{ "box", { 0.34, 0.4, 0.12 }, on = "skull", face = "front", uv = { 0.58, 0.25 }, sink = 0.06, color = "white", name = "ring", mirror = true },
	{ "box", { 0.24, 0.28, 0.1 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- dark cheek stripe running from the eye down the side of the face
	{ "box", { 0.7, 0.16, 0.12 }, on = "skull", face = "right", uv = { -0.2, -0.15 }, sink = 0.06, rot = { 0, 0, 0 }, color = "stripe", mirror = true },
	-- ears angled out and up, white inside
	{ "box", { 0.26, 0.34, 0.6 }, on = "skull", face = "right", uv = { -0.5, 0.6 }, sink = 0.1, rot = { 0, 0, 35 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.16, 0.22, 0.12 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.06, color = "white", mirror = true },
}
-- short ridged horns: rings chained upward, tilted back, the last two tipped forward
local prev = nil
for i = 1, 7 do
	local ring = (i % 2 == 1)
	local thick = ring and 0.26 or 0.18
	if i == 7 then thick = 0.14 end
	local p = { "box", { thick, thick, ring and 0.16 or 0.2 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i >= 6 then p.rot = { -35, 0, 0 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.35, -0.2 }, 0.1, { 52, 0, -6 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Gazelle",
	scale = 0.7,
	palette = { base = "BD8746", white = "F6F0E4", stripe = "1A120C", horn = "2E2620", ridge = "5A4A3A", black = "100C0A", hoof = "2A221C" },
	body = { len = 3.0, w = 1.3, h = 1.4 },
	leg = { len = 2.3, thick = 0.42, knee = true, hoofH = 0.3, hind = { thick = 1.15, depth = 1.35, lean = 12 } },
	neck = { len = 1.5, w = 0.75, d = 0.85, angle = 22, at = 0.25 },
	head = { w = 1.0, h = 0.9, len = 1.15, pitch = 15, up = 0.15, fwd = 0.3, muzzle = { w = 0.7, h = 0.56, len = 0.5, v = -0.25, sink = 0.3 } },
	tail = { len = 0.6, thick = 0.22, angle = 20, at = 0.3, color = "black" },
	add = {
		Body = {
			-- bold black band, white lower flank, white belly
			{ "box", { 2.6, 0.36, 0.14 }, on = "body", face = "right", uv = { 0, -0.2 }, sink = 0.07, color = "stripe", mirror = true },
			{ "box", { 2.4, 0.34, 0.12 }, on = "body", face = "right", uv = { 0, -0.7 }, sink = 0.06, color = "white", mirror = true },
			{ "box", { 0.9, 2.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
			-- white rump with black edges
			{ "box", { 0.8, 1.0, 0.14 }, on = "body", face = "back", uv = { 0, -0.1 }, sink = 0.07, color = "white", name = "rumpw" },
			{ "box", { 0.12, 0.9, 0.18 }, on = "body", face = "back", uv = { 0.7, -0.1 }, sink = 0.09, color = "stripe", mirror = true },
		},
		Neck = {
			{ "box", { 0.46, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.55 }, sink = 0.07, color = "white" },
		},
		Head = head,
	},
}
