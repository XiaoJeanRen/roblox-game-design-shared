-- Brontosaurus (v1, 2026-11-27, Opus batch): Quadruped template. Teal sauropod: deep round body with a pale belly
-- and dark back spots, four thick pillar legs with pale nails, very long neck rising forward to a small head,
-- very long tail tapering in four stepped boxes. Shrunk with `scale` to fit one cell.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.28, 0.26, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "nail", mat = "smooth" })
end

local body = {
	{ "box", { 2.2, 4.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
	-- raised back so the body reads round from the side
	{ "box", { 2.6, 3.4, 0.7 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.1, color = "base", name = "back" },
}
for _, p in { { -0.45, -0.5 }, { 0.4, -0.1 }, { -0.35, 0.35 }, { 0.45, 0.7 } } do
	table.insert(body, { "box", { 0.55, 0.55, 0.12 }, on = "back", face = "top", uv = p, sink = 0.06, color = "dark" })
end

for _, p in { { -0.45, 0.45 }, { 0.05, 0.6 }, { 0.5, 0.4 } } do
	table.insert(body, { "box", { 0.6, 0.5, 0.12 }, on = "body", face = "right", uv = p, sink = 0.06, color = "dark", mirror = true })
end

-- tail: bottom face is the far end; stepped, tapering
local tail = {
	{ "box", { 1.1, 1.1, 1.8 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "base", name = "t2" },
	{ "box", { 0.72, 0.72, 1.7 }, on = "t2", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "base", name = "t3" },
	{ "box", { 0.4, 0.4, 1.3 }, on = "t3", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base" },
}

return {
	archetype = "Quadruped",
	name = "Brontosaurus",
	scale = 0.7,
	palette = { base = "2F5D50", dark = "6E9A74", belly = "C8D3A6", nail = "E8E2CC", black = "120F0D", white = "FFFFFF", hoof = "234840", mouth = "1E2A26" },
	body = { len = 5.5, w = 3.0, h = 2.8 },
	leg = { len = 2.6, thick = 1.25, depth = 1.3, hoofH = 0.45 },
	neck = { len = 5.6, w = 1.6, d = 1.5, angle = 38, at = 0.15 },
	head = { w = 1.35, h = 1.05, len = 1.7, pitch = 8, up = 0.15, fwd = 0.35, muzzle = { w = 1.0, h = 0.7, len = 0.6, v = -0.2, sink = 0.3 } },
	tail = { len = 2.6, thick = 1.5, angle = 98, at = 0.3 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 1.65, 1.6, 1.62 }, on = "neck", face = "bottom", uv = { 0, 0 }, sink = 1.2, color = "base" },
		},
		Head = {
			{ "box", { 0.3, 0.32, 0.1 }, on = "skull", face = "right", uv = { -0.1, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.15, 0.15, 0.1 }, on = "muzzle", face = "top", uv = { 0.45, 0.6 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 1.6, 0.08, 0.08 }, on = "muzzle", face = "right", uv = { 0, -0.4 }, sink = 0.03, color = "mouth", mat = "smooth", mirror = true },
		},
		Tail = tail,
		LegF = nails,
		LegB = nails,
	},
}
