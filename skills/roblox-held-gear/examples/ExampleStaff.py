# ExampleStaff: the long staff the player holds (owner 2026-12-03). Same plate / stud look as the game's creatures, built
# with the roblox-plate-creatures skill. One bone ("Handle"), written at true size: every number is a stud.
# The staff stands upright along z, its foot on the ground at z = 0; the hand grips it at GRIP_Z.
# Signature feature: a horned skull that cradles a gem. One accent colour: purple (the cast's colour).
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())
start("ExampleStaff", final_scale=1.0)

BONE = ["2B2118", "4A3A2C", "6E5A42", "97815C", "C4B28A"]  # dark -> light
WOOD = ["120D0B", "1E1612", "2C201A", "3B2B22"]
WRAP = ["1A1022", "2A1838", "3A2250"]
GLOW = ["3A1466", "6A2BC4", "A86BFF", "EBDCFF"]
DARK = "0C0908"

GRIP_Z = 2.6


def bone(t): return ramp(BONE, t)
def wood(t): return ramp(WOOD, t, 0.12)


H = rig.bone("Handle", V(0, 0, GRIP_Z))

# ---- foot: a bone spike in a collar
stick(H, V(0, 0, 0.62), V(0, 0, 0.0), 0.36, 0.36, bone(0.75), "smooth", taper=(0.15, 0.15))
box(H, 0, 0, 0.7, 0.62, 0.62, 0.2, bone(0.55))
box(H, 0, 0, 0.88, 0.5, 0.5, 0.16, bone(0.35))

# ---- shaft: dark wood segments, each a little turned in width, with a bone knuckle between them
z = 0.96
SEG = [0.48, 0.44, 1.0, 0.66]  # the long third segment is the grip: the bands sit clear of the knuckles
for i, h in enumerate(SEG):
    w = 0.4 if i % 2 == 0 else 0.46
    box(H, 0, 0, z + h / 2, w, w, h, wood(0.3 + 0.15 * i))
    # a raised grain plate on alternating faces: the back and the sides get detail too
    side = [(0.23, 0), (0, 0.23), (-0.23, 0), (0, -0.23)][i % 4]
    box(H, side[0], side[1], z + h / 2, 0.12 if side[0] else 0.26, 0.12 if side[1] else 0.26, h * 0.6, wood(0.75))
    z += h
    if i < len(SEG) - 1:
        box(H, 0, 0, z + 0.08, 0.6, 0.6, 0.16, bone(0.5 + 0.08 * (i % 3)))
        z += 0.16
TOP = z  # where the head starts

# ---- grip: three dark purple bands around the hand's place
for k, gz in enumerate((GRIP_Z - 0.34, GRIP_Z, GRIP_Z + 0.34)):
    box(H, 0, 0, gz, 0.54, 0.54, 0.22, WRAP[k % 3])
# a short bone charm hanging from the top band, on the side
stick(H, V(0.29, 0, GRIP_Z + 0.4), V(0.4, 0, GRIP_Z - 0.2), 0.08, 0.08, bone(0.8), "smooth", taper=(0.5, 0.5))
box(H, 0.42, 0, GRIP_Z - 0.3, 0.16, 0.16, 0.2, bone(0.9))

# ---- head: collar, then the skull
box(H, 0, 0, TOP + 0.1, 0.62, 0.62, 0.2, bone(0.45))
box(H, 0, 0, TOP + 0.28, 0.5, 0.5, 0.16, bone(0.3))
# two short ribs that hug the collar (front to back on each side)
stick(H, V(0.36, 0.3, TOP + 0.2), V(0.36, -0.3, TOP + 0.36), 0.12, 0.12, bone(0.8), mirror=True)

