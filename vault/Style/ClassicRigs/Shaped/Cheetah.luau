-- Cheetah (shaped, 2026-11-28 rollout; pattern v2 2026-11-28): Animals/Cheetah.luau with the shaping pass.
-- Quadruped template.
-- Species notes: greyhound build - very long thin legs, front nearly straight with a slight brace, hind bent
-- (long thigh forward, high hock back), small compact paws; deep narrow chest, belly rising sharply to a thin
-- waist; slim neck, small round head carried high over the chest; short muzzle narrowing to the nose; long thin
-- tail hanging low and flicking up at the tip, spots turning into black rings and a black tip.
-- Reads as itself by: black tear lines eye-to-mouth, the wasp waist on stilt legs, many small solid round spots
-- (not rosettes), the tiny head with small low ears.
-- Pattern v2 (owner "Patterns v2": orderly, not messy): solid round spots in 2 sizes (L 0.30 on back and upper
-- flanks, S 0.20 on lower flank, chest, neck, legs and face), each a "cross" of two boxes (pixel-round, no CSG),
-- turned by the same gentle +-10 deg. Layout = a loose hex grid: rows follow the body length, step 0.74 studs
-- along a row, rows 0.31 studs apart, every second row offset by half a step, each spot nudged by a small fixed
-- amount (at most ~15% of the step). Back columns continue the flank lattice over the edge. Pale belly clear.
-- Side and top faces of the tucked body are flat (taper x = 1, top = 1), so one sink fits all.
-- Flat pattern (owner 2026-11-28): spots 0.08 thick, 0.03 proud (sink adjusted per piece on tapered faces); tail rings 0.03. Plain patches (belly, chest, throat) and tear lines 0.03 proud too.
local body, head, legsF, legsB, shinF, shinB, tail = {}, {}, {}, {}, {}, {}, {}

local L, S = 0.30, 0.20
local function sp(i) return i % 2 == 0 and -10 or 10 end
-- one round spot: a cross of two boxes
local function spot(list, host, face, u, v, d, spin, o)
	o = o or {}
	local t, sink, col = o.t or 0.08, o.sink or 0.05, o.color or "dark"
	table.insert(list, { "box", { d, d * 0.62, t }, on = host, face = face, uv = { u, v }, sink = sink, spin = spin, color = col, mirror = o.mirror })
	table.insert(list, { "box", { d * 0.62, d, t }, on = host, face = face, uv = { u, v }, sink = sink, spin = spin, color = col, mirror = o.mirror })
end

-- body sides (mirrored; half sizes 2.0 x 0.675 studs, u forward). Grid in studs (forward, up) + nudge. The chest
-- covers forward > 1.16, the haunch covers forward < -1.16 below up -0.07, the belly rises at the rear.
for i, s in {
	-- upper row, up 0.32: L
	{ -1.60, 0.32, L, 0.06, 0.03 }, { -0.86, 0.32, L, -0.08, -0.03 }, { -0.12, 0.32, L, 0.10, 0.02 }, { 0.62, 0.32, L, -0.05, -0.02 },
	-- middle row, up 0.01, offset half a step: L
	{ -1.24, 0.01, L, 0.08, 0.04 }, { -0.50, 0.01, L, -0.06, -0.04 }, { 0.24, 0.01, L, 0.05, 0.03 }, { 0.98, 0.01, L, -0.10, 0.0 },
	-- lower row, up -0.28 (fades toward the belly): S
	{ -0.86, -0.28, S, 0.10, 0.02 }, { -0.12, -0.28, S, -0.07, -0.03 }, { 0.62, -0.28, S, 0.06, 0.02 },
} do
	spot(body, "body", "right", (s[1] + s[4]) / 2.0, (s[2] + s[5]) / 0.675, s[3], sp(i), { mirror = true })
end
-- back (top face, half sizes 0.65 x 2.0, v forward): two columns, offset half a step from the upper flank row
for i, f in { -1.24, -0.50, 0.24, 0.98 } do
	for _, x in { -0.27, 0.27 } do
		spot(body, "body", "top", x / 0.65, (f + (i % 2 == 0 and -0.05 or 0.05)) / 2.0, L, -sp(i))
	end
end
-- chest sides (mirrored): two small spots continuing the rows
for i, s in { { -0.30, 0.42 }, { 0.30, 0.05 } } do
	spot(body, "chest", "right", s[1], s[2], S, sp(i), { mirror = true })
