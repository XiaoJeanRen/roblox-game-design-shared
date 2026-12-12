-- Plesiosaur (v1, 2026-11-27): Swimmer template, up-down swim. Wide flat teal-grey body with a pale belly, a very
-- long neck (the template skull, stretched) carrying a small head with a toothy snout, four big flippers (the
-- template side fins in front, two more added on the body behind them) and a short tapering tail.
local head = {
	-- the small head on the end of the neck
	{ "box", { 1.15, 0.9, 1.3 }, on = "skull", face = "front", uv = { 0, 0.25 }, sink = 0.2, color = "base", name = "noggin" },
	{ "box", { 0.7, 0.45, 0.7 }, on = "noggin", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "base", name = "beak" },
	{ "box", { 0.26, 0.26, 0.09 }, on = "noggin", face = "right", uv = { -0.1, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	-- mouth line along both sides of the snout
	{ "box", { 0.9, 0.08, 0.09 }, on = "beak", face = "right", uv = { 0.1, -0.35 }, color = "mouth", mat = "smooth", mirror = true },
	-- pale throat under the neck
	{ "box", { 0.42, 3.6, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "belly" },
}
-- teeth: small white points along the jaw line on both sides (and across the front)
for i = 0, 3 do
	table.insert(head, { "box", { 0.1, 0.16, 0.1 }, on = "beak", face = "right", uv = { 0.8 - i * 0.45, -0.75 }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true })
end
for _, u in { -0.45, 0, 0.45 } do
	table.insert(head, { "box", { 0.1, 0.16, 0.1 }, on = "beak", face = "front", uv = { u, -0.75 }, sink = 0.05, color = "tooth", mat = "smooth" })
end
local body = {
	-- hind flippers (the template fin bone gives the front pair); swept back and a little down
	{ "box", { 2.5, 0.2, 1.1 }, { 2.13, -0.67, 1.6 }, "fin", rel = "body", rot = { 0, -30, -15 }, mirror = true },
	-- darker spots along the back
	{ "box", { 0.6, 0.5, 0.14 }, on = "body", face = "top", uv = { 0.45, 0.35 }, sink = 0.07, color = "spot" },
	{ "box", { 0.5, 0.6, 0.14 }, on = "body", face = "top", uv = { -0.4, -0.1 }, sink = 0.07, color = "spot" },
	{ "box", { 0.45, 0.45, 0.14 }, on = "body", face = "top", uv = { 0.3, -0.55 }, sink = 0.07, color = "spot" },
}
return {
	archetype = "Swimmer",
	name = "Plesiosaur",
	scale = 0.8,
	swim = "updown",
	palette = { base = "33453D", belly = "CFC6A6", fin = "232F29", spot = "1C2621", black = "0D0F0E", shine = "FFFFFF", mouth = "1C1512", tooth = "F4F0E2" },
	body = { len = 3.6, w = 2.6, h = 1.5, float = 1.3, belly = { color = "belly", h = 0.35 } },
	-- the "head" box is the long neck; the real head sits on its front face (add.Head)
	head = { len = 4.4, w = 0.7, h = 0.7, up = 0.2 },
	tail = { len = 1.3, w = 1.0, h = 0.8, seg2 = { len = 0.9, w = 0.5, h = 0.45 } },
	fin = { len = 2.6, w = 1.1, t = 0.2, at = 0.25, v = -0.6, droop = 15, sweep = 30, color = "fin" },
	add = { Head = head, Body = body },
}
