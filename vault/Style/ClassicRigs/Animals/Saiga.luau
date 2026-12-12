-- Saiga (v1, 2026-11-27, Opus batch): Quadruped template with knees. Pale sandy steppe antelope with an oversized,
-- bulbous nose that droops over the mouth (stacked boxes), thin upright amber horns ringed with darker ridges, a
-- pale belly, short ears, a short tail and thin legs with knees.
local head = {
	-- bulbous drooping nose: a second swelling over the front of the muzzle, then a lip hanging below it
	{ "box", { 0.8, 0.7, 0.5 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "nose", name = "bulb" },
	{ "box", { 0.66, 0.4, 0.55 }, on = "bulb", face = "bottom", uv = { 0, 0.3 }, sink = 0.08, color = "nose", name = "droop" },
	{ "box", { 0.18, 0.14, 0.1 }, on = "droop", face = "front", uv = { 0.45, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- eyes: dark eye on a pale patch, glint
	{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.5, 0.35 }, color = "white", name = "ring", mirror = true },
	{ "box", { 0.22, 0.24, 0.09 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	-- short ears out to the sides
	{ "box", { 0.26, 0.3, 0.45 }, on = "skull", face = "right", uv = { -0.55, 0.6 }, sink = 0.1, rot = { 0, 0, 30 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.16, 0.2, 0.1 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.05, color = "white", mirror = true },
}
-- thin upright amber horns: rings chained upward, a slight lean back and out
local prev = nil
for i = 1, 8 do
	local ring = (i % 2 == 1)
	local thick = ring and 0.22 or 0.16
	if i == 8 then thick = 0.12 end
	local p = { "box", { thick, thick, ring and 0.14 or 0.2 }, color = ring and "ridge" or "horn", mat = "smooth", name = "horn" .. i, mirror = true }
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.35, 0.1 }, 0.08, { 22, 0, -8 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Saiga",
	scale = 0.75,
	palette = { base = "D2B07C", nose = "9C7642", white = "F4EEE0", horn = "E8B858", ridge = "B07A28", black = "120E0A", hoof = "3A2E22" },
	body = { len = 3.0, w = 1.5, h = 1.5 },
	leg = { len = 1.9, thick = 0.45, knee = true, hoofH = 0.3, hind = { thick = 1.12, depth = 1.3, lean = 10 } },
	neck = { len = 1.2, w = 0.9, d = 0.95, angle = 40, at = 0.2 },
	head = { w = 1.1, h = 1.0, len = 1.1, pitch = 22, up = 0.15, fwd = 0.3, muzzle = { w = 0.9, h = 0.85, len = 0.6, v = -0.1, sink = 0.3 } },
	tail = { len = 0.7, thick = 0.24, angle = 25, at = 0.3 },
	add = {
		Body = {
			{ "box", { 0.7, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
			{ "box", { 2.4, 0.3, 0.12 }, on = "body", face = "right", uv = { 0, -0.65 }, sink = 0.06, color = "white", mirror = true },
		},
		Head = head,
	},
}
