-- Yak (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Dark brown yak under a long shaggy skirt of
-- hair that hangs in steps around the body almost to the ground (only the lower legs show), big shoulder hump,
-- low head with a shaggy forelock, pale muzzle, pale horns out to the sides then up, big bushy tail.
local body = {
	-- shaggy skirt: two stepped tiers around and under the body
	{ "box", { 3.0, 1.0, 4.7 }, { 0, -0.95, 0.05 }, "hair", rel = "body", name = "skirt1" },
	{ "box", { 2.8, 0.8, 3.2 }, { 0, -1.65, 0.05 }, "hair", rel = "body", name = "skirt2" },
	-- shoulder hump with a second step
	{ "box", { 2.2, 1.6, 0.75 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "base", name = "hump" },
	{ "box", { 1.6, 1.0, 0.35 }, on = "hump", face = "top", uv = { 0, 0.1 }, sink = 0.1, color = "base" },
	-- pale saddle band on the back
	{ "box", { 1.4, 1.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.4 }, sink = 0.07, color = "pale" },
}
-- shaggy hem: hanging locks on the skirt sides, staggered in depth and length
for i, u in { -0.6, 0, 0.6 } do
	local long = (i % 2 == 1)
	table.insert(body, { "box", { 0.7, long and 1.1 or 0.8, long and 0.26 or 0.2 }, on = "skirt2", face = "right", uv = { u, long and -0.95 or -0.75 }, sink = long and 0.1 or 0.06, color = "hair", mirror = true })
end
-- locks hanging from the upper tier over the legs' gaps
for _, u in { -0.85, 0.85 } do
	table.insert(body, { "box", { 0.6, 0.7, 0.22 }, on = "skirt1", face = "right", uv = { u, -0.9 }, sink = 0.08, color = "hair", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Yak",
	scale = 0.95,
	palette = { base = "38261A", hair = "1A110B", pale = "A8936F", horn = "B0A285", black = "0E0B09", white = "F2ECE0", hoof = "1A1410" },
	body = { len = 4.4, w = 2.6, h = 2.4 },
	leg = { len = 1.8, thick = 0.85, depth = 0.95, hoofH = 0.4, out = -0.1, hind = { thick = 1.0, depth = 1.0, lean = 0 } },
	neck = { len = 1.2, w = 1.8, d = 1.8, angle = 72, at = 0.05 },
	head = { w = 1.7, h = 1.6, len = 1.5, pitch = 18, up = 0.15, fwd = 0.35, muzzle = { w = 1.25, h = 0.85, len = 0.7, v = -0.35, sink = 0.3, color = "pale" } },
	tail = { len = 1.0, thick = 0.3, angle = 30, at = 0.3, tuft = { thick = 0.75, len = 1.1, color = "hair" } },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.24, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.25 }, color = "black", mat = "smooth", mirror = true },
			-- eyes: pale ring so they read on the dark face
			{ "box", { 0.38, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.15 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.22, 0.26, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- shaggy forelock and cheek hair
			{ "box", { 1.4, 1.0, 0.45 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.1, color = "base" },
			{ "box", { 1.0, 0.5, 0.7 }, on = "skull", face = "bottom", uv = { 0, -0.2 }, sink = 0.1, color = "base" },
			-- ears out to the sides
			{ "box", { 0.5, 0.3, 0.5 }, on = "skull", face = "right", uv = { -0.5, 0.1 }, sink = 0.1, rot = { 0, 0, -15 }, color = "base", mirror = true },
			-- horns: out, then up and slightly out, pale
			{ "box", { 0.4, 0.38, 0.55 }, on = "skull", face = "right", uv = { -0.15, 0.7 }, sink = 0.08, color = "horn", mat = "smooth", name = "horn1", mirror = true },
			{ "box", { 0.32, 0.32, 0.75 }, on = "horn1", face = "top", uv = { 0.45, 0 }, sink = 0.08, rot = { 0, 0, -12 }, color = "horn", mat = "smooth", name = "horn2", mirror = true },
			{ "box", { 0.2, 0.2, 0.35 }, on = "horn2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "horn", mat = "smooth", mirror = true },
		},
	},
}
