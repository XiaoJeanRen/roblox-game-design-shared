-- Ibex (v1, 2026-11-27, Opus batch): Quadruped template. Alpine ibex: stocky grey-brown mountain goat with a pale
-- belly, dark stripes down the leg fronts, a short dark beard, and enormous ridged horns that sweep up and back in a
-- long arc, longer than head and neck together: a chain of `rel` segments, each turned a little further back, with
-- darker ridge rings wrapped around them.
local head = {
	{ "box", { 0.4, 0.24, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.32, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- short dark beard under the chin
	{ "box", { 0.4, 0.4, 0.55 }, on = "muzzle", face = "bottom", uv = { 0, 0.3 }, sink = 0.1, color = "dark" },
	-- small ears sticking out sideways
	{ "box", { 0.5, 0.24, 0.4 }, on = "skull", face = "right", uv = { -0.45, 0.35 }, sink = 0.08, rot = { 0, 0, -15 }, color = "base", mirror = true },
}

-- horns: segment 1 sits on the skull top (rel skull, local +Z = back), each next one rel the previous, turned back
local N, L = 9, 0.46
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.5 - 0.034 * (i - 1)
		local p = { "box", { t, L + 0.06, t }, nil, "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.36 * side, 0.72, 0.2 }, "skull", { 38, 0, -9 * side }
		else
			p[3], p.rel, p.rot = { 0, L * 0.92, 0 }, "horn" .. tag .. (i - 1), { 10.5, 0, 0 }
		end
		table.insert(head, p)
		-- ridge ring wrapped around each segment
		if i < N then
			table.insert(head, { "box", { t + 0.08, 0.1, t + 0.08 }, { 0, 0.08, 0 }, "ridge", mat = "smooth", rel = "horn" .. tag .. i })
		end
	end
end

-- dark stripe down the front of each leg
local legFront = {
	{ "box", { 0.4, 1.1, 0.12 }, on = "leg", face = "front", uv = { 0, -0.2 }, sink = 0.06, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Ibex",
	scale = 0.85,
	palette = { base = "5E4A36", pale = "D8CCB4", dark = "2A2018", horn = "8C7B60", ridge = "3A3026", black = "120E0B", white = "FFFFFF", hoof = "241C16" },
	body = { len = 3.4, w = 1.9, h = 1.8, chest = true },
	leg = { len = 1.7, thick = 0.6, depth = 0.68, hoofH = 0.35 },
	neck = { len = 1.3, w = 1.15, d = 1.25, angle = 30, at = 0.3 },
	head = { w = 1.25, h = 1.15, len = 1.3, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.85, h = 0.7, len = 0.6, v = -0.3, sink = 0.3 } },
	tail = { len = 0.5, thick = 0.3, angle = 140, at = 0.3, color = "dark" },
	add = {
		Body = {
			{ "box", { 1.0, 2.3, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
			-- dark line along the lower flank
			{ "box", { 2.2, 0.2, 0.12 }, on = "body", face = "right", uv = { 0, -0.55 }, sink = 0.06, color = "dark", mirror = true },
		},
		Head = head,
		LegF = legFront,
		LegB = legFront,
	},
}
