-- Andrewsarchus (v1, 2026-11-27, Opus batch): Quadruped template. Giant prehistoric predator: an enormous long,
-- low skull (about a third of the body length) with big smooth teeth, a lean wolf-like body with a dark back
-- saddle, slim legs ending in small hooves, sandy brown.
local head = {
	-- nose pad and nostrils
	{ "box", { 0.6, 0.36, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "nose", mat = "smooth", name = "nose" },
	{ "box", { 0.12, 0.12, 0.09 }, on = "nose", face = "front", uv = { 0.45, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- eyes high on the skull sides: pale patch, then the pupil
	{ "box", { 0.32, 0.28, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.45 }, sink = 0.06, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.1 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- long mouth line along the muzzle side
	{ "box", { 1.9, 0.08, 0.1 }, on = "muzzle", face = "right", uv = { -0.05, -0.3 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
	-- big canines down from the front, a row of side teeth
	{ "box", { 0.15, 0.48, 0.2 }, on = "muzzle", face = "front", uv = { 0.65, -0.85 }, sink = 0.08, color = "tooth", mat = "smooth", mirror = true },
	{ "box", { 0.16, 0.26, 0.2 }, on = "muzzle", face = "right", uv = { 0.1, -0.7 }, sink = 0.07, color = "tooth", mat = "smooth", mirror = true },
	{ "box", { 0.16, 0.26, 0.22 }, on = "muzzle", face = "right", uv = { -0.35, -0.7 }, sink = 0.08, color = "tooth", mat = "smooth", mirror = true },
	-- dark brow ridge and small round ears on the skull top back
	{ "box", { 1.0, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0, 0.2 }, sink = 0.07, color = "dark" },
	{ "box", { 0.32, 0.3, 0.42 }, on = "skull", face = "top", uv = { 0.6, -0.6 }, sink = 0.1, color = "dark", mirror = true },
}

-- dark back saddle and a pale belly
local body = {
	{ "box", { 1.2, 2.8, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark", name = "saddle" },
	{ "box", { 0.8, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
}

-- dark stripe continues along the neck: face "back" points up
local neck = {
	{ "box", { 0.5, 0.8, 0.16 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.07, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Andrewsarchus",
	scale = 0.9,
	palette = { base = "7E5A38", dark = "3E2A18", belly = "B39672", pale = "ECE0C8", nose = "1E1410", black = "100C0A", tooth = "F0E8D4", hoof = "1A1410" },
	body = { len = 4.0, w = 1.5, h = 1.45, chest = true },
	leg = { len = 1.6, thick = 0.45, depth = 0.5, out = 0.05, hoofH = 0.3, hoof = "hoof", hind = { thick = 1.05, depth = 1.2, lean = 10 } },
	neck = { len = 1.1, w = 1.1, d = 1.2, angle = 72, at = 0.25 },
	head = { w = 1.6, h = 1.35, len = 1.8, pitch = 8, up = 0.2, fwd = 0.3, muzzle = { w = 1.15, h = 1.0, len = 2.7, v = -0.2, sink = 0.3 } },
	tail = { len = 1.6, thick = 0.26, angle = 60, at = 0.3, tuft = { thick = 0.32, len = 0.4, color = "dark" } },
	add = { Body = body, Neck = neck, Head = head },
}
