-- Lacewing (v1, 2026-11-27): Flyer template. Slender bright green insect, big golden eyes on the head sides, four
-- long narrow pale-green wings (the hind wing is a second plate in add.Wing, so both pairs flap together) with a net
-- of darker veins, long thin feelers (raw boxes) and a long thin abdomen as the tail.
local wing = {
	-- hind wing: a second plate just behind and a hair below the fore wing
	{ "box", { 2.4, 0.08, 0.66 }, { -0.15, -0.015, 0.8 }, "wing", rel = "wing", name = "hind" },
}
-- vein net on the fore wing
for _, v in { -0.45, 0.4 } do
	table.insert(wing, { "box", { 2.4, 0.07, 0.1 }, on = "wing", face = "top", uv = { 0.02, v }, sink = 0.05, color = "vein" })
end
for _, u in { -0.45, 0, 0.45, 0.85 } do
	table.insert(wing, { "box", { 0.07, 0.5, 0.1 }, on = "wing", face = "top", uv = { u, 0 }, sink = 0.05, color = "vein" })
end
-- vein net on the hind wing (raw boxes on its top)
for _, z in { -0.15, 0.15 } do
	table.insert(wing, { "box", { 2.1, 0.06, 0.07 }, { 0, 0.05, z }, "vein", rel = "hind" })
end
for _, x in { -0.6, -0.05, 0.5, 0.95 } do
	table.insert(wing, { "box", { 0.07, 0.06, 0.45 }, { x, 0.055, 0 }, "vein", rel = "hind" })
end

local body = {}
-- three pairs of thin legs hanging under the thorax
for _, v in { 0.5, 0, -0.5 } do
	table.insert(body, { "box", { 0.07, 0.07, 0.5 }, on = "body", face = "bottom", uv = { 0.6, v }, sink = 0.05, color = "dark", mat = "smooth", mirror = true })
end

return {
	archetype = "Flyer",
	name = "Lacewing",
	scale = 0.9,
	palette = { base = "48B436", dark = "2E7A24", wing = "C4EAAE", vein = "5E9C3A", gold = "E8B020", black = "0E0E0A", white = "FAFAF0" },
	body = { len = 1.6, w = 0.5, h = 0.5, float = 3.0 },
	head = { len = 0.5, w = 0.56, h = 0.46, up = 0.1 },
	wing = { span = 2.8, chord = 0.75, t = 0.1, at = 0.3, v = 0.7, color = "wing" },
	tail = { len = 2.0, w = 0.36, t = 0.36, up = 0.0 },
	add = {
		Body = body,
		Head = {
			-- big golden eyes on the head sides, black pupil
			{ "box", { 0.28, 0.28, 0.16 }, on = "skull", face = "right", uv = { 0.1, 0.1 }, sink = 0.05, color = "gold", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.1 }, on = "eye", face = "right", uv = { 0.3, 0.1 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
			-- long thin feelers
			{ "box", { 0.05, 0.05, 2.0 }, { 0.12, 0.35, -1.05 }, "dark", rel = "skull", rot = { -14, -10, 0 }, mat = "smooth" },
			{ "box", { 0.05, 0.05, 2.0 }, { -0.12, 0.35, -1.05 }, "dark", rel = "skull", rot = { -14, 10, 0 }, mat = "smooth" },
		},
		Wing = wing,
	},
}
