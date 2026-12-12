return function(K)
  local old = workspace:FindFirstChild("ClassicForest"); if old then old:Destroy() end
  local root = Instance.new("Model"); root.Name = "ClassicForest"
  local T, fy, B = K.Themes.forest, 1, 12
  local X0, Z0 = -280, -514
  K.checkerFloor(root, Vector3.new(X0, 0, Z0), fy, 10, 9, B, function(i, j)
    if i == 4 or i == 5 then return T.path[(i+j)%2+1], "Inlet" end
    return T.floor[(i+j)%2+1], "Studs"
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
  K.giantTree(props, CFrame.new(-220, fy, -480) * face, 1.3, T)
  K.waterfall(props, CFrame.new(X0, fy, -452) * CFrame.Angles(0, -math.pi/2, 0), 6, 34)
  for _, p in ipairs({{-262, -430, 1.2}, {-178, -446, 1}, {-252, -470, 0.9}, {-186, -478, 1.3}, {-268, -500, 1}, {-172, -418, 0.8}}) do
    K.mushroomPatch(props, Vector3.new(p[1], fy, p[2]), p[3])
  end
  for _, z in ipairs({-418, -440, -462}) do
    K.lantern(props, Vector3.new(-235, fy, z)); K.lantern(props, Vector3.new(-205, fy, z))
  end
  for k, z in ipairs({-500, -470, -440, -414}) do
    K.blockTree(props, Vector3.new(-296, 36, z), 1, (k % 2 == 0) and "pine" or nil)
    K.blockTree(props, Vector3.new(-144, 36, z + 10), 1, (k % 2 == 1) and "pine" or nil)
  end
  local R = Random.new(5)
  local deco = K.group(props, "Scatter")
  local function free(x, z)
    if x > -238 and x < -202 then return false end
    if (Vector2.new(x, z) - Vector2.new(-220, -480)).Magnitude < 26 then return false end
    if x < -268 and z > -462 and z < -442 then return false end
    return true
  end
  for i = 1, 6 do
    local cx, cz = R:NextNumber(-274, -166), R:NextNumber(-508, -412)
    for k = 1, 5 do
      local x, z = cx + R:NextNumber(-4, 4), cz + R:NextNumber(-4, 4)
      if free(x, z) and x > -277 and x < -163 then K.flower(deco, Vector3.new(x, fy, z)) end
    end
  end
  for i = 1, 50 do
    local x, z = R:NextNumber(-276, -164), R:NextNumber(-510, -410)
    if free(x, z) then K.grassTuft(deco, Vector3.new(x, fy, z)) end
  end
  K.rock(props, Vector3.new(-266, fy, -416), 0.8)
  K.rock(props, Vector3.new(-170, fy, -500), 1)
  root.Parent = workspace
  return root
end
