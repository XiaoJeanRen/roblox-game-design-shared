return function(K)
  local old = workspace:FindFirstChild("ClassicTest"); if old then old:Destroy() end
  local root = Instance.new("Model"); root.Name = "ClassicTest"
  local bp = workspace:FindFirstChild("Baseplate")
  local gy = bp and (bp.Position.Y + bp.Size.Y/2) or 0
  local B, P = 12, K.Palette
  local xH, zMin = 72, -260
  local fy = gy + 1
  K.checkerFloor(root, Vector3.new(-xH, 0, zMin), fy, 12, 10, B, function(i, j)
    if i == 5 or i == 6 then return P.sand[(i+j)%2+1], "Studs" end
    return P.grass[(i+j)%2+1], "Studs"
  end)
  local plat = 36; local ext = plat/B
  K.cliffWall(root, Vector3.new(-xH-B-plat, gy, zMin), Vector3.xAxis, Vector3.zAxis, 12+2+2*ext, 3, B,
    {name="BackTier1", plateau=plat, noBump=function(i, n) return i <= ext+1 or i >= n-2-ext end})
  K.cliffWall(root, Vector3.new(-xH-B-2*plat, gy, zMin-plat), Vector3.xAxis, Vector3.zAxis, 12+2+4*ext, 6, B,
    {name="BackTier2", plateau=plat, maxDrip=4})
  K.cliffWall(root, Vector3.new(-xH, gy, zMin), Vector3.zAxis, Vector3.xAxis, 10, 3, B, {name="LeftWall", plateau=plat})
  K.cliffWall(root, Vector3.new(xH, gy, zMin), Vector3.zAxis, -Vector3.xAxis, 10, 3, B, {name="RightWall", plateau=plat})
  local props = K.group(root, "Props")
  local top = gy + 36
  for k, z in ipairs({-250, -215, -180, -150}) do
    K.blockTree(props, Vector3.new(-96, top, z), 1, (k%2 == 0) and "pine" or nil)
    K.blockTree(props, Vector3.new(96, top, z+12), 1, (k%2 == 1) and "pine" or nil)
  end
  for k, x in ipairs({-60, -20, 30, 70}) do K.blockTree(props, Vector3.new(x, top, -284), 1.1, (k%2 == 1) and "pine" or nil) end
  K.blockTree(props, Vector3.new(-45, fy, -235), 1.6)
  K.blockTree(props, Vector3.new(50, fy, -240), 1.4, "pine")
  K.stall(props, CFrame.new(42, fy, -178)*CFrame.Angles(0, math.pi, 0))
  K.crate(props, Vector3.new(26, fy+2, -172), 4)
  K.crate(props, Vector3.new(30.5, fy+2, -171), 4)
  K.crate(props, Vector3.new(28, fy+6, -171.5), 4)
  K.crate(props, Vector3.new(-30, fy+4, -160), 8)
  K.fence(props, Vector3.new(-14, fy, -150), Vector3.new(-14, fy, -205))
  K.fence(props, Vector3.new(14, fy, -150), Vector3.new(14, fy, -205))
  K.rock(props, Vector3.new(-58, fy, -162), 1.2)
  K.rock(props, Vector3.new(60, fy, -222), 1)
  -- scatter: rock clusters at cliff bases, flower patches, grass tufts (kept off the path, stall and trees)
  local R = Random.new(11)
  for _, p in ipairs({{-63, -250}, {63, -150}, {-63, -186}, {28, -252}, {-30, -150}}) do
    K.rock(props, Vector3.new(p[1], fy, p[2]), R:NextNumber(0.7, 1.1))
  end
  local function free(x, z)
    if math.abs(x) < 17 then return false end
    if x > 18 and x < 54 and z > -188 and z < -162 then return false end
    for _, t in ipairs({{-45, -235, 10}, {50, -240, 9}, {-58, -162, 6}, {60, -222, 6}}) do
      if (Vector2.new(x, z) - Vector2.new(t[1], t[2])).Magnitude < t[3] then return false end
    end
    return true
  end
  local deco = K.group(props, "Scatter")
  for i = 1, 7 do
    local cx, cz = R:NextNumber(-66, 66), R:NextNumber(-254, -146)
    for k = 1, 6 do
      local x, z = cx + R:NextNumber(-4, 4), cz + R:NextNumber(-4, 4)
      if free(x, z) and math.abs(x) < 69 then K.flower(deco, Vector3.new(x, fy, z)) end
    end
  end
  for i = 1, 60 do
    local x, z = R:NextNumber(-68, 68), R:NextNumber(-256, -144)
    if free(x, z) then K.grassTuft(deco, Vector3.new(x, fy, z)) end
  end
  root.Parent = workspace
  return root
end
