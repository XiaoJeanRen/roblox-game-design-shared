-- Armadillo (shaped, 2026-11-28 rollout): Animals/Armadillo.luau with the shaping pass. Quadruped template.
-- Species notes: low pink-skinned body under a domed tan armour shell (a tapered dome that wraps the upper sides);
-- the shell has a plain front shield and rear shield with raised dark bands across the middle; short legs, front
-- braced, hind a little bent, with pale claws; armour cap on the small head, long pointed snout to a dark nose,
-- tall narrow ears; thin armoured tail, tapering, ringed, held low.
-- Reads as itself by: the banded dome shell (pangolin: shingled scales and a thick tail), tall ears, pink skin
-- below the shell edge, thin ringed tail.
local body, tail, clawsF, clawsB = {}, {}, {}, {}

-- armour dome: sunk into the body top so it wraps the upper sides, overhanging 0.2 on each side
table.insert(body, { "box", { 2.2, 3.5, 1.0 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.55, color = "shell", name = "shell",
	bevel = 0.12, taper = { 0.8, 0.82, axis = "y" } })
-- raised bands across the middle: slices of the same dome, 0.04 prouder (top face: v = forward)
for _, v in { -0.34, -0.17, 0, 0.17, 0.34 } do
	table.insert(body, { "box", { 2.28, 0.2, 1.04 }, on = "body", face = "top", uv = { 0, v }, sink = 0.57, color = "band",
		taper = { 0.8, 1, axis = "y" } })
end
-- pale belly
table.insert(body, { "box", { 1.1, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "pale" })

-- thin tail with armour rings (tail chain: local +y = base end; ring = section there + 0.06)
local ring = { { "tail", 0.15, 0.44 }, { "tail", -0.2, 0.39 }, { "tail2", 0.15, 0.33 }, { "tail2", -0.2, 0.29 }, { "tail3", 0.15, 0.25 } }
for _, r in ring do
	table.insert(tail, { "box", { r[3], 0.14, r[3] }, { 0, r[2], 0 }, "band", rel = r[1] })
end

for _, u in { -0.5, 0, 0.5 } do
	table.insert(clawsF, { "box", { 0.1, 0.09, 0.24 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
	table.insert(clawsB, { "box", { 0.09, 0.08, 0.16 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Armadillo",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "C98676", pale = "D9A396", shell = "A8744F", band = "613C2A", black = "141212", white = "FFFFFF", claw = "F0E4CC",
		hoof = "8E5A4C", inner = "A3545A" },
	body = { len = 3.2, w = 1.8, h = 1.25, tuck = 0.9 },
	leg = { len = 0.55, thick = 0.5, depth = 0.55, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.25,
		shape = { taper = 0.65, flare = 1.35, shoulder = 0.35, lean = -2, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.8, w = 0.85, d = 0.85, angle = 80, at = 0.1, inset = 0.03, taper = 0.9 },
	head = { w = 1.0, h = 0.85, len = 0.95, pitch = 10, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.5, h = 0.42, len = 1.2, v = -0.3, sink = 0.2, taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 1.8, thick = 0.42, angle = 75, at = 0.25, segments = 3, curve = 5, taper = 0.35, color = "shell" },
	add = {
		Body = body,
		Head = {
			-- armour cap on the skull
			{ "box", { 0.86, 0.75, 0.16 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "shell" },
			{ "box", { 0.22, 0.17, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.22, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- tall narrow ears, narrowing to the tip, pink inside on the flat front
			{ "box", { 0.3, 0.18, 0.8 }, on = "skull", face = "top", uv = { 0.7, -0.6 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.55, 1, axis = "y" } },
			{ "box", { 0.15, 0.5, 0.08 }, on = "ear", face = "front", uv = { 0, -0.05 }, sink = 0.03, color = "inner", mirror = true },
		},
		Tail = tail,
		ShinF = clawsF,
		ShinB = clawsB,
	},
}
