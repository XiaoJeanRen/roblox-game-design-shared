-- Badger (shaped, 2026-11-28 rollout): Animals/Badger.luau with the shaping pass. Quadruped template.
-- Species notes: low, wide, flat-backed digger on very short thick black legs (front braced, hind barely bent),
-- body barely tucked with a grizzled hair fringe hanging along the lower flanks; short thick black neck, head
-- carried low and forward; white wedge head tapering to a small black nose; tiny ears; long white front claws for
-- digging; short tapering tail.
-- Reads as itself by: the white face with two bold black stripes through the eyes, the widest and flattest body
-- of the batch with the side fringe, black legs and belly, long front claws.
local head = {
	-- two black stripes: over the skull top and down the face through the eyes
	{ "box", { 0.32, 1.15, 0.12 }, on = "skull", face = "top", uv = { 0.42, 0 }, sink = 0.06, color = "black", mirror = true },
	{ "box", { 0.32, 0.88, 0.12 }, on = "skull", face = "front", uv = { 0.42, 0.02 }, sink = 0.06, color = "black", name = "stripe", mirror = true },
	{ "box", { 0.22, 0.24, 0.1 }, on = "stripe", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- stripes run on along the snout sides
	{ "box", { 0.6, 0.3, 0.12 }, on = "muzzle", face = "right", uv = { 0.1, 0.2 }, sink = 0.06, color = "black", mirror = true },
	-- small black nose on the tapered snout tip
	{ "box", { 0.36, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "black", mat = "smooth" },
	-- tiny black ears with white tips, low on the skull corners
	{ "box", { 0.36, 0.26, 0.3 }, on = "skull", face = "top", uv = { 0.76, -0.65 }, sink = 0.08, color = "black", name = "ear", mirror = true },
	{ "box", { 0.4, 0.34, 0.1 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.04, color = "white", mirror = true },
}

-- long white digging claws on the front paws, shorter ones behind (high on the paw front)
local clawsF, clawsB = {}, {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(clawsF, { "box", { 0.11, 0.1, 0.32 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
	table.insert(clawsB, { "box", { 0.1, 0.09, 0.2 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Badger",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "6B635A", black = "161414", white = "F4F1EA", claw = "E8E0D0", hoof = "161414", dark = "4A443E", fringe = "8A8279", eye = "4A2A18" },
	body = { len = 3.6, w = 2.5, h = 1.45, tuck = 0.9 },
	leg = { len = 0.7, thick = 0.68, depth = 0.72, hoofH = 0.26, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.25, color = "black",
		shape = { taper = 0.65, flare = 1.38, shoulder = 0.4, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.8, w = 1.2, d = 0.9, angle = 72, at = 0.1, inset = 0.04, taper = 0.88, color = "black" },
	head = { w = 1.45, h = 1.05, len = 1.2, pitch = 10, up = 0.1, fwd = 0.3, color = "white",
		muzzle = { w = 0.75, h = 0.52, len = 0.9, v = -0.3, sink = 0.25, taper = { 0.6, { 1, 0.6 } } } },
	tail = { len = 0.8, thick = 0.5, angle = 110, at = 0.3, segments = 2, curve = 10, taper = 0.6 },
	add = {
		Body = {
			{ "box", { 1.8, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "black" },
			-- darker grizzled saddle on the back
			{ "box", { 1.6, 2.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "dark" },
			-- pale grizzled hair fringe hanging along the lower flank
			{ "box", { 2.6, 0.32, 0.16 }, on = "body", face = "right", uv = { -0.05, -0.82 }, sink = 0.08, color = "fringe", mirror = true },
		},
		Head = head,
		ShinF = clawsF,
		ShinB = clawsB,
	},
}
