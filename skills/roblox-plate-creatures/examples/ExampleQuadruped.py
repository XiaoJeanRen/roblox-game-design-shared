# ExampleQuadruped: a wolf built as bare bones, plate creature (skill test, 2026-12-02). Common row, Quadruped bones.
# Brief (owner-approved): ~8 studs nose to tail; signature = a crest of bone-spike hackles rising from the mid back
# to the nape, plus a big jaw with long fangs; bone ramp dark umber -> ivory, blue-black core, one accent (spectral
# cyan) on eyes, soul core seen between the ribs, joint cracks, tail-tip flame.
# Written at TRUE size (final_scale 1.0, 1 unit = 1 stud): at 8 studs the plate size against the fixed 1-stud stud
# texture is the design limit, so numbers here are real studs.
# Coordinates: x = sideways, f = forward, z = up. s = +1 is Blender +x = the creature's LEFT.
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())

start("ExampleQuadruped", final_scale=1.0, seed=7)

BONE = ["241A14", "45352A", "6B573D", "97815A", "C9B88E"]  # dark umber -> ivory
DARK = ["0B0E16", "121826", "1C2638"]  # blue-black core
NEON, NEON2, EYE = "12D8F0", "6FF2FF", "1EF0FF"
TOOTH, CLAW, SOCKET = "E9E1C8", "1A1E28", "090B10"


def bone(t, j=0.07): return ramp(BONE, t, j)
def dark(t=0.5, j=0.2): return ramp(DARK, t, j)


# ---------------------------------------------------------------- Body: deep rib cage, soul core, hackles
BZ = 2.65  # body centre height
rig.bone("Body", V(0, 0, BZ))
box("Body", 0, 0.1, BZ + 0.05, 0.95, 3.0, 0.9, dark(0.3))  # core along the spine
box("Body", 0, 1.35, BZ - 0.15, 1.15, 0.5, 1.25, dark(0.6))  # chest block behind the neck
box("Body", 0, 0.55, BZ - 0.25, 0.75, 1.2, 0.75, NEON2, "neon")  # soul core, seen through the rib gaps
RIBS = [(1.25, 1.0), (0.83, 1.02), (0.41, 0.97), (-0.01, 0.88), (-0.43, 0.76)]
for i, (f, k) in enumerate(RIBS):
    tone = 0.08 if i % 2 else 0.0
    box("Body", 0.42 * k, f, BZ + 0.5, 0.55 * k, 0.3, 0.26, bone(0.92 - tone), mirror=True)  # top, by the spine
    box("Body", 0.72 * k, f, BZ + 0.28, 0.3, 0.32, 0.4, bone(0.82 - tone), mirror=True)  # shoulder of the rib
    box("Body", 0.8 * k, f, BZ - 0.15, 0.24, 0.3, 0.55 * k, bone(0.6 - tone), mirror=True)  # side
    box("Body", 0.75 * k, f + 0.02, BZ - 0.62 * k, 0.24, 0.28, 0.45 * k, bone(0.4 - tone), mirror=True)
    box("Body", 0.5 * k, f, BZ - 0.98 * k, 0.4, 0.3, 0.24, bone(0.24 - tone), mirror=True)  # bottom corner
    if i < len(RIBS) - 1:  # soul light in the gap behind this rib
        g = (f + RIBS[i + 1][0]) / 2
        box("Body", 0, g, BZ - 0.2, 1.15 * k, 0.1, 0.75 * k, NEON, "neon")
for i in range(4):  # sternum keel under the ribs
    box("Body", 0, 1.3 - i * 0.45, BZ - 1.05 + 0.1 * i, 0.42 - 0.04 * i, 0.38, 0.24, bone(0.18))
