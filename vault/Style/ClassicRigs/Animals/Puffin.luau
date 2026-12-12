-- Puffin (v1, 2026-11-27): Biped template. Atlantic puffin: small upright black body with a white belly, black head
-- with big white face patches, a huge tall triangular smooth bill in blue-grey, yellow and orange bands, black eyes
-- with a dark mark above, short black wings and tail, short orange legs and feet.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {} }

-- bill: stepped boxes shrinking toward the tip read as a tall triangle from the side
table.insert(add.Head, { "box", { 0.95, 1.25, 0.3 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "slate", mat = "smooth", name = "bill1" })
table.insert(add.Head, { "box", { 0.85, 1.05, 0.3 }, on = "bill1", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "yellow", mat = "smooth", name = "bill2" })
table.insert(add.Head, { "box", { 0.75, 0.85, 0.35 }, on = "bill2", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "orange", mat = "smooth", name = "bill3" })
table.insert(add.Head, { "box", { 0.62, 0.55, 0.35 }, on = "bill3", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "orange", mat = "smooth", name = "bill4" })
table.insert(add.Head, { "box", { 0.48, 0.28, 0.25 }, on = "bill4", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "orange", mat = "smooth" })
-- white face patches, eyes with a red ring and a dark mark above
table.insert(add.Head, { "box", { 1.4, 1.25, 0.14 }, on = "skull", face = "right", uv = { 0.28, -0.08 }, sink = 0.07, color = "white", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.4, 0.1 }, on = "face", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.42, 0.14, 0.1 }, on = "face", face = "right", uv = { 0.3, 0.72 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

-- white belly
table.insert(add.Body, { "box", { 1.9, 2.1, 0.14 }, on = "body", face = "front", uv = { 0, -0.12 }, sink = 0.07, color = "white" })

-- dark claws
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.16, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Puffin",
	scale = 0.65,
	palette = { base = "1C1C22", white = "F4F2EC", slate = "5E6A78", yellow = "F2C230", orange = "F06A1E", ring = "D8402A",
		black = "0C0C0E", claw = "4A2A14" },
	body = { w = 2.3, h = 2.7, d = 2.1, lean = 12, hipAt = 0.15 },
	leg = { len = 1.1, thick = 0.5, x = 0.6, footLen = 1.1, footH = 0.25, color = "orange", foot = "orange" },
	neck = { len = 0.9, w = 1.6, d = 1.6, angle = 0 },
	head = { w = 1.8, h = 1.7, len = 1.7, fwd = 0.15, up = 0.2 },
	arm = { len = 1.8, thick = 0.32, depth = 1.3, at = 0.78, angle = -12 },
	tail = { len = 0.9, w = 1.1, t = 0.3, angle = 120, rise = 0.3 },
	add = add,
}
