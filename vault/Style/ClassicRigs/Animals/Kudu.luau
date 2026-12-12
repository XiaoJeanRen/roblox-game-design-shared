-- Kudu (v1, 2026-11-27, Opus batch): Quadruped template. Greater kudu: a tall grey-brown antelope with thin white
-- vertical stripes down the body sides, a white chevron between the eyes, big round ears held out sideways, and
-- two long spiral horns: a chain of `rel` box segments, each one offset sideways and turned 45 degrees about the
-- chain axis, so the chain winds upward as a stepped helix, ending in pale tips.
local head = {
	{ "box", { 0.42, 0.28, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.32, 0.14 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- white chevron between the eyes (two bars in a V)
	{ "box", { 0.34, 0.1, 0.1 }, on = "skull", face = "front", uv = { 0.13, 0.12 }, sink = 0.03, rot = { 0, 0, -35 }, color = "white" },
	{ "box", { 0.34, 0.1, 0.11 }, on = "skull", face = "front", uv = { -0.13, 0.12 }, sink = 0.04, rot = { 0, 0, 35 }, color = "white" },
	-- white chin
	{ "box", { 0.6, 0.5, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	-- big round ears held out to the sides, pale inside
	{ "box", { 0.16, 0.8, 0.95 }, on = "skull", face = "right", uv = { -0.35, 0.45 }, sink = 0.1, rot = { 0, 0, -20 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.5, 0.5, 0.06 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "inner", mirror = true },
}

-- spiral horns
local N, L = 10, 0.4
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.32 - 0.016 * (i - 1)
		local p = { "box", { t, L + 0.05, t }, nil, (i >= N - 1) and "tip" or "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.32 * side, 0.6, 0.15 }, "skull", { 26, 0, -18 * side }
		else
			p[3], p.rel, p.rot = { 0.24 * side, L * 0.85, 0 }, "horn" .. tag .. (i - 1), { 0, 55 * side, 0 }
		end
		table.insert(head, p)
	end
end

-- thin white vertical stripes down the body sides (u = forward on side faces)
local body = {
	{ "box", { 1.0, 2.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
}
for _, u in { -0.45, -0.15, 0.15, 0.45, 0.72 } do
	table.insert(body, { "box", { 0.12, 1.15, 0.12 }, on = "body", face = "right", uv = { u, 0.15 }, sink = 0.06, color = "white", mirror = true })
end
-- white stripe along the spine
table.insert(body, { "box", { 0.14, 2.6, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "white" })

return {
	archetype = "Quadruped",
	name = "Kudu",
	scale = 0.85,
	palette = { base = "6E5E4C", pale = "B8A890", white = "F2EEE6", inner = "D8C4B0", horn = "3E3228", tip = "D8CCB4", black = "120E0B", hoof = "2A221C" },
	body = { len = 3.9, w = 1.6, h = 1.7, chest = true },
	leg = { len = 2.6, thick = 0.52, depth = 0.6, hoofH = 0.32 },
	neck = { len = 1.8, w = 1.0, d = 1.15, angle = 25, at = 0.3 },
	head = { w = 1.15, h = 1.05, len = 1.25, pitch = 10, up = 0.2, fwd = 0.3, muzzle = { w = 0.85, h = 0.7, len = 0.75, v = -0.3, sink = 0.3 } },
	tail = { len = 1.1, thick = 0.3, angle = 25, at = 0.3, tuft = { thick = 0.4, len = 0.4, color = "white" } },
	add = { Body = body, Head = head },
}