# pelvis
box("Body", 0, -1.35, BZ + 0.2, 1.0, 0.55, 0.55, bone(0.55))
box("Body", 0.55, -1.35, BZ + 0.35, 0.42, 0.7, 0.3, bone(0.75), mirror=True)  # hip wings
box("Body", 0, -1.7, BZ - 0.05, 0.7, 0.3, 0.45, bone(0.35))
# shoulder blades (v2, owner: the front legs looked like they grew out of the ribs): a stepped blade on the
# outside of the front ribs runs down and forward to the shoulder joint in front of the chest, where the leg hangs
for r in range(3):
    for c in range(2):
        box("Body", 0.86 - 0.06 * r, 1.22 + 0.17 * r + (0.5 - c) * 0.3, BZ + 0.45 - 0.3 * r, 0.14, 0.3, 0.34,
            bone(0.95 - 0.15 * r - 0.05 * c), mirror=True)
# spine: a plate per vertebra; hackle spikes grow from the mid back to the shoulders (the signature crest)
f = 1.6
while f > -1.8:
    box("Body", 0, f, BZ + 0.66, 0.42, 0.28, 0.22, bone(0.95))
    box("Body", 0.27, f, BZ + 0.6, 0.18, 0.2, 0.14, bone(0.7), mirror=True)
    t = max(0.0, min(1.0, (f + 0.2) / 1.8)) ** 1.5
    hs = 0.15 + 1.35 * t
    stick("Body", V(0, f + 0.03, BZ + 0.74), V(0, f - 0.3 - 0.15 * t, BZ + 0.74 + hs), 0.16, 0.3, bone(0.85), taper=(0.6, 0.2))
    if t > 0.2:
        stick("Body", V(0.18, f, BZ + 0.7), V(0.55, f - 0.25, BZ + 0.7 + hs * 0.75), 0.14, 0.24, bone(0.78), taper=(0.5, 0.2), mirror=True)
    f -= 0.36

# ---------------------------------------------------------------- Neck: three stepped vertebrae, the tallest hackles
rig.bone("Neck", V(0, 1.6, BZ + 0.5), "Body")
for k in range(3):
    f, z, s = 1.85 + k * 0.33, BZ + 0.55 + k * 0.3, 1 - 0.1 * k
    box("Neck", 0, f, z, 0.6 * s, 0.36, 0.62 * s, dark(0.5))
    box("Neck", 0, f, z + 0.38 * s, 0.7 * s, 0.3, 0.2, bone(0.92))
    box("Neck", 0.36 * s, f, z + 0.05, 0.16, 0.28, 0.42 * s, bone(0.66), mirror=True)
    box("Neck", 0, f, z - 0.36 * s, 0.46 * s, 0.28, 0.16, bone(0.35))
    stick("Neck", V(0, f, z + 0.45), V(0, f - 0.65, z + 0.45 + 1.9 - 0.25 * k), 0.18, 0.34, bone(0.9), taper=(0.6, 0.2))
    stick("Neck", V(0.22, f, z + 0.4), V(0.9, f - 0.5, z + 0.4 + 1.45 - 0.2 * k), 0.15, 0.28, bone(0.82), taper=(0.5, 0.2), mirror=True)
    if k < 2:
        box("Neck", 0, f + 0.17, z + 0.12, 0.52 * s, 0.06, 0.45 * s, NEON, "neon")

