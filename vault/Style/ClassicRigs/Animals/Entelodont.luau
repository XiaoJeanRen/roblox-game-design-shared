-- Entelodont (v1, 2026-11-27, Opus batch): Quadruped template. Extinct "hell pig": a huge long skull with bony
-- flanges hanging from the cheeks and knobs under the jaw, big smooth teeth, a tall shoulder hump with a dark
-- bristly mane, slim legs. No tusks curling up (Warthog, Babirusa) and no boar snout disc: the long low skull and
-- hanging cheek flanges carry the read.
local head = {
	-- nose pad and nostrils
	{ "box", { 0.7, 0.4, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "nose", mat = "smooth", name = "nose" },
	{ "box", { 0.14, 0.14, 0.09 }, on = "nose", face = "front", uv = { 0.45, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- eyes high on the skull sides (big muzzle in front): pale patch, then the pupil
	{ "box", { 0.34, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.45 }, sink = 0.06, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.2, 0.1 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- mouth line along the muzzle side, stopping short of the front
	{ "box", { 1.0, 0.08, 0.1 }, on = "muzzle", face = "right", uv = { -0.15, -0.3 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
	-- big teeth: canines poking down from the front, a row of side teeth
	{ "box", { 0.16, 0.5, 0.14 }, on = "muzzle", face = "front", uv = { 0.65, -0.85 }, sink = 0.08, color = "tooth", mat = "smooth", mirror = true },
	{ "box", { 0.16, 0.32, 0.14 }, on = "muzzle", face = "front", uv = { 0.25, -0.9 }, sink = 0.09, color = "tooth", mat = "smooth", mirror = true },
	{ "box", { 0.18, 0.3, 0.12 }, on = "muzzle", face = "right", uv = { 0.3, -0.75 }, sink = 0.07, color = "tooth", mat = "smooth", mirror = true },
	-- bony cheek flanges hanging under the skull, knobs under the jaw
	{ "box", { 0.44, 0.7, 0.9 }, on = "skull", face = "bottom", uv = { 0.8, 0.05 }, sink = 0.1, color = "bone", name = "flange", mirror = true },
	{ "box", { 0.34, 0.34, 0.4 }, on = "muzzle", face = "bottom", uv = { 0.55, 0.0 }, sink = 0.08, color = "bone", mirror = true },
	-- small ears on the skull top back
	{ "box", { 0.3, 0.3, 0.4 }, on = "skull", face = "top", uv = { 0.6, -0.65 }, sink = 0.1, color = "dark", mirror = true },
}

-- tall shoulder hump with a bristly mane
local body = {
	{ "box", { 1.6, 1.6, 1.45 }, on = "body", face = "top", uv = { 0, 0.4 }, sink = 0.1, color = "base", name = "hump" },
	{ "box", { 0.7, 1.4, 0.3 }, on = "hump", face = "top", uv = { 0, 0 }, sink = 0.1, color = "dark", name = "mane" },
	{ "box", { 0.3, 0.6, 0.6 }, on = "mane", face = "top", uv = { 0, 0.6 }, sink = 0.3, rot = { 45, 0, 0 }, color = "dark" },
	{ "box", { 0.3, 0.6, 0.6 }, on = "mane", face = "top", uv = { 0, -0.6 }, sink = 0.3, rot = { 45, 0, 0 }, color = "dark" },
	{ "box", { 0.3, 1.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.35 }, sink = 0.07, color = "dark" },
	-- paler belly
	{ "box", { 1.0, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
}

-- mane continues along the (level) neck: face "back" points up
local neck = {
	{ "box", { 0.4, 0.9, 0.2 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.08, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Entelodont",
	scale = 0.85,
	palette = { base = "3A2216", dark = "120C08", belly = "6A4C36", pale = "E8DCC8", nose = "1E1410", black = "100C0A", tooth = "F0E8D4", bone = "7E6650", hoof = "1A1410" },
	body = { len = 4.2, w = 1.9, h = 1.9, chest = true },
	leg = { len = 2.0, thick = 0.5, depth = 0.58, hoofH = 0.3, hind = { thick = 1.05, depth = 1.2, lean = 0 } },
	neck = { len = 1.2, w = 1.5, d = 1.5, angle = 70, at = 0.25 },
	head = { w = 1.4, h = 1.3, len = 2.0, pitch = 15, up = 0.2, fwd = 0.35, muzzle = { w = 1.05, h = 0.9, len = 1.8, v = -0.25, sink = 0.3 } },
	tail = { len = 1.0, thick = 0.22, angle = 25, at = 0.3, tuft = { thick = 0.32, len = 0.35, color = "dark" } },
	add = { Body = body, Neck = neck, Head = head },
}
