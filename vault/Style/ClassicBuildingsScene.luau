return function(K)
  local old = workspace:FindFirstChild("ClassicBuildings"); if old then old:Destroy() end
  local root = Instance.new("Model"); root.Name = "ClassicBuildings"
  local fy, P = 1, K.Palette
  local path = {Color3.fromRGB(242,206,96), Color3.fromRGB(230,190,80)}
  K.checkerFloor(root, Vector3.new(-60, 0, -508), fy, 10, 8, 12, function(i, j)
    if i == 4 or i == 5 then return path[(i+j)%2+1], "Studs" end
    return ({Color3.fromRGB(178,182,196), Color3.fromRGB(160,164,180)})[(i+j)%2+1], "Studs"
  end)
  local props = K.group(root, "Props")
  local face = CFrame.Angles(0, math.pi, 0)  -- fronts face +Z (toward the camera side)
  K.palaceWall(props, CFrame.new(0, fy, -506) * face, 112, 22)
  -- enclosure: grass cliffs on both sides, a taller tier behind the palace wall
  K.cliffWall(root, Vector3.new(-60, 0, -508), Vector3.zAxis, Vector3.xAxis, 8, 2, 12, {name = "LeftCliff", plateau = 36})
  K.cliffWall(root, Vector3.new(60, 0, -508), Vector3.zAxis, -Vector3.xAxis, 8, 2, 12, {name = "RightCliff", plateau = 36})
  K.cliffWall(root, Vector3.new(-96, 0, -512), Vector3.xAxis, Vector3.zAxis, 16, 4, 12, {name = "BackCliff", plateau = 36, maxDrip = 4})
  K.shop(props, CFrame.new(-30, fy, -468) * face, {theme = K.Themes.palace})
  K.portal(props, CFrame.new(32, fy, -480) * face, 10, 13, {theme = K.Themes.palace, label = "WORLD 2"})
  for _, z in ipairs({-425, -445, -465, -485}) do
    K.lantern(props, Vector3.new(-14, fy, z)); K.lantern(props, Vector3.new(14, fy, z))
  end
  K.blockTree(props, Vector3.new(-50, fy, -492), 1, "pine")
  K.blockTree(props, Vector3.new(52, fy, -494), 1.1)
  K.rock(props, Vector3.new(-48, fy, -430), 0.8)
  K.rock(props, Vector3.new(50, fy, -440), 0.7)
  root.Parent = workspace
  return root
end
