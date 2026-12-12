-- Walrus (v1, 2026-11-27): Swimmer template, up-down swim, hovering low (small float). Fat brown body with darker
-- wrinkle bands, wide pale whiskered muzzle pad, two long white tusks hanging from it, small eyes high on the head,
-- front flippers as the side fins and a small level hind fluke.
local head = {
	{ "box", { 0.26, 0.26, 0.09 }, on = "skull", face = "right", uv = { 0.45, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	-- tusks hanging from the underside of the muzzle
	{ "box", { 0.26, 0.26, 1.15 }, on = "snout", face = "bottom", uv = { 0.5, 0.5 }, sink = 0.1, color = "tusk", mat = "smooth", mirror = true },
	-- nostrils
	{ "box", { 0.18, 0.12, 0.09 }, on = "snout", face = "top", uv = { 0.25, 0.7 }, color = "black", mat = "smooth", mirror = true },
}
-- whisker dots on the front of the muzzle pad (three rows, staggered)
for row = 0, 2 do
	for i = -2, 2 do
		local u = i * 0.32 + ((row % 2 == 1) and 0.16 or 0)
		if math.abs(u) < 0.85 then
			table.insert(head, { "box", { 0.1, 0.1, 0.09 }, on = "snout", face = "front", uv = { u, 0.45 - row * 0.4 }, color = "whisker", mat = "smooth" })
		end
	end
end
return {
	archetype = "Swimmer",
	name = "Walrus",
	scale = 0.85,
	swim = "updown",
	palette = { base = "7C4B30", dark = "3E2214", muzzle = "C9976C", tusk = "F2EBDA", whisker = "3A2618", black = "120C08", shine = "FFFFFF" },
	body = { len = 4.4, w = 3.2, h = 2.8, float = 0.7 },
	head = { len = 1.6, w = 2.4, h = 2.0, up = 0.05,
		snout = { len = 0.7, w = 2.1, h = 1.1, v = -0.2, sink = 0.3, color = "muzzle" } },
	tail = { len = 1.4, w = 2.2, h = 1.8, seg2 = { len = 0.8, w = 1.4, h = 1.0 } },
	fluke = { span = 2.4, len = 1.0, t = 0.25, level = true, fork = 20, color = "dark" },
	fin = { len = 1.6, w = 1.2, t = 0.25, at = 0.25, v = -0.7, droop = 20, sweep = 20, color = "dark" },
	add = {
		Head = head,
		Body = {
			-- wrinkle bands wrapped round the body
			{ "box", { 3.28, 2.88, 0.22 }, { 0, 0, -0.5 }, "dark", rel = "body" },
			{ "box", { 3.28, 2.88, 0.22 }, { 0, 0, 0.9 }, "dark", rel = "body" },
		},
		Tail = {
			{ "box", { 2.28, 1.88, 0.2 }, { 0, 0, 0 }, "dark", rel = "tail" },
		},
	},
}
