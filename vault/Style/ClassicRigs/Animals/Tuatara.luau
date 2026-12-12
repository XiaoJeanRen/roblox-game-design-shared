-- Tuatara (v1, 2026-11-27, Opus batch): Quadruped template. Stocky olive-grey reptile, low on short sprawled legs,
-- with a crest of well spaced pale soft spines along the neck, back and thick tail, large dark eyes on pale rims,
-- pale speckles on the flanks and a pale belly.
local head = {
	-- pale rim, then the large dark eye on it
	{ "box", { 0.46, 0.42, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.06, color = "pale", name = "rim", mirror = true },
	{ "box", { 0.36, 0.32, 0.1 }, on = "rim", face = "right", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- mouth line along each side of the snout, stopping short of the front
	{ "box", { 0.45, 0.06, 0.1 }, on = "muzzle", face = "right", uv = { -0.15, -0.5 }, sink = 0.05, color = "dark", mirror = true },
	-- nostrils
	{ "box", { 0.08, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, sink = 0.05, color = "dark", mat = "smooth", mirror = true },
	-- pale throat
	{ "box", { 0.7, 0.6, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
}

local function crest(host, face, vs, h)
	local list = {}
	for _, v in vs do
		table.insert(list, { "box", { 0.16, 0.16, h }, on = host, face = face, uv = { 0, v }, sink = 0.08, color = "spine", mat = "smooth" })
	end
	return list
end

local body = crest("body", "top", { -0.75, -0.3, 0.15, 0.55 }, 0.5)
table.insert(body, { "box", { 1.0, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- pale speckles on the flanks and back
local specks = { { -0.6, 0.3 }, { -0.15, -0.1 }, { 0.3, 0.35 }, { 0.65, -0.15 }, { -0.4, -0.45 }, { 0.15, 0.6 } }
for _, s in specks do
	table.insert(body, { "box", { 0.16, 0.16, 0.12 }, on = "body", face = "right", uv = s, sink = 0.06, color = "pale", mirror = true })
end
table.insert(body, { "box", { 0.16, 0.16, 0.12 }, on = "body", face = "top", uv = { 0.5, -0.6 }, sink = 0.06, color = "pale", mirror = true })
table.insert(body, { "box", { 0.16, 0.16, 0.12 }, on = "body", face = "top", uv = { 0.45, 0.5 }, sink = 0.06, color = "pale", mirror = true })

return {
	archetype = "Quadruped",
	name = "Tuatara",
	scale = 0.75,
	palette = { base = "4A4836", pale = "CFC79C", belly = "A49E78", spine = "E2DAB0", eye = "141210", dark = "23251A", white = "FFFFFF", hoof = "2E3022" },
	body = { len = 3.6, w = 1.7, h = 1.05 },
	leg = { len = 0.7, thick = 0.5, depth = 0.6, hoofH = 0.18, out = 0.2 },
	neck = { len = 0.9, w = 1.2, d = 0.95, angle = 80, at = 0.1 },
	head = { w = 1.1, h = 0.8, len = 1.1, pitch = 0, up = 0.2, fwd = 0.25, muzzle = { w = 0.8, h = 0.5, len = 0.5, v = -0.2, sink = 0.2 } },
	tail = { len = 2.8, thick = 0.75, angle = 100, at = 0.25 },
	add = {
		Body = body,
		Neck = crest("neck", "back", { -0.2, 0.4 }, 0.45),
		Head = head,
		Tail = crest("tail", "back", { -0.6, -0.1, 0.4, 0.8 }, 0.4),
	},
}
