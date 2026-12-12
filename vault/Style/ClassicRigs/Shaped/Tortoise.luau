-- Tortoise (shaped, 2026-11-28 rollout): Animals/Tortoise.luau with the shaping pass. Quadruped template, semi-sprawl.
-- Joints and ends: thick grey column legs that leave the shell slightly outward (small splay: elbows a little out,
-- lower leg nearly straight down), round elephant-like feet a bit wider at the sole with pale blunt nails; a long
-- wrinkled neck reaching forward and up from under the shell front; a small blunt head with a beak-like snout; a
-- tiny tail tucked under the shell rear, off the ground.
-- Reads as itself by: the tall dark stepped dome with raised brown scutes separated by dark seams (a pattern on
-- every tier), the elephant feet, the long ringed neck (Turtle: flat green shell, short neck; Glyptodon: pale
-- tiled armour, armoured tail, short neck).
local body, neck, nails = {}, {}, {}

-- stepped dome: three tiers on the rim band
table.insert(body, { "box", { 3.0, 3.6, 0.8 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "t1", bevel = 0.14 })
table.insert(body, { "box", { 2.2, 2.7, 0.7 }, on = "t1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "t2", bevel = 0.12 })
table.insert(body, { "box", { 1.3, 1.7, 0.5 }, on = "t2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "t3", bevel = 0.1 })

-- raised scutes with dark seams between them (u = forward on side faces)
for _, u in { -0.62, 0, 0.62 } do
	table.insert(body, { "box", { 0.95, 0.55, 0.18 }, on = "t1", face = "right", uv = { u, 0 }, sink = 0.08, color = "scute", mirror = true })
end
for _, u in { -0.45, 0.45 } do
	table.insert(body, { "box", { 1.0, 0.45, 0.18 }, on = "t2", face = "right", uv = { u, 0 }, sink = 0.08, color = "scute", mirror = true })
	table.insert(body, { "box", { 0.85, 0.55, 0.18 }, on = "t1", face = "front", uv = { u, 0 }, sink = 0.08, color = "scute" })
	table.insert(body, { "box", { 0.85, 0.55, 0.18 }, on = "t1", face = "back", uv = { u, 0 }, sink = 0.08, color = "scute" })
end
table.insert(body, { "box", { 0.95, 0.45, 0.18 }, on = "t2", face = "front", uv = { 0, 0 }, sink = 0.08, color = "scute" })
table.insert(body, { "box", { 0.95, 0.45, 0.18 }, on = "t2", face = "back", uv = { 0, 0 }, sink = 0.08, color = "scute" })
-- top scutes on the highest tier (v = forward on a top face), with a lighter centre each
for _, v in { -0.48, 0.48 } do
	table.insert(body, { "box", { 0.95, 0.7, 0.16 }, on = "t3", face = "top", uv = { 0, v }, sink = 0.06, color = "scute", name = "top" .. (v > 0 and "F" or "B") })
	table.insert(body, { "box", { 0.4, 0.3, 0.1 }, on = "top" .. (v > 0 and "F" or "B"), face = "top", uv = { 0, 0 }, sink = 0.05, color = "ring" })
end
-- small marginal scutes along the rim band (sides, front, back)
for _, u in { -0.72, -0.24, 0.24, 0.72 } do
	table.insert(body, { "box", { 0.68, 0.62, 0.16 }, on = "body", face = "right", uv = { u, 0.05 }, sink = 0.07, color = "scute", mirror = true })
end
for _, u in { -0.6, 0, 0.6 } do
	table.insert(body, { "box", { 0.8, 0.62, 0.16 }, on = "body", face = "back", uv = { u, 0.05 }, sink = 0.07, color = "scute" })
end
for _, u in { -0.62, 0.62 } do
	table.insert(body, { "box", { 0.8, 0.62, 0.16 }, on = "body", face = "front", uv = { u, 0.05 }, sink = 0.07, color = "scute" })
end

-- wrinkle rings around the tapered neck (rel neck, +y = head end): section s = 1 - (1 - taper) * (y / len + 0.5)
local nl, nw, nd, ntp = 2.4, 0.7, 0.72, 0.88
for _, y in { -0.6, -0.1, 0.4 } do
	local s = 1 - (1 - ntp) * (y / nl + 0.5)
	table.insert(neck, { "box", { nw * s + 0.08, 0.12, nd * s + 0.08 }, { 0, y, 0 }, "fold", rel = "neck" })
end

-- pale blunt nails high on the foot front
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.26, 0.2, 0.16 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.09, color = "nail", mat = "smooth",
		taper = { 0.75, { 1, 0.55 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Tortoise",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "5A5244", shell = "2A241C", scute = "54422A", ring = "6E5634", fold = "3A3329", nail = "D8CCB0", black = "100E0C", white = "FFFFFF", hoof = "5A5142" },
	body = { len = 4.0, w = 3.4, h = 1.2, color = "shell" },
	-- graviportal pillar legs (owner rule 2026-11-28): thick 0.46 x body w, near-straight columns
	leg = { len = 1.1, thick = 1.55, depth = 1.45, hoofH = 0.35, out = 0.25, inset = 0.25, color = "base", knee = true, kneeAt = 0.6,
		shape = { taper = 0.92, flare = 1.1, shoulder = 0.3, splay = 14, shinTaper = 1.0, hoofSlope = 0.9 },
		hind = { thick = 1.0, depth = 1.0, lean = 0, hock = 0 } },
	neck = { len = nl, w = nw, d = nd, angle = 34, at = -0.05, color = "base", taper = ntp },
	head = { w = 0.95, h = 0.8, len = 1.05, pitch = -10, up = 0.15, fwd = 0.3, color = "base",
		muzzle = { w = 0.75, h = 0.5, len = 0.38, v = -0.3, sink = 0.3, color = "base", taper = { 0.8, { 1, 0.7 } } } },
	tail = { len = 0.6, thick = 0.32, angle = 75, at = -0.1, segments = 2, curve = 8, taper = 0.45, color = "base" },
	add = {
		Body = body,
		Neck = neck,
		Head = {
			{ "box", { 0.24, 0.26, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.07, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "black", mat = "smooth" },
			{ "box", { 0.08, 0.08, 0.09 }, on = "muzzle", face = "front", uv = { 0.35, 0.2 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		},
		ShinF = nails,
		ShinB = nails,
	},
}
