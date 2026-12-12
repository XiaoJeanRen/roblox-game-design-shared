-- Eland (v1, 2026-11-27, Opus batch): Quadruped template. Common eland: a very big heavy tan antelope with a
-- shoulder hump, a hanging dewlap under the neck, thin pale stripes down the sides and short thick spiral horns
-- swept back (a short stepped helix chain of `rel` boxes, like Kudu's but fewer, thicker segments).
local head = {
	{ "box", { 0.42, 0.28, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.32, 0.14 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- small ears out to the sides
	{ "box", { 0.14, 0.5, 0.7 }, on = "skull", face = "right", uv = { -0.35, 0.45 }, sink = 0.08, rot = { 0, 0, -25 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.34, 0.3, 0.06 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "inner", mirror = true },
}

-- short thick spiral horns, swept back
local N, L = 5, 0.32
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.34 - 0.03 * (i - 1)
		local p = { "box", { t, L + 0.05, t }, nil, (i == N) and "tip" or "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.26 * side, 0.6, -0.05 }, "skull", { 60, 0, -12 * side }
		else
			p[3], p.rel, p.rot = { 0.06 * side, L * 0.85, 0 }, "horn" .. tag .. (i - 1), { -6, 50 * side, 0 }
		end
		table.insert(head, p)
	end
end

local body = {
	-- pale belly
	{ "box", { 1.1, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
	-- shoulder hump (top face: {width, forward, height})
	{ "box", { 1.4, 1.3, 1.0 }, on = "body", face = "top", uv = { 0, 0.4 }, sink = 0.1, color = "hump", name = "hump" },
	-- hanging dewlap at the chest front, below the neck
	{ "box", { 0.6, 1.3, 0.7 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "dark" },
}
for _, u in { -0.35, -0.1, 0.15, 0.4 } do
	table.insert(body, { "box", { 0.1, 1.2, 0.12 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.06, color = "white", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Eland",
	scale = 1.0,
	palette = { base = "8C6A44", hump = "6E5236", dark = "5A4430", pale = "C8B494", white = "EDE6D6", inner = "D0B89C", horn = "3A2E24", tip = "1E1814", black = "120E0B", hoof = "2A221C" },
	body = { len = 4.6, w = 2.1, h = 2.1, chest = true },
	leg = { len = 2.3, thick = 0.62, depth = 0.7, hoofH = 0.32 },
	neck = { len = 1.5, w = 1.1, d = 1.3, angle = 30, at = 0.3 },
	head = { w = 1.2, h = 1.1, len = 1.35, pitch = 10, up = 0.2, fwd = 0.3, muzzle = { w = 0.9, h = 0.75, len = 0.75, v = -0.3, sink = 0.3 } },
	tail = { len = 1.2, thick = 0.25, angle = 15, at = 0.3, tuft = { thick = 0.38, len = 0.4, color = "dark" } },
	add = { Body = body, Head = head },
}