# ---------------------------------------------------------------- Head: skull, stepped snout, ears, open jaw
HF, HZ = 2.5, 3.95  # back of the skull, mid height
rig.bone("Head", V(0, HF + 0.05, HZ - 0.1), "Neck")
SC = (V(0, HF, HZ), 1.12)
box("Head", 0, HF + 0.5, HZ + 0.08, 1.05, 0.95, 0.92, bone(0.85))  # cranium
box("Head", 0, HF + 0.05, HZ + 0.12, 0.8, 0.3, 0.62, bone(0.62))  # back of the skull
box("Head", 0.33, HF + 0.92, HZ + 0.44, 0.48, 0.36, 0.22, bone(1.0), mirror=True)  # brows
box("Head", 0, HF + 1.22, HZ - 0.1, 0.72, 0.55, 0.58, bone(0.8))  # snout, three steps
box("Head", 0, HF + 1.65, HZ - 0.17, 0.6, 0.4, 0.46, bone(0.88))
box("Head", 0, HF + 1.97, HZ - 0.2, 0.48, 0.3, 0.38, bone(0.95))
box("Head", 0, HF + 1.5, HZ + 0.17, 0.3, 0.95, 0.12, bone(1.0))  # ridge along the snout
box("Head", 0.09, HF + 2.13, HZ - 0.12, 0.12, 0.05, 0.12, SOCKET, "smooth", mirror=True)  # nostrils
box("Head", 0.5, HF + 0.8, HZ - 0.22, 0.15, 0.62, 0.3, bone(0.6), mirror=True)  # cheekbones
box("Head", 0.47, HF + 0.42, HZ - 0.36, 0.15, 0.4, 0.26, bone(0.48), mirror=True)
box("Head", 0.42, HF + 0.9, HZ + 0.15, 0.38, 0.36, 0.36, SOCKET, "smooth", mirror=True)  # socket on the corner:
box("Head", 0.46, HF + 0.95, HZ + 0.15, 0.3, 0.3, 0.24, EYE, "neon", mirror=True)  # eye reads from front and side (v2: bigger)
box("Head", 0.13, HF + 0.55, HZ + 0.49, 0.06, 0.5, 0.04, NEON, "neon")  # crack over the skull
for (x, f0, ln) in ((0, 0.25, 0.55), (0.16, 0.12, 0.42)):  # crest continues on the back of the skull
    stick("Head", V(x, HF + f0, HZ + 0.4), V(x * 1.4, HF + f0 - 0.35, HZ + 0.4 + ln), 0.14, 0.24, bone(0.9), taper=(0.5, 0.2), mirror=x != 0)
# ears: tall, pointed, leaning back and out; dark inner ear
stick("Head", V(0.34, HF + 0.45, HZ + 0.4), V(0.5, HF + 0.2, HZ + 1.35), 0.44, 0.18, bone(0.82), taper=(0.2, 0.5), mirror=True)
stick("Head", V(0.34, HF + 0.54, HZ + 0.45), V(0.47, HF + 0.33, HZ + 1.12), 0.26, 0.06, dark(0.2), "smooth", taper=(0.2, 0.5), mirror=True)
box("Head", 0, HF + 1.4, HZ - 0.42, 0.42, 1.05, 0.06, NEON, "neon")  # glow in the mouth
stick("Head", V(0.19, HF + 1.78, HZ - 0.38), V(0.2, HF + 1.83, HZ - 0.8), 0.11, 0.13, TOOTH, "smooth", taper=(0.2, 0.2), mirror=True)  # fangs
for i in range(3):  # small upper teeth
    f = HF + 1.12 + i * 0.19
    stick("Head", V(0.25, f, HZ - 0.38), V(0.25, f, HZ - 0.55), 0.07, 0.08, TOOTH, "smooth", taper=(0.3, 0.3), mirror=True)
# jaw: its own frame, hanging open
JA, HK = 14, SC[1]
rig.piece("Jaw", "Head", R("X", JA))
J = Matrix.Translation(_sc(V(0, HF + 0.5, HZ - 0.4))) @ R("X", JA)
SC = None


def jbox(x, fw, z, w, l, h, col, kind="studs", mirror=False):
    M = J @ T(x * HK, -fw * HK, z * HK)
    rig.box("Jaw", (w * HK, l * HK, h * HK), M, col, kind)
    if mirror: rig.box("Jaw", (w * HK, l * HK, h * HK), S @ M @ S, col, kind)


