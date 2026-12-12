-- Zebu (v1, 2026-11-27, Opus batch): Quadruped template. Zebu (humped cattle): pale grey, a big fatty hump over
-- the shoulders (darker grey, two stacked boxes), long ears drooping down the head sides, a deep dewlap hanging
-- under the neck and chest, short up-curved horns, dark muzzle, hooves and tail tuft. Leaner and longer-legged
-- than the Cow, Bull and Buffalo.
local head = {
	{ "box", { 0.9, 0.4, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "dark", mat = "smooth", name = "nose" },
	{ "box", { 0.16, 0.14, 0.09 }, on = "nose", face = "front", uv = { 0.5, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.32, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.55 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- long drooping ears: out from the skull sides, turned down
	{ "box", { 0.5, 0.26, 1.1 }, on = "skull", face = "right", uv = { -0.2, 0.35 }, sink = 0.12, rot = { 0, 0, -55 }, color = "base", name = "ear", mirror = true },
	-- dark poll between the horns
	{ "box", { 0.7, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "dark" },
}
-- short horns: a base stub and a tip turned up and inward
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	table.insert(head, { "box", { 0.3, 0.42, 0.3 }, { 0.62 * side, 0.82, 0.25 }, "horn", rel = "skull", rot = { 0, 0, -40 * side }, mat = "smooth", name = "horn" .. tag })
	table.insert(head, { "box", { 0.22, 0.4, 0.22 }, { 0, 0.34, 0 }, "horn", rel = "horn" .. tag, rot = { 0, 0, 45 * side }, mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Zebu",
	scale = 0.9,
	palette = { base = "8C857A", hump = "5C5650", dark = "3A3632", horn = "2E2A26", black = "100E0C", white = "FFFFFF", hoof = "2A2622" },
	body = { len = 4.0, w = 1.9, h = 1.9, rump = true },
	leg = { len = 2.1, thick = 0.62, depth = 0.7, hoofH = 0.38 },
	neck = { len = 1.3, w = 1.3, d = 1.45, angle = 65, at = 0.1 },
	head = { w = 1.4, h = 1.35, len = 1.5, pitch = 20, up = 0.2, fwd = 0.3, muzzle = { w = 1.15, h = 0.8, len = 0.6, v = -0.35, sink = 0.3 } },
	tail = { len = 1.9, thick = 0.26, angle = 12, at = 0.3, tuft = { thick = 0.42, len = 0.55, color = "dark" } },
	add = {
		Body = {
			-- big fatty hump over the shoulders
			{ "box", { 1.5, 1.6, 1.2 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.1, color = "hump", name = "hump" },
			{ "box", { 0.9, 0.9, 0.35 }, on = "hump", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "hump" },
			-- dewlap fold hanging under the chest
			{ "box", { 0.34, 1.1, 0.55 }, on = "body", face = "bottom", uv = { 0, 0.65 }, sink = 0.05, color = "base" },
		},
		Neck = {
			-- dewlap hanging below the neck
			{ "box", { 0.36, 1.1, 0.7 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "base" },
		},
		Head = head,
	},
}
