-- Impala (v1, 2026-11-27, Opus batch): Quadruped template with knees. Slim red-brown antelope, a paler fawn band
-- on the lower sides, white belly, long lyre-shaped ringed horns (out, back, then up and in), black stripes on the
-- rump and down each thigh, black ear tips, white tail underside.
local head = {
	{ "box", { 0.4, 0.24, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.56, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "white" },
	-- pale eye patch, dark eye, glint
	{ "box", { 0.36, 0.38, 0.12 }, on = "skull", face = "front", uv = { 0.56, 0.25 }, sink = 0.06, color = "white", name = "ring", mirror = true },
	{ "box", { 0.24, 0.26, 0.1 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- big ears angled out, black tip
	{ "box", { 0.3, 0.4, 0.7 }, on = "skull", face = "right", uv = { -0.45, 0.55 }, sink = 0.1, rot = { 0, 0, 30 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.34, 0.44, 0.16 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.06, color = "black", mirror = true },
}
-- long lyre horns: ringed segments, first leaning out and back, then curving up, last tipping in
local prev = nil
for i = 1, 11 do
	local ring = (i % 2 == 1)
	local thick = ring and 0.24 or 0.17
	if i >= 10 then thick = 0.13 end
	local p = { "box", { thick, thick, ring and 0.16 or 0.24 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i == 5 or i == 6 then p.rot = { -18, 0, 10 } end
		if i == 9 then p.rot = { -20, 0, 14 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.3, -0.25 }, 0.1, { 45, 0, -22 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Impala",
	scale = 0.82,
	palette = { base = "763A1C", fawn = "A87048", white = "F4EEE2", black = "120C08", horn = "2A221C", ridge = "4E4236", hoof = "241C16" },
	body = { len = 3.4, w = 1.35, h = 1.45 },
	leg = { len = 2.6, thick = 0.4, knee = true, hoofH = 0.3, hind = { thick = 1.12, depth = 1.3, lean = 12 } },
	neck = { len = 1.6, w = 0.7, d = 0.8, angle = 25, at = 0.25 },
	head = { w = 0.95, h = 0.9, len = 1.25, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.66, h = 0.56, len = 0.55, v = -0.25, sink = 0.3 } },
	tail = { len = 0.7, thick = 0.24, angle = 15, at = 0.3, color = "white" },
	add = {
		Body = {
			-- paler fawn lower sides, white belly
			{ "box", { 2.5, 0.5, 0.12 }, on = "body", face = "right", uv = { 0, -0.55 }, sink = 0.06, color = "fawn", mirror = true },
			{ "box", { 0.9, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
			-- white rump patch with black stripes on each side
			{ "box", { 0.7, 0.9, 0.14 }, on = "body", face = "back", uv = { 0, -0.15 }, sink = 0.07, color = "white" },
			{ "box", { 0.14, 1.0, 0.2 }, on = "body", face = "back", uv = { 0.55, -0.1 }, sink = 0.09, color = "black", mirror = true },
			-- black vertical stripe on each rear side (thigh line)
			{ "box", { 0.16, 1.0, 0.16 }, on = "body", face = "right", uv = { -0.85, 0.05 }, sink = 0.08, color = "black", mirror = true },
		},
		Neck = {
			{ "box", { 0.44, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.55 }, sink = 0.07, color = "white" },
		},
		Head = head,
	},
}
