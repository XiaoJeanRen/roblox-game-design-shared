-- Spoonbill (v1, 2026-11-27): Biped template. Roseate spoonbill: pink leaning body on medium red legs, straight
-- forward-sloping neck (no flamingo S-curve), bare pale-green head, long flat dark bill widening into a round spoon
-- at the end, dark pink patch on the wings and shoulders.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {} }

-- long flat bill and its spoon tip (two layers so the end reads round)
table.insert(add.Head, { "box", { 0.34, 0.2, 1.9 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 1.05, 0.2, 0.7 }, on = "bill", face = "front", uv = { 0, 0 }, sink = 0.05, color = "bill", mat = "smooth", name = "spoon" })
table.insert(add.Head, { "box", { 0.7, 0.18, 0.22 }, on = "spoon", face = "front", uv = { 0, 0 }, sink = 0.04, color = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.7, 0.18, 0.22 }, on = "spoon", face = "back", uv = { 0, 0.02 }, sink = 0.06, color = "bill", mat = "smooth" })

-- eyes: red iris with a black pupil on the bare green head
table.insert(add.Head, { "box", { 0.24, 0.24, 0.14 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, sink = 0.04, color = "red", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- dark pink shoulder patch on the body sides and on the wing tops
table.insert(add.Body, { "box", { 0.14, 1.0, 0.9 }, on = "body", face = "right", uv = { 0.15, 0.5 }, sink = 0.07, color = "deep", mirror = true })
table.insert(add.Arm, { "box", { 1.0, 0.9, 0.14 }, on = "arm", face = "right", uv = { 0, 0.4 }, sink = 0.07, color = "deep" })
-- pale tail end
table.insert(add.Arm, { "box", { 1.0, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.7 }, sink = 0.09, color = "pale" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.12, 0.12, 0.3 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "legs", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Spoonbill",
	scale = 0.7,
	palette = { base = "E8869E", deep = "B83E5E", pale = "F6C8D4", head = "8EA67A", bill = "4A4A44", red = "C82A24",
		black = "121214", legs = "A82A2A" },
	body = { w = 1.9, h = 3.0, d = 1.8, lean = 62, hipAt = 0.3 },
	leg = { len = 3.0, thick = 0.36, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 1.2, footH = 0.2 },
	neck = { len = 2.0, w = 0.7, d = 0.72, angle = 28, rise = 0.3 },
	head = { w = 0.9, h = 0.85, len = 1.1, pitch = 22, fwd = 0.25, up = 0.05, color = "head" },
	arm = { len = 2.4, thick = 0.3, depth = 1.3, at = 0.75, angle = -62, color = "base" },
	tail = { len = 0.9, w = 1.0, t = 0.3, angle = 115, rise = 0.4, color = "pale" },
	add = add,
}