jbox(0, 0.78, -0.12, 0.6, 1.36, 0.2, bone(0.45))
jbox(0, 1.55, -0.1, 0.46, 0.36, 0.18, bone(0.58))
jbox(0.32, 0.15, 0.05, 0.13, 0.4, 0.34, bone(0.42), mirror=True)  # hinge plates
for sx in (1, -1):
    stick("Jaw", (sx * 0.17 * HK, -1.48 * HK, -0.02 * HK), (sx * 0.17 * HK, -1.5 * HK, 0.34 * HK), 0.1 * HK, 0.12 * HK, TOOTH, "smooth", taper=(0.2, 0.2), base=J)
    for i in range(3):
        fw = 0.65 + i * 0.23
        stick("Jaw", (sx * 0.22 * HK, -fw * HK, -0.02 * HK), (sx * 0.22 * HK, -fw * HK, 0.14 * HK), 0.07 * HK, 0.08 * HK, TOOTH, "smooth", taper=(0.3, 0.3), base=J)

# ---------------------------------------------------------------- Tail: stepped bones hanging back, flame tip
rig.bone("Tail", V(0, -1.75, BZ + 0.3), "Body")
TK = 6
def tail_at(k): return -1.9 - k * 0.24, BZ + 0.32 - 0.2 * k
for k in range(TK):
    f, z = tail_at(k)
    w = 0.44 - 0.04 * k
    box("Tail", 0, f, z, w * 0.8, 0.28, w * 0.8, dark(0.5))
    box("Tail", 0, f, z + w * 0.45, w, 0.24, 0.16, bone(0.9))
    box("Tail", w * 0.47, f, z + 0.02, 0.14, 0.22, w * 0.6, bone(0.66), mirror=True)
    stick("Tail", V(0, f, z + w * 0.5), V(0, f - 0.18, z + w * 0.5 + 0.3 - 0.03 * k), 0.1, 0.2, bone(0.78), taper=(0.6, 0.2))
    if k < TK - 1:
        box("Tail", 0, f - 0.14, z, w * 0.7, 0.05, w * 0.55, NEON, "neon")
tf, tz = tail_at(TK - 1)
for (dx, dz, ln) in ((0, 0.15, 0.45), (0.1, -0.05, 0.33), (-0.1, 0.0, 0.35)):  # cyan flame tuft
    stick("Tail", V(dx, tf - 0.1, tz + dz), V(dx * 2, tf - 0.1 - ln, tz + dz + ln * 0.35), 0.16, 0.16,
          NEON2 if dz > 0.1 else NEON, "neon", taper=(0.15, 0.15))

# ---------------------------------------------------------------- Legs: bent bones, joint knobs, clawed paws
# Leg* at the hip/shoulder, Shin* at the knee/elbow (the two animated bones); Meta* (hind only) and Foot* are
# pieces welded to the shin. Each straight run is its own piece with its own frame so studs follow the bone.


