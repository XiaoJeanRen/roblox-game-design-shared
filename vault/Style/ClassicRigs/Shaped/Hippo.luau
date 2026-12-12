-- Hippo (shaped, 2026-11-28 rollout): Animals/Hippo.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a huge round purple-grey barrel on very short stumpy legs; an enormous square muzzle wider
-- than the head with a pink mouth line and pointed white tusk teeth; nostril bumps on the muzzle top and eye bumps
-- on the skull top (all in one line, the "submarine" face); tiny ears.
-- Joints and ends: graviportal stumps (one-piece columns, no visible knee), broad round feet with four blunt pale
-- toenails; neck as thick as
-- the head; short flat tail.
local toes = {}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	-- four broad blunt toenails on the round stump foot
	table.insert(toes, { "box", { 0.3, 0.22, 0.14 }, on = "hoof", face = "front", uv = { u, 0.35 }, sink = 0.08, color = "toe", mat = "smooth",
		taper = { 0.85, 0.85, axis = "-z" } })
end

local head = {
	-- mouth line and pink lip corners
	{ "box", { 2.7, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, color = "pink", mat = "smooth" },
	{ "box", { 1.0, 0.2, 0.1 }, on = "muzzle", face = "right", uv = { 0.35, -0.35 }, sink = 0.08, color = "pink", mat = "smooth", mirror = true },
	-- nostril bumps on top of the muzzle
	{ "box", { 0.55, 0.5, 0.32 }, on = "muzzle", face = "top", uv = { 0.42, 0.5 }, sink = 0.1, color = "base", name = "nose", mirror = true, bevel = 0.08,
		taper = { 0.75, 0.75, axis = "y" } },
	{ "box", { 0.22, 0.14, 0.08 }, on = "nose", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- eye bumps on top of the skull
	{ "box", { 0.62, 0.55, 0.55 }, on = "skull", face = "top", uv = { 0.55, 0.3 }, sink = 0.1, color = "base", name = "brow", mirror = true, bevel = 0.08,
		taper = { 0.8, 0.8, axis = "y" } },
	{ "box", { 0.34, 0.3, 0.1 }, on = "brow", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- tiny ears at the back corners
	{ "box", { 0.32, 0.26, 0.38 }, on = "skull", face = "top", uv = { 0.75, -0.7 }, sink = 0.08, color = "base", mirror = true,
		taper = { 0.6, 0.6, axis = "y" } },
}
-- tusk teeth standing up from the mouth line: big outer pair, small inner pair, pointed
for _, t in { { 0.72, 0.3, 0.55 }, { 0.3, 0.22, 0.35 } } do
	table.insert(head, { "box", { t[2], t[3], 0.2 }, on = "muzzle", face = "front", uv = { t[1], -0.3 + t[3] * 0.55 }, sink = 0.06, color = "tusk", mat = "smooth", mirror = true,
		taper = { 0.35, 0.6, axis = "y" } })
end

return {
	archetype = "Quadruped",
	name = "Hippo",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "5A4D58", belly = "967482", dark = "3E3140", pink = "E68A9E", tusk = "F4EEDC", black = "120D10", white = "FFFFFF",
		hoof = "4E3F4C", toe = "B8A0AC" },
	body = { len = 4.8, w = 3.3, h = 2.9, tuck = 0.92 },
	-- graviportal stumps (owner rule 2026-11-28): very short, thick ~0.48 x body width, near-straight columns, vertical
	-- one-piece column (no knee: on a stump this short a knee only lengthens the foot and the walk swing digs it in);
	-- the foot is then as wide as the leg + 0.14 but only as deep as `depth` + 0.14
	leg = { len = 0.8, thick = 1.6, depth = 1.2, hoofH = 0.35, out = 0.15, inset = 0.35,
		shape = { taper = 0.92, flare = 1.12, shoulder = 0.4, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.85 },
		hind = { thick = 1.0, depth = 1.0, lean = 0 } },
	neck = { len = 1.2, w = 2.7, d = 2.4, angle = 80, at = 0.05, inset = 0.03, taper = 0.95 },
	head = { w = 2.4, h = 1.6, len = 1.5, pitch = 0, up = 0.25, fwd = 0.25,
		muzzle = { w = 3.0, h = 1.8, len = 1.7, v = -0.15, sink = 0.2, taper = { 0.95, { 1, 0.85 } } } },
	tail = { len = 0.8, thick = 0.32, angle = 25, at = 0.3, segments = 2, curve = -6, taper = 0.55 },
	add = {
		Body = {
			-- pinker belly under the chest (front half: the belly rises at the rear)
			{ "box", { 2.2, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.35 }, sink = 0.07, color = "belly" },
			-- rounded top: a narrower block on the back, chamfered and tapered
			{ "box", { 2.7, 3.9, 0.45 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.1, color = "base", bevel = 0.14,
				taper = { 0.85, 0.9, axis = "y" } },
		},
		Head = head,
		LegF = toes,
		LegB = toes,
	},
}
