-- Eagle (v1, 2026-11-27): Biped template. Standing bald eagle: big dark brown upright body, broad folded wings that
-- reach below the body, white head and neck with a stern brow ledge, big smooth yellow hooked beak, pale yellow
-- eyes, brown feathered thighs over yellow shanks and feet with black talons, white tail.
local add = { Head = {}, Shin = {}, Tail = {}, Arm = {} }

-- beak: base block, hooked tip hanging from its front, dark nostril line
table.insert(add.Head, { "box", { 0.85, 0.8, 0.95 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "yellow", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.62, 0.3, 0.45 }, on = "beak", face = "bottom", uv = { 0, 0.7 }, sink = 0.05, color = "yellow", mat = "smooth" })
table.insert(add.Head, { "box", { 0.6, 0.12, 0.1 }, on = "beak", face = "right", uv = { -0.2, 0.3 }, sink = 0.04, color = "dark", mat = "smooth" })
table.insert(add.Head, { "box", { 0.6, 0.12, 0.1 }, on = "beak", face = "left", uv = { 0.2, 0.3 }, sink = 0.04, color = "dark", mat = "smooth" })
-- brow ledge and eyes
table.insert(add.Head, { "box", { 1.86, 0.3, 0.3 }, on = "skull", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "brow", name = "brow" })
table.insert(add.Head, { "box", { 0.42, 0.38, 0.1 }, on = "skull", face = "right", uv = { 0.55, 0.2 }, sink = 0.04, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.08 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", mirror = true })

-- wing feather tips (dark bars near the lower end of each folded wing)
table.insert(add.Arm, { "box", { 2.0, 0.4, 0.14 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = 0.07, color = "dark" })
table.insert(add.Arm, { "box", { 1.6, 0.35, 0.14 }, on = "arm", face = "right", uv = { 0, -0.15 }, sink = 0.07, color = "dark" })

-- talons
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.16, 0.18, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Eagle",
	scale = 0.8,
	palette = { base = "4A2E1A", wing = "3A2314", white = "F4F1EA", brow = "CFC6B4", yellow = "F2B81E", iris = "F5E27A", black = "14161C", dark = "1E1712" },
	body = { w = 2.6, h = 3.6, d = 2.4, lean = 18, hipAt = 0.15 },
	leg = { len = 2.2, thick = 0.62, x = 0.7, knee = true, kneeAt = 0.55, shin = 0.6, shinColor = "yellow", foot = "yellow", footLen = 1.3, footH = 0.25 },
	neck = { len = 0.8, w = 1.8, d = 1.8, angle = 0, color = "white" },
	head = { w = 2.0, h = 1.6, len = 2.1, up = 0.2, fwd = 0.15, color = "white" },
	arm = { len = 3.1, thick = 0.4, depth = 2.4, at = 0.88, angle = -14, color = "wing" },
	tail = { len = 2.0, w = 1.5, t = 0.4, angle = 28, color = "white" },
	add = add,
}
