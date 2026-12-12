-- Pronghorn (v1, 2026-11-27, Opus batch): Quadruped template. Slim tan antelope on long legs: a big white rump
-- patch, white belly and flank bottom, two white bands across the throat, black cheek patch, and short black horns
-- that rise straight up, hook back at the tip and carry a short forward prong half way up.
local head = {
	{ "box", { 0.36, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- black cheek patch below the eye, on each side
	{ "box", { 0.4, 0.3, 0.12 }, on = "skull", face = "right", uv = { -0.2, -0.35 }, sink = 0.06, color = "black", mirror = true },
	-- white lower jaw
	{ "box", { 0.6, 0.5, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
	-- pointed ears
	{ "box", { 0.5, 0.2, 0.5 }, on = "skull", face = "top", uv = { 0.75, -0.55 }, sink = 0.25, rot = { 0, 0, 45 }, color = "base", mirror = true },
}

-- horns: upright, tip hooks back, forward prong off the first segment
local L = 0.42
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	table.insert(head, { "box", { 0.24, L + 0.06, 0.3 }, { 0.26 * side, 0.68, -0.05 }, "black", mat = "smooth", rel = "skull", rot = { 4, 0, -6 * side }, name = "horn" .. tag .. 1 })
	table.insert(head, { "box", { 0.2, L + 0.06, 0.22 }, { 0, L * 0.9, 0 }, "black", mat = "smooth", rel = "horn" .. tag .. 1, rot = { 12, 0, 0 }, name = "horn" .. tag .. 2 })
	table.insert(head, { "box", { 0.16, 0.34, 0.16 }, { 0, L * 0.85, 0.02 }, "black", mat = "smooth", rel = "horn" .. tag .. 2, rot = { 55, 0, 0 }, name = "horn" .. tag .. 3 })
	-- short forward prong
	table.insert(head, { "box", { 0.16, 0.3, 0.16 }, { 0, 0.2, -0.2 }, "black", mat = "smooth", rel = "horn" .. tag .. 1, rot = { -65, 0, 0 } })
end

return {
	archetype = "Quadruped",
	name = "Pronghorn",
	scale = 0.85,
	palette = { base = "C8843E", white = "FFFFFF", black = "141010", hoof = "1E1814" },
	body = { len = 3.3, w = 1.6, h = 1.5, chest = true },
	leg = { len = 2.3, thick = 0.45, depth = 0.5, hoofH = 0.3, out = 0.05 },
	neck = { len = 1.5, w = 0.85, d = 0.95, angle = 25, at = 0.3 },
	head = { w = 1.05, h = 1.0, len = 1.25, pitch = 20, up = 0.2, fwd = 0.3, muzzle = { w = 0.75, h = 0.6, len = 0.6, v = -0.25, sink = 0.3 } },
	tail = { len = 0.35, thick = 0.3, angle = 120, at = 0.3, color = "white" },
	add = {
		Body = {
			{ "box", { 1.0, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
			-- big white rump patch on the back face, wrapping a little onto the flanks
			{ "box", { 1.4, 1.2, 0.14 }, on = "body", face = "back", uv = { 0, -0.1 }, sink = 0.07, color = "white" },
			{ "box", { 0.7, 1.0, 0.12 }, on = "body", face = "right", uv = { -0.7, -0.1 }, sink = 0.06, color = "white", mirror = true },
			-- white lower flank
			{ "box", { 1.6, 0.3, 0.12 }, on = "body", face = "right", uv = { -0.1, -0.75 }, sink = 0.06, color = "white", mirror = true },
		},
		Neck = {
			-- two white throat bands wrapped around the neck
			{ "box", { 0.93, 0.2, 1.03 }, { 0, 0.2, 0 }, "white", rel = "neck" },
			{ "box", { 0.93, 0.2, 1.03 }, { 0, -0.25, 0 }, "white", rel = "neck" },
		},
		Head = head,
	},
}
