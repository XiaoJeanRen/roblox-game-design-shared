-- Dodo (v1, 2026-11-27): Biped template. Fat grey-blue dodo: big round-ish leaning body, short thick neck, large head
-- with a pale bare face, a huge smooth pale beak with a dark hooked tip, small eyes, tiny stubby wings, a raised tuft of
-- curly cream tail feathers, thick yellow legs with dark claws.
local add = { Head = {}, Leg = {}, Tail = {}, Arm = {} }

-- big beak: pale base, dark hooked tip hanging down at the front
table.insert(add.Head, { "box", { 1.0, 1.0, 1.6 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.8, 0.6, 0.5 }, on = "beak", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "tip", mat = "smooth", name = "tip" })
table.insert(add.Head, { "box", { 0.66, 0.4, 0.55 }, on = "tip", face = "bottom", uv = { 0, 0.3 }, sink = 0.06, color = "tip", mat = "smooth" })
-- pale bare face patch round the eyes, eyes
table.insert(add.Head, { "box", { 0.8, 0.7, 0.14 }, on = "skull", face = "right", uv = { 0.45, 0.05 }, sink = 0.07, color = "face", mat = "smooth", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.28, 0.28, 0.1 }, on = "face", face = "right", uv = { 0.1, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- tiny wing: pale tip
table.insert(add.Arm, { "box", { 0.8, 0.4, 0.14 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = 0.07, color = "tuft" })

-- curly tail tuft: spaced curls standing off the tail tip
for _, c in { { -0.55, 20 }, { 0, -15 }, { 0.55, 25 } } do
	table.insert(add.Tail, { "box", { 0.45, 0.45, 0.8 }, on = "tail", face = "bottom", uv = { c[1], 0 }, sink = 0.2, rot = { c[2], 0, 0 }, color = "tuft" })
end

-- claws
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.2, 0.18, 0.28 }, on = "foot", face = "front", uv = { u, -0.15 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Dodo",
	scale = 0.7,
	palette = { base = "4A4E56", wing = "666A70", face = "D8D2C2", beak = "D8CC96", tip = "3E3428", black = "0E0E10", white = "FFFFFF",
		tuft = "EEE6CE", legs = "E6B424", claw = "3A3024" },
	body = { w = 3.3, h = 3.4, d = 3.1, lean = 40, hipAt = 0.2 },
	leg = { len = 2.7, thick = 0.75, x = 0.85, footLen = 1.3, footH = 0.3, color = "legs" },
	neck = { len = 1.5, w = 1.6, d = 1.6, angle = 20, rise = 0.3 },
	head = { w = 1.8, h = 1.7, len = 1.9, fwd = 0.2, up = 0.2 },
	arm = { len = 1.3, thick = 0.32, depth = 1.0, at = 0.72, angle = -30, color = "wing" },
	tail = { len = 1.3, w = 1.3, t = 0.5, angle = 135, rise = 0.6, color = "tuft" },
	add = add,
}
