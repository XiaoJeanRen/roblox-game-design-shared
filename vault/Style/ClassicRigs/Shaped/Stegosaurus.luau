-- Stegosaurus (shaped, 2026-11-28 rollout): Animals/Stegosaurus.luau with the shaping pass. Quadruped template.
-- Reads as itself by: two staggered rows of tall pointed red-orange plates along a high arched back (biggest over
-- the hips), a raised tail ending in four ivory spikes pointing out and back (thagomizer), a tiny low head on a
-- neck sloping down, and heavy hind legs much thicker than the front ones.
-- Joints and ends: graviportal pillar legs (near-straight columns, hind heavier); broad round feet, three pale nails;
-- small tapered beak; tail in three pieces held up, spikes on the last piece.
-- Template gap: no separate front / hind leg length, so the high hips come from the arched back layers only.
local body, tail, nails = {}, {}, {}

-- arched back: two stacked tapered layers, peak behind the middle
table.insert(body, { "box", { 2.3, 4.0, 0.75 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "hump", bevel = 0.14,
	taper = { 0.75, 0.75, axis = "y" } })
table.insert(body, { "box", { 1.5, 2.6, 0.4 }, on = "hump", face = "top", uv = { 0, -0.12 }, sink = 0.05, color = "base", name = "hump2", bevel = 0.12,
	taper = { 0.8, 0.7, axis = "y" } })
table.insert(body, { "box", { 1.8, 3.8, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "belly" })

-- plates: thin, tapered to a point at the top, two staggered rows (v = forward on a top face)
local function plate(host, u, v, h, sink)
	table.insert(body, { "box", { 0.2, h * 0.85, h }, on = host, face = "top", uv = { u, v }, sink = sink or 0.1, color = "plate", mat = "smooth",
		taper = { 1, 0.2, axis = "y" } })
end
plate("body", 0.0, 0.86, 0.6, 0.12)
plate("hump", 0.17, 0.62, 0.95)
plate("hump", -0.17, 0.42, 1.1)
plate("hump2", 0.2, 0.6, 1.3)
plate("hump2", -0.2, 0.2, 1.55)
plate("hump2", 0.2, -0.2, 1.6)
plate("hump2", -0.2, -0.6, 1.4)
plate("hump", 0.17, -0.62, 1.05)
plate("hump", -0.17, -0.74, 0.8)

-- small plates on the top of the first two tail pieces (rel: local +y = base end, z = up)
table.insert(tail, { "box", { 0.16, 0.6, 0.65 }, { 0.08, 0.15, 0.62 }, "plate", rel = "tail", mat = "smooth", taper = { 1, 0.2, axis = "z" } })
table.insert(tail, { "box", { 0.16, 0.5, 0.5 }, { -0.08, 0.0, 0.45 }, "plate", rel = "tail2", mat = "smooth", taper = { 1, 0.2, axis = "z" } })
-- thagomizer: two pairs of spikes on the last piece, pointing out, back and up
for _, y in { 0.2, -0.38 } do
	table.insert(tail, { "box", { 0.22, 0.22, 1.25 }, { 0.42, y - 0.27, 0.42 }, "horn", rel = "tail3", rot = { 30, 40, 0 }, mat = "smooth", mirror = true,
		taper = { 0.25, 0.25, axis = "z" } })
end

for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.28, 0.22, 0.14 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.09, color = "horn", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Stegosaurus",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "6E5530", belly = "D9C79A", plate = "B8402A", horn = "EFE6CF", beak = "3A2C1C", black = "120F0D", white = "FFFFFF", hoof = "5C4624" },
	body = { len = 4.8, w = 2.5, h = 2.0, tuck = 0.85 },
	-- graviportal pillar legs (owner 2026-11-28): near-straight columns, hind clearly heavier than front
	leg = { len = 1.7, thick = 1.1, depth = 1.15, hoofH = 0.38, out = 0.18, inset = 0.35, knee = true, kneeAt = 0.5,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.42, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.8 },
		hind = { thick = 1.2, depth = 1.2, lean = 2, hock = 1 } },
	neck = { len = 1.6, w = 1.1, d = 1.0, angle = 104, at = -0.15, inset = 0.0, taper = 0.8 },
	head = { w = 1.05, h = 0.85, len = 1.4, pitch = 14, up = 0.1, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.55, len = 0.6, v = -0.3, sink = 0.3, color = "beak", taper = { 0.75, { 1, 0.7 } } } },
	tail = { len = 3.9, thick = 1.0, angle = 100, at = 0.3, segments = 3, curve = -3, taper = 0.35 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.28, 0.28, 0.1 }, on = "skull", face = "right", uv = { 0.0, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
		},
		Tail = tail,
		ShinF = nails,
		ShinB = nails,
	},
}
