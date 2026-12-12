-- Markhor (v1, 2026-11-27, Opus batch): Quadruped template. Big wild goat: tan body on dark brown legs, a long
-- shaggy grey-white beard that runs into a chest mane, and two tall tight corkscrew horns that rise from the skull
-- and flare apart in a V (a `rel` chain, each segment offset sideways and turned about its own axis).
local head = {
	{ "box", { 0.36, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- long shaggy beard hanging from the chin
	{ "box", { 0.62, 0.55, 1.1 }, on = "muzzle", face = "bottom", uv = { 0, -0.1 }, sink = 0.1, color = "mane" },
	-- ears sticking out sideways
	{ "box", { 0.5, 0.22, 0.36 }, on = "skull", face = "right", uv = { -0.4, 0.3 }, sink = 0.08, rot = { 0, 0, -15 }, color = "base", mirror = true },
}

-- corkscrew horns flaring out in a V
local N, L = 11, 0.38
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.36 - 0.018 * (i - 1)
		local p = { "box", { t, L + 0.05, t }, nil, "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.3 * side, 0.62, 0.1 }, "skull", { 12, 0, -24 * side }
		else
			p[3], p.rel, p.rot = { 0.2 * side, L * 0.85, 0 }, "horn" .. tag .. (i - 1), { 0, 50 * side, 0 }
		end
		table.insert(head, p)
	end
end

return {
	archetype = "Quadruped",
	name = "Markhor",
	scale = 0.9,
	palette = { base = "B08A58", mane = "BDB7AA", legs = "4E3C2A", horn = "3C342C", black = "120E0B", white = "FFFFFF", hoof = "1E1812" },
	body = { len = 3.6, w = 1.9, h = 1.8, chest = true },
	leg = { len = 1.8, thick = 0.6, depth = 0.66, hoofH = 0.3, color = "legs" },
	neck = { len = 1.3, w = 1.1, d = 1.2, angle = 25, at = 0.3 },
	head = { w = 1.2, h = 1.1, len = 1.2, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.8, h = 0.65, len = 0.55, v = -0.3, sink = 0.3 } },
	tail = { len = 0.5, thick = 0.3, angle = 140, at = 0.3, color = "legs" },
	add = {
		Body = {
			-- shaggy chest mane hanging below the chest
			{ "box", { 1.4, 1.2, 0.3 }, on = "body", face = "front", uv = { 0, -0.4 }, sink = 0.1, color = "mane" },
			{ "box", { 1.0, 1.2, 0.5 }, on = "body", face = "bottom", uv = { 0, 0.65 }, sink = 0.1, color = "mane" },
		},
		Neck = {
			-- mane down the front of the neck
			{ "box", { 0.9, 1.1, 0.3 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "mane" },
		},
		Head = head,
	},
}
