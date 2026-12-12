-- Lynx (v1, 2026-11-27, Opus batch): Quadruped template. Short tawny body on tall legs with big wide paws, dark
-- spots on the coat, cream belly and muzzle, a wide face with big cream cheek ruffs striped in black, pointed ears
-- with long black tufts, yellow-green eyes, and a very short bobtail with a black tip.
local body = {
	{ "box", { 1.3, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "cream" },
}
-- staggered spots on the sides (clear of the belly) and the back
for i, u in { -0.62, -0.22, 0.18, 0.58 } do
	local dv = (i % 2 == 0) and 0.12 or -0.12
	table.insert(body, { "box", { 0.3, 0.26, 0.14 }, on = "body", face = "right", uv = { u, 0.45 + dv }, sink = 0.07, color = "spot", mirror = true })
	table.insert(body, { "box", { 0.26, 0.24, 0.14 }, on = "body", face = "right", uv = { u + 0.2, -0.05 - dv }, sink = 0.07, color = "spot", mirror = true })
	table.insert(body, { "box", { 0.26, 0.26, 0.14 }, on = "body", face = "top", uv = { 0.45 + dv, -u }, sink = 0.07, color = "spot", mirror = true })
end

local paw = { { "box", { 1.15, 0.4, 1.3 }, { 0, -0.025, -0.12 }, "base", rel = "hoof" } }

return {
	archetype = "Quadruped",
	name = "Lynx",
	scale = 0.85,
	palette = { base = "B4844E", cream = "EEE2C8", spot = "5A3C22", black = "141010", nose = "C47A70", eye = "B8B030", hoof = "B4844E", white = "FFFFFF" },
	body = { len = 3.3, w = 1.9, h = 1.7 },
	leg = { len = 2.0, thick = 0.8, depth = 0.85, hoofH = 0.45, inset = 0.15 },
	neck = { len = 1.2, w = 1.4, d = 1.3, angle = 35, at = 0.25 },
	head = { w = 1.95, h = 1.6, len = 1.5, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.7, len = 0.55, v = -0.45, sink = 0.25, color = "cream" } },
	tail = { len = 0.75, thick = 0.5, angle = 110, at = 0.3, tuft = { thick = 0.56, len = 0.32, color = "black" } },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.4, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.1, 0.26, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.25 }, sink = 0.03, color = "black", mat = "smooth" },
			{ "box", { 0.42, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.3, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "front", uv = { -0.3, 0.6 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- forehead marks
			{ "box", { 0.12, 0.4, 0.12 }, on = "skull", face = "front", uv = { 0.15, 0.72 }, sink = 0.06, color = "spot", mirror = true },
			-- wide cream cheek ruffs that flare out and down, with a black bar
			{ "box", { 1.0, 1.0, 0.6 }, on = "skull", face = "right", uv = { 0.2, -0.5 }, sink = 0.1, color = "cream", name = "ruff", mirror = true },
			{ "box", { 0.8, 0.8, 0.6 }, on = "ruff", face = "bottom", uv = { 0, 0 }, sink = 0.4, color = "cream", rot = { 0, 0, 45 }, mirror = true },
			{ "box", { 0.7, 0.14, 0.12 }, on = "ruff", face = "right", uv = { 0, 0.2 }, sink = 0.06, color = "black", mirror = true },
			-- pointed ears with long black tufts
			{ "box", { 0.8, 0.22, 0.8 }, on = "skull", face = "top", uv = { 0.58, -0.4 }, sink = 0.4, rot = { 0, 0, 45 }, color = "base", mirror = true },
			{ "box", { 0.15, 0.15, 1.15 }, on = "skull", face = "top", uv = { 0.58, -0.4 }, sink = 0.05, color = "black", mirror = true },
		},
		LegF = paw,
		LegB = paw,
	},
}
