-- Parakeet (v1, 2026-11-27): Flyer template, budgie. Small bright green body, yellow head with violet cheek patches
-- and black throat dots, fine black bars on the back of the head and on the yellow wings (loops), darker green wing
-- ends, blue cere above a small pale hooked beak, long thin blue tail, grey-pink feet.
local head = {
	{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.42 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- blue cere over the beak root
	{ "box", { 0.46, 0.18, 0.14 }, on = "skull", face = "front", uv = { 0, 0.12 }, sink = 0.07, color = "blue", mat = "smooth" },
	-- hooked tip under the beak
	{ "box", { 0.22, 0.16, 0.2 }, on = "beak", face = "bottom", uv = { 0, 0.5 }, sink = 0.07, color = "beakc", mat = "smooth" },
	-- violet cheek patch and the black dots below it
	{ "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.72, -0.3 }, sink = 0.06, color = "violet", mirror = true },
	{ "box", { 0.13, 0.13, 0.1 }, on = "skull", face = "front", uv = { 0.5, -0.72 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.13, 0.13, 0.1 }, on = "skull", face = "front", uv = { 0.15, -0.78 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
}
-- fine black bars on the crown back and the head sides (rear half)
for i, v in { -0.3, -0.75 } do
	table.insert(head, { "box", { 1.15, 0.08, 0.1 }, on = "skull", face = "top", uv = { (i % 2 == 0) and 0.04 or -0.04, v }, sink = 0.05, color = "black" })
end
for _, b in { { u = -0.3, v = 0.55 }, { u = -0.6, v = 0.3 }, { u = -0.3, v = 0.05 } } do
	table.insert(head, { "box", { 0.45, 0.08, 0.1 }, on = "skull", face = "right", uv = { b.u, b.v }, sink = 0.05, color = "black", mirror = true })
end

-- black bars across the yellow wing (staggered rows) and the darker tip
local wing, tip = {}, {}
for i, v in { 0.55, 0.0, -0.55 } do -- scalloped look: short dashes with gaps, rows staggered
	local us = (i % 2 == 0) and { -0.35, 0.35 } or { -0.6, 0.05, 0.65 }
	for _, u in us do
		table.insert(wing, { "box", { 0.42, 0.12, 0.1 }, on = "wing", face = "top", uv = { u, v }, sink = 0.05, color = "black" })
	end
end
for i, v in { 0.35, -0.35 } do
	table.insert(tip, { "box", { 0.42, 0.12, 0.1 }, on = "wingtip", face = "top", uv = { (i % 2 == 0) and 0.1 or -0.4, v }, sink = 0.05, color = "black" })
end

return {
	archetype = "Flyer",
	name = "Parakeet",
	scale = 0.8,
	palette = { base = "47C23A", yellow = "F6DB34", tipc = "2E7A3A", blue = "2C5ED6", violet = "6A5ACD", beakc = "D9C68E", feet = "B88C8C", black = "141414", white = "FAF8F0" },
	body = { len = 1.8, w = 1.3, h = 1.3, float = 3.0 },
	head = { len = 1.2, w = 1.4, h = 1.25, up = 0.3, color = "yellow", beak = { len = 0.35, w = 0.34, h = 0.38, v = -0.35, color = "beakc" } },
	wing = { span = 1.8, chord = 1.5, t = 0.18, at = 0.4, v = 0.4, color = "yellow", tip = { span = 1.6, chord = 1.2, back = 0.3, color = "tipc" } },
	tail = { len = 2.3, w = 0.42, t = 0.16, up = 0.1, color = "blue" },
	feet = { len = 0.4, t = 0.18, color = "feet", at = 0.7 },
	add = {
		Head = head,
		Wing = wing,
		WingTip = tip,
		Tail = {
			-- narrower long point at the end
			{ "box", { 0.26, 0.12, 0.7 }, { 0, 0, 1.4 }, "blue", rel = "tail" },
		},
	},
}
