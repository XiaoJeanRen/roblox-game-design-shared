-- Tenrec (v1, 2026-11-27, Opus batch): Quadruped template. Lowland streaked tenrec: tiny, low and round, black
-- with bright yellow stripes running the length of the back and flanks, a long pointed snout with a pink nose,
-- a crest of longer yellow spines on the neck, short legs, no tail.
local head = {
	-- pink nose tip on the long snout
	{ "box", { 0.3, 0.24, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "pink", mat = "smooth" },
	-- yellow eye patch, then the black eye on it
	{ "box", { 0.38, 0.38, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, sink = 0.06, color = "yellow", name = "patch", mirror = true },
	{ "box", { 0.22, 0.24, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- yellow stripe down the middle of the snout top
	{ "box", { 0.16, 1.4, 0.12 }, on = "muzzle", face = "top", uv = { 0, 0 }, sink = 0.06, color = "yellow" },
	-- small round ears
	{ "box", { 0.3, 0.3, 0.16 }, on = "skull", face = "right", uv = { 0.1, 0.5 }, sink = 0.06, color = "black", mirror = true },
}

-- yellow spine crest on the neck (level neck: face "back" points up, v runs along the neck)
local neck = {}
for i, v in { -0.3, 0.15, 0.6 } do
	for _, u in { -0.45, 0.05, 0.5 } do
		local uu = u + ((i % 2 == 0) and 0.1 or -0.1)
		table.insert(neck, { "box", { 0.14, 0.14, 0.6 }, on = "neck", face = "back", uv = { uu, v }, sink = 0.1, color = "yellow", mat = "smooth" })
	end
end

local body = {
	-- lengthwise yellow stripes on the back
	{ "box", { 0.2, 1.8, 0.12 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.06, color = "yellow" },
	{ "box", { 0.2, 2.2, 0.12 }, on = "body", face = "top", uv = { 0.6, 0 }, sink = 0.06, color = "yellow", mirror = true },
	-- and one along each flank
	{ "box", { 2.2, 0.2, 0.12 }, on = "body", face = "right", uv = { 0, 0.3 }, sink = 0.06, color = "yellow", mirror = true },
}
-- a few short black quills sticking up between the stripes
for i, v in { -0.5, 0.0, 0.5 } do
	local u = (i % 2 == 0) and 0.3 or -0.3
	table.insert(body, { "box", { 0.12, 0.12, 0.35 }, on = "body", face = "top", uv = { u, v }, sink = 0.08, color = "black", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Tenrec",
	scale = 0.6,
	palette = { base = "1A1A1C", yellow = "F2C21A", pink = "E58A9A", black = "0E0E0E", white = "FFFFFF", hoof = "3A2E28" },
	body = { len = 2.8, w = 1.8, h = 1.3 },
	leg = { len = 0.55, thick = 0.45, depth = 0.5, hoofH = 0.15, out = 0.08 },
	neck = { len = 0.9, w = 1.25, d = 1.0, angle = 75, at = 0.15 },
	head = { w = 1.1, h = 0.9, len = 0.9, pitch = 10, up = 0.2, fwd = 0.25, muzzle = { w = 0.5, h = 0.42, len = 1.2, v = -0.2, sink = 0.2 } },
	add = {
		Body = body,
		Neck = neck,
		Head = head,
	},
}
