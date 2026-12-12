-- Rat (v1, 2026-11-27, Opus batch): Quadruped template. Grey-brown hunched body (raised hump over the hind half
-- with scruffy fur tufts), long pointed face (muzzle plus a narrower snout tip with a pink nose), big round pink
-- ears, pink feet, and a long thick bare pink tail with darker rings.
local body, head, tail = {}, {}, {}

-- hunched back: a raised hump over the rear half with a smaller step on it
table.insert(body, { "box", { 1.3, 1.9, 0.45 }, on = "body", face = "top", uv = { 0, -0.25 }, sink = 0.08, color = "base", name = "hump" })
table.insert(body, { "box", { 0.9, 1.0, 0.25 }, on = "hump", face = "top", uv = { 0, 0.1 }, sink = 0.05, color = "base", name = "hump2" })
-- scruffy tufts: small triangles, staggered with gaps
for _, p in { { -0.5, 0.6 }, { 0.5, 0.2 }, { -0.5, -0.2 }, { 0.5, -0.6 } } do
	table.insert(body, { "box", { 0.3, 0.3, 0.3 }, on = "hump", face = "top", uv = p, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })
end
for _, u in { -0.6, 0.1 } do
	table.insert(body, { "box", { 0.3, 0.3, 0.3 }, on = "body", face = "right", uv = { u, 0.75 }, sink = 0.15, rot = { 0, 0, 45 }, color = "dark", mirror = true })
end
-- paler belly
table.insert(body, { "box", { 1.0, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- long pointed face: a narrower snout tip on the muzzle, pink nose on its end
table.insert(head, { "box", { 0.46, 0.38, 0.45 }, on = "muzzle", face = "front", uv = { 0, 0.05 }, sink = 0.1, color = "base", name = "tip" })
table.insert(head, { "box", { 0.26, 0.2, 0.14 }, on = "tip", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "pink", mat = "smooth" })
table.insert(head, { "box", { 0.2, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- big round ears with pink insides
table.insert(head, { "box", { 0.6, 0.2, 0.62 }, on = "skull", face = "top", uv = { 0.72, -0.45 }, sink = 0.06, color = "base", name = "ear", mirror = true })
table.insert(head, { "box", { 0.4, 0.4, 0.12 }, on = "ear", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "pink", mirror = true })

-- tail rings (tail local y runs along its length)
for _, y in { -1.3, -0.8, -0.3, 0.2, 0.7, 1.2 } do
	table.insert(tail, { "box", { 0.4, 0.09, 0.4 }, { 0, y, 0 }, "ring", rel = "tail" })
end

return {
	archetype = "Quadruped",
	name = "Rat",
	scale = 0.75,
	palette = { base = "5E534A", dark = "3E352E", belly = "A09284", pink = "E8A5A5", ring = "B9787A", black = "0E0B0A", white = "FFFFFF", hoof = "E8A5A5" },
	body = { len = 3.6, w = 1.6, h = 1.4 },
	leg = { len = 0.5, thick = 0.48, depth = 0.55, hoofH = 0.25, out = 0.1, inset = 0.25 },
	neck = { len = 0.8, w = 1.0, d = 1.0, angle = 80, at = 0.0 },
	head = { w = 1.2, h = 0.95, len = 1.1, pitch = 10, up = 0.15, fwd = 0.35,
		muzzle = { w = 0.72, h = 0.56, len = 0.75, v = -0.25, sink = 0.2 } },
	tail = { len = 3.4, thick = 0.32, angle = 88, at = 0.25, color = "pink" },
	add = { Body = body, Head = head, Tail = tail },
}
