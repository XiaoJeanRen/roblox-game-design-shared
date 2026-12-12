-- ClassicKit v2: builders for the Roblox classic stud style (Parts only). Spike 2026-11-24.
-- Rules: sizes need not be whole studs (cut studs are fine); overlapping parts never share a face plane
-- (offset >= 0.1 or rotate); detail comes from trims, frames, layered blocks and 2-3 shades.
local K = {}
local RNG = Random.new(7)
K.RNG = RNG
local C = Color3.fromRGB
K.Palette = {
  grass = {C(118,224,44), C(98,204,38)},
  dirt  = {C(156,98,58),  C(134,82,48)},
  sand  = {C(232,206,132), C(216,188,112)},
  wood  = {C(204,144,82), C(188,128,70)},
  darkWood = C(134,86,48),
  lightWood = {C(222,170,98), C(196,140,76)},
  bark  = {C(128,84,50), C(104,68,40)},
  stone = {C(150,156,170), C(124,130,146)},
  leaf  = {C(52,150,40), C(80,190,50), C(122,222,62)},
  pine  = {C(36,120,58), C(52,150,66), C(84,182,80)},
  red   = C(230,58,58), white = C(240,240,236),
}
function K.part(parent, size, cf, color, variant, name)
  local p = Instance.new("Part")
  p.Anchored = true
  p.Size = size
  p.CFrame = (typeof(cf) == "Vector3") and CFrame.new(cf) or cf
  p.Color = color
  p.Material = Enum.Material.Plastic
  if variant then p.MaterialVariant = variant end
  p.TopSurface = Enum.SurfaceType.Smooth
  p.BottomSurface = Enum.SurfaceType.Smooth
  p.Name = name or variant or "Part"
  p.Parent = parent
  return p
end
function K.group(parent, name)
  local m = Instance.new("Model"); m.Name = name; m.Parent = parent; return m
end
function K.checkerFloor(parent, minXZ, y, nx, nz, tile, colorAt, thick)
  thick = thick or 1
  local m = K.group(parent, "Floor")
  for i = 0, nx-1 do for j = 0, nz-1 do
    local c, v = colorAt(i, j)
    K.part(m, Vector3.new(tile, thick, tile), Vector3.new(minXZ.X+(i+0.5)*tile, y-thick/2, minXZ.Z+(j+0.5)*tile), c, v or "Studs", "Tile")
  end end
  return m
end
function K.cliffWall(parent, origin, dir, inward, cols, rows, B, opts)
  opts = opts or {}
  local P = K.Palette
  local m = K.group(parent, opts.name or "Cliff")
  local up, back = Vector3.yAxis, -inward
  local rot = CFrame.fromMatrix(Vector3.zero, dir, up)
  local H = rows*B
  local grass, dirt = opts.grass or P.grass, opts.dirt or P.dirt
  for i = 0, cols-1 do
    local base = origin + dir*((i+0.5)*B)
    local g = H - RNG:NextInteger(1, opts.maxDrip or 3)*B/2
    local bump = (opts.noBump and opts.noBump(i, cols)) and 0 or (opts.bump or 1)
    for j = 0, rows-1 do
      local y0, y1 = j*B, (j+1)*B
      local ci = (i+j)%2 + 1
      if y0 < g then
        local h = math.min(y1, g) - y0
        K.part(m, Vector3.new(B, h, B), rot + base + up*(y0+h/2) + back*(B/2), dirt[ci], "Inlet", "Dirt")
      end
      if y1 > g then
        local a = math.max(y0, g); local h = y1 - a
        K.part(m, Vector3.new(B, h, B+bump), rot + base + up*(a+h/2) + back*(B/2 - bump/2), grass[ci], "Studs", "Grass")
      end
    end
    local n = math.floor(((opts.plateau or B) - B)/B)
    for k = 1, n do
      K.part(m, Vector3.new(B, 2, B), rot + base + up*(H-1) + back*((k+0.5)*B), grass[(i+rows-1+k)%2+1], "Studs", "Plateau")
    end
  end
  return m
end

