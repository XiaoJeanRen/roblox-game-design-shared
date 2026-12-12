-- Mole (shaped, 2026-11-28 rollout): Animals/Mole.luau with the shaping pass. Quadruped template.
-- Joints and ends: very short legs; front feet are huge spade hands turned outward (broad flat palm on the outer
-- side, long pale claws out of its front); small pink hind feet; velvet barrel body with a round back and no
-- visible neck; head flows into the body; long pink pointed snout with a darker nose pad; tiny pink tail stub.
-- Reads as itself by: the spade hands with claws, the black velvet barrel, the pink snout and NO visible eyes
-- or ears (shrew: brown, bead eyes, long tail; rat: big ears, ringed tail).
local head = {
	{ "box", { 0.3, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.04, color = "nose", mat = "smooth" },
	{ "box", { 0.05, 0.05, 0.5 }, on = "muzzle", face = "right", uv = { 0.1, 0.1 }, sink = 0.2, color = "pale", mat = "smooth", mirror = true },
	{ "box", { 0.05, 0.05, 0.45 }, on = "muzzle", face = "right", uv = { 0.1, -0.35 }, sink = 0.2, rot = { 0, 0, -12 }, color = "pale", mat = "smooth", mirror = true },
}

-- spade hand: a broad flat pink palm standing on the outer side of the front foot, three long claws out of its
-- front (rel = hoof: hoof centre is 0.12 above the ground; palm bottom about 0.26 above it so the walk keeps it
-- off the ground)
local hands = {
	{ "box", { 0.2, 0.62, 0.85 }, { 0.36, 0.45, -0.08 }, "pink", rel = "hoof", name = "palm", bevel = 0.06 },
}
for _, v in { 0.5, 0, -0.5 } do
	table.insert(hands, { "box", { 0.12, 0.13, 0.42 }, on = "palm", face = "front", uv = { 0, v }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end
local hindToes = {}
for _, u in { -0.5, 0, 0.5 } do
	table.insert(hindToes, { "box", { 0.1, 0.08, 0.14 }, on = "hoof", face = "front", uv = { u, 0.2 }, sink = 0.05, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Mole",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "1C1A1E", pink = "E8A2A8", nose = "C06470", pale = "F2E2DC", claw = "F4EEE4", hoof = "E8A2A8" },
	body = { len = 2.9, w = 2.0, h = 1.6, tuck = 0.92 },
	leg = { len = 0.4, thick = 0.5, depth = 0.55, hoofH = 0.24, knee = true, kneeAt = 0.5, out = 0.15, inset = 0.2,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.4, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.6, w = 1.5, d = 1.2, angle = 72, at = 0.05, taper = 0.9 },
	head = { w = 1.35, h = 1.05, len = 0.8, pitch = 8, up = 0.1, fwd = 0.3,
		muzzle = { w = 0.55, h = 0.45, len = 1.1, v = -0.3, sink = 0.15, color = "pink", taper = { 0.6, { 1, 0.6 } } } },
	tail = { len = 0.6, thick = 0.24, angle = 115, at = 0.3, segments = 2, curve = 0, taper = 0.6, color = "pink" },
	add = {
		Body = {
			-- round velvet back
			{ "box", { 1.8, 0.3, 2.5 }, { 0, 0.88, 0 }, "base", rel = "body", bevel = 0.12, taper = { 0.8, 0.75, axis = "y" } },
		},
		Head = head,
		ShinF = hands,
		ShinB = hindToes,
	},
}
