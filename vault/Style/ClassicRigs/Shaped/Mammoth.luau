-- Mammoth (shaped, 2026-11-28 rollout): Animals/Mammoth.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a high domed head; a tall shoulder hump with the back falling steeply to a low rump; long
-- white tusks sweeping forward, down and then up and inward; a shaggy red-brown coat with dark hair skirts hanging
-- in locks along the flanks; small ears. Not the grey Elephant: colour, dome, hump, skirts, tusks, small ears.
-- Joints and ends: pillar legs, nearly straight, a small hind bend, round feet with three pale nails; very short neck,
-- head right on the chest; stepped trunk thinning to a dark tip (own bone); short tail with a dark tuft.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.36, 0.28, 0.12 }, on = "hoof", face = "front", uv = { u, 0.12 }, sink = 0.08, color = "tusk", mat = "smooth" })
end

local body = {
	-- shoulder hump, two stacked tapered blocks: steep in front, long slope toward the rump
	{ "box", { 2.7, 2.3, 1.1 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.12, color = "base", name = "hump", bevel = 0.14,
		taper = { 0.85, { 0.9, 0.35 }, axis = "y" } },
	{ "box", { 1.9, 1.3, 0.55 }, on = "hump", face = "top", uv = { 0, 0.3 }, sink = 0.1, color = "base", bevel = 0.12,
		taper = { 0.75, { 0.9, 0.3 }, axis = "y" } },
	-- dark hair skirt along each flank
	{ "box", { 4.5, 1.0, 0.2 }, on = "body", face = "right", uv = { 0, -0.72 }, sink = 0.05, color = "dark", mirror = true },
}
-- hair locks hanging from the skirt, pointed at the bottom
for _, u in { 0.65, 0.22, -0.22, -0.65 } do
	table.insert(body, { "box", { 0.85, 0.95, 0.2 }, on = "body", face = "right", uv = { u, -1.05 }, sink = 0.04, color = "dark", mirror = true,
		taper = { 1, 0.3, axis = "-y" } })
end

-- tusks: a chain of pieces along an arc in skull space (rel = "skull"): down and forward out of the face, then
-- sweeping forward and up, the tip turned back; out a little in the middle, in again at the tip.
-- rot = { a, 0, 0 }: the piece's +y points along (0, cos a, sin a); a = -90 is straight forward.
local tusks = {}
do
	local y, z = -0.85, -0.85
	for _, s in { { -150, 1.0, 0.8, 0.46 }, { -112, 1.0, 0.92, 0.42 }, { -72, 1.0, 1.0, 0.38 }, { -32, 0.85, 0.92, 0.34 }, { 12, 0.6, 0.78, 0.3 } } do
		local a, len, x, t = math.rad(s[1]), s[2], s[3], s[4]
		local ny, nz = y + math.cos(a) * len, z + math.sin(a) * len
		table.insert(tusks, { "box", { t, len + 0.3, t }, { x, (y + ny) / 2, (z + nz) / 2 }, "tusk", rel = "skull", rot = { s[1], 0, 0 }, mat = "smooth", mirror = true,
			taper = (s[1] == 12) and { 0.35, 0.35, axis = "y" } or nil })
		y, z = ny, nz
	end
end

return {
	archetype = "Quadruped",
	name = "Mammoth",
	scale = 1.1,
	bevel = 0.14,
	palette = { base = "7E4220", dark = "3A1A0A", tusk = "F4EEDC", hoof = "2E1A0E", black = "100B08", white = "FFFFFF" },
	body = { len = 4.8, w = 3.2, h = 3.0, tuck = 0.9 },
	-- graviportal pillars (owner rule 2026-11-28): thick ~0.47 x body width, near-straight columns, vertical
	leg = { len = 2.3, thick = 1.5, depth = 1.45, hoofH = 0.45, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.3,
		shape = { taper = 0.9, flare = 1.12, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.85 },
		hind = { thick = 1.0, depth = 1.0, lean = 2, hock = 2 } },
	neck = { len = 1.1, w = 2.3, d = 2.1, angle = 72, at = 0.1, inset = 0.06, taper = 0.95 },
	head = { w = 2.6, h = 2.5, len = 2.0, pitch = 0, up = 0.2, fwd = 0.15 },
	tail = { len = 1.2, thick = 0.32, angle = 25, at = 0.3, segments = 2, curve = -6, taper = 0.7, tuft = { thick = 0.48, len = 0.45, color = "dark" } },
	add = {
		Body = body,
		Head = {
			tusks[1], tusks[2], tusks[3], tusks[4], tusks[5],
			-- high dome on the skull top
			{ "box", { 2.3, 1.7, 0.85 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.12, color = "base", name = "dome", bevel = 0.14,
				taper = { 0.65, 0.6, axis = "y" } },
			{ "box", { 1.2, 0.8, 0.45 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.1, color = "base", bevel = 0.1,
				taper = { 0.6, 0.6, axis = "y" } },
			-- small dark ears
			{ "box", { 0.7, 0.8, 0.25 }, on = "skull", face = "right", uv = { -0.45, 0.15 }, sink = 0.05, color = "dark", mirror = true,
				taper = { 1, { 1, 0.55 }, axis = "-y" } },
			-- eyes
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.16, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
		},
		ShinF = nails,
		ShinB = nails,
	},
	extraBones = {
		{ name = "Trunk", parent = "Head", pivot = { on = "skull", face = "front", uv = { 0, -0.3 } }, parts = {
			{ "box", { 1.1, 1.4, 0.9 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "base", name = "trunk1" },
			{ "box", { 0.96, 0.8, 1.2 }, on = "trunk1", face = "bottom", uv = { 0, 0.15 }, color = "base", name = "trunk2", taper = { 0.86, 0.86, axis = "-y" } },
			{ "box", { 0.82, 0.66, 1.3 }, on = "trunk2", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "trunk3", taper = { 0.8, 0.8, axis = "-y" } },
			{ "box", { 0.6, 0.48, 0.5 }, on = "trunk3", face = "front", uv = { 0, -0.62 }, sink = 0.2, color = "dark", name = "trunkTip", taper = { 0.8, 0.8, axis = "-z" } },
		} },
	},
}
