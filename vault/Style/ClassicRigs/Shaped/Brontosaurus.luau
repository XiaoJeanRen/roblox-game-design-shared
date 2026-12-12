-- Brontosaurus (shaped, 2026-11-28 rollout): Animals/Brontosaurus.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a very long neck rising forward and thinning to a tiny head, a very long tail thinning in four
-- pieces to a whip tip held off the ground, a deep body whose back rises to a hump over the hips, and four thick
-- elephant-like pillar legs with pale nails.
-- Joints and ends: pillar legs, almost straight, wide round feet; neck a single long tapered piece; small head with a
-- tapered muzzle, nostrils high on the skull; tail ends in a thin point.
local nails = {}
for _, u in { -0.58, 0, 0.58 } do
	table.insert(nails, { "box", { 0.3, 0.26, 0.14 }, on = "hoof", face = "front", uv = { u, 0.12 }, sink = 0.09, color = "nail", mat = "smooth" })
end

local body = {
	{ "box", { 2.2, 4.4, 0.16 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.08, color = "belly" },
	-- back rising to a hump over the hips: two stacked tapered layers, set toward the rear
	{ "box", { 2.6, 4.0, 0.6 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "back", bevel = 0.14,
		taper = { 0.85, 0.8, axis = "y" } },
	{ "box", { 1.9, 2.2, 0.4 }, on = "back", face = "top", uv = { 0, -0.25 }, sink = 0.05, color = "base", name = "hump", bevel = 0.12,
		taper = { 0.75, 0.6, axis = "y" } },
}
-- dark spots on the back and the flanks
for _, p in { { -0.4, -0.35 }, { 0.4, 0.15 }, { -0.3, 0.6 } } do
	table.insert(body, { "box", { 0.5, 0.5, 0.12 }, on = "back", face = "top", uv = p, sink = 0.06, color = "dark" })
end
for _, p in { { -0.45, 0.45 }, { 0.05, 0.6 }, { 0.5, 0.4 } } do
	table.insert(body, { "box", { 0.6, 0.5, 0.14 }, on = "body", face = "right", uv = p, sink = 0.07, color = "dark", mirror = true })
end

-- tail spots: one dark band on the top of the first two pieces
local tail = {}
for _, r in { { "tail", 1.28 }, { "tail2", 0.85 } } do
	table.insert(tail, { "box", { r[2] * 0.6, 0.45, 0.14 }, { 0, 0, r[2] / 2 - 0.02 }, "dark", rel = r[1] })
end

return {
	archetype = "Quadruped",
	name = "Brontosaurus",
	scale = 0.7,
	bevel = 0.14,
	palette = { base = "2F5D50", dark = "6E9A74", belly = "C8D3A6", nail = "E8E2CC", black = "120F0D", white = "FFFFFF", hoof = "234840", mouth = "1E2A26" },
	body = { len = 5.5, w = 3.0, h = 2.8, tuck = 0.85 },
	-- graviportal pillar legs (owner 2026-11-28)
	leg = { len = 2.6, thick = 1.42, depth = 1.5, hoofH = 0.45, out = 0.1, inset = 0.35, knee = true, kneeAt = 0.5,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 0.98, hoofSlope = 0.85 },
		hind = { thick = 1.08, depth = 1.08, lean = 2, hock = 1 } },
	neck = { len = 6.0, w = 1.7, d = 1.6, angle = 40, at = 0.2, inset = 0.02, taper = 0.5 },
	head = { w = 1.2, h = 0.95, len = 1.6, pitch = 12, up = 0.05, fwd = 0.32,
		muzzle = { w = 1.0, h = 0.65, len = 0.65, v = -0.2, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 7.2, thick = 1.5, angle = 96, at = 0.3, segments = 4, curve = 5, taper = 0.18 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.3, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.0, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- nostrils high on the skull, in front of the eyes
			{ "box", { 0.16, 0.16, 0.1 }, on = "skull", face = "top", uv = { 0.3, 0.6 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.9, 0.08, 0.08 }, on = "muzzle", face = "right", uv = { 0, -0.45 }, sink = 0.07, color = "mouth", mat = "smooth", mirror = true },
		},
		Tail = tail,
		ShinF = nails,
		ShinB = nails,
	},
}
