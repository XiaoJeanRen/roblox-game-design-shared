# Stud-look sample: every turned group of plates is its own piece with a turned frame, so the Studio stud
# material lines up with each group. Useful to re-check the stud behaviour after an engine or Blender update.
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())

BONE = ["5A4A3A", "8A7658", "B8A57E", "E8DCC0"]
c = lambda i: BONE[i % 4]
start("StudFrames")
rig.bone("Piece", (0, 0, 0))
rig.box("Piece", (8, 4, 1), T(0, 0, 0.5), c(1))
rig.piece("Shingles", "Piece", R("X", 20))
for i in range(4):
    rig.box("Shingles", (2, 2, 0.4), T(-3 + i * 2, -0.6, 1.25) @ R("X", 20), c(i))
    rig.box("Shingles", (2, 2, 0.4), T(-3 + i * 2, 0.9, 1.75) @ R("X", 20), c(i + 2))
for i, yaw in enumerate((0, 25, 45)):
    n = rig.piece("Yaw%d" % yaw, "Piece", R("Z", yaw)) if yaw else "Piece"
    rig.box(n, (2, 2, 0.5), T(-3 + i * 3, -3.5, 0.25) @ R("Z", yaw), c(i + 1))
for i in range(5):
    a = i * 15
    n = rig.piece("Neck%d" % i, "Piece", R("Y", a)) if a else "Piece"
    rig.box(n, (1.6, 1.6, 1.2), T(5.5 + math.sin(math.radians(a)) * i * 0.9, 0, 0.6 + i * 1.0) @ R("Y", a), c(i))
rig.box("Piece", (1.2, 1.2, 3), T(-5.5, 0, 1.5), c(3), taper=(0.3, 0.3))
rig.box("Piece", (1, 1, 2), T(-5.5, -3, 1.0), c(2), taper=(0, 0), shift=(0, 0.6))
objs = rig.build()
print([o.name for o in objs], rig.stats())
