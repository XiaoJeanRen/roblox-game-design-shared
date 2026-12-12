-- Cow (shaped pilot, 2026-11-27): Animals/Cow.luau with the shaping pass. Quadruped template.
-- Species notes (reference classic-animal-ref-10): front legs nearly straight with a slight brace; hind legs with
-- a big haunch plate on the body side and the hock bent back; navy lower legs ending in pink cloven hooves with a
-- sloped front; deep boxy body, belly rising a little toward the udder; short thick neck, head carried low over the
-- front of the body; broad square muzzle narrowing a little to a big pink nose; horns out then up to a pale point;
-- pink ears; long thin tail hanging straight down to a black tuft.
local horns = {
	{ "box", { 0.45, 0.45, 1.2 }, on = "skull", face = "right", uv = { 0, 0.8 }, sink = 0.2, color = "horn", mat = "smooth", name = "horn", mirror = true },
	{ "box", { 0.4, 0.4, 0.7 }, on = "horn", face = "top", uv = { 0.7, 0 }, sink = 0.15, rot = { 0, 0, -30 }, color = "horn", mat = "smooth", name = "horn2", mirror = true,
		taper = { 0.8, 0.8, axis = "y" } },
	-- pale tip tapering to a point
	{ "box", { 0.32, 0.32, 0.55 }, on = "horn2", face = "top", uv = { 0.15, 0 }, sink = 0.08, color = "white", mat = "smooth", mirror = true,
		taper = { 0.25, 0.25, axis = "y" } },
}

local head = {
	-- big pink nose block: sunk deeper, the muzzle front is a little smaller after its taper
	{ "box", { 2.3, 1.5, 0.7 }, on = "muzzle", face = "front", uv = { 0, -0.63 }, sink = 0.22, color = "pink", mat = "smooth", name = "nose", bevel = 0.12 },
	{ "box", { 0.3, 0.3, 0.08 }, on = "nose", face = "front", uv = { 0.4, 0.3 }, color = "dpink", mat = "smooth", mirror = true },
	{ "box", { 1.3, 0.1, 0.08 }, on = "nose", face = "front", uv = { 0, -0.55 }, color = "dpink", mat = "smooth" },
	{ "box", { 0.55, 0.7, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.6 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- pink ear triangles below the horns
	{ "box", { 0.2, 0.8, 0.8 }, on = "skull", face = "right", uv = { -0.2, 0.2 }, sink = 0.4, rot = { 0, 0, 45 }, color = "pink", mirror = true },
}
for _, p in horns do table.insert(head, p) end

-- cloven hoof: a split line on the sloped hoof front (thicker and sunk deeper so it meets the slope)
local hoof = { { "box", { 0.08, 0.36, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "dpink", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Cow",
	scale = 1.2,
	bevel = 0.12,
	palette = { base = "DCEAFA", black = "141B2B", pink = "F2C4E0", dpink = "D873B0", horn = "CBD6E2", strap = "8A4B2A", gold = "F2C230", white = "FFFFFF", hoof = "F2C4E0" },
	body = { len = 4.2, w = 2.5, h = 2.6, tuck = 0.88 },
	leg = { len = 2.4, thick = 1.0, depth = 1.05, hoofH = 0.5, knee = true, kneeAt = 0.58, shinColor = "black",
		shape = { taper = 0.62, flare = 1.45, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.85, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.15, lean = 12, hock = 12 } },
	neck = { len = 1.4, w = 1.55, d = 1.75, angle = 58, at = 0.2, inset = 0.04, taper = 0.88 },
	head = { w = 2.3, h = 2.1, len = 1.8, pitch = 0, up = 0.05, fwd = 0.25,
		muzzle = { w = 2.0, h = 1.2, len = 0.9, v = -0.25, sink = 0.3, taper = { 0.92, { 1, 0.85 } } } },
	tail = { len = 2.3, thick = 0.3, angle = 12, segments = 2, curve = -6, taper = 0.75, tuft = { thick = 0.5, len = 0.7, color = "black" } },
	add = {
		Body = {
			{ "box", { 1.5, 1.5, 0.14 }, on = "body", face = "right", uv = { -0.3, 0.25 }, sink = 0.07, color = "black" },
			{ "box", { 0.9, 0.9, 0.18 }, on = "body", face = "right", uv = { -0.05, -0.15 }, sink = 0.07, color = "black" },
			{ "box", { 0.6, 0.7, 0.14 }, on = "body", face = "right", uv = { 0.55, 0.5 }, sink = 0.07, color = "black" },
			{ "box", { 1.2, 1.3, 0.14 }, on = "body", face = "left", uv = { 0.35, 0.2 }, sink = 0.07, color = "black" },
			{ "box", { 0.8, 0.8, 0.18 }, on = "body", face = "left", uv = { 0.1, -0.25 }, sink = 0.07, color = "black" },
			{ "box", { 0.7, 0.6, 0.14 }, on = "body", face = "left", uv = { -0.6, 0.45 }, sink = 0.07, color = "black" },
			{ "box", { 1.3, 1.2, 0.14 }, on = "body", face = "top", uv = { 0.3, -0.3 }, sink = 0.07, color = "black" },
			-- udder: sunk deeper, the belly rises toward the rear (tuck)
			{ "box", { 1.1, 1.0, 0.55 }, on = "body", face = "bottom", uv = { 0, -0.45 }, sink = 0.32, color = "pink" },
		},
		Neck = {
			{ "box", { 1.72, 0.3, 1.92 }, { 0, 0.3, 0 }, "strap", rel = "neck" },
			{ "cyl", { 0.7, 0.5 }, on = "neck", face = "front", uv = { 0, -0.15 }, sink = 0.14, color = "gold", mat = "smooth" },
			{ "cyl", { 0.9, 0.16 }, on = "neck", face = "front", uv = { 0, -0.15 }, sink = -0.28, color = "gold", mat = "smooth" },
			{ "ball", { 0.26 }, on = "neck", face = "front", uv = { 0, -0.15 }, sink = -0.38, color = "black", mat = "smooth" },
		},
		Head = head,
		ShinF = hoof,
		ShinB = hoof,
	},
}
