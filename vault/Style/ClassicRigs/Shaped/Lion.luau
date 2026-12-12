-- Lion (shaped pilot, 2026-11-27): Animals/Lion.luau with the shaping pass. Quadruped template.
-- Species notes: cat legs - front nearly straight with a slight brace, hind bent (haunch forward, hock back);
-- big rounded paws; short thick neck hidden in the mane, head carried over the chest; muzzle narrowing to the
-- nose; deep chest, belly rising toward the rear; long thin tail hanging back and curling up at the tip into a
-- dark tuft; mane block with triangle spikes around the head.
local mane = "mane"
local spikes = {
	-- mane block: sits behind the face, sticking out around the skull
	{ "box", { 3.3, 3.1, 2.0 }, on = "skull", face = "back", uv = { 0, 0.05 }, sink = 1.2, color = mane, name = "maneBlock" },
}
-- triangle spikes on the rim (square plates turned 45 degrees about the front axis, half sunk)
for _, u in { -0.55, 0, 0.55 } do
	table.insert(spikes, { "box", { 0.85, 1.4, 0.85 }, on = "maneBlock", face = "top", uv = { u, 0 }, sink = 0.425, rot = { 0, 0, 45 }, color = mane })
	table.insert(spikes, { "box", { 0.85, 1.4, 0.85 }, on = "maneBlock", face = "bottom", uv = { u, 0 }, sink = 0.425, rot = { 0, 0, 45 }, color = mane })
end
for _, v in { -0.5, 0.05, 0.6 } do
	table.insert(spikes, { "box", { 1.4, 0.85, 0.85 }, on = "maneBlock", face = "right", uv = { 0, v }, sink = 0.425, rot = { 0, 0, 45 }, color = mane, mirror = true })
end
local face = {
	-- nose sits lower: the muzzle front loses height at the top from its taper
	{ "box", { 0.55, 0.34, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.28 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.12, 0.3, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, color = "nose", mat = "smooth" },
	{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.42 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- small rounded ears peeking above the brow, in front of the mane
	{ "box", { 0.55, 0.45, 0.45 }, on = "skull", face = "top", uv = { 0.62, 0.45 }, sink = 0.1, color = "base", taper = { 0.7, 0.75, axis = "y" }, mirror = true },
}
for _, p in face do table.insert(spikes, p) end

-- paws: three short toe blocks on the front of every paw
local paws = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(paws, { "box", { 0.26, 0.24, 0.2 }, on = "hoof", face = "front", uv = { u, -0.35 }, sink = 0.08, color = "cream" })
end

return {
	archetype = "Quadruped",
	name = "Lion",
	scale = 0.95,
	bevel = 0.12,
	palette = { base = "C9852B", mane = "6A2F10", cream = "EBCB92", nose = "3B2418", black = "120D0A", white = "FFFFFF", hoof = "EBCB92" },
	body = { len = 4.4, w = 2.2, h = 2.1, tuck = 0.8 },
	leg = { len = 1.9, thick = 0.9, depth = 0.95, hoofH = 0.4, knee = true, kneeAt = 0.5, out = 0.16, inset = 0.45,
		shape = { taper = 0.6, flare = 1.45, shoulder = 0.5, lean = -5, shinLean = 3, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.08, lean = 16, hock = 18 } },
	neck = { len = 1.3, w = 1.3, d = 1.4, angle = 26, at = 0.25, inset = 0.08, taper = 0.88, color = "mane" },
	head = { w = 2.0, h = 1.9, len = 1.8, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 1.3, h = 0.95, len = 0.8, v = -0.4, sink = 0.3, color = "cream", taper = { 0.9, { 1, 0.8 } } } },
	tail = { len = 3.0, thick = 0.32, angle = 32, at = 0.3, segments = 3, curve = -20, taper = 0.75, tuft = { thick = 0.56, len = 0.6, color = "mane" } },
	add = {
		Body = {
			-- cream belly on the front part of the underside (the rear rises with the tuck)
			{ "box", { 1.3, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "cream" },
		},
		Head = spikes,
		ShinF = paws,
		ShinB = paws,
	},
}
