--!nonstrict
-- Flyer template (2026-11-27): proportions as numbers -> a full ClassicRig spec. Bird in flight, bat, butterfly, bee,
-- dragonfly: a level body hanging in the air with spread wings that flap.
-- Rest pose: body level, `float` studs above the ground, wings straight out to the sides. Origin = on the ground
-- under the body centre.
-- Bones match FlyerAnims.luau: Body, WingR / WingL; optional leaves Head, WingTipR / WingTipL, Tail.
-- Named hosts for features: body, belly | skull, beak | wing | wingtip | tail.
-- The wing is a flat plate {span, t, chord}: on its "top" and "bottom" faces u runs along the span (outward on the
-- right wing) and v runs forward, so wing patterns are thin boxes on those faces.
--
-- def = {
--   archetype = "Flyer", name, scale, material, palette,
--   body = { len, w, h, float = 3, color, belly = { color, h = 0.4 } },
--   head = { len, w, h, up = 0.15 (share of body h), color, beak = { len, w, h, v = -0.15, color } (smooth material) },
--   wing = { span, chord (front to back), t, at = 0.4 (along the body, 0 = front), v = 0.5 (-1 bottom .. 1 top of the body side),
--            back = 0 (studs the wing centre sits behind its root), color,
--            tip = { span, chord, back = 0.3 (studs the tip sits further back), color } (own bone) },
--   tail = { len, w, t, up = 0.2, color },
--   feet = { len, t, color, at = 0.6 },   -- two small legs hanging under the body (not animated)
--   add = { Body, Head, Wing, WingTip, Tail = { parts } }, extraBones = { ... },
-- }
local T = {}

local function apart(a, b) return (math.abs(a - b) < 0.04) and (a - 0.1) or a end

function T.make(d)
	local b, h, w, t, ft = d.body, d.head, d.wing, d.tail, d.feet
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local bones = {}
	local bc = b.color or "base"
	local cy = (b.float or 3) + b.h / 2

	local body = { { "box", { b.w, b.h, b.len }, { 0, cy, 0 }, bc, name = "body" } }
	if b.belly then
		local bh = b.h * (b.belly.h or 0.4)
		table.insert(body, { "box", { b.w + 0.08, bh, b.len - 0.3 }, { 0, cy - b.h / 2 + bh / 2 - 0.04, 0 }, b.belly.color, name = "belly" })
	end
	if ft then
		table.insert(body, { "box", { ft.t, ft.t, ft.len }, on = "body", face = "bottom", uv = { 0.45, 1 - 2 * (ft.at or 0.6) }, sink = 0.1,
			color = ft.color or bc, mat = "smooth", mirror = true })
	end
	table.insert(bones, { name = "Body", pivot = { 0, cy, 0 }, parts = with(body, "Body") })

	if h then
		local hy = cy + (h.up or 0.15) * b.h
		local hh = apart(h.h, b.h)
		-- head top / underside must not land on the body's top / underside plane
		if math.abs((hy + hh / 2) - (cy + b.h / 2)) < 0.04 or math.abs((hy - hh / 2) - (cy - b.h / 2)) < 0.04 then hy += 0.09 end
		local hov = math.min(0.4, h.len * 0.3)
		local hc = h.color or bc
		local head = { { "box", { apart(h.w, b.w), hh, h.len }, { 0, hy, -(b.len / 2 + h.len / 2 - hov) }, hc, name = "skull" } }
		if h.beak then
			local k = h.beak
			table.insert(head, { "box", { k.w, k.h, k.len }, on = "skull", face = "front", uv = { 0, k.v or -0.15 }, sink = k.len * 0.3,
				color = k.color or hc, mat = "smooth", name = "beak" })
		end
		table.insert(bones, { name = "Head", parent = "Body", pivot = { 0, hy, -b.len / 2 + 0.1 }, parts = with(head, "Head") })
	end

	-- Wings: flat plates, hinged along the body side (+ optional tip bone)
	local wy = cy + (w.v or 0.5) * b.h / 2
	-- the wing plate's top / underside must not land on the body's top / underside plane
	for _, edge in { wy + w.t / 2, wy - w.t / 2 } do
		if math.abs(edge - (cy + b.h / 2)) < 0.04 or math.abs(edge - (cy - b.h / 2)) < 0.04 then wy -= 0.09 break end
	end
	local wz = -b.len / 2 + (w.at or 0.4) * b.len
	local rootX = b.w / 2 - 0.05
	local wc = w.color or bc
	table.insert(bones, { name = "Wing", parent = "Body", mirror = true, pivot = { rootX, wy, wz }, parts = with({
		{ "box", { w.span, w.t, w.chord }, { rootX + w.span / 2 - 0.1, wy, wz + (w.back or 0) }, wc, name = "wing" },
	}, "Wing") })
	if w.tip then
		local tp = w.tip
		local jx = rootX + w.span - 0.3
		local tc, tb = apart(tp.chord, w.chord), tp.back or 0.3
		-- the tip's front / back edge must not line up with the wing's
		if math.abs((tb + tc / 2) - w.chord / 2) < 0.04 or math.abs((tb - tc / 2) + w.chord / 2) < 0.04 then tb += 0.09 end
		table.insert(bones, { name = "WingTip", parent = "Wing", mirror = true, pivot = { jx, wy, wz + (w.back or 0) }, parts = with({
			{ "box", { tp.span, w.t * 0.75, tc }, { jx + tp.span / 2 - 0.1, wy, wz + (w.back or 0) + tb }, tp.color or wc, name = "wingtip" },
		}, "WingTip") })
	end

	if t then
		local ty = cy + (t.up or 0.2) * b.h
		table.insert(bones, { name = "Tail", parent = "Body", pivot = { 0, ty, b.len / 2 - 0.1 }, parts = with({
			{ "box", { apart(t.w, b.w), t.t, t.len }, { 0, ty, b.len / 2 + t.len / 2 - math.min(0.35, t.len * 0.3) }, t.color or bc, name = "tail" },
		}, "Tail") })
	end

	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	return { name = d.name, archetype = "Flyer", material = d.material or "studs", scale = d.scale, palette = d.palette, bones = bones }
end

return T