SK = TOP + 0.36  # skull's underside
box(H, 0, 0.08, SK + 0.14, 0.7, 0.62, 0.28, bone(0.6))  # jaw block
box(H, 0, 0.0, SK + 0.62, 1.0, 0.92, 0.68, bone(0.72))  # cranium
box(H, 0, -0.06, SK + 1.03, 0.8, 0.72, 0.16, bone(0.88))  # stepped crown
box(H, 0, -0.1, SK + 1.16, 0.5, 0.46, 0.1, bone(0.95))
box(H, 0, 0.5, SK + 0.44, 0.46, 0.2, 0.3, bone(0.8))  # snout
# brow ridge and cheek plates
box(H, 0, 0.47, SK + 0.86, 0.9, 0.12, 0.14, bone(0.9))
box(H, 0.5, 0.2, SK + 0.5, 0.1, 0.4, 0.3, bone(0.5), mirror=True)
# eyes: a dark socket on each front corner with the glow stepped inside it
for sx in (1, -1):
    box(H, 0.27 * sx, 0.47, SK + 0.64, 0.32, 0.06, 0.3, DARK, "smooth")
    box(H, 0.27 * sx, 0.49, SK + 0.64, 0.2, 0.06, 0.2, GLOW[1], "neon")
    box(H, 0.27 * sx, 0.51, SK + 0.64, 0.1, 0.06, 0.1, GLOW[3], "neon")
box(H, 0, 0.61, SK + 0.5, 0.12, 0.04, 0.14, DARK, "smooth")  # nose
# teeth
for tx in (-0.21, -0.07, 0.07, 0.21):
    box(H, tx, 0.38, SK + 0.02, 0.1, 0.08, 0.14, bone(1.0), "smooth")
# the back of the skull: a stepped ridge and two plates, so it is not a flat face
box(H, 0, -0.5, SK + 0.7, 0.3, 0.12, 0.5, bone(0.5))
box(H, 0, -0.56, SK + 0.62, 0.16, 0.1, 0.3, bone(0.35))
box(H, 0.3, -0.48, SK + 0.5, 0.2, 0.08, 0.3, bone(0.6), mirror=True)

# ---- horns: from the skull's sides up and inward, around the gem (smooth: horns carry no studs)
GEM = SK + 2.05  # the gem's centre
HORN = [(0.5, SK + 0.78), (0.86, SK + 1.12), (1.02, SK + 1.6), (0.92, SK + 2.12), (0.62, SK + 2.56), (0.28, SK + 2.82)]
for i in range(len(HORN) - 1):
    (x0, z0), (x1, z1) = HORN[i], HORN[i + 1]
    w = 0.3 - 0.045 * i
    last = i == len(HORN) - 2
    stick(H, V(x0, -0.04, z0), V(x1, -0.04, z1), w, w, ramp(BONE, 0.5 + 0.1 * i, 0.04), "smooth",
          taper=(0.25, 0.25) if last else (0.85, 0.85), mirror=True)
box(H, 0.56, -0.04, SK + 0.8, 0.3, 0.36, 0.3, bone(0.55), mirror=True)  # the horn's root on the skull

# ---- the gem in its setting: four claws from the crown, the gem stepped dark -> light -> near white
for cx, cf in ((0.26, 0.2), (-0.26, 0.2), (0.26, -0.3), (-0.26, -0.3)):
    stick(H, V(cx * 0.7, cf * 0.7 - 0.05, SK + 1.18), V(cx * 1.25, cf * 1.25 - 0.05, GEM - 0.3), 0.1, 0.1, bone(0.85),
          "smooth", taper=(0.6, 0.6))
    stick(H, V(cx * 1.25, cf * 1.25 - 0.05, GEM - 0.3), V(cx * 0.95, cf * 0.95 - 0.05, GEM - 0.02), 0.08, 0.08,
          bone(0.95), "smooth", taper=(0.3, 0.3))
for dz, w, c in ((-0.36, 0.2, 0), (-0.22, 0.4, 1), (0.0, 0.54, 2), (0.22, 0.4, 1), (0.36, 0.2, 0)):
    box(H, 0, -0.05, GEM + dz, w, w, 0.2, GLOW[c], "neon")
box(H, 0, -0.05, GEM, 0.3, 0.6, 0.24, GLOW[3], "neon")  # the near-white core shows front and back
box(H, 0, -0.05, GEM, 0.6, 0.3, 0.24, GLOW[3], "neon")

objs = rig.build()
report(objs)
