-- Genet (shaped, 2026-11-28 rollout): Animals/Genet.luau with the shaping pass. Quadruped template.
-- Species notes: long slim low cat-like body on short legs (buff thighs, dark lower legs), front with a slight brace,
-- hind bent; small neck, small pointed face with a narrow tapering snout; big broad upright ears; a very long tail
-- held level behind, as long as the body, banded to a dark tip.
-- Reads as itself by: rows of dark spots and a dark spine stripe on pale buff, the long ringed tail, the dark face
-- mask with white cheek patches (fossa: plain dark coat, round ears, plain tail).
local body, head, tail = {}, {}, {}

table.insert(body, { "box", { 0.22, 3.4, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" })
for k, u in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.72 } do
	table.insert(body, { "box", { 0.28, 0.24, 0.12 }, on = "body", face = "right", uv = { u, (k % 2 == 0) and 0.4 or 0.1 }, sink = 0.06, color = "dark", mirror = true })
end
for k, u in { -0.3, 0.0, 0.3, 0.6 } do
	table.insert(body, { "box", { 0.24, 0.2, 0.12 }, on = "body", face = "right", uv = { u, (k % 2 == 0) and -0.3 or -0.15 }, sink = 0.06, color = "dark", mirror = true })
end
for k, v in { -0.55, -0.1, 0.35 } do
	table.insert(body, { "box", { 0.24, 0.26, 0.12 }, on = "body", face = "top", uv = { (k % 2 == 0) and 0.5 or -0.5, v }, sink = 0.06, color = "dark" })
end
table.insert(body, { "box", { 0.7, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "white" })

-- pointed face: dark nose on the narrow snout tip, dark mask band, white cheek patches
table.insert(head, { "box", { 0.22, 0.16, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.4, 0.42, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.15 }, sink = 0.06, color = "dark", name = "mask", mirror = true })
table.insert(head, { "box", { 0.24, 0.22, 0.1 }, on = "mask", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.3, 0.2, 0.12 }, on = "skull", face = "front", uv = { 0.55, -0.65 }, sink = 0.07, color = "white", mirror = true })
table.insert(head, { "box", { 0.4, 0.55, 0.16 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "white" })
-- big broad upright ears, rounded tip, dark inside
table.insert(head, { "box", { 0.5, 0.26, 0.62 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true,
	taper = { 0.5, 0.6, axis = "y" } })
table.insert(head, { "box", { 0.28, 0.36, 0.08 }, on = "ear", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "dark", mirror = true,
	taper = { 0.5, 1, axis = "y" } })

-- tail chain: 4 pieces 1.2 long (local +y = base end), r = 0.65^(1/4); two dark rings per piece sized to the taper
for i, rings in { { 0.48, 0.46 }, { 0.44, 0.42 }, { 0.4, 0.385 }, { 0.365 } } do
	local name = (i == 1) and "tail" or ("tail" .. i)
	for k, s in rings do
		table.insert(tail, { "box", { s, 0.2, s }, { 0, (k == 1) and 0.1 or -0.4, 0 }, "dark", rel = name })
	end
end

local paws = {}
for _, u in { -0.55, 0.55 } do
	table.insert(paws, { "box", { 0.14, 0.1, 0.12 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.05, color = "nose" })
end

return {
	archetype = "Quadruped",
	name = "Genet",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "B8A47E", dark = "2E241C", nose = "1A1412", eye = "3A2A10", white = "F4EEE2", black = "100D0B", hoof = "2A221C" },
	body = { len = 4.0, w = 1.1, h = 1.0, tuck = 0.85 },
	leg = { len = 0.95, thick = 0.36, depth = 0.42, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.3, shinColor = "dark",
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -4, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 13, hock = 12 } },
	neck = { len = 0.85, w = 0.62, d = 0.7, angle = 30, at = 0.3, inset = 0.06, taper = 0.86 },
	head = { w = 0.95, h = 0.8, len = 0.85, pitch = 3, up = 0.22, fwd = 0.32,
		muzzle = { w = 0.5, h = 0.4, len = 0.7, v = -0.3, sink = 0.2, taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 4.0, thick = 0.44, angle = 88, at = 0.32, segments = 4, curve = 2, taper = 0.65, tuft = { thick = 0.34, len = 0.5, color = "dark" } },
	add = { Body = body, Head = head, Tail = tail, ShinF = paws, ShinB = paws },
}
