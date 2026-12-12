-- Alpaca (shaped, 2026-11-28 rollout): Animals/Alpaca.luau with the shaping pass. Quadruped template.
-- Joints and ends: short legs in thick wool almost to the feet (low knee), front straight, hind lightly bent, short
-- woolly shins on small dark two-toed pads (blunt slope, no pointed hoof); round body inside an even fleece coat;
-- upright woolly neck joined to a woolly head; small pale face mask with a short blunt muzzle, split lip; tall
-- banana ears woolly outside; puff tail.
-- Reads as itself: small, round and very fluffy in warm brown (unlike the tall cream llama): one continuous fleece
-- over body, neck, head (back, cheeks, top with the topknot) and legs down to the pads, with uneven staggered
-- clumps; only a small pale face shows.
-- Fix 2026-11-28 (owner: "a creature wearing a hat, bald back and sides"): cap-like head puff and brow band
-- removed; fleece shell + clump grid over the whole body and neck.
-- Fix 2 2026-11-28 (owner: "everything is bald except head top and body"): head, ears, legs and shins now wool;
-- pale face mask only; neck fleece reaches into the head; clump rows staggered with varied sizes.

-- size jitter (deterministic), so clumps are not a regular "chocolate bar"
local J = { 1.0, 0.86, 1.12, 0.93, 1.06, 0.9, 1.15, 0.97, 1.03, 0.88, 1.09 }
local k = 0
local function jit() k += 1; return J[(k - 1) % #J + 1] end
local n = 0
local function col() n += 1; return (n % 2 == 0) and "puff" or "wool" end

-- Body fleece: a shell a little larger than the body, with tapered chest and rump caps (body-local coords).
local SW, SH, SY = 2.36, 2.12, 0.1 -- shell width, height, centre height
local SL = 2.3 -- length of the straight middle part
local CAP = 0.5 -- length of the chest / rump caps
local KR, KC = 0.86, 0.88 -- rump / chest taper
local body = {
	{ "box", { SW, SH, SL }, { 0, SY, 0 }, "wool", rel = "body", name = "fleece", bevel = 0.14 },
	{ "box", { SW, SH, CAP }, { 0, SY, SL / 2 + CAP / 2 - 0.02 }, "wool", rel = "body", name = "rumpFleece", bevel = 0.14,
		taper = { KR, KR, axis = "z" } },
	{ "box", { SW, SH, CAP }, { 0, SY, -(SL / 2 + CAP / 2 - 0.02) }, "wool", rel = "body", name = "chestFleece", bevel = 0.14,
		taper = { KC, KC, axis = "-z" } },
}
local function clumpOn(list, host, face, uv, base, mirror)
	local a, b = jit(), jit()
	local th = base[3] * (0.9 + 0.1 * (k % 3))
	table.insert(list, { "box", { base[1] * a, base[2] * b, th }, on = host, face = face, uv = uv, sink = th * 0.47,
		color = col(), mirror = mirror, bevel = 0.1 })
end
local function clumpAt(size, at, rot, mirror)
	local a = jit()
	table.insert(body, { "box", { size[1] * a, size[2] * jit(), size[3] * a }, at, col(), rel = "body", rot = rot, mirror = mirror, bevel = 0.1 })
end
local CB = { 0.6, 0.58, 0.28 }
-- top of the middle part (u across, v forward): staggered rows
for _, row in {
	{ -0.66, { -0.62, 0.04, 0.66 } },
	{ -0.04, { -0.36, 0.34 } },
	{ 0.6, { -0.66, -0.02, 0.6 } },
} do
	for i, u in row[2] do clumpOn(body, "fleece", "top", { u, row[1] + ((i % 2 == 0) and 0.07 or -0.03) }, CB) end
end
-- both sides of the middle part (u forward, v up): staggered rows
for _, row in {
	{ 0.62, { -0.64, -0.02, 0.62 } },
	{ 0.06, { -0.34, 0.36 } },
	{ -0.58, { -0.6, 0.04, 0.66 } },
} do
	for i, u in row[2] do clumpOn(body, "fleece", "right", { u, row[1] + ((i % 2 == 0) and 0.06 or -0.02) }, CB, true) end
end
-- rump cap: end face, sloped top and sides
local zr = SL / 2 + CAP - 0.02 -- rump end face
local zrm = SL / 2 + CAP / 2 - 0.02
local topR = SY + SH / 2 * (1 - (1 - KR) * 0.5)
local sideR = SW / 2 * (1 - (1 - KR) * 0.5)
for _, p in { { -0.48, 0.64 }, { 0.52, 0.58 }, { -0.28, 0.08 }, { 0.3, 0.12 }, { -0.6, -0.4 }, { 0.05, -0.5 }, { 0.6, -0.36 } } do
	clumpAt({ 0.56, 0.56, 0.3 }, { p[1], p[2], zr }, nil)
end
clumpAt({ 0.62, 0.3, 0.56 }, { -0.42, topR, zrm }, { 16, 0, 0 })
clumpAt({ 0.56, 0.3, 0.56 }, { 0.48, topR, zrm }, { 16, 0, 0 })
clumpAt({ 0.3, 0.6, 0.56 }, { sideR, 0.56, zrm }, { 0, -14, 0 }, true)
clumpAt({ 0.3, 0.52, 0.56 }, { sideR, -0.12, zrm }, { 0, -14, 0 }, true)
-- chest cap: front face below the neck, sides
local zc = -(SL / 2 + CAP - 0.02)
local zcm = -(SL / 2 + CAP / 2 - 0.02)
local sideC = SW / 2 * (1 - (1 - KC) * 0.5)
for _, p in { { -0.58, 0.1 }, { 0.02, -0.06 }, { 0.54, 0.1 }, { -0.32, -0.54 }, { 0.36, -0.5 } } do
	clumpAt({ 0.56, 0.56, 0.3 }, { p[1], p[2], zc + ((p[2] < -0.3) and 0.06 or 0) }, nil)
end
clumpAt({ 0.3, 0.6, 0.56 }, { sideC, 0.64, zcm }, { 0, 14, 0 }, true)
clumpAt({ 0.3, 0.5, 0.56 }, { sideC, -0.1, zcm }, { 0, 14, 0 }, true)

-- Neck fleece: tapered shell round the neck reaching up into the head (neck-local, +y toward the head).
local NW, NL, ND, NY, NK = 1.42, 2.02, 1.46, 0.02, 0.86
local neck = {
	{ "box", { NW, NL, ND }, { 0, NY, 0 }, "wool", rel = "neck", name = "neckFleece", bevel = 0.14, taper = { NK, NK } },
}
local function ns(y) return 1 - (1 - NK) * ((y - NY) / NL + 0.5) end
for i, y in { -0.62, -0.12, 0.38, 0.8 } do
	local s = ns(y)
	local c1 = (i % 2 == 0) and "puff" or "wool"
	local c2 = (i % 2 == 0) and "wool" or "puff"
	local a, b = jit(), jit()
	local stag = (i % 2 == 0) and 0.12 or -0.1
	table.insert(neck, { "box", { 0.28, 0.54 * a, 0.6 * b }, { NW / 2 * s, y, stag }, c1, rel = "neck", mirror = true, bevel = 0.1 })
	if i < 4 then -- the top front sits under the chin
		table.insert(neck, { "box", { 0.6 * b, 0.54 * a, 0.28 }, { -stag, y + 0.1, -ND / 2 * s }, c2, rel = "neck", bevel = 0.1 })
	end
	table.insert(neck, { "box", { 0.62 * a, 0.52 * b, 0.28 }, { stag, y - 0.05, ND / 2 * s }, c1, rel = "neck", bevel = 0.1 })
end

-- Legs: wool all the way down to the small dark pads, a few uneven clumps on the outer side.
local legF, legB = {}, {}
clumpOn(legF, "leg", "right", { 0.12, -0.12 }, { 0.42, 0.4, 0.2 })
clumpOn(legF, "leg", "right", { -0.18, -0.6 }, { 0.38, 0.36, 0.2 })
clumpOn(legB, "leg", "right", { -0.14, -0.1 }, { 0.46, 0.42, 0.2 })
clumpOn(legB, "leg", "right", { 0.16, -0.58 }, { 0.4, 0.38, 0.2 })
local pad = {
	{ "box", { 0.07, 0.2, 0.14 }, on = "hoof", face = "front", uv = { 0, 0 }, sink = 0.1, color = "black", mat = "smooth" },
}

return {
	archetype = "Quadruped",
	name = "Alpaca",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "C49A6C", wool = "7C4A2A", puff = "8A5533", dark = "4E2E1A", black = "120D0A", white = "FFFFFF", hoof = "2E1E14", nose = "2A1A12" },
	body = { len = 2.8, w = 2.1, h = 2.0, color = "wool", tuck = 0.9 },
	leg = { len = 1.2, thick = 0.72, depth = 0.8, hoofH = 0.26, knee = true, kneeAt = 0.3, out = 0.02, inset = 0.22, color = "wool", shinColor = "puff",
		shape = { taper = 0.72, flare = 1.25, shoulder = 0.3, lean = -2, shinLean = 2, shinTaper = 0.85, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 7, hock = 8 } },
	neck = { len = 1.9, w = 1.2, d = 1.25, angle = 10, at = 0.3, inset = 0.03, taper = 0.85, color = "wool" },
	head = { w = 1.0, h = 0.9, len = 0.95, pitch = 0, color = "wool", up = 0.3, fwd = 0.3,
		muzzle = { w = 0.7, h = 0.52, len = 0.3, v = -0.42, sink = 0.15, color = "base", taper = { 0.86, { 1, 0.85 } } } },
	tail = { len = 0.8, thick = 0.6, angle = 125, at = 0.32, segments = 2, curve = 20, taper = 0.8, color = "puff" },
	add = {
		Body = body,
		Neck = neck,
		Head = {
			-- small pale face mask (eyes area) above the pale muzzle; everything else on the head is wool
			{ "box", { 0.86, 0.64, 0.12 }, on = "skull", face = "front", uv = { 0, 0.06 }, sink = 0.05, color = "base", name = "face" },
			-- small rounded topknot blending into the woolly crown
			{ "box", { 0.72, 0.7, 0.36 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.12, color = "wool", name = "topknot", bevel = 0.12 },
			{ "box", { 0.46, 0.44, 0.16 }, on = "topknot", face = "top", uv = { 0.06, -0.04 }, sink = 0.06, color = "puff", bevel = 0.06 },
			-- woolly cheeks framing the face, and the back of the head joined to the neck fleece
			{ "box", { 0.46, 0.5, 0.2 }, on = "skull", face = "right", uv = { 0.3, -0.18 }, sink = 0.09, color = "puff", mirror = true, bevel = 0.08 },
			{ "box", { 0.5, 0.44, 0.22 }, on = "skull", face = "right", uv = { -0.42, 0.34 }, sink = 0.1, color = "wool", mirror = true, bevel = 0.08 },
			{ "box", { 0.84, 0.62, 0.3 }, on = "skull", face = "back", uv = { 0, -0.34 }, sink = 0.12, color = "puff", bevel = 0.1 },
			{ "box", { 0.6, 0.4, 0.24 }, on = "skull", face = "back", uv = { 0.08, 0.42 }, sink = 0.11, color = "wool", bevel = 0.08 },
			-- blunt muzzle: dark nose and split lip
			{ "box", { 0.36, 0.16, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.42 }, sink = 0.06, color = "nose", mat = "smooth" },
			{ "box", { 0.08, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- big round black eyes with a glint, on the face mask
			{ "box", { 0.26, 0.28, 0.1 }, on = "face", face = "front", uv = { 0.64, 0.28 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- tall banana ears, woolly outside, tips curving back in
			{ "box", { 0.24, 0.2, 0.78 }, on = "skull", face = "top", uv = { 0.72, -0.35 }, sink = 0.1, rot = { 0, 0, -12 }, color = "wool", name = "ear", mirror = true },
			{ "box", { 0.13, 0.5, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.02, color = "dark", mirror = true },
			{ "box", { 0.2, 0.18, 0.34 }, on = "ear", face = "top", uv = { -0.2, 0 }, sink = 0.14, rot = { 0, 0, 30 }, color = "wool", mirror = true,
				taper = { 0.5, 0.6, axis = "y" } },
		},
		LegF = legF,
		LegB = legB,
		ShinF = pad,
		ShinB = pad,
	},
}
