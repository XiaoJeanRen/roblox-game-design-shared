-- Bongo (v1, 2026-11-27, Opus batch): Quadruped template. Forest antelope: deep chestnut-red coat with thin
-- white vertical stripes, heavy smooth lyre-shaped horns (a chain of thick `rel` segments that bends out, then
-- back in, no helix like the Kudu) with pale tips, a white chevron between the eyes, white cheek spots, and black
-- and white banded legs.
local head = {
	{ "box", { 0.46, 0.28, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	-- white lip band
	{ "box", { 0.7, 0.14, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.65 }, sink = 0.06, color = "white" },
	{ "box", { 0.3, 0.32, 0.14 }, on = "skull", face = "front", uv = { 0.58, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- white chevron between the eyes
	{ "box", { 0.36, 0.1, 0.1 }, on = "skull", face = "front", uv = { 0.14, 0.05 }, sink = 0.03, rot = { 0, 0, -35 }, color = "white" },
	{ "box", { 0.36, 0.1, 0.11 }, on = "skull", face = "front", uv = { -0.14, 0.05 }, sink = 0.04, rot = { 0, 0, 35 }, color = "white" },
	-- white cheek spots
	{ "box", { 0.28, 0.24, 0.12 }, on = "skull", face = "right", uv = { -0.45, -0.45 }, sink = 0.06, color = "white", mirror = true },
	-- big ears out to the sides, pale inside
	{ "box", { 0.16, 0.7, 0.85 }, on = "skull", face = "right", uv = { 0.35, 0.4 }, sink = 0.1, rot = { 0, 0, -25 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.45, 0.45, 0.06 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "inner", mirror = true },
}

-- heavy lyre horns: up and back, bending out, then curving back in at the top
local N, L = 6, 0.42
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.36 - 0.025 * (i - 1)
		local p = { "box", { t, L + 0.06, t }, nil, (i >= N - 1) and "tip" or "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.3 * side, 0.6, 0.2 }, "skull", { 32, 0, -22 * side }
		else
			p[3], p.rel, p.rot = { 0, L * 0.88, 0 }, "horn" .. tag .. (i - 1), { -8, 0, (i <= 2 and -8 or 16) * side }
		end
		table.insert(head, p)
	end
end

-- a dozen thin white stripes (six per side)
local body = {}
for _, u in { -0.6, -0.36, -0.12, 0.12, 0.36, 0.6 } do
	table.insert(body, { "box", { 0.11, 1.15, 0.12 }, on = "body", face = "right", uv = { u, 0.12 }, sink = 0.06, color = "white", mirror = true })
end
-- dark spine crest
table.insert(body, { "box", { 0.2, 2.9, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" })

-- banded legs: white sock (template), then a black band and a white band above it
local function bands(thick, depth)
	return {
		{ "box", { thick + 0.12, 0.22, depth + 0.12 }, { 0, -0.42, 0 }, "black", rel = "leg" },
		{ "box", { thick + 0.16, 0.16, depth + 0.16 }, { 0, -0.12, 0 }, "white", rel = "leg" },
	}
end

return {
	archetype = "Quadruped",
	name = "Bongo",
	scale = 0.85,
	palette = { base = "6A2210", dark = "3A1A10", white = "F2EEE6", inner = "D8B8A8", horn = "3A2C22", tip = "E0D4BC", black = "120E0B", hoof = "1E1612" },
	body = { len = 4.0, w = 1.9, h = 1.8, chest = true, rump = true },
	leg = { len = 2.0, thick = 0.56, depth = 0.64, hoofH = 0.32, sock = { h = 0.5, color = "white" } },
	neck = { len = 1.4, w = 1.1, d = 1.2, angle = 35, at = 0.3 },
	head = { w = 1.2, h = 1.1, len = 1.3, pitch = 12, up = 0.2, fwd = 0.3, muzzle = { w = 0.9, h = 0.72, len = 0.75, v = -0.3, sink = 0.3 } },
	tail = { len = 1.0, thick = 0.26, angle = 25, at = 0.3, tuft = { thick = 0.36, len = 0.4, color = "dark" } },
	add = { Body = body, Head = head, LegF = bands(0.56, 0.64), LegB = bands(0.56 * 1.05, 0.64 * 1.3) },
}
