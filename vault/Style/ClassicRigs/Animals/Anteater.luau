-- Anteater (v1, 2026-11-27, Opus batch): Quadruped template. Giant anteater: tall grey body, small head with a very
-- long thin tube snout, a black diagonal shoulder band edged in white, thick pale front legs with black wrist bands
-- and big white claws, thinner hind legs, and a huge dark bushy tail carried like a flag.
local body, head, tail, claws = {}, {}, {}, {}

-- diagonal shoulder band (side faces: u = forward), white edge above it, black chest panel below the neck
table.insert(body, { "box", { 2.6, 0.7, 0.14 }, on = "body", face = "right", uv = { 0.3, -0.05 }, sink = 0.07, rot = { -20, 0, 0 }, color = "black", mirror = true })
table.insert(body, { "box", { 2.3, 0.22, 0.18 }, on = "body", face = "right", uv = { 0.37, 0.32 }, sink = 0.1, rot = { -20, 0, 0 }, color = "white", mirror = true })
table.insert(body, { "box", { 1.3, 0.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "black" })

-- eyes, tiny round ears, dark snout tip
table.insert(head, { "box", { 0.18, 0.2, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.3, 0.3, 0.2 }, on = "skull", face = "top", uv = { 0.6, -0.55 }, sink = 0.06, color = "base", mirror = true })
table.insert(head, { "box", { 0.3, 0.26, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth" })

-- huge flat bushy tail: a tall plume round the tail box (tail local +Z = up, -Y = toward the tip)
table.insert(tail, { "box", { 1.1, 2.6, 2.3 }, { 0, -0.1, -0.6 }, "tailc", rel = "tail" })

for _, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.18, 0.16, 0.28 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Anteater",
	scale = 0.85,
	palette = { base = "5E564C", black = "161414", white = "F2EEE6", pale = "A39A8C", tailc = "3E3832", claw = "EDE6D6", hoof = "A39A8C" },
	body = { len = 4.0, w = 1.8, h = 1.9 },
	leg = { len = 1.3, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.05, inset = 0.25, color = "pale",
		sock = { h = 0.35, color = "black" }, hind = { thick = 0.8, depth = 1.0, lean = 0 } },
	neck = { len = 1.3, w = 1.2, d = 1.3, angle = 75, at = 0.15 },
	head = { w = 1.05, h = 0.9, len = 1.0, pitch = 10, up = 0.1, fwd = 0.3,
		muzzle = { w = 0.5, h = 0.48, len = 2.4, v = -0.25, sink = 0.1 } },
	tail = { len = 2.6, thick = 0.9, angle = 100, at = 0.3, color = "tailc" },
	add = { Body = body, Head = head, Tail = tail, LegF = claws, LegB = {} },
}
