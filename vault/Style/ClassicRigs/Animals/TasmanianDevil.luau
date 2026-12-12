-- TasmanianDevil (v1, 2026-11-27, Opus batch): Quadruped template. Stocky black marsupial with a big head held
-- low, a white band around the chest and a white patch on the rump, pink ears, a wide-open red mouth with white
-- teeth and a dropped lower jaw, short thick legs and a short thick tail.
local head = {
	-- open mouth: red inside hangs under the muzzle, lower jaw below it
	{ "box", { 0.95, 0.55, 0.6 }, on = "muzzle", face = "bottom", uv = { 0, 0.05 }, sink = 0.05, color = "mouth", mat = "smooth", name = "mouth" },
	{ "box", { 1.05, 0.7, 0.22 }, on = "mouth", face = "bottom", uv = { 0, 0.1 }, sink = 0.04, color = "base", name = "jaw" },
	-- pink nose on the muzzle tip
	{ "box", { 0.42, 0.26, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "nose", mat = "smooth" },
	-- eyes: dark brown patch so the black eye reads, white glint
	{ "box", { 0.4, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "patch", name = "ring", mirror = true },
	{ "box", { 0.24, 0.24, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- rounded pink ears
	{ "box", { 0.55, 0.24, 0.6 }, on = "skull", face = "top", uv = { 0.65, -0.3 }, sink = 0.08, color = "ear", name = "ear", mirror = true },
	{ "box", { 0.32, 0.36, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "earin", mirror = true },
}
-- teeth along the top and bottom of the mouth front
for _, u in { -0.7, -0.25, 0.25, 0.7 } do
	table.insert(head, { "box", { 0.13, 0.16, 0.1 }, on = "mouth", face = "front", uv = { u, 0.65 }, sink = 0.03, color = "white", mat = "smooth" })
	table.insert(head, { "box", { 0.13, 0.16, 0.1 }, on = "mouth", face = "front", uv = { u * 0.9, -0.65 }, sink = 0.03, color = "white", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "TasmanianDevil",
	scale = 0.85,
	palette = { base = "16110F", white = "F4F0EA", mouth = "C81E28", tongue = "E8707A", nose = "C8707C", ear = "E89AA4", earin = "B85868", patch = "4A342A", black = "070505", hoof = "2A1E1A" },
	body = { len = 3.2, w = 1.8, h = 1.5 },
	leg = { len = 0.9, thick = 0.62, depth = 0.7, hoofH = 0.3, out = 0.12, inset = 0.22, hind = { thick = 1.05, depth = 1.05, lean = 0 } },
	neck = { len = 1.0, w = 1.4, d = 1.3, angle = 70, at = 0.15 },
	head = { w = 1.9, h = 1.55, len = 1.4, pitch = 8, up = 0.2, fwd = 0.3, muzzle = { w = 1.15, h = 0.7, len = 0.75, v = -0.05, sink = 0.3 } },
	tail = { len = 1.3, thick = 0.6, angle = 55, at = 0.3 },
	add = {
		Body = {
			-- white band around the chest
			{ "box", { 1.88, 1.58, 0.45 }, { 0, 0, -0.95 }, "white", rel = "body" },
			-- white patch on the rump
			{ "box", { 1.1, 0.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.72 }, sink = 0.07, color = "white" },
		},
		Head = head,
		Tail = {
			{ "box", { 0.72, 0.5, 0.72 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.3, color = "base" },
		},
	},
}
