-- Opossum (shaped, 2026-11-28 rollout): Animals/Opossum.luau with the shaping pass. Quadruped template.
-- Species notes: grey scruffy body (pale guard-hair tufts poking up along the back), belly rising to the rear;
-- short dark legs, front braced, hind bent, ending in pale pink feet with little claws; white neck and a long
-- white pointed face tapering to a pink nose, dark eye patches; black round bare ears; a long bare pink tail,
-- tapering in a chain and curling down at the tip.
-- Reads as itself by: the white face on a grey body, the bare pink rat tail, the black ears, the pink feet
-- (quoll: spots; numbat: bands).
local body, head, tail, toes = {}, {}, {}, {}

-- scruffy back: staggered pale tufts, pointed tapered spikes half sunk (top face: v = forward)
for i, v in { -0.6, -0.25, 0.1, 0.45, 0.8 } do
	local u = (i % 2 == 0) and 0.35 or -0.35
	table.insert(body, { "box", { 0.42, 0.34, 0.34 }, on = "body", face = "top", uv = { u, v }, sink = 0.12, color = "frost",
		taper = { 0.35, 0.4, axis = "y" } })
end
-- frosted saddle on the back
table.insert(body, { "box", { 1.3, 2.8, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "frost2" })
-- pale throat / chest
table.insert(body, { "box", { 1.2, 0.9, 0.14 }, on = "body", face = "front", uv = { 0, 0.2 }, sink = 0.07, color = "white" })

-- face: grey stripe up the forehead, dark eye patches with eyes, pink nose, black round ears
table.insert(head, { "box", { 0.3, 0.6, 0.14 }, on = "skull", face = "top", uv = { 0, 0.0 }, sink = 0.07, color = "base" })
table.insert(head, { "box", { 0.34, 0.32, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.06, color = "patch", name = "patch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.26, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "pink", mat = "smooth" })
table.insert(head, { "box", { 0.4, 0.18, 0.42 }, on = "skull", face = "top", uv = { 0.74, -0.5 }, sink = 0.06, color = "black", mat = "smooth", mirror = true, bevel = 0.08 })

-- little pale claws high on the pink feet
for _, u in { -0.5, 0, 0.5 } do
	table.insert(toes, { "box", { 0.09, 0.08, 0.16 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Opossum",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "77706A", frost = "D2CAC0", frost2 = "958D85", white = "F4F0EA", black = "141212", pink = "E9A6AC", dark = "262120",
		hoof = "E2B4B4", patch = "8E8680", claw = "F4ECE4" },
	body = { len = 3.6, w = 1.8, h = 1.5, tuck = 0.85 },
	leg = { len = 0.8, thick = 0.55, depth = 0.6, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.25, color = "dark",
		shape = { taper = 0.62, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.9, w = 1.0, d = 0.95, angle = 50, at = 0.2, inset = 0.04, taper = 0.88, color = "white" },
	head = { w = 1.25, h = 1.0, len = 1.0, pitch = 8, up = 0.15, fwd = 0.3, color = "white",
		muzzle = { w = 0.62, h = 0.5, len = 1.05, v = -0.3, sink = 0.15, color = "white", taper = { 0.5, { 1, 0.55 } } } },
	tail = { len = 2.6, thick = 0.36, angle = 95, at = 0.3, segments = 4, curve = 18, taper = 0.4, color = "pink" },
	add = { Body = body, Head = head, ShinF = toes, ShinB = toes },
}
