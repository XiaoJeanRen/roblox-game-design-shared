-- Coati (v1, 2026-11-27, Opus batch): Quadruped template. Slim brown coati with a long snout that turns up at
-- the dark tip, white marks around the snout and eyes, small round ears, long pale claws, and a very long thin
-- tail held straight up with dark rings.
local claws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.1, 0.1, 0.36 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

local tail = {}
for _, y in { -1.25, -0.65, -0.05, 0.55, 1.15 } do
	table.insert(tail, { "box", { 0.4, 0.24, 0.4 }, { 0, y, 0 }, "dark", rel = "tail" })
end

return {
	archetype = "Quadruped",
	name = "Coati",
	scale = 0.8,
	palette = { base = "7A4E2C", light = "C8A47A", white = "F4EEE4", dark = "2C1C12", black = "0C0806", claw = "EAE0CC", hoof = "2C1C12" },
	body = { len = 3.2, w = 1.4, h = 1.3 },
	leg = { len = 1.1, thick = 0.48, depth = 0.54, hoofH = 0.3, out = 0.1, inset = 0.22, hind = { thick = 1.05, depth = 1.1, lean = 0 } },
	neck = { len = 1.0, w = 0.9, d = 0.9, angle = 60, at = 0.2 },
	head = { w = 1.1, h = 0.95, len = 0.95, pitch = 18, up = 0.2, fwd = 0.3, muzzle = { w = 0.42, h = 0.38, len = 1.35, v = -0.3, sink = 0.15 } },
	tail = { len = 3.3, thick = 0.32, angle = 172, at = 0.32 },
	add = {
		Body = {
			{ "box", { 0.8, 2.2, 0.12 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "light" },
		},
		Head = {
			-- white band round the snout, then the dark upturned tip
			{ "box", { 0.5, 0.46, 0.24 }, { 0, 0, 0.05 }, "white", rel = "muzzle" },
			{ "box", { 0.34, 0.3, 0.24 }, on = "muzzle", face = "front", uv = { 0, 0.0 }, sink = 0.05, color = "dark", name = "tip" },
			{ "box", { 0.3, 0.2, 0.34 }, on = "tip", face = "top", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			-- eyes with white marks above and below
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.25 }, color = "dark", name = "ring", mirror = true },
			{ "box", { 0.18, 0.2, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.12, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.72 }, sink = 0.06, color = "white", mirror = true },
			{ "box", { 0.34, 0.12, 0.12 }, on = "skull", face = "front", uv = { 0.55, -0.25 }, sink = 0.06, color = "white", mirror = true },
			-- small round ears with pale rims
			{ "box", { 0.34, 0.2, 0.3 }, on = "skull", face = "top", uv = { 0.65, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.22, 0.16, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "light", mirror = true },
		},
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
