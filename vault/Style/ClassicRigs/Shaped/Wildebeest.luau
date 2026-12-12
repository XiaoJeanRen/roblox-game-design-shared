-- Wildebeest (shaped, 2026-11-28 rollout): Animals/Wildebeest.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a blue-grey body with dark brown-black vertical stripes on the neck, shoulders and front ribs
-- (no belly band, revision 3); high shoulders (stacked hump) sloping to low hindquarters; a long narrow
-- Roman-nosed dark brown-grey face with a broad flat muzzle, lighter brow and cheeks; pale cow-like horns that go
-- out sideways, then up and in; a shaggy black beard, an upright black mane and a long black tufted tail.
-- Joints and ends: thin legs with dark lower legs, front nearly straight, hind Z (stifle forward, hock back), black
-- sloped hooves; thick neck at a slant, tapering; small ears under the horns; tail in three pieces with a hair tuft.
-- Revision 2 (owner: "too few colours, the head is basically all black"): new palette and face.
local body, neck, head = {}, {}, {}

-- shoulder hump: two stacked mounds narrowing upward over the front legs
table.insert(body, { "box", { 1.7, 1.5, 0.75 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.14, color = "base", name = "hump",
	taper = { 0.75, 0.5, axis = "y" }, bevel = 0.12 })
table.insert(body, { "box", { 1.2, 0.9, 0.4 }, on = "hump", face = "top", uv = { 0, 0.25 }, sink = 0.1, color = "base", name = "hump2",
	taper = { 0.7, 0.5, axis = "y" }, bevel = 0.1 })
-- dark brown-black vertical stripes on the shoulders and front ribs
for _, u in { 0.75, 0.58, 0.41, 0.24, 0.07 } do
	table.insert(body, { "box", { 0.16, 1.25, 0.14 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.07, color = "stripe", mirror = true })
end
-- (revision 3: the grey-tan belly band on the tapered body side was removed: the owner did not recognise it and
-- it z-fought on the tapered face, which zscan does not scan)

-- upright black mane along the neck crest, brindle stripes, shaggy black beard down the throat
table.insert(neck, { "box", { 0.36, 1.8, 0.85 }, on = "neck", face = "back", uv = { 0, 0.05 }, sink = 0.3, color = "black" })
for _, u in { -0.45, 0, 0.45 } do
	table.insert(neck, { "box", { 0.16, 0.9, 0.14 }, on = "neck", face = "right", uv = { u, 0 }, sink = 0.1, color = "stripe", mirror = true })
end
table.insert(neck, { "box", { 0.55, 1.6, 0.55 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.12, color = "black", taper = { 0.8, 0.5, axis = "-z" } })

-- head (skull 0.9 x 0.85 x 2.2 local, -z = nose, pitch 50): lighter brow and cheeks, Roman-nose ridge, eyes,
-- nostrils, beard under the chin
table.insert(head, { "box", { 0.5, 1.2, 0.16 }, on = "skull", face = "top", uv = { 0, 0.38 }, sink = 0.07, color = "face", name = "ridge",
	taper = { 0.8, 1, axis = "y" } })
table.insert(head, { "box", { 0.82, 0.55, 0.14 }, on = "skull", face = "top", uv = { 0, -0.38 }, sink = 0.07, color = "brow" })
table.insert(head, { "box", { 1.0, 0.32, 0.14 }, on = "skull", face = "right", uv = { 0.1, -0.4 }, sink = 0.07, color = "brow", mirror = true })
table.insert(head, { "box", { 0.32, 0.32, 0.15 }, on = "skull", face = "right", uv = { -0.35, 0.3 }, sink = 0.07, color = "brow", name = "eyepatch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "right", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.22, 0.16, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, sink = 0.04, color = "nostril", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.62, 0.9, 1.1 }, on = "skull", face = "bottom", uv = { 0, -0.3 }, sink = 0.12, color = "black", taper = { 0.7, 0.55, axis = "-y" } })
table.insert(head, { "box", { 0.5, 0.5, 0.6 }, on = "skull", face = "bottom", uv = { 0, 0.55 }, sink = 0.1, color = "black", taper = { 0.7, 0.5, axis = "-y" } })
-- small ears out to the sides, under the horns
table.insert(head, { "box", { 0.26, 0.28, 0.42 }, on = "skull", face = "right", uv = { -0.8, 0.0 }, sink = 0.08, rot = { 0, 0, -30 }, color = "face", mirror = true,
	taper = { 0.5, 0.5, axis = "x" } })

-- horns (rel = skull): a boss across the crown, out sideways, then up (world up) and in, tapered points
local p = 50 -- head pitch
local up = { math.cos(math.rad(p)), math.sin(math.rad(p)) } -- world up in skull local (y, z)
local bx, by, bz = 1.08, 0.3, 0.78 -- elbow where the horn turns up
local function hornPiece(len, thick, k, lean, sx, sy, sz)
	-- piece from (sx, sy, sz) along world up leaned inward by `lean` degrees; returns part and end point
	local l = math.rad(lean)
	local dx, dy, dz = -math.sin(l), math.cos(l) * up[1], math.cos(l) * up[2]
	local c = { sx + dx * (len / 2 - 0.05), sy + dy * (len / 2 - 0.05), sz + dz * (len / 2 - 0.05) }
	local part = { "box", { thick, len, thick }, c, "horn", rel = "skull", rot = { p, 0, lean }, mat = "smooth", mirror = true,
		taper = { k, k, axis = "y" } }
	return part, sx + dx * (len - 0.1), sy + dy * (len - 0.1), sz + dz * (len - 0.1)
end
table.insert(head, { "box", { 1.5, 0.3, 0.36 }, { 0, by, bz }, "horn", rel = "skull", mat = "smooth" })
table.insert(head, { "box", { 0.52, 0.3, 0.32 }, { 0.9, by, bz }, "horn", rel = "skull", mat = "smooth", mirror = true })
local h2, ex, ey, ez = hornPiece(0.7, 0.3, 0.75, -10, bx, by, bz)
table.insert(head, h2)
local h3 = hornPiece(0.6, 0.23, 0.4, 45, ex, ey, ez)
table.insert(head, h3)

return {
	archetype = "Quadruped",
	name = "Wildebeest",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "4A525E", stripe = "2A231E", belly = "8C8270", black = "141414", face = "463C34", brow = "776C60",
		muzzle = "221D1A", eye = "080808", nostril = "0E0C0B", horn = "C9C1AE", legdark = "2E2A27", hoof = "151517" },
	body = { len = 4.4, w = 1.9, h = 1.95, chest = true, tuck = 0.8 },
	leg = { len = 2.4, thick = 0.55, depth = 0.6, hoofH = 0.35, out = 0.08, inset = 0.3, knee = true, kneeAt = 0.55, shinColor = "legdark",
		shape = { taper = 0.52, flare = 1.5, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.68 },
		hind = { thick = 1.08, depth = 1.05, lean = 12, hock = 15 } },
	neck = { len = 1.8, w = 1.25, d = 1.4, angle = 38, at = 0.32, inset = 0.03, taper = 0.78 },
	head = { w = 0.9, h = 0.85, len = 2.2, pitch = p, up = 0.15, fwd = 0.3, color = "face",
		muzzle = { w = 1.0, h = 0.8, len = 0.55, v = -0.15, sink = 0.3, color = "muzzle", taper = { 1, { 1, 0.85 } } } },
	tail = { len = 1.8, thick = 0.28, angle = 26, at = 0.3, segments = 3, curve = -6, taper = 0.85, color = "black", tuft = { thick = 0.46, len = 1.0, color = "black" } },
	add = { Body = body, Neck = neck, Head = head },
}