end
-- pale belly on the front part of the underside, pale chest; flat patches 0.08 thick, 0.03 proud, no bevel.
-- The belly rises toward the rear (tuck 0.6: 0.27 over the 4.0 length, 3.86 deg), so the belly patch is tilted
-- to match and sunk by the rise at its centre (v 0.5: 0.27 * 0.25 = 0.0675)
table.insert(body, { "box", { 0.8, 1.6, 0.08 }, on = "body", face = "bottom", uv = { 0, 0.5 }, sink = 0.05 + 0.0675, rot = { -3.86, 0, 0 }, color = "pale" })
table.insert(body, { "box", { 0.8, 0.7, 0.08 }, on = "chest", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "pale" })

-- neck: tapered 0.85 both ways, so sink grows toward the head end: 0.07 + half-width * 0.15 * (v + 1) / 2
local neckDef = {
	-- pale throat, flat (0.03 proud): tilted 3.15 deg to lie parallel to the tapering front face, sunk by its
	-- depth at the centre (0.44 * 0.15 * 0.45 = 0.03)
	{ "box", { 0.5, 0.7, 0.08 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.08, rot = { 3.15, 0, 0 }, color = "pale" },
}
for i, s in { { -0.15, -0.35 }, { 0.15, 0.35 } } do
	spot(neckDef, "neck", "right", s[1], s[2], S, sp(i), { mirror = true, sink = 0.05 + 0.39 * 0.15 * (s[2] + 1) / 2 })
end
for i, s in { { -0.35, -0.2 }, { 0.35, -0.2 }, { 0.0, 0.45 } } do
	spot(neckDef, "neck", "back", s[1], s[2], S, sp(i), { sink = 0.05 + 0.44 * 0.15 * (s[2] + 1) / 2 })
end

-- thighs: outer side face (flat, taper x = 1); the lower end narrows front-to-back so spots stay central low down
for i, s in { { 0.05, 0.40 }, { -0.05, -0.15 } } do
	spot(legsF, "leg", "right", s[1], s[2], S, sp(i), { t = 0.08, sink = 0.05 })
end
for i, s in { { -0.10, 0.50, L }, { 0.20, 0.00, S }, { -0.05, -0.45, S } } do
	spot(legsB, "leg", "right", s[1], s[2], s[3], sp(i), { t = 0.08, sink = 0.05 })
end
-- shins: tapered 0.8 (x and z), so the side face leans in toward the foot: sink = 0.05 + 0.042 * (1 - v) / 2
spot(shinF, "shin", "right", 0.0, 0.35, S, 10, { t = 0.08, sink = 0.05 + 0.042 * (1 - 0.35) / 2 })
spot(shinB, "shin", "right", 0.0, 0.35, S, -10, { t = 0.08, sink = 0.05 + 0.044 * (1 - 0.35) / 2 })
-- paws (end-piece rules): one rounded block over the template's sharp hoof (too low to take the bevel), toe
-- grooves in dark on the lighter paw, three small dark claws (flat-bottomed wedges: no CSG) on the toe tips
for _, list in { shinF, shinB } do
	table.insert(list, { "box", { 0.655, 0.30, 0.715 }, { 0, 0.02, 0 }, "hoof", rel = "hoof", name = "paw", bevel = 0.07 })
	for _, u in { -0.333, 0.333 } do
		table.insert(list, { "box", { 0.035, 0.18, 0.06 }, on = "paw", face = "front", uv = { u, 0.15 }, sink = 0.03, color = "dark", mat = "smooth" })
		table.insert(list, { "box", { 0.035, 0.2, 0.06 }, on = "paw", face = "top", uv = { u, 0.7 }, sink = 0.03, color = "dark", mat = "smooth" })
	end
	for _, x in { -0.218, 0, 0.218 } do
		table.insert(list, { "wedge", { 0.1, 0.08, 0.13 }, { x, -0.105, -0.3575 - 0.045 }, "dark", rel = "paw", mat = "smooth" })
	end
end

-- tail chain (3 pieces 1.2 long; thickness 0.32 -> 0.29 -> 0.26 -> 0.24; local +y is the base end):
-- spots on the first two pieces, then rings that get closer and wider toward the black tip.
local function tw(piece, y) -- thickness of tail piece `piece` at local y
	local base = 0.32 * 0.9086 ^ (piece - 1)
	local tip = base * 0.9086
	return tip + (base - tip) * (y + 0.6) / 1.2
end
for _, s in { { "tail", 1, 1, 0.35 }, { "tail", 1, -1, 0.05 }, { "tail", 1, 1, -0.3 }, { "tail2", 2, -1, 0.35 }, { "tail2", 2, 1, 0.1 } } do
	local half = tw(s[2], s[4]) / 2
	table.insert(tail, { "box", { 0.1, 0.13, 0.12 }, { s[3] * (half - 0.02), s[4], 0 }, "dark", rel = s[1] })
end
for _, s in { { "tail", 1, 0.15, -1 }, { "tail", 1, -0.45, 1 }, { "tail2", 2, 0.25, 1 } } do
	local half = tw(s[2], s[3]) / 2
	table.insert(tail, { "box", { 0.12, 0.12, 0.1 }, { 0, s[3], s[4] * (half - 0.02) }, "dark", rel = s[1] })
end
table.insert(tail, { "box", { tw(2, -0.32) + 0.06, 0.12, tw(2, -0.32) + 0.06 }, { 0, -0.32, 0 }, "dark", rel = "tail2" })
table.insert(tail, { "box", { tw(3, 0.3) + 0.06, 0.13, tw(3, 0.3) + 0.06 }, { 0, 0.3, 0 }, "dark", rel = "tail3" })
table.insert(tail, { "box", { tw(3, -0.08) + 0.06, 0.16, tw(3, -0.08) + 0.06 }, { 0, -0.08, 0 }, "dark", rel = "tail3" })

-- face
table.insert(head, { "box", { 0.34, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.36 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.12, 0.2, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true })
-- tear lines: down the skull front beside the muzzle, then down the muzzle front to the mouth
-- (flat: 0.03 proud, so they now run out from under the eye instead of over it)
table.insert(head, { "box", { 0.09, 0.5, 0.09 }, on = "skull", face = "front", uv = { 0.66, -0.12 }, sink = 0.06, color = "dark", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.09, 0.3, 0.08 }, on = "muzzle", face = "front", uv = { 0.66, -0.25 }, sink = 0.05, color = "dark", mat = "smooth", mirror = true })
-- nose sits lower on the tapered muzzle front
table.insert(head, { "box", { 0.28, 0.18, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.22 }, sink = 0.06, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.07, 0.2, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "dark", mat = "smooth" })
-- small spots (S): forehead in two short rows (top, clear of the ears at v -0.35), one row on each cheek
for i, s in { { -0.30, 0.45 }, { 0.30, 0.45 }, { 0.00, 0.05 } } do
	spot(head, "skull", "top", s[1], s[2], S, sp(i), { t = 0.08, sink = 0.05 })
end
for i, s in { { -0.45, 0.30 }, { 0.05, 0.30 } } do
	spot(head, "skull", "right", s[1], s[2], S, sp(i), { t = 0.08, sink = 0.05, mirror = true })
end
-- small round ears set low and wide, dark backs
table.insert(head, { "box", { 0.36, 0.2, 0.32 }, on = "skull", face = "top", uv = { 0.62, -0.35 }, sink = 0.06, color = "base", name = "ear", mirror = true,
	taper = { 0.7, 0.75, axis = "y" } })
table.insert(head, { "box", { 0.22, 0.16, 0.08 }, on = "ear", face = "back", uv = { 0, -0.1 }, sink = 0.03, color = "dark", mirror = true })

return {
	archetype = "Quadruped",
	name = "Cheetah",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "DDA448", pale = "F4E8CC", dark = "18110C", black = "100B08", white = "FFFFFF", eye = "C9A23A", nose = "2A1E18", hoof = "C9923C" },
	body = { len = 4.0, w = 1.3, h = 1.35, chest = true, tuck = 0.6 },
	leg = { len = 2.3, thick = 0.48, depth = 0.55, hoofH = 0.26, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.3,
		shape = { taper = 0.55, flare = 1.4, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.8, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 16, hock = 19 } },
	neck = { len = 1.2, w = 0.78, d = 0.88, angle = 28, at = 0.28, inset = 0.08, taper = 0.85 },
	head = { w = 1.2, h = 1.0, len = 1.0, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 0.7, h = 0.5, len = 0.45, v = -0.45, sink = 0.3, color = "pale", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 3.0, thick = 0.32, angle = 12, at = 0.3, segments = 3, curve = -32, taper = 0.75, tuft = { thick = 0.3, len = 0.36, color = "dark" } },
	add = {
		Body = body,
		Neck = neckDef,
		Head = head,
		LegF = legsF,
		LegB = legsB,
		ShinF = shinF,
		ShinB = shinB,
		Tail = tail,
	},
}
