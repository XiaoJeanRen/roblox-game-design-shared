-- Emu (v1, 2026-11-27): Biped template. Shaggy grey-brown haystack body built as stepped wrap layers that hang lower
-- toward the belly, with hanging tufts; long bare blue-grey neck (shorter than the Ostrich's), small dark head with a
-- flat smooth beak, strong grey legs with knees and three big toes.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Tail = {} }

-- haystack layers: wrap boxes around the body, each lower and wider than the last (body front = belly, faces down)
table.insert(add.Body, { "box", { 2.9, 4.0, 1.9 }, { 0, -0.1, -0.3 }, "dark", rel = "body", name = "layer1" })
table.insert(add.Body, { "box", { 3.2, 3.9, 1.0 }, { 0, -0.35, -1.0 }, "mid", rel = "body", name = "layer2" })
-- hanging tufts under the lowest layer
for _, p in { { -0.6, 0.55 }, { 0, 0.2 }, { 0.6, 0.55 }, { -0.6, -0.4 }, { 0.6, -0.4 } } do
	table.insert(add.Body, { "box", { 0.42, 0.42, 0.4 }, on = "layer2", face = "front", uv = { p[1], p[2] }, sink = 0.1, color = "dark" })
end
-- shaggy feathered collar where the neck leaves the body
table.insert(add.Neck, { "box", { 1.0, 0.8, 1.0 }, { 0, -0.6, 0 }, "mid", rel = "neck" })

-- small head: flat smooth beak, eyes, nostril line
table.insert(add.Head, { "box", { 0.55, 0.3, 0.6 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.15, 0.25 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.15, 0.06 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.32, 0.2 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.08, color = "base" })

-- three big toes with claws
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.2, 0.18, 0.45 }, on = "foot", face = "front", uv = { u, -0.15 }, sink = 0.05, color = "leg", name = "toe" .. tostring(u) })
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.1 }, on = "toe" .. tostring(u), face = "front", uv = { 0, -0.2 }, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Emu",
	scale = 0.9,
	palette = { base = "8C7860", mid = "6A5640", dark = "3E3024", light = "8C7860", neck = "56606C", head = "343A44", beak = "2A2A2E", eye = "B8702A", black = "141210", leg = "6A645C", claw = "2A2622" },
	body = { w = 2.6, h = 4.0, d = 2.2, lean = 80, hipAt = 0.4 },
	leg = { len = 3.8, thick = 0.8, depth = 0.9, out = 0.1, knee = true, kneeAt = 0.5, shin = 0.65, footLen = 1.3, footH = 0.3, color = "leg" },
	neck = { len = 2.8, w = 0.6, d = 0.62, angle = 10, rise = 0.3, color = "neck" },
	head = { w = 0.85, h = 0.8, len = 1.05, fwd = 0.25, up = 0.05, color = "head" },
	tail = { len = 1.0, w = 1.5, t = 0.5, angle = 125, rise = 0.5, color = "light" },
	add = add,
}
