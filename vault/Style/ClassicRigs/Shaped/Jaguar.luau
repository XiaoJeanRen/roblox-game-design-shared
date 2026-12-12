-- Jaguar (shaped, 2026-11-28 rollout; pattern v2 2026-11-28): Animals/Jaguar.luau with the shaping pass.
-- Quadruped template.
-- Species notes: stocky and heavy - short thick legs, front nearly straight with a slight brace, hind bent; broad
-- round paws; short thick neck under a very big broad head carried over the chest; wide blunt muzzle that only
-- narrows a little; deep barrel body with a shallow tuck; medium tail hanging low with dark rings.
-- Reads as itself by: the oversized head and blunt muzzle, the low heavy build on short legs, big open rosettes
-- with a dark centre dot (the leopard's are smaller and have none).
-- Pattern v2 (owner "Patterns v2": orderly, not messy): every rosette is built the same way - 4 short dark bars
-- set tangentially around a slightly-darker-than-base centre patch with a small dark centre dot, square to the
-- stud grid, no jitter, no missing bars - in 2 sizes (L 0.56 on back and upper flank, S 0.40 lower down and on the
-- haunch). Layout = a loose hex grid: rows follow the body length, step 0.8 studs, the lower flank row and the
-- back columns offset half a step, each piece nudged at most 0.1 stud. Solid spots (0.18 / 0.14) on head, neck
-- and legs in the same even rhythm; the pale belly stays clear.
-- Flat pattern (owner 2026-11-28): rosette patch and bars 0.03 proud, centre dot 0.05 (0.02 above the patch), spots 0.03. Plain patches (belly, chest, throat, chin) 0.03 too.
local body, head, legsF, legsB, shinF, shinB, tail = {}, {}, {}, {}, {}, {}, {}

local L, S = 0.56, 0.40
-- rosette centred at (cu, cv) in uv on a flat face whose half sizes are (hu, hv) studs
local function rosette(list, host, face, cu, cv, hu, hv, d, mirror)
	table.insert(list, { "box", { d * 0.5, d * 0.5, 0.08 }, on = host, face = face, uv = { cu, cv }, sink = 0.05, color = "inner", mirror = mirror })
	table.insert(list, { "box", { math.max(0.08, d * 0.2), math.max(0.08, d * 0.2), 0.11 }, on = host, face = face, uv = { cu, cv }, sink = 0.06,
		color = "dark", mirror = mirror })
	local r, bl, bw = 0.38 * d, d * 0.5, math.max(0.07, d * 0.17)
	for _, b in { { r, 0, bw, bl }, { -r, 0, bw, bl }, { 0, r, bl, bw }, { 0, -r, bl, bw } } do
		table.insert(list, { "box", { b[3], b[4], 0.08 }, on = host, face = face, uv = { cu + b[1] / hu, cv + b[2] / hv }, sink = 0.05, color = "dark", mirror = mirror })
	end
end
local function spot(list, host, face, u, v, d, t, sink, mirror)
	table.insert(list, { "box", { d, d * 0.62, t }, on = host, face = face, uv = { u, v }, sink = sink, color = "dark", mirror = mirror })
	if d >= 0.18 then
		table.insert(list, { "box", { d * 0.62, d, t }, on = host, face = face, uv = { u, v }, sink = sink, color = "dark", mirror = mirror })
	end
end

-- body sides (mirrored; flat face, u forward, half sizes 1.9 x 0.875). Positions in studs (forward, up) + nudge.
-- The thighs cover the lower half at forward -1.9..-0.6 and 0.45..1.7, so the lower row only runs between them;
-- the belly (rising to v -0.8) stays clear.
for _, s in {
	-- upper row, up 0.38: L
	{ -1.58, 0.38, L, 0.04, 0.03 }, { -0.80, 0.38, L, -0.06, -0.03 }, { 0.00, 0.38, L, 0.08, 0.02 }, { 0.80, 0.38, L, -0.05, -0.02 },
	{ 1.52, 0.38, L, 0.0, 0.03 },
	-- lower row, up -0.2, half a step back: S
	{ -0.40, -0.20, S, 0.05, -0.02 }, { 0.40, -0.20, S, -0.12, 0.02 },
} do
	rosette(body, "body", "right", (s[1] + s[4]) / 1.9, (s[2] + s[5]) / 0.875, 1.9, 0.875, s[3], true)
end
-- back (top face, half sizes 1.0 x 1.9, v forward): two columns half a step off the upper flank row; the neck
-- covers the top front
for i, f in { -1.20, -0.40, 0.40 } do
	for _, x in { -0.5, 0.5 } do
		rosette(body, "body", "top", x / 1.0, (f + (i % 2 == 0 and -0.05 or 0.05)) / 1.9, 1.0, 1.9, L, false)
	end
end
-- pale belly (front part of the underside) and chest; flat patches 0.08 thick, 0.03 proud, no bevel. The belly
-- rises toward the rear (tuck 0.8: 0.175 over the 3.8 length, 2.64 deg): the belly patch is tilted to match and
-- sunk by the rise at its centre (v 0.4: 0.175 * 0.3 = 0.0525)
table.insert(body, { "box", { 1.3, 1.9, 0.08 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.05 + 0.0525, rot = { -2.64, 0, 0 }, color = "pale" })
table.insert(body, { "box", { 1.1, 0.8, 0.08 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "pale" })

-- thighs' outer faces (flat: taper x = 1). Hind thigh face 1.29 deep x 1.62 long, front 1.23 x 1.58; the lower
-- end narrows front-to-back, so the lower pieces stay central. Haunch: one S rosette, then spots down the leg.
rosette(legsB, "leg", "right", 0.0, 0.45, 0.647, 0.81, S, nil)
spot(legsB, "leg", "right", 0.15, -0.15, 0.18, 0.08, 0.05)
spot(legsB, "leg", "right", -0.05, -0.6, 0.14, 0.08, 0.05)
spot(legsF, "leg", "right", 0.0, 0.4, 0.18, 0.08, 0.05)
spot(legsF, "leg", "right", 0.15, -0.15, 0.18, 0.08, 0.05)
spot(legsF, "leg", "right", -0.05, -0.6, 0.14, 0.08, 0.05)
-- solid spots on the shins (tapered 0.85: sink = 0.05 + half-width * 0.15 * (1 - v) / 2)
for _, s in { { 0.1, 0.4 }, { -0.1, -0.05 } } do
	spot(shinF, "shin", "right", s[1], s[2], 0.14, 0.08, 0.05 + 0.057 * (1 - s[2]) / 2)
	spot(shinB, "shin", "right", s[1], s[2], 0.14, 0.08, 0.05 + 0.06 * (1 - s[2]) / 2)
end
-- broad round paws (end-piece rules): one rounded block over the template's sharp hoof (too low for the bevel),
-- dark toe grooves on the lighter paw, three small dark claws (flat-bottomed wedges: no CSG) on the toe tips
for _, list in { shinF, shinB } do
	table.insert(list, { "box", { 0.98, 0.38, 1.04 }, { 0, 0.02, 0 }, "hoof", rel = "hoof", name = "paw", bevel = 0.08 })
	for _, u in { -0.333, 0.333 } do
		table.insert(list, { "box", { 0.045, 0.22, 0.07 }, on = "paw", face = "front", uv = { u, 0.15 }, sink = 0.035, color = "dark", mat = "smooth" })
		table.insert(list, { "box", { 0.045, 0.25, 0.07 }, on = "paw", face = "top", uv = { u, 0.72 }, sink = 0.035, color = "dark", mat = "smooth" })
	end
	for _, x in { -0.327, 0, 0.327 } do
		table.insert(list, { "wedge", { 0.14, 0.1, 0.15 }, { x, -0.135, -0.52 - 0.055 }, "dark", rel = "paw", mat = "smooth" })
	end
end


-- solid spots on the big head: forehead in two rows (top; ears at u 0.66, v -0.3) and one short row per cheek
for _, s in { { -0.4, 0.5 }, { 0.0, 0.5 }, { 0.4, 0.5 }, { -0.2, 0.05 }, { 0.2, 0.05 } } do
	spot(head, "skull", "top", s[1], s[2], 0.18, 0.08, 0.05)
end
for _, s in { { -0.4, 0.3 }, { 0.1, 0.3 }, { -0.15, -0.2 } } do
	spot(head, "skull", "right", s[1], s[2], 0.18, 0.08, 0.05, true)
end
-- broad nose low on the tapered muzzle, mouth line, chin
table.insert(head, { "box", { 0.46, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.1, 0.3, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "dark", mat = "smooth" })
table.insert(head, { "box", { 0.9, 0.5, 0.08 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "pale" }) -- flat chin (bottom face untapered)
table.insert(head, { "box", { 0.42, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.12, 0.28, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true })
-- small round ears set wide on the broad skull, dark backs
table.insert(head, { "box", { 0.46, 0.26, 0.38 }, on = "skull", face = "top", uv = { 0.66, -0.3 }, sink = 0.06, color = "base", name = "ear", mirror = true,
	taper = { 0.7, 0.75, axis = "y" } })
table.insert(head, { "box", { 0.3, 0.2, 0.08 }, on = "ear", face = "back", uv = { 0, -0.15 }, sink = 0.04, color = "dark", mirror = true })


-- neck: solid spots (tapered 0.88: sink = 0.07 + 0.6 * 0.12 * (v + 1) / 2)
-- pale throat, flat (0.03 proud): tilted 4.12 deg to lie parallel to the tapering front face, sunk by its depth at
-- the centre (0.6 * 0.12 * 0.45 = 0.032)
local neckDef = { { "box", { 0.8, 0.8, 0.08 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.082, rot = { 4.12, 0, 0 }, color = "pale" } }
for _, s in { { -0.15, -0.3 }, { 0.15, 0.35 } } do
	spot(neckDef, "neck", "right", s[1], s[2], 0.18, 0.08, 0.05 + 0.072 * (s[2] + 1) / 2, true)
end
for _, s in { { -0.3, 0.1 }, { 0.3, 0.1 } } do
	spot(neckDef, "neck", "back", s[1], s[2], 0.18, 0.08, 0.05 + 0.072 * (s[2] + 1) / 2)
end

-- tail chain (3 pieces 1.13 long; thickness 0.46 -> 0.43 -> 0.40 -> 0.37; local +y = base end): spots on the
-- base piece, a broken ring then a full ring on the middle piece, two closer rings and the dark tip at the end.
local function tw(piece, y)
	local base = 0.46 * 0.9283 ^ (piece - 1)
	local tip = base * 0.9283
	return tip + (base - tip) * (y + 0.567) / 1.133
end
for _, s in { { 1, 0.3, 0.15 }, { -1, 0.05, 0.13 }, { 1, -0.3, 0.12 } } do
	table.insert(tail, { "box", { 0.1, s[3], s[3] }, { s[1] * (tw(1, s[2]) / 2 - 0.02), s[2], 0 }, "dark", rel = "tail" })
end
table.insert(tail, { "box", { 0.14, 0.14, 0.1 }, { 0, -0.1, tw(1, -0.1) / 2 - 0.02 }, "dark", rel = "tail" })
for _, sx in { -1, 1 } do
	table.insert(tail, { "box", { 0.1, 0.13, 0.3 }, { sx * (tw(2, 0.3) / 2 - 0.02), 0.3, 0.04 * sx }, "dark", rel = "tail2" })
end
table.insert(tail, { "box", { tw(2, -0.25) + 0.06, 0.14, tw(2, -0.25) + 0.06 }, { 0, -0.25, 0 }, "dark", rel = "tail2" })
table.insert(tail, { "box", { tw(3, 0.22) + 0.06, 0.13, tw(3, 0.22) + 0.06 }, { 0, 0.22, 0 }, "dark", rel = "tail3" })
table.insert(tail, { "box", { tw(3, -0.12) + 0.06, 0.16, tw(3, -0.12) + 0.06 }, { 0, -0.12, 0 }, "dark", rel = "tail3" })

return {
	archetype = "Quadruped",
	name = "Jaguar",
	scale = 0.95,
	bevel = 0.12,
	palette = { base = "B06E1C", pale = "EADBB8", dark = "1E140C", inner = "955A16", black = "120C08", white = "FFFFFF",
		eye = "C9B02E", nose = "9E5448", hoof = "A87228" },
	body = { len = 3.8, w = 2.0, h = 1.75, tuck = 0.8 },
	leg = { len = 1.2, thick = 0.82, depth = 0.88, hoofH = 0.34, knee = true, kneeAt = 0.5, out = 0.14, inset = 0.4,
		shape = { taper = 0.62, flare = 1.4, shoulder = 0.5, lean = -5, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 14, hock = 16 } },
	neck = { len = 1.0, w = 1.2, d = 1.2, angle = 26, at = 0.28, inset = 0.08, taper = 0.88 },
	head = { w = 2.1, h = 1.6, len = 1.6, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 1.3, h = 0.78, len = 0.6, v = -0.4, sink = 0.3, color = "pale", taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 2.8, thick = 0.46, angle = 28, at = 0.3, segments = 3, curve = -12, taper = 0.8, tuft = { thick = 0.46, len = 0.45, color = "dark" } },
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