-- Trees: roots, tapered trunk, branches, clustered canopy in 3 shades (dark low, light high).
-- Every piece overlaps the piece it hangs on by >= 35% of its own size (no floating or edge-only joints).
function K.blockTree(parent, pos, s, kind)
  s = s or 1
  local P = K.Palette
  local m = K.group(parent, kind == "pine" and "PineTree" or "BlockTree")
  local w = 2.6*s
  local base = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, math.pi*2), 0)
  for k = 0, 2 do
    local a = k*2*math.pi/3 + RNG:NextNumber(-0.3, 0.3)
    local rc = base * CFrame.Angles(0, a, 0) * CFrame.new(0, w*0.22, -w*0.55) * CFrame.Angles(math.rad(-18), 0, 0)
    K.part(m, Vector3.new(w*0.55, w*0.5, w*0.95), rc, P.bark[2], "Inlet", "Root")
  end
  local trunkH = (kind == "pine" and 6 or 10)*s
  local c = (kind == "pine" and 12 or 11)*s
  local reach = (kind == "pine") and 1.2*s or c*0.3     -- how far the trunk runs up into the canopy
  local total = trunkH + reach
  local y = 0
  for k = 1, 3 do
    local h = total/3
    local ww = w*(1 - (k-1)*0.12)
    K.part(m, Vector3.new(ww, h + 0.4, ww), base * CFrame.new(0, y + h/2, 0) * CFrame.Angles(0, math.rad((k%2)*9), 0),
      P.bark[k%2+1], "Inlet", "Trunk")
    y += h
  end
  local top = base * CFrame.new(0, trunkH, 0)
  if kind == "pine" then
    local h = 3.4*s
    local layers = {1.0, 0.8, 0.62, 0.44, 0.26}
    for k, f in ipairs(layers) do
      local sz = c*f*RNG:NextNumber(0.95, 1.05)
      local cf = top * CFrame.new(RNG:NextNumber(-0.3, 0.3)*s, (k-1)*h*0.8 + h/2, RNG:NextNumber(-0.3, 0.3)*s) * CFrame.Angles(0, math.rad((k%2)*45 + RNG:NextNumber(-6, 6)), 0)
      K.part(m, Vector3.new(sz, h, sz), cf, P.pine[math.min(3, math.ceil(k*3/#layers))], "Studs", "Leaves")
    end
  else
    -- main mass
    local mainC = Vector3.new(0, 0.5*c, 0); local mainH = Vector3.new(c/2, 0.4*c, c/2)
    K.part(m, Vector3.new(c, 0.8*c, c), top * CFrame.new(mainC) * CFrame.Angles(0, math.rad(RNG:NextNumber(-6, 6)), 0), P.leaf[2], "Studs", "Leaves")
    -- branches: start inside the trunk, end inside the main mass
    for k = 0, 1 do
      local a = k*math.pi + RNG:NextNumber(-0.5, 0.5)
      local tilt = math.rad(40)
      local rise = 2.2*s + 0.3*c
      local len = rise/math.cos(tilt)
      local bc = top * CFrame.new(0, -2.2*s, 0) * CFrame.Angles(0, a, 0) * CFrame.Angles(-tilt, 0, 0) * CFrame.new(0, len/2, 0)
      K.part(m, Vector3.new(w*0.5, len, w*0.5), bc, P.bark[1], "Inlet", "Branch")
    end
    local blobs = {
      {0.3, 0.82, 0.15, 0.74}, {-0.32, 0.74, -0.2, 0.7}, {0.05, 1.12, -0.1, 0.58},
      {0.5, 0.36, -0.32, 0.46}, {-0.5, 0.4, 0.36, 0.46}, {0.22, 0.28, 0.55, 0.4}, {-0.2, 1.3, 0.22, 0.34},
    }
    for _, b in ipairs(blobs) do
      local sz = c*b[4]*RNG:NextNumber(0.92, 1.08)
      local half = Vector3.new(sz/2, sz*0.4, sz/2)
      local want = Vector3.new(b[1]*c + RNG:NextNumber(-0.5, 0.5), b[2]*c, b[3]*c + RNG:NextNumber(-0.5, 0.5))
      -- clamp so the blob overlaps the main mass by >= 35% of its size on every axis
      local lim = mainH + half - Vector3.new(sz, sz*0.8, sz)*0.35
      local d = want - mainC
      local p = mainC + Vector3.new(math.clamp(d.X, -lim.X, lim.X), math.clamp(d.Y, -lim.Y, lim.Y), math.clamp(d.Z, -lim.Z, lim.Z))
      local shade = p.Y < 0.45*c and P.leaf[1] or (p.Y < 0.95*c and P.leaf[2] or P.leaf[3])
      K.part(m, Vector3.new(sz, sz*0.8, sz), top * CFrame.new(p) * CFrame.Angles(0, math.rad(RNG:NextInteger(0, 5)*15 + RNG:NextNumber(-4, 4)), 0), shade, "Studs", "Leaves")
    end
  end
  return m
end

-- Crate: inset body with X (Weld<size> variant) + 12 dark frame edges, slight random yaw.
function K.crate(parent, pos, size, yawDeg)
  local s = size
  local m = K.group(parent, "Crate")
  local cf = CFrame.new(pos) * CFrame.Angles(0, math.rad(yawDeg or RNG:NextNumber(-8, 8)), 0)
  local MS = game:GetService("MaterialService")
  local v = MS:FindFirstChild("Weld"..s, true) and ("Weld"..s) or "Weld"
  K.part(m, Vector3.new(s-0.2, s-0.2, s-0.2), cf, K.Palette.wood[1]:Lerp(K.Palette.wood[2], RNG:NextNumber()), v, "Body")
  local t = math.max(0.5, s*0.13); local o = s/2 - t/2
  local f = K.Palette.darkWood
  for _, a in ipairs({-1, 1}) do for _, b in ipairs({-1, 1}) do
    K.part(m, Vector3.new(s, t, t), cf * CFrame.new(0, a*o, b*o), f, "Universal", "Edge")
    K.part(m, Vector3.new(t, s-2*t, t), cf * CFrame.new(a*o, 0, b*o), f, "Universal", "Edge")
    K.part(m, Vector3.new(t, t, s-2*t), cf * CFrame.new(a*o, b*o, 0), f, "Universal", "Edge")
  end end
  return m
end

function K.fence(parent, a, b)
  local m = K.group(parent, "Fence")
  local W = K.Palette.lightWood
  local v = b - a; local L = v.Magnitude; local dir = v.Unit
  local n = math.max(1, math.floor(L/6 + 0.5))
  local rot = CFrame.lookAt(Vector3.zero, dir)
  for k = 0, n do
    local p = a + dir*(L*k/n)
    K.part(m, Vector3.new(1.4, 5, 1.4), rot + p + Vector3.new(0, 2.5, 0), W[2], "Universal", "Post")
    K.part(m, Vector3.new(1.8, 0.5, 1.8), rot + p + Vector3.new(0, 5.1, 0), K.Palette.darkWood, "Universal", "Cap")
  end
  for _, h in ipairs({1.8, 3.8}) do
    K.part(m, Vector3.new(0.8, 1.0, L), rot + (a+b)/2 + Vector3.new(0, h, 0), W[1], "Universal", "Rail")
  end
  return m
end

-- Market stall: front of cf = -Z. Roof slopes down to the front; every post reaches the roof.
function K.stall(parent, cf, opts)
  opts = opts or {}
  local P = K.Palette
  local m = K.group(parent, "Stall")
  local W, D, hf, hb = 14, 8, 9.5, 11.5
  local wood, dark = P.wood[1], P.darkWood
  local sA, sB = opts.stripeA or P.red, opts.stripeB or P.white
  local px, zf, zb = W/2 - 0.6, -D/2 + 0.6, D/2 - 0.6
  for _, x in ipairs({-px, px}) do
    K.part(m, Vector3.new(1.2, hf+0.4, 1.2), cf * CFrame.new(x, (hf+0.4)/2, zf), dark, "Universal", "Post")
    K.part(m, Vector3.new(1.2, hb+0.4, 1.2), cf * CFrame.new(x, (hb+0.4)/2, zb), dark, "Universal", "Post")
  end
  K.part(m, Vector3.new(W-1.0, 0.8, 0.8), cf * CFrame.new(0, hf-0.4, zf), dark, "Universal", "Beam")
  K.part(m, Vector3.new(W-1.0, 0.8, 0.8), cf * CFrame.new(0, hb-0.4, zb), dark, "Universal", "Beam")
  local a = math.atan2(hb-hf, zb-zf)
  local thick = 0.8
  local len = (zb-zf)/math.cos(a) + 3
  local dir = Vector3.new(0, math.sin(a), math.cos(a))
  local nrm = Vector3.new(0, math.cos(a), -math.sin(a))
  local roofCF = cf * CFrame.new(Vector3.new(0, (hf+hb)/2, (zf+zb)/2) + nrm*(thick/2) - dir*0.5) * CFrame.Angles(-a, 0, 0)
  local n, RW = 7, W + 1.5
  local sw = RW/n
  for k = 0, n-1 do
    K.part(m, Vector3.new(sw, thick, len), roofCF * CFrame.new(-RW/2 + (k+0.5)*sw, 0, 0), (k%2 == 0) and sA or sB, "Studs", "Roof")
  end
  local vcf = CFrame.new((roofCF * CFrame.new(0, 0, -len/2)).Position) * cf.Rotation
  for k = 0, n-1 do
    local x = -RW/2 + (k+0.5)*sw
    local col = (k%2 == 0) and sA or sB
    K.part(m, Vector3.new(sw, 1.2, 0.3), vcf * CFrame.new(x, -0.45, 0), col, "Studs", "Valance")
    K.part(m, Vector3.new(sw*0.55, 0.6, 0.22), vcf * CFrame.new(x, -1.25, 0), col, "Studs", "Valance")
  end
  local cz = -D/2 + 1.6
  K.part(m, Vector3.new(W-0.6, 3.9, 3.4), cf * CFrame.new(0, 2.05, cz), wood, "Universal", "Counter")
  for k, y in ipairs({0.75, 2.0, 3.25}) do
    K.part(m, Vector3.new(W-0.3, 1.05, 0.3), cf * CFrame.new(0, y, cz-1.7-0.05), (k%2 == 0) and P.wood[1] or P.wood[2], "Universal", "Plank")
  end
  K.part(m, Vector3.new(W+0.3, 0.5, 4.2), cf * CFrame.new(0, 4.25, cz-0.1), dark, "Universal", "Top")
  for k, c in ipairs({C(235,70,60), C(255,170,40), C(120,210,60)}) do
    local x = -4.5 + (k-1)*4.5
    K.part(m, Vector3.new(2.4, 0.9, 2.2), cf * CFrame.new(x, 4.95, cz-0.2), P.wood[2], "Universal", "Bin")
    for q = 1, 3 do
      K.part(m, Vector3.new(0.7, 0.7, 0.7), cf * CFrame.new(x + (q-2)*0.65, 5.6, cz-0.2 + (q == 2 and 0.35 or -0.25)) * CFrame.Angles(0, math.rad(q*20), 0), c, nil, "Fruit")
    end
  end
  -- sign stands on the front of the roof, facing customers (front = -Z); its posts are behind it
  K.part(m, Vector3.new(7, 2.2, 0.5), cf * CFrame.new(0, hf + 2.5, zf + 0.6), C(255,206,64), "Studs", "Sign")
  for _, x in ipairs({-2.5, 2.5}) do
    K.part(m, Vector3.new(0.5, 2.6, 0.4), cf * CFrame.new(x, hf + 1.6, zf + 0.95), dark, "Universal", "SignPost")
  end
  return m
end

-- Rock cluster: 1 big + 1-3 medium sunk into it + small pebbles around; all sunk 25-40% into the ground,
-- small tilts only, 4 close shades. Pieces overlap deeply (never edge on edge).
K.Palette.stone4 = {C(150,156,170), C(136,142,158), C(164,168,180), C(122,128,146)}
local function stone(m, size, pos, sink, name)
  local cf = CFrame.new(pos + Vector3.new(0, size.Y*(0.5 - sink), 0))
    * CFrame.Angles(math.rad(RNG:NextNumber(-8, 8)), RNG:NextNumber(0, 6.28), math.rad(RNG:NextNumber(-8, 8)))
  return K.part(m, size, cf, K.Palette.stone4[RNG:NextInteger(1, 4)], "Inlet", name)
end
function K.rock(parent, pos, s)
  s = s or 1
  local m = K.group(parent, "Rock")
  local B = RNG:NextNumber(3.5, 5)*s
  stone(m, Vector3.new(B, B*RNG:NextNumber(0.6, 0.8), B*RNG:NextNumber(0.8, 1)), pos, 0.3, "Big")
  for k = 1, RNG:NextInteger(1, 3) do
    local r = RNG:NextNumber(1.6, 2.8)*s
    local a = RNG:NextNumber(0, 6.28)
    stone(m, Vector3.new(r, r*RNG:NextNumber(0.6, 0.9), r*RNG:NextNumber(0.8, 1.1)), pos + Vector3.new(math.cos(a), 0, math.sin(a))*(B*0.45), 0.35, "Medium")
  end
  for k = 1, RNG:NextInteger(3, 6) do
    local r = RNG:NextNumber(0.6, 1.3)*s
    local a = RNG:NextNumber(0, 6.28)
    stone(m, Vector3.new(r, r*RNG:NextNumber(0.6, 0.9), r), pos + Vector3.new(math.cos(a), 0, math.sin(a))*(B*RNG:NextNumber(0.7, 1.4)), 0.4, "Pebble"):SetAttribute("Loose", true)
  end
  return m
end
-- Flower: stem into a center block, 4 petals in two heights (no shared top planes).
K.Palette.flower = {C(255,92,128), C(255,214,64), C(248,248,248), C(176,124,255), C(255,140,60)}
function K.flower(parent, pos, s)
  s = s or 1
  local m = K.group(parent, "Flower")
  local h = RNG:NextNumber(1.0, 1.6)*s
  local cf = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  K.part(m, Vector3.new(0.22, h + 0.15, 0.22)*Vector3.new(s, 1, s), cf * CFrame.new(0, (h+0.15)/2 - 0.1, 0), C(60,150,50), nil, "Stem")
  local col = K.Palette.flower[RNG:NextInteger(1, #K.Palette.flower)]
  local p = 0.42*s
  for k, o in ipairs({{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) do
    local dy = (k <= 2) and 0 or 0.07*s
    K.part(m, Vector3.new(p, 0.26*s, p), cf * CFrame.new(o[1]*0.3*s, h + dy, o[2]*0.3*s), col, nil, "Petal")
  end
  K.part(m, Vector3.new(0.34, 0.44, 0.34)*s, cf * CFrame.new(0, h + 0.12*s, 0), C(255,220,60), nil, "Center")
  return m
end
-- Grass tuft: 3-4 thin blades leaning out from one base, a shade off the floor green.
function K.grassTuft(parent, pos, s)
  s = s or 1
  local m = K.group(parent, "Tuft")
  local cols = {C(78,180,40), C(140,232,70), C(96,200,46)}
  local n = RNG:NextInteger(3, 4)
  local yaw = RNG:NextNumber(0, 6.28)
  for k = 1, n do
    local h = RNG:NextNumber(1.0, 1.9)*s
    local cf = CFrame.new(pos) * CFrame.Angles(0, yaw + k*2*math.pi/n, 0) * CFrame.Angles(math.rad(RNG:NextNumber(12, 24)), 0, 0) * CFrame.new(0, h/2 - 0.15, 0)
    K.part(m, Vector3.new(0.3*s, h, 0.3*s), cf, cols[RNG:NextInteger(1, 3)], nil, "Blade")
  end
  return m
end
-- Attachment scan: in every object model (2+ parts), a part whose shrunk box touches no other part of the
-- same model is floating or joined by an edge only. Needs the model in Workspace.
function K.attachScan(root)
  local bad, list = 0, {}
  local tmp = Instance.new("Part"); tmp.Anchored = true; tmp.CanCollide = false; tmp.Transparency = 1; tmp.Parent = workspace
  local params = OverlapParams.new(); params.FilterType = Enum.RaycastFilterType.Include
  for _, obj in ipairs(root:GetDescendants()) do
    if obj:IsA("Model") then
      local parts = {}
      for _, c in ipairs(obj:GetChildren()) do if c:IsA("BasePart") then table.insert(parts, c) end end
      if #parts >= 2 then
        for _, p in ipairs(parts) do
          local others = {}
          for _, q in ipairs(parts) do if q ~= p then table.insert(others, q) end end
          params.FilterDescendantsInstances = others
          local sh = Vector3.new(math.min(0.05, p.Size.X*0.15), math.min(0.05, p.Size.Y*0.15), math.min(0.05, p.Size.Z*0.15))
          tmp.Size = p.Size - sh*2; tmp.CFrame = p.CFrame
          if not p:GetAttribute("Loose") and #workspace:GetPartsInPart(tmp, params) == 0 then
            bad += 1
            if #list < 8 then table.insert(list, p:GetFullName()) end
          end
        end
      end
    end
  end
  tmp:Destroy()
  return bad, list
end

-- ===== Buildings (front of every model = -Z; cf = bottom centre on the ground) =====
K.Palette.marble = {C(238,236,228), C(220,218,210)}
K.Palette.gold = {C(246,196,58), C(222,168,40)}
-- Pillar: wide base, step, shaft, capital, cap. Each piece overlaps the next by 0.1.
function K.pillar(parent, cf, h, w, opts)
  opts = opts or {}
  local m = K.group(parent, "Pillar")
  local body, trim, v = opts.body or K.Palette.marble[1], opts.trim or K.Palette.gold[1], opts.variant or "Studs"
  K.part(m, Vector3.new(w+1.2, 1.2, w+1.2), cf * CFrame.new(0, 0.6, 0), trim, v, "Base")
  K.part(m, Vector3.new(w+0.6, 0.8, w+0.6), cf * CFrame.new(0, 1.5, 0), body, v, "Base2")
  K.part(m, Vector3.new(w, h-3.4, w), cf * CFrame.new(0, 1.8 + (h-3.4)/2, 0), body, v, "Shaft")
  K.part(m, Vector3.new(w+0.6, 0.8, w+0.6), cf * CFrame.new(0, h-1.3, 0), body, v, "Capital")
  K.part(m, Vector3.new(w+1.2, 1.0, w+1.2), cf * CFrame.new(0, h-0.5, 0), trim, v, "Cap")
  return m
end
-- Banner: cf = top centre on a wall face. Gold rod, cloth, notched tail, gold star emblem.
function K.banner(parent, cf, w, h, color)
  local P = K.Palette
  local m = K.group(parent, "Banner")
  color = color or C(52,98,214)
  K.part(m, Vector3.new(w+1.2, 0.6, 0.6), cf * CFrame.new(0, 0, -0.25), P.gold[1], "Studs", "Rod")
  local tail = 1.6
  local bodyH = h - tail
  K.part(m, Vector3.new(w, bodyH, 0.3), cf * CFrame.new(0, 0.1 - bodyH/2, -0.05), color, "Studs", "Cloth")
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(w*0.35, tail + 0.1, 0.24), cf * CFrame.new(sx*(w/2 - w*0.175 - 0.05), 0.1 - bodyH - tail/2 + 0.05, -0.05), color, "Studs", "Tail")
  end
  local ey = 0.1 - bodyH*0.42
  K.part(m, Vector3.new(w*0.42, w*0.42, 0.3), cf * CFrame.new(0, ey, -0.25), P.gold[1], "Studs", "Emblem")
  K.part(m, Vector3.new(w*0.34, w*0.34, 0.5), cf * CFrame.new(0, ey, -0.3) * CFrame.Angles(0, 0, math.rad(45)), P.gold[2], "Studs", "Emblem")
  return m
end
-- Palace wall: plinth, body, gold band, cornice, gold top band, pillars in front, banners between.
function K.palaceWall(parent, cf, L, h, opts)
  opts = opts or {}
  local P = K.Palette
  local m = K.group(parent, "PalaceWall")
  local T = 4
  K.part(m, Vector3.new(L+0.6, 2, T+1.2), cf * CFrame.new(0, 0.85, 0), P.marble[2], "Inlet", "Plinth")
  K.part(m, Vector3.new(L, h-3.35, T), cf * CFrame.new(0, 1.75 + (h-3.35)/2, 0), P.marble[1], "Studs", "Body")
  K.part(m, Vector3.new(L+0.2, 0.6, T+0.3), cf * CFrame.new(0, h*0.62, 0), P.gold[2], "Studs", "Band")
  K.part(m, Vector3.new(L+0.8, 1.2, T+1.2), cf * CFrame.new(0, h-1.1, 0), P.marble[2], "Studs", "Cornice")
  K.part(m, Vector3.new(L+0.3, 0.6, T+0.6), cf * CFrame.new(0, h-0.3, 0), P.gold[1], "Studs", "TopBand")
  local n = math.max(1, math.floor(L/(opts.spacing or 15)))
  local step = L/n
  -- merlons along the top, kept clear of the pillar caps
  local x = -L/2 + 3
  while x < L/2 - 2 do
    local nearest = math.abs(((x + L/2) % step + step) % step)
    nearest = math.min(nearest, step - nearest)
    if nearest > 3.4 then
      K.part(m, Vector3.new(2, 1.4, T + 0.2), cf * CFrame.new(x, h + 0.6, 0), P.marble[1], "Studs", "Merlon")
    end
    x += 4
  end
  for k = 0, n do
    K.pillar(m, cf * CFrame.new(-L/2 + k*step, -0.1, -(T/2 + 1.2)), h + 1.6, 3)
  end
  for k = 0, n-1 do
    if k % 2 == (opts.bannerOffset or 0) then
      K.banner(m, cf * CFrame.new(-L/2 + (k+0.5)*step, h - 2.0, -T/2), math.min(6, step - 6), h*0.5, opts.bannerColor)
    else
      local wc = cf * CFrame.new(-L/2 + (k+0.5)*step, h*0.36, 0)
      local zt = -T/2
      K.part(m, Vector3.new(3.2, 7.4, 0.3), wc * CFrame.new(0, 0, zt - 0.08), C(46,62,110), nil, "WindowDark")
      for _, sx in ipairs({-1, 1}) do
        K.part(m, Vector3.new(0.6, 7.6, 0.6), wc * CFrame.new(sx*1.8, 0, zt - 0.2), P.gold[1], "Studs", "WinFrame")
      end
      K.part(m, Vector3.new(4.6, 0.6, 0.7), wc * CFrame.new(0, 3.8, zt - 0.2), P.gold[1], "Studs", "WinTop")
      K.part(m, Vector3.new(2.4, 0.6, 0.5), wc * CFrame.new(0, 4.3, zt - 0.15), P.gold[2], "Studs", "WinTop2")
      K.part(m, Vector3.new(4.8, 0.6, 1.0), wc * CFrame.new(0, -4.0, zt - 0.45), P.marble[2], "Studs", "WinSill")
    end
  end
  return m
end
-- Shop / machine house: stone foundation, wall block, corner posts, trim band, 3-step roof, chimney,
-- framed door (wood or glowing), framed windows with mullions and sills, sign over the door.
function K.building(parent, cf, W, D, H, opts)
  opts = opts or {}
  local P = K.Palette
  local m = K.group(parent, "Building")
  local wallC, trim = opts.wall or C(255,214,64), opts.trim or P.marble[1]
  K.part(m, Vector3.new(W+1.6, 1.3, D+1.6), cf * CFrame.new(0, 0.5, 0), P.stone[2], "Inlet", "Foundation")
  K.part(m, Vector3.new(W, H, D), cf * CFrame.new(0, 1.05 + H/2, 0), wallC, "Studs", "Walls")
  for _, sx in ipairs({-1, 1}) do for _, sz in ipairs({-1, 1}) do
    K.part(m, Vector3.new(2, H+0.3, 2), cf * CFrame.new(sx*W/2, 1.0 + (H+0.3)/2, sz*D/2), trim, "Studs", "Corner")
  end end
  K.part(m, Vector3.new(W+0.8, 1.0, D+0.8), cf * CFrame.new(0, H+1.6, 0), trim, "Studs", "Band")
  local y = H + 2.0
  for _, f in ipairs({{W+2, D+2, wallC}, {W-1, D-1, trim}, {W-5, D-5, wallC}}) do
    K.part(m, Vector3.new(f[1], 1.4, f[2]), cf * CFrame.new(0, y + 0.7, 0), f[3], "Studs", "Roof")
    y += 1.3
  end
  local ch = cf * CFrame.new(W*0.25, y + 0.1, D*0.15)
  K.part(m, Vector3.new(2.4, 4.5, 2.4), ch * CFrame.new(0, 2.15, 0), P.stone[1], "Inlet", "Chimney")
  K.part(m, Vector3.new(3.0, 0.8, 3.0), ch * CFrame.new(0, 4.4, 0), C(70,70,80), "Inlet", "ChimneyCap")
  local zf = -D/2
  local dw, dh = opts.doorW or 5, opts.doorH or 7
  K.part(m, Vector3.new(dw, dh, 0.3), cf * CFrame.new(0, 1.2 + dh/2, zf - 0.05), C(58,44,40), nil, "DoorRecess")
  if opts.doorGlow then
    local g = K.part(m, Vector3.new(dw - 1.2, dh - 0.8, 0.4), cf * CFrame.new(0, 1.2 + dh/2 - 0.1, zf - 0.15), opts.glowColor or C(255,206,96), nil, "DoorGlow")
    g.Material = Enum.Material.Neon
  else
    K.part(m, Vector3.new(dw - 0.8, dh - 0.5, 0.4), cf * CFrame.new(0, 1.2 + dh/2 - 0.1, zf - 0.15), P.darkWood, "Universal", "Door")
  end
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(1, dh + 0.6, 1), cf * CFrame.new(sx*(dw/2 + 0.4), 1.1 + (dh+0.6)/2, zf - 0.35), trim, "Studs", "Jamb")
  end
  K.part(m, Vector3.new(dw + 2, 1, 1.2), cf * CFrame.new(0, 1.2 + dh + 0.4, zf - 0.3), trim, "Studs", "Lintel")
  for _, sx in ipairs({-1, 1}) do
    local wc = cf * CFrame.new(sx*W*0.3, 1.05 + H*0.55, zf)
    for _, sy in ipairs({-1, 1}) do
      K.part(m, Vector3.new(3.4, 0.4, 0.6), wc * CFrame.new(0, sy*1.5, -0.2), trim, "Studs", "Frame")
      K.part(m, Vector3.new(0.4, 2.8, 0.7), wc * CFrame.new(sy*1.45, 0, -0.3), trim, "Studs", "Frame")
    end
    K.part(m, Vector3.new(2.7, 2.7, 0.3), wc * CFrame.new(0, 0, -0.08), C(150,210,255), nil, "Glass")
    K.part(m, Vector3.new(0.3, 2.9, 0.4), wc * CFrame.new(0, 0, -0.2), trim, nil, "Mullion")
    K.part(m, Vector3.new(2.9, 0.3, 0.34), wc * CFrame.new(0, 0, -0.2), trim, nil, "Mullion")
    K.part(m, Vector3.new(4.0, 0.5, 1.0), wc * CFrame.new(0, -1.85, -0.45), trim, "Studs", "Sill")
  end
  local sy = 1.05 + H - 1.8
  K.part(m, Vector3.new(W*0.55, 2.2, 0.5), cf * CFrame.new(0, sy, zf - 0.2), opts.signColor or C(232,64,64), "Studs", "Sign")
  K.part(m, Vector3.new(W*0.55 + 0.6, 2.8, 0.3), cf * CFrame.new(0, sy, zf - 0.05), trim, "Studs", "SignFrame")
  return m
end
-- Portal (themed): dais with gold rims and carpet, front step, themed pillars with gold lining, stepped arch,
-- lintel with a text plate, stepped crown with a neon gem in a gold frame, glass field with a nested neon vortex,
-- light + sparkles, braziers with neon flames, floating crystals. opts: theme, glow {a, b}, label.
local function neon(m, size, cf, color, name, tr)
  local p = K.part(m, size, cf, color, nil, name); p.Material = Enum.Material.Neon; p.Transparency = tr or 0
  return p
end
function K.portal(parent, cf, w, h, opts)
  opts = opts or {}
  local T = opts.theme or K.Themes.palace
  local ga, gb = (opts.glow or {})[1] or C(110,220,255), (opts.glow or {})[2] or C(90,120,255)
  local m = K.group(parent, "Portal")
  -- dais
  K.part(m, Vector3.new(22, 0.9, 22), cf * CFrame.new(0, 0.3, 0), T.body2, "Inlet", "Dais1")
  K.part(m, Vector3.new(17, 0.9, 17), cf * CFrame.new(0, 1.1, 0), T.body, "Studs", "Dais2")
  for _, sz in ipairs({-1, 1}) do
    K.part(m, Vector3.new(17.4, 0.35, 0.6), cf * CFrame.new(0, 1.55, sz*8.4), T.trim, "Studs", "Rim")
    K.part(m, Vector3.new(0.6, 0.35, 16.2), cf * CFrame.new(sz*8.4, 1.55, 0), T.trim, "Studs", "Rim")
  end
  K.part(m, Vector3.new(7.8, 0.6, 2.2), cf * CFrame.new(0, 0.2, -11.95), T.body2, "Inlet", "Step")
  K.part(m, Vector3.new(5, 0.25, 7), cf * CFrame.new(0, 1.655, -5.1), T.accent, "Studs", "Carpet")
  K.part(m, Vector3.new(5, 0.25, 2.7), cf * CFrame.new(0, 0.8, -9.75), T.accent, "Studs", "Carpet")
  -- pillars + gold lining + blue rings
  local base = 1.55
  for _, sx in ipairs({-1, 1}) do
    local px = sx*(w/2 + 1.8)
    K.pillar(m, cf * CFrame.new(px, base - 0.1, 0), h + 2, 3, {body = T.body, trim = T.trim})
    K.part(m, Vector3.new(3.6, 0.6, 3.6), cf * CFrame.new(px, base + h*0.5, 0), T.accent, "Studs", "PillarRing")
    K.part(m, Vector3.new(0.5, h + 0.4, 3.4), cf * CFrame.new(sx*(w/2 + 0.15), base + h/2, 0), T.trim, "Studs", "Lining")
  end
  local y0 = base + h
  -- stepped arch (fills the top corners of the opening)
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(1.6, 2.4, 3.2), cf * CFrame.new(sx*(w/2 - 0.8), y0 - 1.2, 0), T.body, "Studs", "ArchStep")
    K.part(m, Vector3.new(1.6, 1.1, 3.0), cf * CFrame.new(sx*(w/2 - 2.2), y0 - 0.65, 0), T.body, "Studs", "ArchStep")
  end
  -- lintel, gold band, text plate
  K.part(m, Vector3.new(w + 9, 1.6, 4), cf * CFrame.new(0, y0 + 0.7, 0), T.body2, "Studs", "Lintel")
  K.part(m, Vector3.new(w + 9.4, 0.5, 4.4), cf * CFrame.new(0, y0 + 0.4, 0), T.trim, "Studs", "LintelBand")
  local plate = K.part(m, Vector3.new(w + 1, 1.4, 0.4), cf * CFrame.new(0, y0 + 0.75, -2.25), T.accent, "Studs", "Plate")
  K.part(m, Vector3.new(w + 1.6, 1.9, 0.3), cf * CFrame.new(0, y0 + 0.75, -2.0), T.trim, "Studs", "PlateFrame")
  local gui = Instance.new("SurfaceGui"); gui.Face = Enum.NormalId.Front; gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud; gui.PixelsPerStud = 40; gui.Parent = plate
  local tl = Instance.new("TextLabel"); tl.BackgroundTransparency = 1; tl.Size = UDim2.fromScale(1, 1); tl.Text = opts.label or "WORLD 2"
  tl.Font = Enum.Font.FredokaOne; tl.TextScaled = true; tl.TextColor3 = C(255,255,255); tl.Parent = gui
  local st = Instance.new("UIStroke"); st.Thickness = 3; st.Color = C(20,30,70); st.Parent = tl
  -- crown with gem
  K.part(m, Vector3.new(w + 4, 1.4, 3.4), cf * CFrame.new(0, y0 + 2.1, 0), T.body, "Studs", "Crown")
  K.part(m, Vector3.new(w, 1.4, 3.0), cf * CFrame.new(0, y0 + 3.4, 0), T.body2, "Studs", "Crown2")
  local gy = y0 + 5.0
  K.part(m, Vector3.new(3.4, 3.4, 0.6), cf * CFrame.new(0, gy, -1.2) * CFrame.Angles(0, 0, math.rad(45)), T.trim, "Studs", "GemFrame")
  neon(m, Vector3.new(2.3, 2.3, 0.8), cf * CFrame.new(0, gy, -1.4) * CFrame.Angles(0, 0, math.rad(45)), ga, "Gem")
  -- field + vortex
  local fc = cf * CFrame.new(0, base + h/2, 0)
  local f = K.part(m, Vector3.new(w + 0.2, h - 0.05, 0.4), fc * CFrame.new(0, -0.025, 0), gb, nil, "Field")
  f.Material = Enum.Material.Glass; f.Transparency = 0.35
  local rings = {{8.0, ga, 0.45}, {6.0, gb, 0.35}, {4.2, ga, 0.25}, {2.4, C(255,255,255), 0.1}}
  for k, r in ipairs(rings) do
    neon(m, Vector3.new(r[1], r[1], 0.3), fc * CFrame.new(0, 0, -0.1 - k*0.15) * CFrame.Angles(0, 0, math.rad(45 + k*8)), r[2], "Vortex", r[3])
  end
  local l = Instance.new("PointLight"); l.Color = ga; l.Brightness = 2; l.Range = 20; l.Parent = f
  local pe = Instance.new("ParticleEmitter"); pe.Color = ColorSequence.new(ga, C(255,255,255)); pe.LightEmission = 1
  pe.Size = NumberSequence.new(0.5, 0); pe.Lifetime = NumberRange.new(1, 2); pe.Rate = 10; pe.Speed = NumberRange.new(1, 2)
  pe.SpreadAngle = Vector2.new(180, 180); pe.Parent = f
  -- braziers with neon flames
  for _, sx in ipairs({-1, 1}) do
    local bc = cf * CFrame.new(sx*9.85, 0.75, -9.2)
    K.part(m, Vector3.new(2.2, 3.0, 2.2), bc * CFrame.new(0, 1.4, 0), T.body, "Studs", "Pedestal")
    K.part(m, Vector3.new(2.8, 0.5, 2.8), bc * CFrame.new(0, 3.0, 0), T.trim, "Studs", "PedestalCap")
    K.part(m, Vector3.new(2.2, 0.8, 2.2), bc * CFrame.new(0, 3.55, 0) * CFrame.Angles(0, math.rad(45), 0), T.trim2, nil, "Bowl")
    local fl = neon(m, Vector3.new(1.2, 1.6, 1.2), bc * CFrame.new(0, 4.4, 0) * CFrame.Angles(0, math.rad(20), 0), ga, "Flame")
    neon(m, Vector3.new(0.7, 1.0, 0.7), bc * CFrame.new(0, 5.2, 0) * CFrame.Angles(0, math.rad(65), 0), C(255,255,255), "FlameTip")
    local bl = Instance.new("PointLight"); bl.Color = ga; bl.Brightness = 1.2; bl.Range = 10; bl.Parent = fl
  end
  -- floating crystals (loose on purpose)
  for _, sx in ipairs({-1, 1}) do
    local c = K.part(m, Vector3.new(1.4, 2.2, 1.4), cf * CFrame.new(sx*(w/2 + 6.5), y0 + 1.5, -1) * CFrame.Angles(0, math.rad(45), math.rad(sx*12)), ga, nil, "Crystal")
    c.Material = Enum.Material.Glass; c.Transparency = 0.1; c:SetAttribute("Loose", true)
  end
  return m
end

-- Lantern post: foot, post, lamp base, neon core with a PointLight, 4 corner bars, cap, knob.
function K.lantern(parent, pos, h, color)
  h = h or 7
  local lampC = color or C(255,200,90)
  local m = K.group(parent, "Lantern")
  local dark = C(60,52,48)
  local cf = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  K.part(m, Vector3.new(1.6, 0.6, 1.6), cf * CFrame.new(0, 0.2, 0), dark, "Universal", "Foot")
  K.part(m, Vector3.new(0.7, h, 0.7), cf * CFrame.new(0, 0.4 + h/2, 0), dark, "Universal", "Post")
  local ly = h + 0.4 + 0.9
  K.part(m, Vector3.new(1.4, 0.3, 1.4), cf * CFrame.new(0, ly - 0.9, 0), dark, nil, "LampBase")
  local core = K.part(m, Vector3.new(1.0, 1.7, 1.0), cf * CFrame.new(0, ly, 0), lampC, nil, "Light")
  core.Material = Enum.Material.Neon
  local l = Instance.new("PointLight"); l.Color = lampC; l.Brightness = 1.2; l.Range = 14; l.Parent = core
  for _, sx in ipairs({-1, 1}) do for _, sz in ipairs({-1, 1}) do
    K.part(m, Vector3.new(0.2, 1.8, 0.2), cf * CFrame.new(sx*0.5, ly, sz*0.5), dark, nil, "Bar")
  end end
  K.part(m, Vector3.new(1.6, 0.4, 1.6), cf * CFrame.new(0, ly + 1.0, 0), dark, nil, "Cap")
  K.part(m, Vector3.new(0.6, 0.5, 0.6), cf * CFrame.new(0, ly + 1.35, 0), dark, nil, "Knob")
  return m
end

-- ===== Zone themes: every building in a zone uses the zone's palette (body / trim / accent ~ 60 / 10 / 30) =====
K.Themes = {
  palace = {body = C(240,234,218), body2 = C(218,210,192), trim = C(246,196,58), trim2 = C(222,168,40),
            accent = C(46,86,190), accent2 = C(34,64,150), dark = C(40,34,48), wood = C(176,116,64), stone = C(146,150,166)},
}
-- Rod between two points (thin brace).
function K.rod(parent, p1, p2, t, color, name)
  local d = (p2 - p1).Magnitude
  return K.part(parent, Vector3.new(t, t, d), CFrame.lookAt((p1+p2)/2, p2), color, nil, name or "Rod")
end
-- Awning: acf = top-back centre on the wall face (front = -Z). Striped sloped plate, scalloped valance, two braces.
function K.awning(parent, acf, width, depth, drop, colA, colB)
  local m = K.group(parent, "Awning")
  local a = math.atan2(drop, depth)
  local run = depth + 0.3
  local L = run/math.cos(a)
  local zc = (0.3 - depth)/2
  local roofCF = acf * CFrame.new(0, drop*zc/depth, zc) * CFrame.Angles(-a, 0, 0)
  local n = math.max(2, math.floor(width/2 + 0.5)); local sw = width/n
  for k = 0, n-1 do
    K.part(m, Vector3.new(sw, 0.6, L), roofCF * CFrame.new(-width/2 + (k+0.5)*sw, 0, 0), (k%2 == 0) and colA or colB, "Studs", "Stripe")
  end
  local vcf = CFrame.new((roofCF * CFrame.new(0, 0, -L/2)).Position) * acf.Rotation
  for k = 0, n-1 do
    local x = -width/2 + (k+0.5)*sw
    local col = (k%2 == 0) and colA or colB
    K.part(m, Vector3.new(sw, 1.0, 0.3), vcf * CFrame.new(x, -0.35, 0), col, "Studs", "Valance")
    K.part(m, Vector3.new(sw*0.55, 0.5, 0.22), vcf * CFrame.new(x, -1.0, 0), col, "Studs", "Valance")
  end
  for _, sx in ipairs({-1, 1}) do
    local x = sx*(width/2 - 0.5)
    K.rod(m, (acf * CFrame.new(x, -2.6, 0.15)).Position, (acf * CFrame.new(x, -drop*0.85, -depth*0.85)).Position, 0.3, K.Themes.palace.trim, "Brace")
  end
  return m
end
-- Window with a stepped top: wcf = centre on the wall face (front = -Z). opts: shutters, flowers, theme.
function K.archWindow(parent, wcf, w, h, opts)
  opts = opts or {}
  local T = opts.theme or K.Themes.palace
  local m = K.group(parent, "Window")
  K.part(m, Vector3.new(w, h, 0.3), wcf * CFrame.new(0, 0, -0.08), C(54,74,128), nil, "Glass")
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(0.5, h + 0.4, 0.6), wcf * CFrame.new(sx*(w/2 + 0.15), 0, -0.2), T.trim, "Studs", "Frame")
  end
  K.part(m, Vector3.new(w + 1.2, 0.5, 0.7), wcf * CFrame.new(0, h/2 + 0.25, -0.3), T.trim, "Studs", "Top")
  K.part(m, Vector3.new(w*0.55, 0.5, 0.5), wcf * CFrame.new(0, h/2 + 0.62, -0.25), T.trim2, "Studs", "Top2")
  K.part(m, Vector3.new(w + 1.4, 0.4, 0.9), wcf * CFrame.new(0, -h/2 - 0.15, -0.42), T.body2, "Studs", "Sill")
  K.part(m, Vector3.new(0.25, h + 0.1, 0.36), wcf * CFrame.new(0, 0, -0.2), T.trim, nil, "Mullion")
  K.part(m, Vector3.new(w + 0.1, 0.25, 0.3), wcf * CFrame.new(0, h*0.1, -0.2), T.trim, nil, "Mullion")
  if opts.shutters then
    for _, sx in ipairs({-1, 1}) do
      K.part(m, Vector3.new(w*0.45, h + 0.2, 0.25), wcf * CFrame.new(sx*(w/2 + 0.45 + w*0.225), 0, -0.05), T.accent, "Universal", "Shutter")
    end
  end
  if opts.flowers then
    local by = -h/2 - 0.7
    K.part(m, Vector3.new(w + 0.6, 0.9, 1.0), wcf * CFrame.new(0, by, -0.5), T.wood, "Universal", "FlowerBox")
    K.part(m, Vector3.new(w + 0.3, 0.3, 0.8), wcf * CFrame.new(0, by + 0.45, -0.5), C(70,170,50), "Studs", "Leaves")
    for k = 0, 3 do
      K.part(m, Vector3.new(0.5, 0.5, 0.5), wcf * CFrame.new(-w/2 + 0.3 + k*(w)/3.4, by + 0.7, -0.5 + ((k%2 == 0) and -0.08 or 0.08)) * CFrame.Angles(0, math.rad(20*k), 0),
        K.Palette.flower[k%#K.Palette.flower + 1], nil, "Bloom")
    end
  end
  return m
end
function K.wallLamp(parent, lcf)
  local m = K.group(parent, "WallLamp")
  local dark = C(60,52,48)
  K.part(m, Vector3.new(0.4, 0.4, 1.4), lcf * CFrame.new(0, 0, -0.6), dark, nil, "Bracket")
  local core = K.part(m, Vector3.new(0.8, 1.0, 0.8), lcf * CFrame.new(0, -0.35, -1.2), C(255,200,90), nil, "Light")
  core.Material = Enum.Material.Neon
  local l = Instance.new("PointLight"); l.Color = C(255,200,120); l.Brightness = 1; l.Range = 10; l.Parent = core
  K.part(m, Vector3.new(1.1, 0.3, 1.1), lcf * CFrame.new(0, 0.25, -1.2), dark, nil, "Cap")
  K.part(m, Vector3.new(0.9, 0.25, 0.9), lcf * CFrame.new(0, -0.9, -1.2), dark, nil, "Bottom")
  return m
end
function K.barrel(parent, pos, h, d)
  h, d = h or 4, d or 3
  local m = K.group(parent, "Barrel")
  local cf = CFrame.new(pos + Vector3.new(0, h/2 - 0.1, 0)) * CFrame.Angles(0, 0, math.pi/2)
  local b = K.part(m, Vector3.new(h, d, d), cf, K.Themes.palace.wood, "Universal", "Body"); b.Shape = Enum.PartType.Cylinder
  for _, o in ipairs({-h*0.3, h*0.3}) do
    local r = K.part(m, Vector3.new(0.4, d + 0.2, d + 0.2), cf * CFrame.new(o, 0, 0), C(70,62,60), nil, "Band"); r.Shape = Enum.PartType.Cylinder
  end
  local t = K.part(m, Vector3.new(0.3, d - 0.4, d - 0.4), cf * CFrame.new(h/2, 0, 0), C(150,98,54), "Universal", "Lid"); t.Shape = Enum.PartType.Cylinder
  return m
end
local function bottle(m, cf, color)
  local g = K.part(m, Vector3.new(0.6, 0.8, 0.6), cf, color, nil, "Potion"); g.Material = Enum.Material.Glass; g.Transparency = 0.15
  K.part(m, Vector3.new(0.3, 0.45, 0.3), cf * CFrame.new(0, 0.55, 0), C(230,240,250), nil, "Neck")
  K.part(m, Vector3.new(0.36, 0.2, 0.36), cf * CFrame.new(0, 0.82, 0), C(150,100,60), nil, "Cork")
end
-- Shop for a themed zone: open storefront (dark interior, shelves of potions, counter with goods), striped awning,
-- framed SHOP sign with text, wall lamps, corner pillars, gable roof, corner tower, side windows, goods outside.
function K.shop(parent, cf, opts)
  opts = opts or {}
  local T = opts.theme or K.Themes.palace
  local W, D, H = opts.W or 18, opts.D or 14, opts.H or 11
  local m = K.group(parent, "Shop")
  local zf = -D/2
  K.part(m, Vector3.new(W+1.6, 1.3, D+1.6), cf * CFrame.new(0, 0.5, 0), T.stone, "Inlet", "Foundation")
  K.part(m, Vector3.new(W*0.6, 0.6, 2), cf * CFrame.new(0, 0.2, zf - 1.7), T.stone, "Inlet", "Step")
  K.part(m, Vector3.new(W, H, D), cf * CFrame.new(0, 1.05 + H/2, 0), T.body, "Studs", "Walls")
  K.part(m, Vector3.new(W+0.4, 2.4, D+0.4), cf * CFrame.new(0, 2.2, 0), T.body2, "Inlet", "Wainscot")
  for _, sx in ipairs({-1, 1}) do for _, sz in ipairs({-1, 1}) do
    K.pillar(m, cf * CFrame.new(sx*W/2, 0.95, sz*D/2), H + 0.6, 2.2, {body = T.body, trim = T.trim})
  end end
  K.part(m, Vector3.new(W+0.6, 0.5, D+0.6), cf * CFrame.new(0, H + 0.85, 0), T.trim, "Studs", "Band")
  K.part(m, Vector3.new(W+1.2, 0.8, D+1.2), cf * CFrame.new(0, H + 1.4, 0), T.body2, "Studs", "Cornice")
  -- gable roof (ridge along X), gold ridge and eave trims
  local RW, RD, rh, ry = W + 3, D + 3, 6, H + 1.7
  local w1 = Instance.new("WedgePart"); w1.Parent = m
  for i, zs in ipairs({-1, 1}) do
    local wp = Instance.new("WedgePart")
    wp.Anchored = true; wp.Size = Vector3.new(RW, rh, RD/2); wp.Color = (i == 1) and T.accent or T.accent2
    wp.Material = Enum.Material.Plastic; wp.MaterialVariant = "Studs"; wp.Name = "Roof"
    wp.CFrame = cf * CFrame.new(0, ry + rh/2, zs*RD/4) * CFrame.Angles(0, (zs == 1) and math.pi or 0, 0)
    wp.Parent = m
  end
  w1:Destroy()
  K.part(m, Vector3.new(RW + 0.4, 0.8, 1.2), cf * CFrame.new(0, ry + rh - 0.1, 0), T.trim, "Studs", "Ridge")
  for _, zs in ipairs({-1, 1}) do
    K.part(m, Vector3.new(RW + 0.2, 0.5, 0.6), cf * CFrame.new(0, ry + 0.2, zs*(RD/2 - 0.25)), T.trim, "Studs", "Eave")
  end
  -- corner tower (back-left) with stepped roof and finial
  local tx, tz = -W/2 + 1.5, D/2 - 1.5
  local top = H + 10
  local tc = cf * CFrame.new(tx, 0, tz)
  K.part(m, Vector3.new(5, top - 0.9, 5), tc * CFrame.new(0, 0.9 + (top - 0.9)/2, 0), T.body, "Studs", "Tower")
  K.part(m, Vector3.new(5.6, 0.5, 5.6), tc * CFrame.new(0, top - 4.3, 0), T.trim, "Studs", "TowerBand")
  K.part(m, Vector3.new(6.2, 0.8, 6.2), tc * CFrame.new(0, top + 0.2, 0), T.body2, "Studs", "TowerCornice")
  local steps = {{5.4, T.accent}, {3.8, T.accent2}, {2.2, T.accent}}
  for k, st in ipairs(steps) do
    K.part(m, Vector3.new(st[1], 1.4, st[1]), tc * CFrame.new(0, top + 1.2 + (k-1)*1.3, 0), st[2], "Studs", "TowerRoof")
  end
  K.part(m, Vector3.new(0.6, 1.6, 0.6), tc * CFrame.new(0, top + 5.2, 0), T.trim, nil, "Finial")
  local ball = K.part(m, Vector3.new(1.2, 1.2, 1.2), tc * CFrame.new(0, top + 6.3, 0), T.trim, nil, "FinialBall"); ball.Shape = Enum.PartType.Ball
  K.archWindow(m, tc * CFrame.new(0, top - 2.4, -2.5), 1.6, 2.2)
  -- storefront
  local SW = 10
  K.part(m, Vector3.new(SW, 5.5, 0.3), cf * CFrame.new(0, 4.35, zf - 0.25), T.dark, nil, "Interior")
  for i, sy in ipairs({4.6, 6.1}) do
    K.part(m, Vector3.new(SW - 1, 0.3, 0.4), cf * CFrame.new(0, sy, zf - 0.5), T.wood, "Universal", "Shelf")
    for k = 0, 6 do
      bottle(m, cf * CFrame.new(-SW/2 + 1.3 + k*1.25, sy + 0.5, zf - 0.55), ({C(230,60,80), C(90,220,120), C(150,90,255), C(70,200,255), C(255,180,40)})[(k + i)%5 + 1])
    end
  end
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(0.9, 6.0, 0.9), cf * CFrame.new(sx*(SW/2 + 0.35), 4.2, zf - 0.45), T.body2, "Studs", "StorePost")
  end
  K.part(m, Vector3.new(SW + 1.8, 0.9, 1.0), cf * CFrame.new(0, 7.4, zf - 0.55), T.trim, "Studs", "StoreBeam")
  K.part(m, Vector3.new(SW + 0.4, 2.4, 1.6), cf * CFrame.new(0, 2.35, zf - 1.1), T.wood, "Universal", "Counter")
  for _, py in ipairs({1.8, 3.0}) do
    K.part(m, Vector3.new(SW + 0.2, 1.0, 0.25), cf * CFrame.new(0, py, zf - 1.975), C(196,136,80), "Universal", "Plank")
  end
  K.part(m, Vector3.new(SW + 1.0, 0.4, 2.0), cf * CFrame.new(0, 3.65, zf - 1.2), K.Palette.darkWood, "Universal", "CounterTop")
  for k = 0, 2 do
    local c = K.part(m, Vector3.new(0.3, 1.2, 1.2), cf * CFrame.new(-3, 3.95 + k*0.25, zf - 1.1) * CFrame.Angles(0, 0, math.pi/2) * CFrame.Angles(math.rad(k*20), 0, 0), T.trim, nil, "Coin")
    c.Shape = Enum.PartType.Cylinder
  end
  bottle(m, cf * CFrame.new(2.2, 4.3, zf - 1.1), C(150,90,255))
  bottle(m, cf * CFrame.new(3.4, 4.3, zf - 1.0), C(90,220,120))
  K.awning(m, cf * CFrame.new(0, 8.4, zf), SW + 2, 3.5, 1.6, T.accent, C(245,245,240))
  -- sign with text, lamps
  local sb = K.part(m, Vector3.new(W*0.55, 2.0, 0.5), cf * CFrame.new(0, 10, zf - 0.2), T.accent, "Studs", "Sign")
  K.part(m, Vector3.new(W*0.55 + 0.6, 2.6, 0.3), cf * CFrame.new(0, 10, zf - 0.05), T.trim, "Studs", "SignFrame")
  local gui = Instance.new("SurfaceGui"); gui.Face = Enum.NormalId.Front; gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud; gui.PixelsPerStud = 40; gui.Parent = sb
  local tl = Instance.new("TextLabel"); tl.BackgroundTransparency = 1; tl.Size = UDim2.fromScale(1, 1); tl.Text = opts.label or "SHOP"
  tl.Font = Enum.Font.FredokaOne; tl.TextScaled = true; tl.TextColor3 = C(255,255,255); tl.Parent = gui
  local st = Instance.new("UIStroke"); st.Thickness = 3; st.Color = C(20,30,70); st.Parent = tl
  for _, sx in ipairs({-1, 1}) do
    local coin = K.part(m, Vector3.new(0.4, 1.6, 1.6), cf * CFrame.new(sx*(W*0.275 - 1.1), 10, zf - 0.55) * CFrame.Angles(0, math.pi/2, 0), T.trim, nil, "SignCoin")
    coin.Shape = Enum.PartType.Cylinder
    K.wallLamp(m, cf * CFrame.new(sx*(SW/2 + 2.2), 8.2, zf))
  end
  -- side windows
  for _, sx in ipairs({-1, 1}) do
    K.archWindow(m, cf * CFrame.new(sx*W/2, 1.05 + H*0.55, -1.5) * CFrame.Angles(0, -sx*math.pi/2, 0), 2.6, 3.4, {shutters = true, flowers = true, theme = T})
  end
  -- goods outside
  K.crate(m, (cf * CFrame.new(-W/2 - 4.5, 3.0, zf - 3)).Position, 4)
  K.crate(m, (cf * CFrame.new(-W/2 - 4.1, 7.0, zf - 2.8)).Position, 4)
  K.barrel(m, (cf * CFrame.new(W/2 + 3, 1.0, zf - 2.5)).Position)
  return m
end

-- ===== Zone: storm (grey-blue stone, one cyan magic colour, warm orange floating rocks as the counter-accent) =====
K.Themes.storm = {body = C(92,98,122), body2 = C(128,134,154), trim = C(176,182,200), trim2 = C(150,156,176),
  accent = C(80,200,255), accent2 = C(60,150,230), dark = C(20,22,32), wood = C(110,84,62), stone = C(110,116,138),
  glow = C(110,225,255), cap = {C(138,142,158), C(124,128,146)}, wall = {C(82,86,104), C(70,74,92)},
  warm = {C(204,116,70), C(228,150,96)}}
local function glowPart(m, size, cf, color, name, tr)
  local p = K.part(m, size, cf, color, nil, name); p.Material = Enum.Material.Neon; p.Transparency = tr or 0; return p
end
-- Glowing floor crack: a random walk of flat neon segments (each overlaps the next), with side branches.
function K.crack(parent, p0, heading, len, opts, depth)
  opts = opts or {}
  depth = depth or 0
  local m = (depth == 0) and K.group(parent, "Crack") or parent
  local w = (opts.width or 1.2) * (depth == 0 and 1 or 0.6) * RNG:NextNumber(0.85, 1.15)
  local col = opts.color or K.Themes.storm.glow
  local pos, k = p0, 0
  local yo = 0.02 + RNG:NextNumber(0, 0.08)  -- per-crack height offset: separate cracks never share planes
  while len > 0 do
    local seg = math.min(len, RNG:NextNumber(3, 6))
    heading += (RNG:NextNumber() < 0.5 and -1 or 1) * RNG:NextNumber(0.15, 0.6)  -- always bend: no parallel neighbours
    local d = Vector3.new(math.cos(heading), 0, math.sin(heading))
    local b = pos + d*seg
    local t = 0.13 + RNG:NextNumber(0, 0.12)  -- random thickness: crossing cracks never share a top plane
    glowPart(m, Vector3.new(w, t, seg + w), (CFrame.lookAt((pos + b)/2, b) + Vector3.new(0, yo, 0)) * CFrame.Angles(0, 0, math.rad((RNG:NextNumber() < 0.5 and -1 or 1)*RNG:NextNumber(1.5, 3))), col, "Crack")
    if depth == 0 and RNG:NextNumber() < 0.3 then
      K.crack(m, b, heading + (RNG:NextNumber() < 0.5 and -1 or 1)*RNG:NextNumber(0.6, 1.1), len*0.35, opts, 1)
    end
    pos, len, k = b, len - seg, k + 1
  end
  return m
end
-- Crystal cluster: stone base + 3-5 glass shafts leaning out, each with a neon core and a pointed tip.
function K.crystalCluster(parent, pos, s, color)
  s = s or 1
  color = color or K.Themes.storm.glow
  local m = K.group(parent, "Crystals")
  K.part(m, Vector3.new(2.6*s, 1.2*s, 2.3*s), CFrame.new(pos + Vector3.new(0, 0.35*s, 0)) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0), K.Themes.storm.body, "Inlet", "Base")
  local n = RNG:NextInteger(3, 5)
  for k = 1, n do
    local h = RNG:NextNumber(3, 6)*s*(k == 1 and 1.3 or 1)
    local w = RNG:NextNumber(0.9, 1.4)*s
    local tilt = math.rad(k == 1 and RNG:NextNumber(-5, 5) or RNG:NextNumber(18, 34))
    local cf = CFrame.new(pos) * CFrame.Angles(0, k*2*math.pi/n + RNG:NextNumber(-0.3, 0.3), 0) * CFrame.Angles(tilt, 0, 0) * CFrame.new(0, h/2 - 0.2*s, 0)
    local sh = K.part(m, Vector3.new(w, h, w), cf, color, nil, "Shaft"); sh.Material = Enum.Material.Glass; sh.Transparency = 0.15
    local core = glowPart(m, Vector3.new(w*0.45, h*0.8, w*0.45), cf, color, "Core")
    if k == 1 then local l = Instance.new("PointLight"); l.Color = color; l.Range = 10; l.Brightness = 1; l.Parent = core end
    local tip = K.part(m, Vector3.new(w*0.72, w*0.72, w*0.72), cf * CFrame.new(0, h/2, 0) * CFrame.Angles(math.rad(45), math.rad(45), 0), color, nil, "Tip")
    tip.Material = Enum.Material.Glass; tip.Transparency = 0.15
  end
  return m
end
-- Bare dead tree: roots, 3 bending trunk segments, forked branches (each limb starts inside the previous one).
function K.deadTree(parent, pos, s)
  s = s or 1
  local m = K.group(parent, "DeadTree")
  local bark = {C(80,64,56), C(66,52,46)}
  local function limb(cf0, len, w, col)
    K.part(m, Vector3.new(w, len, w), cf0 * CFrame.new(0, len/2, 0), col, "Inlet", "Limb")
    return cf0 * CFrame.new(0, len - w*0.35, 0)
  end
  local base = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  for k = 0, 2 do
    local rc = base * CFrame.Angles(0, k*2*math.pi/3, 0) * CFrame.new(0, 0.5*s, -1.1*s) * CFrame.Angles(math.rad(-25), 0, 0)
    K.part(m, Vector3.new(1.1*s, 1.0*s, 2.0*s), rc, bark[2], "Inlet", "Root")
  end
  local c = base * CFrame.Angles(math.rad(RNG:NextNumber(-5, 5)), 0, math.rad(RNG:NextNumber(-5, 5)))
  local joints = {}
  for k, sp in ipairs({{4, 2.2}, {3.6, 1.7}, {3, 1.3}}) do
    c = limb(c, sp[1]*s, sp[2]*s, bark[k%2+1])
    joints[k] = c
    c = c * CFrame.Angles(math.rad(RNG:NextNumber(-12, 12)), 0, math.rad(RNG:NextNumber(-12, 12)))
  end
  for k, j in ipairs({joints[1], joints[2], joints[2], joints[3]}) do
    local b = j * CFrame.new(0, -0.6*s, 0) * CFrame.Angles(0, k*1.7 + RNG:NextNumber(-0.4, 0.4), 0) * CFrame.Angles(math.rad(RNG:NextNumber(45, 65)), 0, 0)
    local e = limb(b, RNG:NextNumber(2.6, 3.6)*s, 0.85*s, bark[1])
    limb(e * CFrame.Angles(math.rad(-35), 0, 0), RNG:NextNumber(1.6, 2.4)*s, 0.55*s, bark[2])
  end
  return m
end
-- Floating rock: dark-orange body with a lighter top (warm counter-accent in a cool zone).
function K.floatRock(parent, pos, s, colors)
  s = s or 1
  colors = colors or K.Themes.storm.warm
  local m = K.group(parent, "FloatRock")
  local cf = CFrame.new(pos) * CFrame.Angles(math.rad(RNG:NextNumber(-20, 20)), RNG:NextNumber(0, 6.28), math.rad(RNG:NextNumber(-20, 20)))
  K.part(m, Vector3.new(3*s, 2*s, 2.6*s), cf, colors[1], "Inlet", "Body")
  K.part(m, Vector3.new(2.4*s, 0.7*s, 2.0*s), cf * CFrame.new(0.2*s, 1.15*s, -0.1*s) * CFrame.Angles(0, math.rad(12), 0), colors[2], "Studs", "Top")
  K.part(m, Vector3.new(1.4*s, 1.2*s, 1.2*s), cf * CFrame.new(-0.3*s, -1.3*s, 0.2*s) * CFrame.Angles(0, math.rad(30), 0), colors[1], "Inlet", "Under")
  return m
end
-- Torch: post, bowl, neon flame + white tip, light.
function K.torch(parent, pos, h, color)
  h = h or 5
  color = color or K.Themes.storm.glow
  local m = K.group(parent, "Torch")
  local cf = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  K.part(m, Vector3.new(0.9, h, 0.9), cf * CFrame.new(0, h/2 - 0.1, 0), C(70,58,52), "Universal", "Post")
  K.part(m, Vector3.new(1.8, 0.7, 1.8), cf * CFrame.new(0, h, 0), C(60,64,80), "Inlet", "Bowl")
  local f = glowPart(m, Vector3.new(1.0, 1.3, 1.0), cf * CFrame.new(0, h + 0.9, 0) * CFrame.Angles(0, math.rad(30), 0), color, "Flame")
  glowPart(m, Vector3.new(0.55, 0.8, 0.55), cf * CFrame.new(0, h + 1.6, 0) * CFrame.Angles(0, math.rad(70), 0), C(255,255,255), "FlameTip")
  local l = Instance.new("PointLight"); l.Color = color; l.Range = 12; l.Brightness = 1.2; l.Parent = f
  return m
end
-- Cave mouth: irregular rock pile (rotated blocks in two tones, lighter caps on top) around a dark opening,
-- rough jambs, arch stones, boulders and a neon lightning bolt on the crown.
function K.caveMouth(parent, cf, w, h, T)
  T = T or K.Themes.storm
  local m = K.group(parent, "Cave")
  local function rockBlock(size, x, y, z, yaw, roll, col, name)
    return K.part(m, size, cf * CFrame.new(x, y, z) * CFrame.Angles(0, math.rad(yaw), math.rad(roll)), col, "Inlet", name or "Rock")
  end
  local function cap(size, x, y, z, yaw, roll)
    return K.part(m, size, cf * CFrame.new(x, y, z) * CFrame.Angles(0, math.rad(yaw), math.rad(roll)), T.cap[1], "Studs", "Cap")
  end
  K.part(m, Vector3.new(w + 10.6, h + 6.3, 10), cf * CFrame.new(0, (h + 6.3)/2 - 0.15, 6), T.body, "Inlet", "Core")
  K.part(m, Vector3.new(w, h, 0.4), cf * CFrame.new(0, h/2, 0.85), T.dark, nil, "Opening")
  for _, sx in ipairs({-1, 1}) do
    rockBlock(Vector3.new(8, h*0.85, 9), sx*(w/2 + 5.5), h*0.42, 4, sx*10, sx*-5, T.body)
    rockBlock(Vector3.new(7, 6.5, 8), sx*(w/2 + 2.5), h + 1.6, 4.5, sx*-14, sx*8, T.body2)
    rockBlock(Vector3.new(6.5, 5.5, 7), sx*(w/2 + 11.5), 2.4, 3.2, sx*22, sx*-7, T.body2)
    cap(Vector3.new(5.6, 1.0, 6.4), sx*(w/2 + 2.6), h + 4.9, 4.5, sx*-14, sx*8)
    for k = 1, 3 do
      rockBlock(Vector3.new(3.2, h/3 + 1, 3.6), sx*(w/2 + 1.2 + RNG:NextNumber(-0.3, 0.3)), (k - 0.5)*h/3, 0.4,
        RNG:NextNumber(-8, 8), RNG:NextNumber(-5, 5), T.body2, "Jamb")
    end
    rockBlock(Vector3.new(w*0.38, 2.2, 3.4), sx*w*0.33, h + 0.3, 0.3, 0, sx*-12, T.body2, "Arch")
    rockBlock(Vector3.new(6, 7, 6), sx*(w/2 + 8), 2.8, -0.5, RNG:NextNumber(10, 35), RNG:NextNumber(-6, 6), T.body, "Boulder")
  end
  rockBlock(Vector3.new(w*0.6, 2.4, 3.6), 0, h + 1.0, 0.3, 4, 0, T.body2, "Arch")
  rockBlock(Vector3.new(w*0.9, 6, 9), 0, h + 4, 5, 6, -3, T.body)
  rockBlock(Vector3.new(6, 5.5, 6), -2.5, h + 8.5, 6, 25, 8, T.body2, "Peak")
  rockBlock(Vector3.new(4.2, 4.2, 4.5), 4, h + 7.6, 7, -18, -10, T.body, "Peak")
  cap(Vector3.new(4.8, 1.0, 4.8), -2.5, h + 11.0, 6, 25, 8)
  cap(Vector3.new(7.6, 1.0, 7.4), 0, h + 6.8, 5.5, 6, -3)
  local p = Vector3.new(-3, h + 6.2, 0)
  for k = 1, 4 do
    local q = p + Vector3.new((k % 2 == 1) and 2.6 or -1.2, -1.5, 0)
    local mid = (p + q)/2
    glowPart(m, Vector3.new((q - p).Magnitude + 0.8, 0.8, 0.6), cf * CFrame.new(mid.X, mid.Y, 0.2) * CFrame.Angles(0, 0, math.atan2(q.Y - p.Y, q.X - p.X)), T.glow, "Bolt")
    p = q
  end
  return m
end

-- ===== Zone: forest (giant magic tree; one cyan-blue glow, warm lanterns as the counter-accent) =====
K.Themes.forest = {bark = {C(122,84,56), C(100,68,46)}, leaf = {C(40,104,50), C(56,132,58), C(82,164,68)},
  glow = C(110,200,255), warm = C(255,200,96), stone = {C(128,132,144), C(110,114,128)},
  cap = {C(82,164,62), C(70,146,56)}, wall = {C(118,92,70), C(102,78,60)}, floor = {C(86,168,66), C(76,152,60)},
  path = {C(150,140,124), C(136,126,112)}, mush = C(70,140,230), mushStem = C(232,226,210)}
local function neonP(m, size, cf, color, name)
  local p = K.part(m, size, cf, color, nil, name); p.Material = Enum.Material.Neon; return p
end
-- Leaf cluster: main block + 6 blocks clamped to overlap it by >= 35%, three shades by height.
function K.leafCluster(m, cf, c, shades)
  local mainH = Vector3.new(c/2, 0.375*c, c/2)
  local mainYaw = RNG:NextNumber(0, 90)
  K.part(m, Vector3.new(c, 0.75*c, c), cf * CFrame.Angles(0, math.rad(mainYaw), 0), shades[2], "Studs", "Leaves")
  for k = 1, 6 do
    local sz = c*RNG:NextNumber(0.4, 0.65)
    local half = Vector3.new(sz/2, sz*0.4, sz/2)
    local a = k*math.pi/3 + RNG:NextNumber(-0.3, 0.3)
    local want = Vector3.new(math.cos(a)*c*0.6, RNG:NextNumber(-0.3, 0.5)*c, math.sin(a)*c*0.6)
    local lim = mainH + half - Vector3.new(sz, sz*0.8, sz)*0.35
    local p = Vector3.new(math.clamp(want.X, -lim.X, lim.X), math.clamp(want.Y, -lim.Y, lim.Y), math.clamp(want.Z, -lim.Z, lim.Z))
    local shade = p.Y < -0.1*c and shades[1] or (p.Y < 0.25*c and shades[2] or shades[3])
    K.part(m, Vector3.new(sz, sz*0.8, sz), cf * CFrame.new(p) * CFrame.Angles(0, math.rad(mainYaw + RNG:NextNumber(12, 78)), 0), shade, "Studs", "Leaves")
  end
end
-- Glowing vine hanging from `top` (a point inside a canopy): thin stem + neon diamond leaves.
function K.vine(m, top, len, color)
  K.part(m, Vector3.new(0.3, len, 0.3), CFrame.new(top - Vector3.new(0, len/2, 0)), C(46,96,52), nil, "VineStem")
  local n = math.floor(len/1.6)
  for k = 1, n do
    local y = top.Y - 1.0 - (k-1)*1.6
    local side = (k % 2 == 0) and 0.1 or -0.1
    neonP(m, Vector3.new(1.0, 1.0, 0.35 + (k % 2)*0.1), CFrame.new(top.X + side, y, top.Z) * CFrame.Angles(0, RNG:NextNumber(0, 3.14), math.rad(45)), color, "VineLeaf")
  end
end
-- Hanging lantern: rope from `top` (inside a branch) + warm neon lamp with cap, base and bars.
function K.hangingLantern(m, top, drop, color)
  color = color or K.Themes.forest.warm
  local dark = C(60,52,48)
  K.part(m, Vector3.new(0.2, drop + 0.6, 0.2), CFrame.new(top - Vector3.new(0, drop/2 - 0.3, 0)), dark, nil, "Rope")
  local c = CFrame.new(top - Vector3.new(0, drop + 0.9, 0)) * CFrame.Angles(0, RNG:NextNumber(0, 1.5), 0)
  local core = neonP(m, Vector3.new(1.0, 1.4, 1.0), c, color, "Lamp")
  local l = Instance.new("PointLight"); l.Color = color; l.Range = 12; l.Brightness = 1.2; l.Parent = core
  K.part(m, Vector3.new(1.5, 0.35, 1.5), c * CFrame.new(0, 0.8, 0), dark, nil, "LampCap")
  K.part(m, Vector3.new(1.3, 0.3, 1.3), c * CFrame.new(0, -0.75, 0), dark, nil, "LampBase")
  for _, sx in ipairs({-1, 1}) do for _, sz in ipairs({-1, 1}) do
    K.part(m, Vector3.new(0.18, 1.7, 0.18), c * CFrame.new(sx*0.48, 0, sz*0.48), dark, nil, "LampBar")
  end end
end
-- Giant magic tree: flared roots, 4-segment trunk, front door with stone arch and neon emblem, neon rune,
-- 5 thick branches ending in leaf clusters, a crown, glowing vines, hanging lanterns, firefly particles.
function K.giantTree(parent, cf, s, T)
  s = s or 1
  T = T or K.Themes.forest
  local m = K.group(parent, "GiantTree")
  for k = 0, 5 do
    local a = math.rad(k*60 + 30 + RNG:NextNumber(-10, 10))
    K.part(m, Vector3.new(4.5*s, 4.5*s, 8*s), cf * CFrame.Angles(0, a, 0) * CFrame.new(0, 2.2*s, -7*s) * CFrame.Angles(math.rad(-15), 0, 0), T.bark[2], "Inlet", "Root")
    K.part(m, Vector3.new(3*s, 3*s, 6*s), cf * CFrame.Angles(0, a + 0.1, 0) * CFrame.new(0, 1.0*s, -11.5*s) * CFrame.Angles(math.rad(-22), 0, 0), T.bark[1], "Inlet", "Root")
  end
  local segs = {{12, 14}, {10, 12}, {10, 10.4}, {8, 9}}
  local y, tops = -0.2, {}
  for k, sg in ipairs(segs) do
    local h, w = sg[1]*s, sg[2]*s
    K.part(m, Vector3.new(w, h + 0.5, w), cf * CFrame.new(0, y + h/2 + 0.25, 0) * CFrame.Angles(0, math.rad(((k + 1) % 2)*7), 0), T.bark[k % 2 + 1], "Inlet", "Trunk")
    y += h
    tops[k] = y
  end
  local fz = -7*s
  -- door
  K.part(m, Vector3.new(5.4, 9.0, 0.4), cf * CFrame.new(0, 4.65, fz - 0.1), C(30,24,22), nil, "DoorRecess")
  K.part(m, Vector3.new(4.9, 8.6, 0.4), cf * CFrame.new(0, 4.5, fz - 0.3), C(150,100,60), "Universal", "Door")
  for _, x in ipairs({-1.3, 0, 1.3}) do
    K.part(m, Vector3.new(0.3, 8.4, 0.2), cf * CFrame.new(x, 4.45, fz - 0.55), C(110,72,44), nil, "DoorPlank")
  end
  local em = neonP(m, Vector3.new(1.0, 1.0, 0.3), cf * CFrame.new(0, 5.2, fz - 0.6) * CFrame.Angles(0, 0, math.rad(45)), T.glow, "DoorRune")
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(1.2, 9.4, 1.6), cf * CFrame.new(sx*3.3, 4.65, fz - 0.5), T.stone[1], "Studs", "Jamb")
  end
  K.part(m, Vector3.new(7.4, 1.0, 1.6), cf * CFrame.new(0, 9.6, fz - 0.6), T.stone[2], "Studs", "ArchStone")
  K.part(m, Vector3.new(4.6, 1.0, 1.3), cf * CFrame.new(0, 10.5, fz - 0.55), T.stone[1], "Studs", "ArchStone")
  K.part(m, Vector3.new(8, 0.6, 2.4), cf * CFrame.new(0, 0.2, fz - 1.4), T.stone[2], "Inlet", "Step")
  K.wallLamp(m, cf * CFrame.new(-4.8, 7.5, fz))
  K.wallLamp(m, cf * CFrame.new(4.8, 7.5, fz))
  -- rune (nested neon diamonds) on the second trunk segment
  local rz = -6*s - 0.15
  local rc = cf * CFrame.new(0, tops[1] + 4.5*s, 0)
  for ri, r in ipairs({3.0*s, 1.6*s}) do
    for k = 0, 3 do
      local ang = k*math.pi/2
      local mid = Vector3.new(math.cos(ang + math.pi/4)*r/math.sqrt(2), math.sin(ang + math.pi/4)*r/math.sqrt(2), 0)
      neonP(m, Vector3.new(r*math.sqrt(2) + 0.45, 0.6, 0.5 + ((k + ri) % 2)*0.1), rc * CFrame.new(mid.X, mid.Y, rz) * CFrame.Angles(0, 0, ang + math.rad(135)), T.glow, "Rune")
    end
  end
  neonP(m, Vector3.new(0.8, 0.8, 0.5), rc * CFrame.new(0, 0, rz) * CFrame.Angles(0, 0, math.rad(45)), T.glow, "Rune")
  -- branches + clusters
  local topY = tops[#tops]
  local ends = {}
  for k = 0, 4 do
    local a = math.rad(k*72 + RNG:NextNumber(-12, 12))
    local by = (k % 2 == 0) and (topY - 6*s) or (topY - 2*s)
    local b0 = cf * CFrame.new(0, by, 0) * CFrame.Angles(0, a, 0) * CFrame.Angles(math.rad(66), 0, 0)
    local len1 = 18*s
    K.part(m, Vector3.new(3.2*s, len1, 3.2*s), b0 * CFrame.new(0, len1/2, 0), T.bark[1], "Inlet", "Branch")
    local b1 = b0 * CFrame.new(0, len1 - 1.0*s, 0) * CFrame.Angles(math.rad(-30), 0, 0)
    local len2 = 11*s
    K.part(m, Vector3.new(2.2*s, len2, 2.2*s), b1 * CFrame.new(0, len2/2, 0), T.bark[2], "Inlet", "Branch")
    local e = (b1 * CFrame.new(0, len2 - 0.5*s, 0)).Position
    local c = RNG:NextNumber(16, 20)*s
    K.leafCluster(m, CFrame.new(e + Vector3.new(0, 2*s, 0)), c, T.leaf)
    table.insert(ends, {e + Vector3.new(0, 2*s, 0), c})
    if k % 2 == 1 then
      K.hangingLantern(m, (b0 * CFrame.new(0, len1*0.75, 0)).Position, 4 + RNG:NextNumber(0, 2))
    end
  end
  local crownC = RNG:NextNumber(20, 23)*s
  local crown = (cf * CFrame.new(0, topY + 5*s, 0)).Position
  K.leafCluster(m, CFrame.new(crown), crownC, T.leaf)
  table.insert(ends, {crown, crownC})
  for _, en in ipairs(ends) do
    local p, c = en[1], en[2]
    for v = 1, 3 do
      local a = RNG:NextNumber(0, 6.28)
      local top = p + Vector3.new(math.cos(a)*c*0.3, -0.375*c + 0.6, math.sin(a)*c*0.3)
      K.vine(m, top, RNG:NextNumber(5, 10), T.glow)
    end
  end
  local ff = Instance.new("Part"); ff.Name = "Fireflies"; ff.Anchored = true; ff.CanCollide = false; ff.CanQuery = false
  ff.Transparency = 1; ff.Size = Vector3.new(40*s, 10*s, 40*s); ff.CFrame = CFrame.new(crown - Vector3.new(0, 14*s, 0)); ff:SetAttribute("Loose", true); ff.Parent = m
  local pe = Instance.new("ParticleEmitter"); pe.Color = ColorSequence.new(C(230,255,150)); pe.LightEmission = 1
  pe.Size = NumberSequence.new(0.35); pe.Lifetime = NumberRange.new(3, 5); pe.Rate = 12; pe.Speed = NumberRange.new(0.3, 0.8)
  pe.SpreadAngle = Vector2.new(180, 180); pe.Parent = ff
  return m
end
-- Glowing mushroom: pale stem, neon gills, coloured cap + top, white spots.
function K.mushroom(parent, pos, s, T)
  s = s or 1
  T = T or K.Themes.forest
  local m = K.group(parent, "Mushroom")
  local cf = CFrame.new(pos) * CFrame.Angles(math.rad(RNG:NextNumber(-6, 6)), RNG:NextNumber(0, 6.28), math.rad(RNG:NextNumber(-6, 6)))
  K.part(m, Vector3.new(0.9*s, 2.2*s, 0.9*s), cf * CFrame.new(0, 1.0*s, 0), T.mushStem, "Studs", "Stem")
  local g = neonP(m, Vector3.new(2.4*s, 0.3*s, 2.4*s), cf * CFrame.new(0, 2.1*s, 0), T.glow, "Gills")
  local l = Instance.new("PointLight"); l.Color = T.glow; l.Range = 6*s + 4; l.Brightness = 0.8; l.Parent = g
  K.part(m, Vector3.new(3*s, 0.9*s, 3*s), cf * CFrame.new(0, 2.5*s, 0), T.mush, "Studs", "Cap")
  K.part(m, Vector3.new(1.8*s, 0.6*s, 1.8*s), cf * CFrame.new(0, 3.15*s, 0), T.mush:Lerp(C(255,255,255), 0.2), "Studs", "CapTop")
  for k = 0, 2 do
    local a = k*2.1
    K.part(m, Vector3.new(0.5*s, 0.4*s, 0.5*s), cf * CFrame.new(math.cos(a)*1.15*s, 2.98*s, math.sin(a)*1.15*s) * CFrame.Angles(0, a, 0), C(240,246,255), nil, "Spot")
  end
  return m
end
function K.mushroomPatch(parent, pos, s)
  s = s or 1
  local m = K.group(parent, "MushroomPatch")
  K.mushroom(m, pos, s)
  K.mushroom(m, pos + Vector3.new(2.6*s, 0, 1.4*s), 0.7*s)
  K.mushroom(m, pos + Vector3.new(-1.8*s, 0, 2.2*s), 0.5*s)
  return m
end
-- Waterfall down a wall: cf = bottom centre on the wall face (front = -Z). Striped falling water, spill lip,
-- stone-rimmed pool, foam blocks, mist particles.
function K.waterfall(parent, cf, w, h)
  local m = K.group(parent, "Waterfall")
  local cols = {C(150,210,255), C(225,244,255)}
  local n = math.max(2, math.floor(w/1.5))
  local sw = w/n
  for k = 0, n-1 do
    local p = K.part(m, Vector3.new(sw, h, 0.7 + (k % 2)*0.1), cf * CFrame.new(-w/2 + (k + 0.5)*sw, h/2, -0.25 - (k % 2)*0.05), cols[k % 2 + 1], "Studs", "Water")
    p.Transparency = 0.1; p.CanCollide = false
  end
  K.part(m, Vector3.new(w + 1, 1, 1.6), cf * CFrame.new(0, h - 0.3, -0.6), C(235,248,255), "Studs", "Lip")
  local st = {C(128,132,144), C(110,114,128)}
  K.part(m, Vector3.new(w + 6, 1.0, 0.8), cf * CFrame.new(0, 0.4, -6.6), st[1], "Studs", "PoolRim")
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(0.8, 1.1, 6.6), cf * CFrame.new(sx*(w/2 + 2.5), 0.5, -3.45), st[2], "Studs", "PoolRim")
  end
  local water = K.part(m, Vector3.new(w + 4.6, 0.5, 6.4), cf * CFrame.new(0, 0.3, -3.25), C(120,190,250), nil, "Pool")
  water.Material = Enum.Material.Glass; water.Transparency = 0.2
  for k = 1, 5 do
    K.part(m, Vector3.new(1.2, 0.6, 1.2), cf * CFrame.new(RNG:NextNumber(-w/2, w/2), 0.55, -RNG:NextNumber(0.8, 2.2)) * CFrame.Angles(0, RNG:NextNumber(0, 1.5), 0), C(245,250,255), "Studs", "Foam")
  end
  local pe = Instance.new("ParticleEmitter"); pe.Color = ColorSequence.new(C(255,255,255)); pe.Transparency = NumberSequence.new(0.4, 1)
  pe.Size = NumberSequence.new(1.5, 3); pe.Lifetime = NumberRange.new(1, 2); pe.Rate = 8; pe.Speed = NumberRange.new(1, 2)
  pe.SpreadAngle = Vector2.new(60, 60); pe.EmissionDirection = Enum.NormalId.Top; pe.Parent = water
  return m
end

-- ===== Zone: scifi (purple stone, one cyan glow, orange neon as the warm counter-accent) =====
K.Themes.scifi = {hull = C(46,50,66), hull2 = C(64,70,92), panel = C(178,184,204), panel2 = C(150,156,178), trim = C(24,26,36),
  glow = C(80,230,255), warm = C(255,150,40), alert = C(255,70,70), hazardY = C(250,200,40), hazardK = C(28,28,32), dark = C(12,14,22),
  glass = C(30,44,80), cap = {C(96,92,128), C(86,82,116)}, wall = {C(58,54,84), C(50,46,74)}, floor = {C(70,74,96), C(62,66,86)},
  path = {C(150,156,176), C(136,142,162)}, trunk = C(222,226,240), cube = {C(64,70,92), C(150,156,178)}}
local function neonS(m, size, cf, color, name, tr)
  local p = K.part(m, size, cf, color, nil, name); p.Material = Enum.Material.Neon; p.Transparency = tr or 0; return p
end
local function cyl(m, h, d, cf, color, variant, name)
  local p = K.part(m, Vector3.new(h, d, d), cf * CFrame.Angles(0, 0, math.pi/2), color, variant, name); p.Shape = Enum.PartType.Cylinder; return p
end
-- ===== Hard-surface helpers (sci-fi) =====
-- Box with its 4 vertical edges chamfered by c (core + 2 side boxes + 4 wedges). cf = centre.
function K.chamferBox(m, cf, size, c, color, variant, name)
  local X, Y, Z = size.X/2, size.Y, size.Z/2
  K.part(m, Vector3.new(size.X - 2*c, Y, size.Z), cf, color, variant, name)
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(c + 0.1, Y - 0.1, size.Z - 2*c), cf * CFrame.new(sx*(X - c/2 - 0.05), 0, 0), color, variant, name)
  end
  for _, sx in ipairs({-1, 1}) do for _, sz in ipairs({-1, 1}) do
    local w = Instance.new("WedgePart")
    w.Anchored = true; w.Size = Vector3.new(Y - 0.1, c + 0.1, c + 0.1); w.Color = color
    w.Material = Enum.Material.Plastic; if variant then w.MaterialVariant = variant end
    w.CFrame = cf * CFrame.fromMatrix(Vector3.new(sx*(X - (c + 0.1)/2), 0, sz*(Z - (c + 0.1)/2)), Vector3.new(0, sx*sz, 0), Vector3.new(sx, 0, 0), Vector3.new(0, 0, -sz))
    w.Name = (name or "Chamfer"); w.Parent = m
  end end
end
-- Hazard stripe band along local X: alternating yellow / black blocks. cf = centre of the band.
function K.hazard(m, cf, len, h, d, T)
  T = T or K.Themes.scifi
  local n = math.max(2, math.floor(len/1.2)); local bw = len/n
  for k = 0, n-1 do
    K.part(m, Vector3.new(bw, h, d), cf * CFrame.new(-len/2 + (k + 0.5)*bw, 0, 0), (k % 2 == 0) and T.hazardY or T.hazardK, nil, "Hazard")
  end
end
-- Greebles on a face: fcf = face centre, front = -Z (outward). Random small boxes and slatted vents, sunk 0.1-0.2.
function K.greebles(m, fcf, w, h, n, T)
  T = T or K.Themes.scifi
  local cols = {T.hull2, T.panel2, T.trim, T.hull}
  for k = 1, n do
    local gw, gh, gd = RNG:NextNumber(0.8, 2.4), RNG:NextNumber(0.6, 2.0), RNG:NextNumber(0.3, 0.8)
    local sink = RNG:NextNumber(0.1, 0.2)
    local x, y = RNG:NextNumber(-w/2 + gw/2, w/2 - gw/2), RNG:NextNumber(-h/2 + gh/2, h/2 - gh/2)
    local c = fcf * CFrame.new(x, y, -gd/2 + sink) * CFrame.Angles(0, 0, math.rad(((k % 2 == 0) and 1 or -1) * (2 + (k % 3))))  -- distinct roll per greeble: no shared planes
    if k % 3 == 0 then
      K.part(m, Vector3.new(gw, gh, gd), c, T.trim, "Inlet", "Vent")
      for j = 1, 3 do
        K.part(m, Vector3.new(gw - 0.2, 0.15, 0.2), c * CFrame.new(0, -gh/2 + j*gh/4, -gd/2 - 0.05), T.panel2, nil, "Slat")
      end
    else
      K.part(m, Vector3.new(gw, gh, gd), c, cols[RNG:NextInteger(1, #cols)], "Inlet", "Greeble")
    end
  end
end
local function neonX(m, size, cf, color, name, tr)
  local p = K.part(m, size, cf, color, nil, name); p.Material = Enum.Material.Neon; p.Transparency = tr or 0; return p
end
local function cylX(m, h, d, cf, color, variant, name)
  local p = K.part(m, Vector3.new(h, d, d), cf * CFrame.Angles(0, 0, math.pi/2), color, variant, name); p.Shape = Enum.PartType.Cylinder; return p
end
-- Tech light post: chamfered dark post, thin neon strip, panel head with a glowing underside.
function K.techLight(parent, pos, h, T)
  h = h or 7
  T = T or K.Themes.scifi
  local m = K.group(parent, "TechLight")
  local cf = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  K.chamferBox(m, cf * CFrame.new(0, h/2 - 0.1, 0), Vector3.new(1.6, h, 1.6), 0.4, T.hull, "Inlet", "Post")
  neonX(m, Vector3.new(0.3, h - 1.6, 0.25), cf * CFrame.new(0, h/2, -0.85), T.glow, "Strip")
  K.chamferBox(m, cf * CFrame.new(0, h + 0.5, 0), Vector3.new(2.6, 1.2, 2.6), 0.6, T.panel, "Universal", "Head")
  local em = neonX(m, Vector3.new(1.5, 0.3, 1.5), cf * CFrame.new(0, h - 0.15, 0), T.glow, "Emitter")
  local l = Instance.new("PointLight"); l.Color = T.glow; l.Range = 14; l.Brightness = 1.2; l.Parent = em
  return m
end
-- Sci-fi gate: chamfered armoured hull in layers, light armour panels with neon seams, sliding door with
-- hexagonal frame, hazard stripes, control panel, visor, tower with antenna + dish, side pods with vents and fins.
function K.scifiGate(parent, cf, T)
  T = T or K.Themes.scifi
  local m = K.group(parent, "SciGate")
  K.chamferBox(m, cf * CFrame.new(0, 0.6, 0), Vector3.new(38, 1.4, 26), 4, T.hull, "Inlet", "Base")
  K.hazard(m, cf * CFrame.new(0, 1.38, -12.2), 24, 0.3, 1.4, T)
  local fz = -9
  K.chamferBox(m, cf * CFrame.new(0, 6.2, 0), Vector3.new(26, 10, 18), 3.5, T.hull2, "Inlet", "Hull")
  -- armour panels + neon seams
  for _, sx in ipairs({-1, 1}) do
    for k, px in ipairs({8.1, 5.5}) do
      K.part(m, Vector3.new(2.4, 8.4, 0.5), cf * CFrame.new(sx*px, 6.2, fz - 0.15), (k == 1) and T.panel or T.panel2, "Universal", "Armor")
    end
    neonX(m, Vector3.new(0.12, 8.0, 0.3), cf * CFrame.new(sx*6.8, 6.2, fz - 0.1), T.glow, "Seam")
    neonX(m, Vector3.new(0.12, 8.0, 0.3), cf * CFrame.new(sx*9.4, 6.2, fz - 0.1), T.glow, "Seam")
  end
  -- door
  K.part(m, Vector3.new(7, 8.2, 0.3), cf * CFrame.new(0, 5.4, fz - 0.05), T.dark, nil, "DoorBack")
  for _, sx in ipairs({-1, 1}) do
    K.part(m, Vector3.new(3.0, 7.6, 0.4), cf * CFrame.new(sx*1.55, 5.15, fz - 0.15), T.panel, "Universal", "DoorHalf")
    K.part(m, Vector3.new(1.0, 8.6, 1.2), cf * CFrame.new(sx*4.0, 5.6, fz - 0.4), T.trim, "Inlet", "Jamb")
    K.part(m, Vector3.new(1.3, 1.3, 1.1), cf * CFrame.new(sx*2.95, 9.05, fz - 0.45) * CFrame.Angles(0, 0, math.rad(45)), T.trim, "Inlet", "DoorCorner")
  end
  neonX(m, Vector3.new(0.12, 7.4, 0.3), cf * CFrame.new(0, 5.1, fz - 0.1), T.glow, "DoorSeam")
  neonX(m, Vector3.new(6.2, 0.15, 0.25), cf * CFrame.new(0, 6.5, fz - 0.4), T.glow, "DoorLine")
  K.part(m, Vector3.new(9.4, 1.2, 1.4), cf * CFrame.new(0, 10.0, fz - 0.4), T.trim, "Inlet", "Lintel")
  K.hazard(m, cf * CFrame.new(0, 1.4, fz - 1.0), 7, 0.3, 1.6, T)
  for k = 0, 2 do
    neonX(m, Vector3.new(1.6, 0.25, 0.3), cf * CFrame.new(0, 10.9, fz - 1.1) * CFrame.Angles(0, 0, math.rad(k*60)), T.glow, "Emblem")
  end
  -- control panel
  local cp = cf * CFrame.new(5.5, 4.8, fz - 0.7)
  K.part(m, Vector3.new(1.6, 2.4, 0.8), cp, T.trim, "Inlet", "Control")
  neonX(m, Vector3.new(1.2, 0.8, 0.12), cp * CFrame.new(0, 0.5, -0.43), T.glow, "Screen", 0.3)
  for k, col in ipairs({T.alert, T.hazardY, C(80,230,120)}) do
    neonX(m, Vector3.new(0.3, 0.3, 0.16), cp * CFrame.new(-0.45 + (k-1)*0.45, -0.5, -0.45), col, "Button")
  end
  -- upper hull with visor
  K.chamferBox(m, cf * CFrame.new(0, 14.6, 1.5), Vector3.new(20, 7, 13), 3, T.panel, "Universal", "UpperHull")
  local v = K.part(m, Vector3.new(11, 1.6, 0.4), cf * CFrame.new(0, 15.5, -5.1), T.glass, nil, "Visor"); v.Material = Enum.Material.Glass; v.Transparency = 0.1
  neonX(m, Vector3.new(11, 0.2, 0.3), cf * CFrame.new(0, 14.55, -5.1), T.glow, "VisorLine")
  K.part(m, Vector3.new(13.6, 0.8, 0.5), cf * CFrame.new(0, 12.0, -5.15), T.hull2, "Inlet", "UpperTrim")
  -- tower, antenna, dish
  K.chamferBox(m, cf * CFrame.new(0, 23, 2.8), Vector3.new(10, 10, 10), 2.5, T.hull2, "Inlet", "Tower")
  for _, sx in ipairs({-1, 1}) do neonX(m, Vector3.new(0.25, 9, 0.3), cf * CFrame.new(sx*2.0, 23, -2.1), T.glow, "TowerSeam") end
  K.chamferBox(m, cf * CFrame.new(0, 28.45, 3), Vector3.new(11, 1.0, 11), 2.75, T.trim, "Inlet", "TowerCap")
  K.part(m, Vector3.new(0.8, 10, 0.8), cf * CFrame.new(2, 33.85, 4), T.trim, nil, "Mast")
  for _, y in ipairs({31.5, 34.5}) do K.part(m, Vector3.new(4, 0.4, 0.4), cf * CFrame.new(2, y, 4), T.trim, nil, "Crossbar") end
  local bc = neonX(m, Vector3.new(1.2, 1.2, 1.2), cf * CFrame.new(2, 39.2, 4), T.alert, "Beacon"); bc.Shape = Enum.PartType.Ball
  K.part(m, Vector3.new(0.8, 2.4, 0.8), cf * CFrame.new(-2.5, 30.0, 2), T.trim, nil, "DishArm")
  local dish = K.part(m, Vector3.new(0.6, 6, 6), cf * CFrame.new(-2.5, 31.6, 1.6) * CFrame.Angles(math.rad(-35), 0, 0) * CFrame.Angles(0, 0, math.pi/2), T.panel, "Universal", "Dish")
  dish.Shape = Enum.PartType.Cylinder
  neonX(m, Vector3.new(0.5, 0.5, 1.2), cf * CFrame.new(-2.5, 31.6, 1.6) * CFrame.Angles(math.rad(-35 - 90), 0, 0) * CFrame.new(0, 0, 0), T.glow, "Feed")
  -- side pods
  for _, sx in ipairs({-1, 1}) do
    local pc = cf * CFrame.new(sx*15, 5.3, 1.2)
    K.chamferBox(m, pc, Vector3.new(6, 8, 12), 1.5, T.hull, "Inlet", "Pod")
    K.part(m, Vector3.new(3.4, 3, 0.3), pc * CFrame.new(0, 0.5, -6.1), T.trim, "Inlet", "PodVent")
    for j = 1, 3 do K.part(m, Vector3.new(3.2, 0.3, 0.4), pc * CFrame.new(0, -0.5 + j*0.75, -6.25), T.panel2, nil, "VentSlat") end
    neonX(m, Vector3.new(0.3, 6, 0.25), pc * CFrame.new(sx*3.05, 0, -1) * CFrame.Angles(0, math.pi/2, 0), T.glow, "PodStrip")
    local fin = Instance.new("WedgePart"); fin.Anchored = true; fin.Size = Vector3.new(0.6, 4, 6); fin.Color = T.panel
    fin.Material = Enum.Material.Plastic; fin.MaterialVariant = "Universal"; fin.Name = "Fin"
    fin.CFrame = pc * CFrame.new(0, 5.9, 1.5); fin.Parent = m
    cylX(m, 1.0, 4.2, pc * CFrame.new(-sx*3.2, 3.2, 4) * CFrame.Angles(0, 0, math.pi/2), T.trim, nil, "Pipe")
    K.greebles(m, pc * CFrame.new(sx*3.05, -0.5, 0) * CFrame.Angles(0, -sx*math.pi/2, 0), 9, 5, 6, T)
    K.techLight(m, (cf * CFrame.new(sx*7, 1.3, -10.4)).Position, 5, T)
  end
  return m
end
-- Saucer: segmented rim with running lights, stepped deck, window band, glass cockpit with a seat, antenna + beacon,
-- underside with engine nozzles and a glowing core, three landing legs.
function K.saucer(parent, pos, d, T)
  T = T or K.Themes.scifi
  local m = K.group(parent, "Saucer")
  local cf = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  local function vcyl(h, dd, c, col, var, name) local p = K.part(m, Vector3.new(h, dd, dd), c * CFrame.Angles(0, 0, math.pi/2), col, var, name); p.Shape = Enum.PartType.Cylinder; return p end
  vcyl(1.4, d, cf, T.hull, "Inlet", "Rim")
  local n = 16
  for k = 0, n-1 do
    local a = k*2*math.pi/n
    K.part(m, Vector3.new(d*0.16, 1.0, 0.6 + (k % 2)*0.1), cf * CFrame.Angles(0, a, 0) * CFrame.new(0, 0, -(d/2 + 0.1)), (k % 2 == 0) and T.panel or T.panel2, "Universal", "RimPlate")
    neonX(m, Vector3.new(0.5, 0.5, 0.5), cf * CFrame.Angles(0, a + math.pi/n, 0) * CFrame.new(0, 0, -(d/2 + 0.15)), T.glow, "RunLight")
  end
  vcyl(1.2, d*0.82, cf * CFrame.new(0, 1.25, 0), T.panel, "Universal", "Deck")
  vcyl(1.0, d*0.6, cf * CFrame.new(0, 2.25, 0), T.hull2, "Inlet", "Deck2")
  vcyl(1.4, d*0.42, cf * CFrame.new(0, 3.35, 0), T.trim, "Inlet", "WindowBand")
  for k = 0, 11 do
    neonX(m, Vector3.new(0.9, 0.6, 0.3), cf * CFrame.Angles(0, k*math.pi/6, 0) * CFrame.new(0, 3.35, -(d*0.21 + 0.05)), T.glow, "Port")
  end
  local cock = K.part(m, Vector3.new(d*0.34, d*0.34, d*0.34), cf * CFrame.new(0, 4.0, 0), C(170,230,255), nil, "Cockpit")
  cock.Shape = Enum.PartType.Ball; cock.Material = Enum.Material.Glass; cock.Transparency = 0.35
  K.part(m, Vector3.new(1.2, 1.4, 1.2), cf * CFrame.new(0, 4.6, 0.4), T.trim, nil, "Seat")
  neonX(m, Vector3.new(1.4, 0.4, 0.4), cf * CFrame.new(0, 4.7, -0.9), T.glow, "Console")
  K.part(m, Vector3.new(0.3, 3, 0.3), cf * CFrame.new(0, 4.0 + d*0.17 + 1.2, 0), T.trim, nil, "Antenna")
  local bk = neonX(m, Vector3.new(0.7, 0.7, 0.7), cf * CFrame.new(0, 4.0 + d*0.17 + 2.8, 0), T.alert, "Beacon"); bk.Shape = Enum.PartType.Ball
  vcyl(0.8, d*0.7, cf * CFrame.new(0, -1.05, 0), T.hull2, "Inlet", "Under")
  for k = 0, 7 do
    local nc = cf * CFrame.Angles(0, k*math.pi/4, 0) * CFrame.new(0, -1.9, -d*0.25)
    vcyl(1.2, 1.6, nc, T.trim, "Inlet", "Nozzle")
    local g = vcyl(0.3, 1.2, nc * CFrame.new(0, -0.65, 0), T.glow, nil, "Thrust"); g.Material = Enum.Material.Neon
  end
  local core = vcyl(0.4, d*0.22, cf * CFrame.new(0, -1.55, 0), T.glow, nil, "Core"); core.Material = Enum.Material.Neon
  local l = Instance.new("PointLight"); l.Color = T.glow; l.Range = 20; l.Brightness = 1.5; l.Parent = core
  for k = 0, 2 do
    local lc = cf * CFrame.Angles(0, k*2*math.pi/3, 0) * CFrame.new(0, -1.2, -d*0.32) * CFrame.Angles(math.rad(-25), 0, 0)
    K.part(m, Vector3.new(0.6, 4, 0.6), lc * CFrame.new(0, -2, 0), T.trim, nil, "Leg")
    K.part(m, Vector3.new(1.6, 0.3, 1.6), lc * CFrame.new(0, -4.05, 0) * CFrame.Angles(math.rad(25), 0, 0), T.panel2, nil, "Foot")
  end
  return m
end
-- Crystal tree: pale bent trunk, three branches, glass crystal clusters with neon cores at every tip.
function K.crystalTree(parent, pos, s, T)
  s = s or 1
  T = T or K.Themes.scifi
  local m = K.group(parent, "CrystalTree")
  local function limb(c0, len, w)
    K.part(m, Vector3.new(w, len, w), c0 * CFrame.new(0, len/2, 0), T.trunk, "Studs", "Trunk")
    return c0 * CFrame.new(0, len - w*0.35, 0)
  end
  local function crystals(p)
    for k = 1, 3 do
      local sz = RNG:NextNumber(1.6, 2.6)*s
      local c = CFrame.new(p + Vector3.new(RNG:NextNumber(-0.6, 0.6)*s, RNG:NextNumber(-0.3, 0.8)*s, RNG:NextNumber(-0.6, 0.6)*s)) * CFrame.Angles(RNG:NextNumber(0, 1.5), RNG:NextNumber(0, 3), RNG:NextNumber(0, 1.5))
      local g = K.part(m, Vector3.new(sz, sz, sz), c, T.glow, nil, "Crystal"); g.Material = Enum.Material.Glass; g.Transparency = 0.15
      neonS(m, Vector3.new(sz*0.45, sz*0.45, sz*0.45), c, T.glow, "CrystalCore")
    end
  end
  local c = CFrame.new(pos) * CFrame.Angles(0, RNG:NextNumber(0, 6.28), 0)
  c = limb(c, 4*s, 1.4*s)
  local fork = c
  c = limb(c * CFrame.Angles(math.rad(RNG:NextNumber(-10, 10)), 0, math.rad(RNG:NextNumber(-10, 10))), 3.5*s, 1.1*s)
  crystals(c.Position)
  for k = 0, 2 do
    local b = fork * CFrame.new(0, -0.6*s, 0) * CFrame.Angles(0, k*2.1 + RNG:NextNumber(-0.3, 0.3), 0) * CFrame.Angles(math.rad(RNG:NextNumber(35, 50)), 0, 0)
    local e = limb(b, RNG:NextNumber(3, 4.2)*s, 0.8*s)
    crystals(e.Position)
  end
  local l = Instance.new("PointLight"); l.Color = T.glow; l.Range = 12; l.Brightness = 1; l.Parent = m:FindFirstChild("CrystalCore")
  return m
end
-- Dashed neon line flat on the floor from a to b (loose by design: it lies on the floor).
function K.neonLine(parent, a, b, color, dash, gap)
  dash, gap = dash or 6, gap or 2
  local m = K.group(parent, "NeonLine")
  local v = b - a; local L = v.Magnitude; local dir = v.Unit
  local t = 0
  while t < L do
    local len = math.min(dash, L - t)
    local p = a + dir*(t + len/2)
    neonS(m, Vector3.new(0.6, 0.12, len), CFrame.lookAt(p, p + dir) + Vector3.new(0, 0.03, 0), color, "Dash"):SetAttribute("Loose", true)
    t += dash + gap
  end
  return m
end

-- Z-fight scan: overlapping box Parts with a shared same-facing face plane. Returns count, "A/B=n" list.
function K.zfightScan(root, eps)
  eps = eps or 0.02
  local parts = {}
  for _, d in ipairs(root:GetDescendants()) do
    if d.ClassName == "Part" and d.Shape == Enum.PartType.Block and d.Transparency < 1 then table.insert(parts, d) end
  end
  local hits, byName, list = 0, {}, {}
  for i = 1, #parts do
    local a = parts[i]; local sa = a.Size/2; local ra = sa.Magnitude
    for j = i+1, #parts do
      local b = parts[j]
      if (a.Position - b.Position).Magnitude <= ra + (b.Size/2).Magnitude then
        local rel = a.CFrame:ToObjectSpace(b.CFrame)
        local axes = {rel.RightVector, rel.UpVector, rel.LookVector}
        local bs = {b.Size.X/2, b.Size.Y/2, b.Size.Z/2}
        local ext, aligned = Vector3.zero, true
        for k = 1, 3 do
          local v = axes[k]; local ab = Vector3.new(math.abs(v.X), math.abs(v.Y), math.abs(v.Z))
          if math.max(ab.X, ab.Y, ab.Z) < 0.9995 then aligned = false break end
          ext += ab * bs[k]
        end
        if aligned then
          local p = rel.Position
          local bmin, bmax = p - ext, p + ext
          local A = {sa.X, sa.Y, sa.Z}; local Bmn = {bmin.X, bmin.Y, bmin.Z}; local Bmx = {bmax.X, bmax.Y, bmax.Z}
          local ov = {}
          for k = 1, 3 do ov[k] = math.min(A[k], Bmx[k]) - math.max(-A[k], Bmn[k]) end
          for k = 1, 3 do
            if ov[k%3+1] > eps and ov[(k+1)%3+1] > eps and (math.abs(A[k] - Bmx[k]) < eps or math.abs(-A[k] - Bmn[k]) < eps) then
              hits += 1
              local key = a.Name.."/"..b.Name
              byName[key] = (byName[key] or 0) + 1
              if #list < 6 then table.insert(list, a:GetFullName().." @"..tostring(a.Position)) end
              break
            end
          end
        end
      end
    end
    if i % 150 == 0 then task.wait() end
  end
  local t = {}
  for k, v in pairs(byName) do table.insert(t, k.."="..v) end
  table.sort(t)
  return hits, table.concat(t, ", "), list
end
-- Prepare an inserted Blender FBX model (one MeshPart per colour/material):
-- removes PackageLinks, anchors + unwelds, removes the import yaw (orientation 0, front -Z),
-- puts the bounding-box bottom centre at `at`, and reads each part name "<Coll>_<Name>__<Variant>__<RRGGBB>":
-- Name -> part name, Variant -> MaterialVariant (or an Enum.Material name), RRGGBB -> Color.
function K.prepMesh(model, at)
  local MS = game:GetService("MaterialService")
  for _, d in ipairs(model:GetDescendants()) do if d:IsA("PackageLink") then d:Destroy() end end
  local parts = {}
  for _, p in ipairs(model:GetDescendants()) do
    if p:IsA("BasePart") then
      table.insert(parts, p); p.Anchored = true
      for _, w in ipairs(p:GetChildren()) do if w:IsA("JointInstance") or w:IsA("WeldConstraint") then w:Destroy() end end
    end
  end
  local piv = model:GetPivot()
  local lo, hi, rel = Vector3.one * math.huge, -Vector3.one * math.huge, {}
  for i, p in ipairs(parts) do
    local cf = piv:ToObjectSpace(p.CFrame); rel[i] = cf
    local r, u, l = cf.RightVector, cf.UpVector, cf.LookVector
    local h = p.Size / 2
    local e = Vector3.new(math.abs(r.X)*h.X + math.abs(u.X)*h.Y + math.abs(l.X)*h.Z,
      math.abs(r.Y)*h.X + math.abs(u.Y)*h.Y + math.abs(l.Y)*h.Z, math.abs(r.Z)*h.X + math.abs(u.Z)*h.Y + math.abs(l.Z)*h.Z)
    lo = lo:Min(cf.Position - e); hi = hi:Max(cf.Position + e)
  end
  local off = at - Vector3.new((lo.X + hi.X) / 2, lo.Y, (lo.Z + hi.Z) / 2)
  for i, p in ipairs(parts) do
    p.CFrame = rel[i] + off
    local base, variant, hex = p.Name:match("^(.-)__(.-)__(%x%x%x%x%x%x)$")
    if base then
      p.Name = base:match("^[^_]+_(.+)$") or base
      local mv = MS:FindFirstChild(variant, true)
      if mv and mv:IsA("MaterialVariant") then p.Material = mv.BaseMaterial; p.MaterialVariant = variant
      else pcall(function() p.Material = Enum.Material[variant]; p.MaterialVariant = "" end) end
      p.Color = Color3.fromHex(hex)
    end
  end
  model.WorldPivot = CFrame.new(at)
  return #parts
end
return K
