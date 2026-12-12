-- Macrauchenia (shaped, 2026-11-28 rollout): Animals/Macrauchenia.luau with the shaping pass. Quadruped template.
-- Joints and ends: long camel-like legs, thin below the thigh plates; front nearly straight, hind Z (stifle
-- forward, hock back); three separate blunt toes on each foot (no single hoof); long neck rising steeply from
-- high on the chest, thinning to a small head; short drooping trunk hanging from the nose; short tail, dark tuft.
-- Reads as itself: the longest, most upright neck in the batch with a small head; short trunk; three-toed feet;
-- pale vertical flank stripes on a sandy coat; slim body on long legs.
local B = { len = 3.6, w = 1.6, h = 1.6, tuck = 0.82 }

local body = {}
-- pale vertical flank stripes; their lower ends follow the belly rising toward the rear
for _, u in { -0.62, -0.22, 0.18, 0.58 } do
	local rise = B.h * (1 - B.tuck) * (1 - u) / 2
	local bot = -B.h / 2 + rise + 0.15
	local topY = B.h / 2 - 0.15
	local hgt = topY - bot
	table.insert(body, { "box", { 0.4, hgt, 0.14 }, on = "body", face = "right", uv = { u, (bot + hgt / 2) / (B.h / 2) }, sink = 0.07, color = "pale", mirror = true })
end
-- pale belly, front part
table.insert(body, { "box", { 0.9, 1.4, 0.2 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "pale" })

-- three blunt toes on each foot, set up the foot front so they stay above the ground in the stride
local toes = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(toes, { "box", { 0.18, 0.2, 0.16 }, on = "hoof", face = "front", uv = { u, 0.2 }, sink = 0.07, color = "toe", mat = "smooth",
		taper = { 0.75, { 1, 0.6 }, axis = "-z" } })
end
local toeSplit = {
	{ "box", { 0.06, 0.24, 0.1 }, on = "hoof", face = "front", uv = { -0.3, 0 }, sink = 0.08, color = "toe", mat = "smooth" },
	{ "box", { 0.06, 0.24, 0.1 }, on = "hoof", face = "front", uv = { 0.3, 0 }, sink = 0.08, color = "toe", mat = "smooth" },
}
for _, p in toeSplit do table.insert(toes, p) end

return {
	archetype = "Quadruped",
	name = "Macrauchenia",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "86643A", pale = "E2D0A8", dark = "3A2A1A", toe = "2E241A", black = "121010", white = "FFFFFF", hoof = "6A5030" },
	body = B,
	leg = { len = 2.7, thick = 0.5, depth = 0.55, hoofH = 0.32, knee = true, kneeAt = 0.52, out = 0.06, inset = 0.3,
		shape = { taper = 0.52, flare = 1.5, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.92 },
		hind = { thick = 1.1, depth = 1.12, lean = 12, hock = 14 } },
	neck = { len = 2.9, w = 0.75, d = 0.85, angle = 16, at = 0.38, inset = 0.03, taper = 0.72 },
	head = { w = 0.85, h = 0.8, len = 1.15, pitch = 28, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.62, h = 0.52, len = 0.45, v = -0.2, sink = 0.15, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.9, thick = 0.24, angle = 22, at = 0.3, segments = 2, curve = -5, taper = 0.75, tuft = { thick = 0.34, len = 0.35, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			-- short dark crest along the back of the neck
			{ "box", { 0.22, 2.0, 0.2 }, on = "neck", face = "back", uv = { 0, -0.05 }, sink = 0.12, color = "dark" },
		},
		Head = {
			-- short trunk: hangs from the front edge of the flat-bottomed muzzle, thinning to a dark tip
			{ "box", { 0.42, 0.95, 0.38 }, on = "muzzle", face = "front", uv = { 0, -0.9 }, sink = 0.22, color = "base", name = "trunk",
				taper = { 0.7, 0.7, axis = "-y" } },
			{ "box", { 0.28, 0.24, 0.14 }, on = "trunk", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "dark", mat = "smooth" },
			-- eyes on the skull sides
			{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "right", uv = { 0.05, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- small pointed ears
			{ "box", { 0.24, 0.18, 0.38 }, on = "skull", face = "top", uv = { 0.6, -0.65 }, sink = 0.06, color = "base", mirror = true, taper = { 0.5, 0.6, axis = "y" } },
			-- pale chin
			{ "box", { 0.5, 0.6, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "pale" },
		},
		ShinF = toes,
		ShinB = toes,
	},
}