def leg(tag, s, front):
    global MIR
    MIR = s < 0
    L, Sh, Mt, Ft = "Leg" + tag, "Shin" + tag, "Meta" + tag, "Foot" + tag
    if front:
        x = 0.62  # shoulder joint in front of the chest, under the shoulder blade (v2)
        hip, knee, hock, ank = V(x, 1.62, BZ - 0.35), V(x, 1.25, 1.35), V(x, 1.42, 0.42), None
    else:
        x = 0.95  # hind legs on a wider track, so a forward hind paw passes beside the front leg
        hip, knee, hock, ank = V(x, -1.35, BZ + 0.05), V(x, -0.9, 1.7), V(x, -1.52, 0.78), V(x, -1.4, 0.3)
    Fth, Fsh = frame_of(hip, knee), frame_of(knee, hock)
    rig.bone(L, V(s * x, -hip.y, hip.z), "Body", frame=mf(Fth))
    rig.bone(Sh, V(s * x, -knee.y, knee.z), L, frame=mf(Fsh))
    rig.piece(Ft, Sh, I4)
    Bt, Bs = Matrix.Translation(hip) @ Fth, Matrix.Translation(knee) @ Fsh
    Lt, Ls = (knee - hip).length, (hock - knee).length
    fy = -1 if front else 1  # which side of the bone its "front" is
    big = 1.0 if front else 1.12
    # thigh / upper arm
    lbox(L, Bt, 0, 0, 0.05, 0.5 * big, 0.55 * big, 0.5, bone(0.8))  # joint ball
    lbox(L, Bt, 0, 0, Lt / 2, 0.32 * big, 0.38 * big, Lt, bone(0.45), taper=(0.75, 0.7))  # shaft
    lbox(L, Bt, 0.2, 0.05 * fy, 0.35, 0.1, 0.48 * big, 0.42, bone(0.97))  # shingled plates on the outside
    lbox(L, Bt, 0.18, -0.03 * fy, 0.72, 0.1, 0.4 * big, 0.36, bone(0.82))
    for sx in (0.1, -0.1):  # the two knuckles of the knee / elbow
        lbox(L, Bt, sx, 0, Lt - 0.04, 0.2, 0.36 * big, 0.3, bone(0.84))
    lbox(L, Bt, 0, 0.2 * fy * big, Lt - 0.1, 0.24, 0.14, 0.26, bone(0.97))  # kneecap / point of the elbow
    # lower leg: shaft with a lighter ridge, collar under the knee, wrist / hock block
    lbox(Sh, Bs, 0, 0.04 * fy, Ls / 2, 0.24 * big, 0.24, Ls, bone(0.35), taper=(0.85, 0.85))
    lbox(Sh, Bs, 0.04, -0.15 * fy, Ls * 0.5, 0.12, 0.1, Ls * 0.85, bone(0.74))
    lbox(Sh, Bs, 0, 0, 0.14, 0.32 * big, 0.36, 0.16, bone(0.66))
    lbox(Sh, Bs, 0, 0, Ls - 0.04, 0.34 * big, 0.36, 0.26, bone(0.82))
    if not front:  # long hind foot bone
        Fmt = frame_of(hock, ank)
        rig.piece(Mt, Sh, mf(Fmt))
        Bm = Matrix.Translation(hock) @ Fmt
        Lm = (ank - hock).length
        lbox(Mt, Bm, 0, 0, Lm / 2, 0.24, 0.24, Lm, bone(0.3), taper=(0.9, 0.9))
        lbox(Mt, Bm, 0.12, 0, Lm * 0.45, 0.06, 0.16, Lm * 0.6, bone(0.65))
        lbox(Mt, Bm, -0.12, 0, Lm * 0.45, 0.06, 0.16, Lm * 0.6, bone(0.58))
        top = ank
    else:
        top = hock
    # paw: a block, three splayed toes with claws, a dew claw behind
    af = -top.y
    box(Ft, x, af + 0.05, 0.22, 0.36 * big, 0.42, 0.26, bone(0.7))
    angles = (-30, -10, 12) if front else (6, 22, 38)  # hind toes turned away from the front leg
    for a in angles:
        ca, sa = math.cos(math.radians(a)), math.sin(math.radians(a))
        p0 = V(x + sa * 0.08, af + ca * 0.12, 0.2)
        p1 = V(x + sa * 0.3 * big, af + ca * 0.42 * big, 0.13)
        p2 = V(x + sa * 0.38 * big, af + ca * 0.62 * big, 0.0)
        stick(Ft, p0, p1, 0.14, 0.15, bone(0.78))
        stick(Ft, p1, p2, 0.1, 0.11, CLAW, "smooth", taper=(0.2, 0.2))
    stick(Ft, V(x, af - 0.15, 0.25), V(x, af - 0.35, 0.05), 0.08, 0.09, CLAW, "smooth", taper=(0.2, 0.2))
    MIR = False


for tag, s in (("L", 1), ("R", -1)):
    leg("F" + tag, s, True)
    leg("B" + tag, s, False)

objs = rig.build()
report(objs)
for side in "LR":  # the hind paw must pass beside the front leg at the walk's extremes
    walk_clearance(objs, ["LegF" + side, "ShinF" + side, "FootF" + side], ["LegB" + side, "ShinB" + side, "MetaB" + side, "FootB" + side])
