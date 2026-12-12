-- Serval (v1, 2026-11-27, Opus batch): Quadruped template. Slim golden cat on very long legs with a small head and
-- huge upright rounded ears (black backs with a white bar), bold black spots on the body that turn into stripes on
-- the neck, white muzzle, and a short black-ringed tail with a black tip.
local head = {
	{ "box", { 0.28, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- black tear line under each eye
	{ "box", { 0.08, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.75, -0.45 }, sink = 0.08, color = "black", mirror = true },
	-- white chin
	{ "box", { 0.5, 0.4, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
	-- black stripe on the forehead
	{ "box", { 0.12, 0.6, 0.12 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.06, color = "black" },
}

-- huge upright ears: base-coloured front, black back, white bar across the back
for _, side in { 1, -1 } do
	local e = "ear" .. (side > 0 and "R" or "L")
	table.insert(head, { "box", { 0.5, 0.95, 0.22 }, { 0.3 * side, 0.82, 0.12 }, "base", rel = "skull", rot = { 0, 0, -8 * side }, name = e })
	table.insert(head, { "box", { 0.4, 0.2, 0.1 }, { 0, 0.58, 0 }, "base", rel = e }) -- rounded top step
	table.insert(head, { "box", { 0.54, 0.8, 0.08 }, { 0, -0.02, 0.13 }, "black", rel = e })
	table.insert(head, { "box", { 0.36, 0.14, 0.06 }, { 0, 0.08, 0.19 }, "white", rel = e })
end

-- spots on the flanks
local body = {
	{ "box", { 0.8, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
}
local spots = { { -0.65, 0.35 }, { -0.2, 0.5 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { -0.45, -0.2 }, { 0.05, -0.1 }, { 0.5, -0.25 }, { -0.75, -0.45 } }
for _, s in spots do
	table.insert(body, { "box", { 0.28, 0.26, 0.12 }, on = "body", face = "right", uv = s, sink = 0.06, color = "black", mirror = true })
end
-- two spots on the back
table.insert(body, { "box", { 0.26, 0.3, 0.12 }, on = "body", face = "top", uv = { 0.4, 0.2 }, sink = 0.06, color = "black", mirror = true })
table.insert(body, { "box", { 0.26, 0.3, 0.12 }, on = "body", face = "top", uv = { -0.4, -0.4 }, sink = 0.06, color = "black", mirror = true })

-- neck: spots merge into stripes running down the neck
local neck = {
	{ "box", { 0.14, 0.9, 0.12 }, on = "neck", face = "right", uv = { -0.35, 0 }, sink = 0.06, color = "black", mirror = true },
	{ "box", { 0.14, 0.9, 0.12 }, on = "neck", face = "right", uv = { 0.35, 0.05 }, sink = 0.06, color = "black", mirror = true },
	{ "box", { 0.14, 0.9, 0.12 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.06, color = "black" },
}

-- spots on the upper legs
local leg = {
	{ "box", { 0.2, 0.2, 0.12 }, on = "leg", face = "right", uv = { 0.1, 0.5 }, sink = 0.06, color = "black" },
}

-- short tail with black rings and a black tip
local tail = {
	{ "box", { 0.41, 0.12, 0.41 }, { 0, 0.1, 0 }, "black", rel = "tail" },
	{ "box", { 0.41, 0.12, 0.41 }, { 0, -0.15, 0 }, "black", rel = "tail" },
	{ "box", { 0.41, 0.2, 0.41 }, { 0, -0.36, 0 }, "black", rel = "tail" },
}

return {
	archetype = "Quadruped",
	name = "Serval",
	scale = 0.8,
	palette = { base = "C4862E", pale = "F3E6C8", white = "FFFFFF", black = "141110", hoof = "A56E22" },
	body = { len = 3.0, w = 1.3, h = 1.2 },
	leg = { len = 2.6, thick = 0.42, depth = 0.46, hoofH = 0.2, out = 0.06 },
	neck = { len = 1.2, w = 0.75, d = 0.8, angle = 30, at = 0.3 },
	head = { w = 0.95, h = 0.85, len = 0.85, pitch = 5, up = 0.2, fwd = 0.25, muzzle = { w = 0.6, h = 0.42, len = 0.35, v = -0.3, sink = 0.15 } },
	tail = { len = 0.9, thick = 0.33, angle = 55, at = 0.3 },
	add = {
		Body = body,
		Neck = neck,
		Head = head,
		LegF = leg,
		LegB = leg,
		Tail = tail,
	},
}
