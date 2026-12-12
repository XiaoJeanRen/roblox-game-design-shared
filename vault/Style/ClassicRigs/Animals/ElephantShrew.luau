-- ElephantShrew (v1, 2026-11-27, Opus batch): Quadruped template. Small rusty animal on thin stilt legs with a long
-- bendy trunk-like nose (pink tip), large dark eyes in white rings, big round upright ears, a chequered back of
-- pale and dark squares, and a long thin tail.
local head = {
	-- nose: second segment bends down, pink tip
	{ "box", { 0.18, 0.18, 0.45 }, on = "muzzle", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "head", rot = { -22, 0, 0 }, name = "nose2" },
	{ "box", { 0.2, 0.2, 0.14 }, on = "nose2", face = "front", uv = { 0, 0 }, sink = 0.05, color = "pink", mat = "smooth" },
	-- big eyes in white rings on the skull sides
	{ "box", { 0.4, 0.38, 0.1 }, on = "skull", face = "right", uv = { -0.2, 0.25 }, color = "white", name = "ring", mirror = true },
	{ "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
}
-- big round upright ears
for _, side in { 1, -1 } do
	local e = "ear" .. (side > 0 and "R" or "L")
	table.insert(head, { "box", { 0.46, 0.5, 0.12 }, { 0.3 * side, 0.55, 0.12 }, "head", rel = "skull", rot = { 0, 0, -10 * side }, name = e })
	table.insert(head, { "box", { 0.32, 0.14, 0.12 }, { 0, 0.3, 0 }, "head", rel = e }) -- rounded top step
	table.insert(head, { "box", { 0.3, 0.34, 0.06 }, { 0, -0.02, -0.08 }, "pink", rel = e })
end

-- chequered back: pale and dark squares alternating, with gaps and different sinks
local body = {}
local us, vs = { -0.55, 0, 0.55 }, { -0.66, -0.22, 0.22, 0.66 }
for i, u in us do
	for j, v in vs do
		local pale = (i + j) % 2 == 0
		table.insert(body, { "box", { 0.22, 0.28, pale and 0.14 or 0.12 }, on = "body", face = "top", uv = { u, v },
			sink = pale and 0.07 or 0.06, color = pale and "pale" or "dark" })
	end
end

return {
	archetype = "Quadruped",
	name = "ElephantShrew",
	scale = 0.8,
	palette = { base = "66301A", head = "6E5C48", pale = "E2D4B4", dark = "2E1E14", pink = "C98A88", white = "FFFFFF", black = "121010", leg = "5A4C40", hoof = "3A302A" },
	body = { len = 1.8, w = 1.0, h = 0.9 },
	leg = { len = 1.6, thick = 0.22, depth = 0.24, hoofH = 0.12, out = 0.06, color = "leg" },
	neck = { len = 0.6, w = 0.7, d = 0.65, angle = 55, at = 0.3, color = "head" },
	head = { w = 0.85, h = 0.75, len = 0.75, pitch = 5, up = 0.2, fwd = 0.25, color = "head", muzzle = { w = 0.26, h = 0.24, len = 0.8, v = -0.35, sink = 0.15 } },
	tail = { len = 1.7, thick = 0.14, angle = 60, at = 0.3, color = "head" },
	add = {
		Body = body,
		Head = head,
	},
}
