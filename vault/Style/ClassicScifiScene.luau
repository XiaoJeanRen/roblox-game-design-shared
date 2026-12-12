return function(K)
  local old = workspace:FindFirstChild("ClassicScifi"); if old then old:Destroy() end
  local root = Instance.new("Model"); root.Name = "ClassicScifi"
  local T, fy, B = K.Themes.scifi, 1, 12
  local X0, Z0 = -60, -700
  K.checkerFloor(root, Vector3.new(X0, 0, Z0), fy, 10, 9, B, function(i, j)
    if i == 4 or i == 5 then return T.path[(i+j)%2+1], "Universal" end
    return T.floor[(i+j)%2+1], "Inlet"
  end)
  local opt = function(name, extra)
    local o = {name = name, plateau = 36, grass = T.cap, dirt = T.wall}
    for k, v in pairs(extra or {}) do o[k] = v end
    return o
  end
  local ext = 3
  K.cliffWall(root, Vector3.new(X0 - B - 36, 0, Z0), Vector3.xAxis, Vector3.zAxis, 10 + 2 + 2*ext, 3, B,
    opt("BackTier1", {noBump = function(i, n) return i <= ext + 1 or i >= n - 2 - ext end}))
  K.cliffWall(root, Vector3.new(X0 - B - 72, 0, Z0 - 36), Vector3.xAxis, Vector3.zAxis, 10 + 2 + 4*ext, 6, B, opt("BackTier2", {maxDrip = 4}))
  K.cliffWall(root, Vector3.new(X0, 0, Z0), Vector3.zAxis, Vector3.xAxis, 9, 3, B, opt("LeftWall"))
  K.cliffWall(root, Vector3.new(X0 + 120, 0, Z0), Vector3.zAxis, -Vector3.xAxis, 9, 3, B, opt("RightWall"))
  local props = K.group(root, "Props")
  local face = CFrame.Angles(0, math.pi, 0)
  K.scifiGate(props, CFrame.new(0, fy, -682) * face, T)
  K.saucer(props, Vector3.new(-26, 44, -640), 26, T)
  K.saucer(props, Vector3.new(34, 34, -612), 14, T)
  for _, sx in ipairs({-1, 1}) do K.neonLine(props, Vector3.new(sx*12.6, fy, -597), Vector3.new(sx*12.6, fy, -662), T.glow) end
  for _, z in ipairs({-606, -628, -650}) do
    K.techLight(props, Vector3.new(-16, fy, z), 7, T); K.techLight(props, Vector3.new(16, fy, z), 7, T)
  end
  for _, p in ipairs({{-40, -620, 1.2}, {42, -640, 1.3}, {-46, -668, 1}, {40, -604, 1}, {-30, -600, 0.8}}) do
    K.crystalTree(props, Vector3.new(p[1], fy, p[2]), p[3], T)
  end
  for _, p in ipairs({{-52, -640, 1}, {50, -668, 1.2}, {28, -660, 0.8}, {-24, -690, 0.9}}) do
    K.crystalCluster(props, Vector3.new(p[1], fy, p[2]), p[3]*1.4, T.glow)
  end
  for _, p in ipairs({{-44, 30, -600, 1.2}, {50, 40, -690, 1.4}, {12, 52, -620, 1}, {-56, 46, -684, 1.1}}) do
    K.floatRock(props, Vector3.new(p[1], p[2], p[3]), p[4], T.cube)
  end
  for _, p in ipairs({{-76, -660}, {76, -620}, {-76, -610}, {76, -680}}) do
    K.crystalTree(props, Vector3.new(p[1], 36, p[2]), 1.3, T)
  end
  root.Parent = workspace
  return root
end
