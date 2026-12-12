-- Wildebeest (v1, 2026-11-27, Opus batch): Quadruped template. Dark grey-blue front-heavy body (tall chest and
-- shoulder hump, lower hindquarters), long black nose-down face, black mane along the neck, long pale beard under
-- the throat, horns that go out sideways then curve up, thin legs with knees, darker vertical stripes on the neck
-- and shoulders, and a long horse-like black tail.
local body, neck, head = {}, {}, {}

-- shoulder hump (needs about 1 stud of height to show from the side)
table.insert(body, { "box", { 1.7, 1.3, 0.8 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.2, color = "base", name = "hump" })
-- darker vertical stripes on the shoulders (side faces: u = forward)
for _, u in { 0.75, 0.5, 0.25 } do
	table.insert(body, { "box", { 0.16, 1.3, 0.14 }, on = "body", face = "right", uv = { u, 0.15 }, sink = 0.07, color = "stripe", mirror = true })
end

-- mane along the neck back, stripes on the neck sides, pale beard down the throat
table.insert(neck, { "box", { 0.4, 1.6, 0.5 }, on = "neck", face = "back", uv = { 0, 0.05 }, sink = 0.1, color = "black" })
for _, u in { -0.45, 0, 0.45 } do
	table.insert(neck, { "box", { 0.16, 0.9, 0.14 }, on = "neck", face = "right", uv = { u, 0 }, sink = 0.07, color = "stripe", mirror = true })
end
table.insert(neck, { "box", { 0.6, 1.4, 0.4 }, on = "neck", face = "front", uv = { 0, 0.2 }, sink = 0.1, color = "beard" })

-- head: eyes on pale patches, nostrils, beard tuft under the jaw, horns out then up, forelock
table.insert(head, { "box", { 0.34, 0.34, 0.12 }, on = "skull", face = "right", uv = { -0.2, 0.35 }, sink = 0.05, color = "dark", name = "eyepatch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.18, 0.14, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, sink = 0.04, color = "nostril", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.7, 0.9, 1.1 }, on = "skull", face = "bottom", uv = { 0, -0.3 }, sink = 0.1, color = "beard" })
table.insert(head, { "box", { 0.36, 0.34, 0.6 }, on = "skull", face = "right", uv = { -0.6, 0.6 }, sink = 0.05, color = "horn", mat = "smooth", name = "horn", mirror = true })
table.insert(head, { "box", { 0.26, 0.26, 0.6 }, on = "horn", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "horn", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.9, 0.5, 0.35 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.1, color = "black" })

return {
	archetype = "Quadruped",
	name = "Wildebeest",
	scale = 0.9,
	palette = { base = "3E434C", stripe = "1F2226", black = "151517", beard = "D6CCBA", dark = "7A7266", eye = "0A0A0A",
		nostril = "3A3836", horn = "6E665C", hoof = "151517" },
	body = { len = 4.4, w = 1.9, h = 1.9, chest = true },
	leg = { len = 2.4, thick = 0.55, depth = 0.6, hoofH = 0.35, out = 0.06, inset = 0.25, knee = true, kneeAt = 0.5,
		hind = { thick = 1.1, depth = 1.25, lean = 12 } },
	neck = { len = 1.7, w = 1.3, d = 1.4, angle = 40, at = 0.3 },
	head = { w = 1.0, h = 0.9, len = 2.0, pitch = 55, up = 0.15, fwd = 0.3, color = "black",
		muzzle = { w = 0.86, h = 0.7, len = 0.6, v = -0.2, sink = 0.3, color = "black" } },
	tail = { len = 1.4, thick = 0.28, angle = 22, at = 0.3, color = "black", tuft = { thick = 0.48, len = 1.3, color = "black" } },
	add = { Body = body, Neck = neck, Head = head },
}
