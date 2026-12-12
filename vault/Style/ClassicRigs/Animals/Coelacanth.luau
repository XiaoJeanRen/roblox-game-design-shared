-- Coelacanth (v1, 2026-11-27): Swimmer template, side-to-side swim. A heavy deep-blue fish with white flecks, thick
-- lobed fins on stalks (the template pectoral pair plus static pelvic, second dorsal and anal lobes), a three-part
-- tail (two big lobes plus a small middle lobe sticking out between them), a big pale eye.
local body = {}
-- white flecks on both sides, scattered, two depths
local flecks = {
	{ 0.55, 0.4, 0.26 }, { 0.2, -0.15, 0.22 }, { -0.15, 0.45, 0.28 }, { -0.5, -0.1, 0.22 }, { 0.75, -0.35, 0.2 },
	{ -0.75, 0.35, 0.24 }, { 0.0, 0.1, 0.18 }, { -0.3, -0.5, 0.2 }, { 0.4, 0.05, 0.18 },
}
for i, f in flecks do
	local deep = (i % 2 == 0)
	table.insert(body, { "box", { f[3], f[3], deep and 0.15 or 0.14 }, on = "body", face = "right", uv = { f[1], f[2] },
		sink = deep and 0.08 or 0.07, color = "fleck", mirror = true })
end
-- lobed fins on stalks: a stalk box and a flat lobe on its end
local function lobe(face, u, v, name, lobeLen)
	table.insert(body, { "box", { 0.34, 0.34, 0.4 }, on = "body", face = face, uv = { u, v }, sink = 0.06, color = "base", name = name, mirror = (u ~= 0) })
	table.insert(body, { "box", { 0.22, lobeLen, 0.62 }, on = name, face = face, uv = { 0, 0 }, sink = 0.08, color = "fin", mirror = (u ~= 0) })
end
lobe("bottom", 0.55, 0.0, "pelvicStalk", 0.8)  -- pelvic pair under the belly
lobe("top", 0, -0.62, "dorsal2Stalk", 0.75)     -- second dorsal, far back on top
lobe("bottom", 0, -0.62, "analStalk", 0.7)      -- anal lobe, far back underneath
local head = {
	{ "box", { 0.5, 0.5, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.28, 0.28, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "pupil", face = "right", uv = { 0.4, 0.4 }, color = "fleck", mat = "smooth", mirror = true },
	{ "box", { 0.9, 0.1, 0.09 }, on = "skull", face = "right", uv = { 0.35, -0.45 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.2, 0.2, 0.14 }, on = "skull", face = "right", uv = { -0.45, 0.4 }, sink = 0.07, color = "fleck", mirror = true },
}
-- small middle lobe of the three-part tail, sticking out between the two big lobes
local tail2 = {
	{ "box", { 0.3, 0.32, 0.9 }, on = "tail2", face = "back", uv = { 0, 0 }, sink = 0.06, color = "fin", name = "midStalk" },
	{ "box", { 0.18, 0.62, 0.42 }, on = "midStalk", face = "back", uv = { 0, 0 }, sink = 0.08, color = "fin" },
}
-- lobe on the end of each template pectoral fin (the fin box itself is the stalk)
local fin = {
	{ "box", { 0.7, 0.2, 0.82 }, { 0.42, 0, 0 }, "fin", rel = "fin" },
}
return {
	archetype = "Swimmer",
	name = "Coelacanth",
	scale = 0.9,
	palette = { base = "1A2F58", fin = "2F5C9E", fleck = "EEF1F4", eye = "C9C06A", black = "0A0B10" },
	body = { len = 3.6, w = 1.5, h = 1.8, float = 1.7 },
	head = { len = 1.3, w = 1.4, h = 1.6, up = -0.02,
		snout = { len = 0.4, w = 1.0, h = 0.9, v = -0.2, sink = 0.4 } },
	tail = { len = 1.0, w = 1.1, h = 1.3, seg2 = { len = 0.8, w = 0.6, h = 0.8 } },
	fluke = { span = 2.4, len = 1.0, t = 0.2, fork = 32, color = "fin" },
	fin = { len = 1.0, w = 0.36, t = 0.32, at = 0.22, v = -0.4, droop = 35, sweep = 30, color = "base" },
	dorsal = { h = 0.9, len = 0.9, t = 0.2, at = 0.32, shape = "wedge", spin = 180, color = "fin" },
	add = { Body = body, Head = head, Tail2 = tail2, Fin = fin },
}
