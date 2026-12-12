-- TasmanianDevil (shaped, 2026-11-28 rollout): Animals/TasmanianDevil.luau with the shaping pass. Quadruped template.
-- Species notes: stocky, barrel-bodied marsupial - short thick legs, front braced a little, hind only mildly bent
-- with a low heel; broad body with only a slight tuck; very short thick neck, oversized head carried low over the
-- chest; broad blunt muzzle with the jaw dropped open; rounded pink ears; a short tail, fat at the base and tapering.
-- Reads as itself by: all-black coat with a white band around the chest and a white rump patch, the huge head with
-- a wide-open red mouth and pointed white teeth, pink ears (fossa / genet: slim, long tails).
local head = {
	-- open mouth: red inside hangs under the muzzle, lower jaw below it
	{ "box", { 0.95, 0.55, 0.6 }, on = "muzzle", face = "bottom", uv = { 0, 0.05 }, sink = 0.05, color = "mouth", mat = "smooth", name = "mouth" },
	{ "box", { 1.05, 0.7, 0.22 }, on = "mouth", face = "bottom", uv = { 0, 0.1 }, sink = 0.04, color = "base", name = "jaw", bevel = 0.06 },
	{ "box", { 0.42, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.4, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "patch", name = "ring", mirror = true },
	{ "box", { 0.24, 0.24, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- rounded pink ears
	{ "box", { 0.56, 0.22, 0.58 }, on = "skull", face = "top", uv = { 0.65, -0.3 }, sink = 0.08, color = "ear", name = "ear", mirror = true,
		bevel = 0.08, taper = { 0.8, 1, axis = "y" } },
	{ "box", { 0.32, 0.34, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "earin", mirror = true },
}
-- pointed teeth: upper row points down, lower row points up
for _, u in { -0.7, -0.25, 0.25, 0.7 } do
	table.insert(head, { "box", { 0.13, 0.18, 0.1 }, on = "mouth", face = "front", uv = { u, 0.62 }, sink = 0.03, color = "white", mat = "smooth",
		taper = { 0.25, 1, axis = "-y" } })
	table.insert(head, { "box", { 0.13, 0.18, 0.1 }, on = "mouth", face = "front", uv = { u * 0.9, -0.62 }, sink = 0.03, color = "white", mat = "smooth",
		taper = { 0.25, 1, axis = "y" } })
end

local paws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(paws, { "box", { 0.12, 0.1, 0.14 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "TasmanianDevil",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "16110F", white = "F4F0EA", mouth = "C81E28", tongue = "E8707A", nose = "C8707C", ear = "E89AA4", earin = "B85868", patch = "4A342A",
		black = "070505", hoof = "2A1E1A", claw = "C8B8A8" },
	body = { len = 3.0, w = 1.8, h = 1.5, tuck = 0.88 },
	leg = { len = 0.95, thick = 0.64, depth = 0.7, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.25,
		shape = { taper = 0.65, flare = 1.35, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.9, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.75, w = 1.2, d = 1.15, angle = 45, at = 0.2, inset = 0.03, taper = 0.9 },
	head = { w = 1.9, h = 1.5, len = 1.35, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.15, h = 0.7, len = 0.75, v = -0.05, sink = 0.3, taper = { 0.85, { 1, 0.85 } } } },
	tail = { len = 1.2, thick = 0.62, angle = 50, at = 0.3, segments = 2, curve = 0, taper = 0.6 },
	add = {
		Body = {
			-- white band around the chest
			{ "box", { 1.88, 1.58, 0.45 }, { 0, 0, -0.95 }, "white", rel = "body", bevel = 0.1 },
			-- white patch on the rump
			{ "box", { 1.1, 0.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.72 }, sink = 0.07, color = "white" },
		},
		Head = head,
		ShinF = paws,
		ShinB = paws,
	},
}
