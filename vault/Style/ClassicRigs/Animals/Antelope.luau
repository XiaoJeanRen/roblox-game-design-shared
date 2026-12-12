-- Antelope (v1, 2026-11-27, Opus batch): Quadruped template with knees. Slender tan gazelle: thin knee legs,
-- small light body with a white belly and a dark stripe along each side, white rump, upright neck, small head
-- with white face stripes, long straight ringed black horns leaning back, upright ears, short black tail.
local head = {
	{ "box", { 0.4, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.6, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	-- eyes with a white band above
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.3, 0.14, 0.14 }, on = "skull", face = "front", uv = { 0.6, 0.72 }, sink = 0.07, color = "white", mirror = true },
	-- upright ears
	{ "box", { 0.32, 0.4, 0.7 }, on = "skull", face = "right", uv = { -0.45, 0.6 }, sink = 0.1, rot = { 0, 0, 35 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.2, 0.26, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.07, color = "white", mirror = true },
}
-- long ringed horns: segments chained upward, alternating thick ring / thin gap, leaning back
local prev = nil
for i = 1, 9 do
	local thick = (i % 2 == 1) and 0.3 or 0.2
	if i == 9 then thick = 0.16 end
	local p = { "box", { thick, thick, (i % 2 == 1) and 0.18 or 0.26 }, color = "horn", mat = "smooth", name = "horn" .. i, mirror = true }
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.4, -0.3 }, 0.12, { 48, 0, -8 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Antelope",
	scale = 0.8,
	palette = { base = "A86C34", white = "F4EDE0", stripe = "3A2416", horn = "2A221C", black = "120D0A", hoof = "2A221C" },
	body = { len = 3.4, w = 1.4, h = 1.5 },
	leg = { len = 2.6, thick = 0.48, knee = true, hoofH = 0.35, hind = { thick = 1.15, depth = 1.35, lean = 12 } },
	neck = { len = 1.7, w = 0.85, d = 0.95, angle = 18, at = 0.25 },
	head = { w = 1.1, h = 1.0, len = 1.3, pitch = 15, up = 0.15, fwd = 0.3, muzzle = { w = 0.8, h = 0.65, len = 0.6, v = -0.25, sink = 0.3 } },
	tail = { len = 0.55, thick = 0.24, angle = 25, at = 0.3, color = "black" },
	add = {
		Body = {
			-- dark side stripe, white flank below it, white belly and rump
			{ "box", { 2.8, 0.26, 0.14 }, on = "body", face = "right", uv = { 0, -0.15 }, sink = 0.07, color = "stripe", mirror = true },
			{ "box", { 2.6, 0.36, 0.14 }, on = "body", face = "right", uv = { 0, -0.68 }, sink = 0.08, color = "white", mirror = true },
			{ "box", { 1.0, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
			{ "box", { 1.0, 1.0, 0.14 }, on = "body", face = "back", uv = { 0, -0.1 }, sink = 0.07, color = "white" },
		},
		Neck = {
			{ "box", { 0.5, 0.6, 0.14 }, on = "neck", face = "front", uv = { 0, 0.55 }, sink = 0.07, color = "white" },
		},
		Head = head,
	},
}
