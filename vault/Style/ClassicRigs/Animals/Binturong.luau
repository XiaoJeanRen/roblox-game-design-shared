-- Binturong (v1, 2026-11-27, Opus batch): Quadruped template. Bearcat: long low shaggy black body with grey
-- frosted shag slabs on the back and sides, short thick legs, a very long thick tail held out behind (as long as the
-- body) with grey shag, small round grey-edged ears with long black tufts, a grey muzzle, long white whiskers.
local body = {}
for i, v in { -0.75, -0.35, 0.05, 0.45, 0.8 } do
	local u = (i % 2 == 0) and 0.25 or -0.25
	table.insert(body, { "box", { 0.6, 0.55, 0.22 }, on = "body", face = "top", uv = { u, v }, sink = 0.08, color = "grey" })
end
-- shaggy fringe hanging along the lower body sides
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(body, { "box", { 0.5, 0.2, 0.36 }, on = "body", face = "bottom", uv = { 0.62, u }, sink = 0.08, rot = { 45, 0, 0 }, color = "base", mirror = true })
end

local tail = {}
for i, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(tail, { "box", { 0.36, 0.4, 0.16 }, on = "tail", face = "back", uv = { (i % 2 == 0) and 0.15 or -0.15, v }, sink = 0.08, color = "grey" })
end

local head = {
	-- grey muzzle front, dark nose
	{ "box", { 0.5, 0.3, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "nose", mat = "smooth" },
	-- grey brow band
	{ "box", { 1.1, 0.3, 0.14 }, on = "skull", face = "front", uv = { 0, 0.72 }, sink = 0.07, color = "grey" },
	-- pale eye patches, then dark red-brown eyes with a glint
	{ "box", { 0.4, 0.34, 0.12 }, on = "skull", face = "front", uv = { 0.48, 0.18 }, sink = 0.05, color = "pale", name = "patch", mirror = true },
	{ "box", { 0.26, 0.24, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- long white whiskers sticking out of the muzzle sides
	{ "box", { 0.06, 0.05, 0.75 }, on = "muzzle", face = "right", uv = { 0.3, 0.15 }, sink = 0.05, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.06, 0.05, 0.7 }, on = "muzzle", face = "right", uv = { 0.3, -0.35 }, sink = 0.07, color = "white", mat = "smooth", rot = { 0, 0, 12 }, mirror = true },
	{ "box", { 0.06, 0.05, 0.65 }, on = "muzzle", face = "right", uv = { -0.1, -0.1 }, sink = 0.09, color = "white", mat = "smooth", mirror = true },
	-- small round ears with long black tufts
	{ "box", { 0.42, 0.3, 0.3 }, on = "skull", face = "top", uv = { 0.62, -0.3 }, sink = 0.06, color = "grey", name = "ear", mirror = true },
	{ "box", { 0.18, 0.16, 0.6 }, on = "ear", face = "top", uv = { 0.1, 0 }, sink = 0.05, color = "black", name = "tuft", mirror = true },
	{ "box", { 0.1, 0.1, 0.3 }, on = "tuft", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black", mirror = true },
	-- shag on the head top
	{ "box", { 0.7, 0.45, 0.2 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.09, color = "grey" },
}

return {
	archetype = "Quadruped",
	name = "Binturong",
	scale = 0.9,
	palette = { base = "262220", grey = "6E665C", pale = "B8AE9E", nose = "120E0C", eye = "5A2A18", black = "0C0A0A", white = "FFFFFF",
		muz = "4E4842", hoof = "1A1614" },
	body = { len = 3.7, w = 1.75, h = 1.55 },
	leg = { len = 0.85, thick = 0.62, depth = 0.7, hoofH = 0.3, inset = 0.15 },
	neck = { len = 0.95, w = 1.25, d = 1.2, angle = 55, at = 0.2 },
	head = { w = 1.45, h = 1.2, len = 1.2, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.58, len = 0.6, v = -0.35, sink = 0.3, color = "muz" } },
	tail = { len = 3.6, thick = 0.62, angle = 78, at = 0.3, tuft = { thick = 0.7, len = 0.7, color = "base" } },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
	},
}
