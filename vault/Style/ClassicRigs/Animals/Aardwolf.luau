-- Aardwolf (v1, 2026-11-27, Opus batch): Quadruped template with knees. Slim little hyena relative: narrow body on
-- thin legs (black lower legs and feet), pale yellowish coat with a few bold black vertical stripes, a tall dark mane
-- crest of spikes along the whole back and neck, large pointed ears, small black muzzle, bushy black-tipped tail.
local body = {}
for _, v in { -0.72, 0, 0.7 } do
	table.insert(body, { "box", { 0.26, 0.62, 0.62 }, on = "body", face = "top", uv = { 0, v }, sink = 0.32, rot = { 45, 0, 0 }, color = "mane" })
end
for _, u in { -0.62, -0.2, 0.22, 0.62 } do
	table.insert(body, { "box", { 0.16, 0.78, 0.14 }, on = "body", face = "right", uv = { u, 0.05 }, sink = 0.07, color = "black", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Aardwolf",
	scale = 0.85,
	palette = { base = "A89062", mane = "2A2218", black = "141010", white = "FFFFFF", hoof = "141010", ear = "6E5C3E" },
	body = { len = 3.0, w = 1.2, h = 1.2, chest = true },
	leg = { len = 1.7, thick = 0.42, knee = true, hoofH = 0.3, shinColor = "black", out = 0.06, hind = { thick = 1.05, depth = 1.2, lean = 14 } },
	neck = { len = 1.1, w = 0.8, d = 0.9, angle = 42, at = 0.5 },
	head = { w = 1.2, h = 1.0, len = 1.0, pitch = 8, up = 0.2, fwd = 0.3, muzzle = { w = 0.6, h = 0.5, len = 0.75, v = -0.3, sink = 0.3, color = "black" } },
	tail = { len = 1.2, thick = 0.45, angle = 35, at = 0.3, tuft = { thick = 0.58, len = 0.55, color = "black" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.22, 0.45, 0.45 }, on = "neck", face = "back", uv = { 0, 0.25 }, sink = 0.24, rot = { 45, 0, 0 }, color = "mane" },
			{ "box", { 0.18, 0.4, 0.4 }, on = "neck", face = "back", uv = { 0, -0.45 }, sink = 0.23, rot = { 45, 0, 0 }, color = "mane" },
		},
		Head = {
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.22, 0.14, 0.1 }, on = "muzzle", face = "top", uv = { 0, 0.7 }, sink = 0.04, color = "mane", mat = "smooth" },
			-- large pointed ears with dark insides
			{ "box", { 0.62, 0.2, 0.62 }, on = "skull", face = "top", uv = { 0.75, -0.4 }, sink = 0.31, rot = { 0, 0, 45 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.34, 0.34, 0.06 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.02, color = "ear", mirror = true },
		},
	},
}
