return function(K)
  local old = workspace:FindFirstChild("ClassicStorm"); if old then old:Destroy() end
  local root = Instance.new("Model"); root.Name = "ClassicStorm"
  local T, fy, B = K.Themes.storm, 1, 12
  local X0, Z0 = 160, -514
  local floorC = {Color3.fromRGB(112,116,132), Color3.fromRGB(100,104,120)}
  local plank = {Color3.fromRGB(126,100,78), Color3.fromRGB(112,88,68)}
  K.checkerFloor(root, Vector3.new(X0, 0, Z0), fy, 10, 9, B, function(i, j)
    if i == 4 or i == 5 then return plank[(i+j)%2+1], "Universal" end
    return floorC[(i+j)%2+1], "Studs"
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
  K.caveMouth(props, CFrame.new(220, fy, -506) * face, 14, 16, T)
  for _, sx in ipairs({-1, 1}) do K.torch(props, Vector3.new(220 + sx*11, fy, -499), 6) end
  for _, z in ipairs({-430, -455, -480}) do
    K.torch(props, Vector3.new(205, fy, z), 4); K.torch(props, Vector3.new(235, fy, z), 4)
  end
  for k, a in ipairs({math.pi/2 - 0.5, math.pi/2 + 0.6, math.pi/2}) do
    K.crack(props, Vector3.new(220 + (k - 2)*6, fy, -497), a, 45 + k*6, {width = 1.8})
  end
  K.crack(props, Vector3.new(172, fy, -440), 0.3, 30)
  K.crack(props, Vector3.new(268, fy, -500), 2.2, 30)
  for _, p in ipairs({{172, -420, 1}, {266, -470, 1.2}, {178, -492, 0.9}, {258, -418, 0.8}, {244, -504, 0.9}, {190, -505, 1}}) do
    K.crystalCluster(props, Vector3.new(p[1], fy, p[2]), p[3]*1.7)
  end
  K.deadTree(props, Vector3.new(186, fy, -446), 1.1)
  K.deadTree(props, Vector3.new(262, fy, -440), 1)
  K.deadTree(props, Vector3.new(146, 36, -470), 1.2)
  K.deadTree(props, Vector3.new(294, 36, -430), 1)
  for _, p in ipairs({{190, 30, -470, 1.3}, {252, 26, -455, 1}, {228, 36, -436, 1.5}, {176, 40, -500, 1.1}, {268, 34, -492, 0.9}}) do
    K.floatRock(props, Vector3.new(p[1], p[2], p[3]), p[4])
  end
  K.rock(props, Vector3.new(196, fy, -416), 0.8)
  K.rock(props, Vector3.new(270, fy, -446), 0.9)
  root.Parent = workspace
  return root
end
