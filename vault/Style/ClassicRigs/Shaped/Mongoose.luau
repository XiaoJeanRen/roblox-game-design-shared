-- Mongoose (shaped, 2026-11-28 rollout): Animals/Mongoose.luau with the shaping pass. Quadruped template.
-- Species notes: long low slim body, belly rising to the rear, short dark legs (front straight, hind bent); the
-- slim neck holds the head up alert; small head with a long POINTED snout tapering to a dark nose; pale eye rims;
-- small round ears; long tail, thick at the base and tapering to a dark tip, carried level.
-- Reads as itself by: the grizzled grey-brown coat (pale and dark flecks on body and tail), the long pointed
-- face held high, the level tapering tail with a dark tip (weasel: chestnut and white; ferret: mask).
local body, head, tail = {}, {}, {}

-- grizzle flecks: alternating pale and dark small boxes, staggered rows
local i = 0
for _, v in { 0.6, 0.3, 0.0, -0.3, -0.62 } do
	for _, u in { -0.5, 0.45 } do
		i += 1
		local uu = u + ((i % 3) - 1) * 0.08
		table.insert(body, { "box", { 0.2, 0.16, 0.1 }, on = "body", face = "top", uv = { uu, v }, sink = 0.07, color = (i % 2 == 0) and "pale" or "dark" })
	end
end
for k, u in { -0.7, -0.35, 0, 0.35, 0.7 } do
	table.insert(body, { "box", { 0.18, 0.15, 0.1 }, on = "body", face = "right", uv = { u, (k % 2 == 0) and 0.4 or 0.0 }, sink = 0.07, color = (k % 2 == 0) and "dark" or "pale", mirror = true })
end

-- dark nose on the pointed snout tip
table.insert(head, { "box", { 0.22, 0.16, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "nose", mat = "smooth" })
-- pale eye rims with dark eyes and glints
table.insert(head, { "box", { 0.3, 0.28, 0.12 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, sink = 0.06, color = "rim", name = "rim", mirror = true })
table.insert(head, { "box", { 0.2, 0.18, 0.1 }, on = "rim", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- small round ears low on the skull top corners
table.insert(head, { "box", { 0.28, 0.2, 0.22 }, on = "skull", face = "top", uv = { 0.7, -0.45 }, sink = 0.06, color = "base", mirror = true, bevel = 0.05 })

-- tail flecks on both sides of the first two chain pieces (local x is world x; +y = base end)
-- pieces: len 2.6 / 3 + 0.2 = 1.067, r = 0.4^(1/3) = 0.737; side half-width at y = t*(r + (1-r)*(y/len + 0.5)) / 2
for p, t in { 0.7, 0.516 } do
	local name = (p == 1) and "tail" or "tail2"
	for k, y in { 0.25, -0.25 } do
		local s = t * (0.737 + 0.263 * (y / 1.067 + 0.5))
		for _, sx in { -1, 1 } do
			table.insert(tail, { "box", { 0.12, 0.16, 0.18 }, { sx * (s / 2 + 0.01), y, (k == 1) and 0.06 or -0.06 }, (k + p) % 2 == 0 and "pale" or "dark", rel = name })
		end
	end
end

local paws = {}
for _, u in { -0.5, 0.5 } do
	table.insert(paws, { "box", { 0.08, 0.08, 0.14 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.05, color = "nose", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Mongoose",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "6E5E48", pale = "9A8A6C", dark = "4A3E30", ear = "2E261E", rim = "C8B890", nose = "2A201C", black = "100D0B", white = "FFFFFF", hoof = "2A221C" },
	body = { len = 3.8, w = 1.25, h = 1.05, tuck = 0.88 },
	leg = { len = 0.7, thick = 0.42, depth = 0.48, hoofH = 0.2, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.28, color = "ear",
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -4, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 12, hock = 10 } },
	neck = { len = 0.95, w = 0.72, d = 0.72, angle = 30, at = 0.35, inset = 0.04, taper = 0.88 },
	head = { w = 1.0, h = 0.82, len = 0.9, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.55, h = 0.42, len = 0.75, v = -0.25, sink = 0.2, taper = { 0.5, { 1, 0.55 } } } },
	tail = { len = 2.6, thick = 0.7, angle = 92, at = 0.3, segments = 3, curve = 3, taper = 0.4, tuft = { thick = 0.34, len = 0.5, color = "ear" } },
	add = { Body = body, Head = head, Tail = tail, ShinF = paws, ShinB = paws },
}
