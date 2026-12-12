-- Styracosaurus (shaped, 2026-11-28 rollout): Animals/Styracosaurus.luau with the shaping pass. Quadruped template.
-- Reads as itself by: six long ivory spikes fanning out from the top edge of an orange neck frill (crown of
-- spikes), one very tall nose horn standing up from the snout, no brow horns (only small brow bumps), short cheek
-- spikes; dark hooked beak; heavy green-brown body with a pale belly.
-- Joints and ends: columnar legs, front nearly straight, hind with a slight bend; blunt feet with three pale nails;
-- snout tapering to the beak; tail in three pieces thinning to a point.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.24, 0.2, 0.14 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.09, color = "horn", mat = "smooth" })
end

local head = {
	-- frill: plate standing on the back of the skull, leaning back a little, darker rim plate behind it
	{ "box", { 2.9, 0.42, 1.8 }, on = "skull", face = "top", uv = { 0, -0.72 }, sink = 0.45, rot = { 18, 0, 0 }, color = "frill", name = "frill", bevel = 0.1 },
	{ "box", { 3.2, 2.0, 0.2 }, on = "frill", face = "back", uv = { 0, 0.06 }, sink = 0.08, color = "rim", name = "rim" },
	-- one very tall nose horn, tip leaning slightly forward
	{ "box", { 0.5, 0.55, 1.9 }, on = "muzzle", face = "top", uv = { 0, 0.05 }, sink = 0.26, color = "horn", mat = "smooth",
		taper = { 0.25, { 0.45, 0.12 }, axis = "y" } },
	-- small brow bumps (no brow horns)
	{ "box", { 0.4, 0.4, 0.25 }, on = "skull", face = "top", uv = { 0.5, 0.35 }, sink = 0.06, color = "base", mirror = true, taper = { 0.55, 0.55, axis = "y" } },
	-- dark hooked beak: sloping upper beak plus a hook hanging from its front edge
	{ "box", { 0.85, 0.75, 0.4 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak",
		taper = { 0.7, { 1, 0.45 }, axis = "-z" } },
	{ "box", { 0.5, 0.3, 0.3 }, on = "beak", face = "bottom", uv = { 0, 0.55 }, sink = 0.06, color = "beak", mat = "smooth", taper = { 0.6, 0.5, axis = "-y" } },
	-- eyes on the skull sides, nostril on the snout
	{ "box", { 0.36, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.0, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.2, 0.2, 0.12 }, on = "muzzle", face = "right", uv = { -0.4, 0.3 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
}
-- short cheek spikes, out and a little down (left / right written separately: x tapers do not mirror)
table.insert(head, { "box", { 0.32, 0.32, 0.6 }, on = "skull", face = "right", uv = { -0.15, -0.55 }, sink = 0.1, color = "horn", mat = "smooth", taper = { 0.25, 0.25, axis = "x" } })
table.insert(head, { "box", { 0.32, 0.32, 0.6 }, on = "skull", face = "left", uv = { -0.15, -0.55 }, sink = 0.1, color = "horn", mat = "smooth", taper = { 0.25, 0.25, axis = "-x" } })
-- six long spikes from the frill's top edge, fanning outward (rel = "frill": local y = up the frill)
for _, s in { { -1.2, 62, 1.35 }, { -0.72, 40, 1.8 }, { -0.25, 15, 1.6 }, { 0.25, -15, 1.6 }, { 0.72, -40, 1.8 }, { 1.2, -62, 1.35 } } do
	local a, L = math.rad(s[2]), s[3]
	local c = L / 2 - 0.3
	table.insert(head, { "box", { 0.34, L, 0.3 }, { s[1] - math.sin(a) * c, 0.85 + math.cos(a) * c, 0 }, "horn", rel = "frill", rot = { 0, 0, s[2] }, mat = "smooth",
		taper = { 0.25, 0.3, axis = "y" } })
end
-- dark spots on the frill front
for _, p in { { -0.62, -0.4 }, { 0.62, -0.4 } } do
	table.insert(head, { "box", { 0.4, 0.4, 0.12 }, on = "frill", face = "front", uv = p, sink = 0.06, color = "dark", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Styracosaurus",
	scale = 0.82,
	bevel = 0.14,
	palette = { base = "4A4428", dark = "2A2616", belly = "B8A878", frill = "A8481C", rim = "7E3414", horn = "E6DAB8", beak = "2B2620", black = "120F0D", white = "FFFFFF", hoof = "36321E" },
	body = { len = 5.0, w = 2.8, h = 2.4, tuck = 0.85, rump = true },
	-- graviportal pillar legs (owner 2026-11-28)
	leg = { len = 1.7, thick = 1.3, depth = 1.4, hoofH = 0.4, out = 0.1, inset = 0.35, knee = true, kneeAt = 0.5,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.8 },
		hind = { thick = 1.05, depth = 1.05, lean = 2, hock = 1 } },
	neck = { len = 1.0, w = 1.9, d = 1.8, angle = 78, at = 0.05, inset = 0.03, taper = 0.9 },
	head = { w = 2.3, h = 1.9, len = 2.1, pitch = 12, up = 0.15, fwd = 0.4,
		muzzle = { w = 1.35, h = 1.05, len = 1.1, v = -0.25, sink = 0.3, taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 2.7, thick = 1.0, angle = 86, at = 0.3, segments = 3, curve = 4, taper = 0.35 },
	add = {
		Body = {
			{ "box", { 1.8, 3.8, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "belly" },
		},
		Head = head,
		ShinF = nails,
		ShinB = nails,
	},
}
