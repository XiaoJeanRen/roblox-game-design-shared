-- Tortoise (v1, 2026-11-27, Opus batch): Quadruped template. Giant land tortoise (Galapagos / Aldabra): a very tall
-- dark shell built as a rim band plus three stepped tiers, each tier carrying raised brown scutes with gaps, thick
-- grey elephant legs with pale toenails, a long wrinkled neck reaching up and forward, a small blunt head.
local body = {}

-- stepped dome
table.insert(body, { "box", { 3.0, 3.6, 0.8 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "t1" })
table.insert(body, { "box", { 2.2, 2.7, 0.7 }, on = "t1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "t2" })
table.insert(body, { "box", { 1.3, 1.7, 0.5 }, on = "t2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "t3" })

-- raised scutes with gaps (u = forward on side faces)
for _, u in { -0.6, 0, 0.6 } do
	table.insert(body, { "box", { 0.9, 0.55, 0.2 }, on = "t1", face = "right", uv = { u, 0 }, sink = 0.06, color = "scute", mirror = true })
end
for _, u in { -0.45, 0.45 } do
	table.insert(body, { "box", { 0.9, 0.44, 0.2 }, on = "t2", face = "right", uv = { u, 0 }, sink = 0.06, color = "scute", mirror = true })
	table.insert(body, { "box", { 0.85, 0.55, 0.2 }, on = "t1", face = "front", uv = { u, 0 }, sink = 0.06, color = "scute" })
	table.insert(body, { "box", { 0.85, 0.55, 0.2 }, on = "t1", face = "back", uv = { u, 0 }, sink = 0.06, color = "scute" })
end
table.insert(body, { "box", { 0.9, 0.44, 0.2 }, on = "t2", face = "front", uv = { 0, 0 }, sink = 0.06, color = "scute" })
table.insert(body, { "box", { 0.9, 0.44, 0.2 }, on = "t2", face = "back", uv = { 0, 0 }, sink = 0.06, color = "scute" })
-- top scutes on the highest tier (v = forward on a top face)
for _, v in { -0.5, 0.5 } do
	table.insert(body, { "box", { 0.8, 0.6, 0.22 }, on = "t3", face = "top", uv = { 0, v }, sink = 0.06, color = "scute" })
end
-- small marginal scutes along the rim band
for _, u in { -0.72, -0.24, 0.24, 0.72 } do
	table.insert(body, { "box", { 0.7, 0.6, 0.16 }, on = "body", face = "right", uv = { u, 0.1 }, sink = 0.06, color = "scute", mirror = true })
end

-- wrinkle rings around the neck (neck box runs along its local Y)
local neck = {}
for _, y in { -0.55, -0.1, 0.35 } do
	table.insert(neck, { "box", { 0.78, 0.12, 0.8 }, { 0, y, 0 }, "fold", rel = "neck" })
end

-- pale toenails on the front of each foot
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.24, 0.2, 0.16 }, on = "hoof", face = "front", uv = { u, -0.35 }, sink = 0.06, color = "nail", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Tortoise",
	scale = 1.0,
	palette = { base = "5A5244", shell = "2A241C", scute = "54422A", fold = "3A3329", nail = "D8CCB0", black = "100E0C", white = "FFFFFF", hoof = "5A5142" },
	body = { len = 4.0, w = 3.4, h = 1.2, color = "shell" },
	leg = { len = 1.1, thick = 1.1, depth = 1.2, hoofH = 0.35, out = 0.3, inset = 0.2, color = "base" },
	neck = { len = 2.4, w = 0.7, d = 0.72, angle = 32, at = -0.05, color = "base" },
	head = { w = 0.95, h = 0.8, len = 1.05, pitch = -10, up = 0.15, fwd = 0.3, color = "base",
		muzzle = { w = 0.75, h = 0.5, len = 0.35, v = -0.3, sink = 0.3, color = "base" } },
	tail = { len = 0.6, thick = 0.35, angle = 70, at = -0.1, color = "base" },
	add = {
		Body = body,
		Neck = neck,
		Head = {
			{ "box", { 0.24, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.55, 0.07, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.03, color = "black", mat = "smooth" },
			{ "box", { 0.08, 0.08, 0.09 }, on = "muzzle", face = "front", uv = { 0.35, 0.5 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		},
		LegF = nails,
		LegB = nails,
	},
}
