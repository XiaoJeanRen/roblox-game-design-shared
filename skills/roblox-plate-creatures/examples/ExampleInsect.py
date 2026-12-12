# ExampleInsect: a spider, plate creature (2026-12-02). A rare row, Insect bones, SEPARATE PIECES.
# Brief (owner-approved 2026-12-02): leg span ~9, body + head ~6 long, ~4 tall; signature = an oversized abdomen
# whose BACK is a skull face built of bone plates (brow, cheekbones, nasal hole, teeth) with magenta soul light
# deep in the eye sockets (the player sees the back most); dark violet-black chitin, shingled; eight long spiky
# legs in three segments with knuckle knobs, a thin magenta slice between the segments at each joint; a cluster
# of eight eyes; curved ivory fangs on the Jaw bone. Hard surfaces only. One accent: magenta.
# Not merged (a rare row): every leg segment is its own piece with its own frame so its plates carry clean studs.
# Insect rig: each leg is ONE animated bone (swing about the vertical axis, lift about the forward axis at the
# hip); segments 2 and 3 are pieces welded to it. Written at TRUE size (1 unit = 1 stud).
# Coordinates: x sideways, f forward, z up; s = +1 = creature's LEFT.
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())

start("ExampleInsect", final_scale=1.0, seed=12, merge=False)

BONE = ["241A14", "45352A", "6B573D", "97815A", "C9B88E"]  # family ramp
DARK = ["0B0E16", "121826", "1C2638"]
CHIT = ["0E0A14", "1A1324", "2A1F3A", "3E3054", "56466E"]  # dark violet-black chitin
GL0, GL1, GL2 = "7A1470", "F04ADC", "FFD6F6"  # magenta: dark -> light -> near-white
SOCKET, FANG, CLAW = "07050A", "E9E0C6", "0A080E"


def bone(t, j=0.07): return ramp(BONE, t, j)
def chit(t, j=0.07): return ramp(CHIT, t, j)


def seg_frame(p0, p1):
    """Frame of a straight segment that may point sideways (frame_of degenerates along x): local z along the
    segment, local x as close to world up as possible."""
    z = (Vector(p1) - Vector(p0)).normalized()
    up = Vector((0, 0, 1)) if abs(z.z) < 0.95 else Vector((0, 1, 0))
    y = z.cross(up).normalized()
    x = y.cross(z)
    return Matrix((x, y, z)).transposed().to_4x4()


# ---------------------------------------------------------------- Body (cephalothorax): shingled carapace
BZ = 1.7
rig.bone("Body", V(0, 0.4, BZ))
box("Body", 0, 0.45, BZ, 1.5, 1.8, 0.8, chit(0.25))  # core block
for r in range(3):  # shingled plates over the top, each row prouder toward the back
    for c in (-1, 0, 1):
        box("Body", c * 0.48, 1.05 - r * 0.55, BZ + 0.44 + 0.04 * r, 0.5, 0.6, 0.14, chit(0.65 + 0.1 * r - 0.08 * abs(c)))
box("Body", 0, 0.45, BZ + 0.58, 0.22, 1.5, 0.12, chit(0.9))  # ridge
for s in (1, -1):  # side plates over the hips
    for i, f in enumerate((1.05, 0.6, 0.15, -0.25)):
        box("Body", s * 0.8, f, BZ + 0.08, 0.2, 0.42, 0.5, chit(0.45 + 0.05 * i))
box("Body", 0, 0.45, BZ - 0.48, 1.2, 1.5, 0.18, chit(0.12))  # belly plate (sternum)
box("Body", 0, -0.55, BZ + 0.15, 0.8, 0.6, 0.6, chit(0.3))  # waist (pedicel) to the abdomen

# ---------------------------------------------------------------- Head: carapace, eight eyes, fang Jaw
rig.bone("Head", V(0, 1.35, BZ + 0.1), "Body")
box("Head", 0, 1.75, BZ + 0.15, 1.4, 0.9, 1.0, chit(0.3))
box("Head", 0, 1.7, BZ + 0.7, 1.1, 0.8, 0.14, chit(0.75))  # crown plate
box("Head", 0, 2.2, BZ + 0.15, 1.2, 0.12, 0.85, chit(0.15))  # face plate
for s in (1, -1):
    # two big front eyes, stepped (dark ring, magenta, near-white centre)
    box("Head", s * 0.3, 2.26, BZ + 0.3, 0.46, 0.12, 0.46, SOCKET, "smooth")
    box("Head", s * 0.3, 2.31, BZ + 0.3, 0.36, 0.1, 0.36, GL1, "neon")
    box("Head", s * 0.3, 2.35, BZ + 0.33, 0.14, 0.08, 0.14, GL2, "neon")
    # six small eyes in two arcs above and beside
    for (x, z, sz) in ((0.12, 0.62, 0.18), (0.48, 0.58, 0.16), (0.62, 0.2, 0.14)):
        box("Head", s * x, 2.22, BZ + z, sz + 0.06, 0.1, sz + 0.06, SOCKET, "smooth")
        box("Head", s * x, 2.26, BZ + z, sz, 0.08, sz, GL1 if sz > 0.15 else GL0, "neon")
rig.bone("Jaw", V(0, 2.1, BZ - 0.25), "Head")
for s in (1, -1):  # chelicerae: thick chitin bases, curved ivory fangs
    box("Jaw", s * 0.28, 2.3, BZ - 0.3, 0.38, 0.36, 0.5, chit(0.45))
    box("Jaw", s * 0.28, 2.32, BZ - 0.02, 0.3, 0.3, 0.1, chit(0.7))
    stick("Jaw", V(s * 0.28, 2.42, BZ - 0.5), V(s * 0.24, 2.55, BZ - 0.82), 0.16, 0.16, FANG, "smooth", taper=(0.6, 0.6))
    stick("Jaw", V(s * 0.24, 2.55, BZ - 0.82), V(s * 0.12, 2.42, BZ - 1.02), 0.1, 0.1, FANG, "smooth", taper=(0.2, 0.2))

# ---------------------------------------------------------------- Abdomen: a big carapace with a skull on the back
AF, AZ, RX, RF, RZ = -2.3, 2.45, 1.7, 1.75, 1.42  # oversized: the signature
rig.bone("Abdomen", V(0, -0.65, BZ + 0.2), "Body")
G = 0.38


def ab_inside(x, f, z): return (x / RX) ** 2 + ((f - AF) / RF) ** 2 + ((z - AZ) / RZ) ** 2 <= 1.0


n = int(2 * max(RX, RF, RZ) / G) + 2
for i in range(-n, n + 1):
    for j in range(-n, n + 1):
        for k in range(-n, n + 1):
            x, f, z = i * G, AF + j * G, AZ + k * G
            if not ab_inside(x, f, z) or all(ab_inside(x + dx, f + df, z + dz) for (dx, df, dz) in
                                             ((G, 0, 0), (-G, 0, 0), (0, G, 0), (0, -G, 0), (0, 0, G), (0, 0, -G))):
                continue
            t = 0.15 + 0.6 * (z - AZ + RZ) / (2 * RZ)
            box("Abdomen", x, f, z, G + 0.04, G + 0.04, G + 0.04, chit(t))
box("Abdomen", 0, AF, AZ, RX, RF, RZ, chit(0.05))  # dark core (half radii)
for k in range(5):  # a ridge of small spines along the top, back to front
    f = AF + 1.0 - 0.5 * k
    ztop = AZ + RZ * math.sqrt(max(0.0, 1 - ((f - AF) / RF) ** 2))
    stick("Abdomen", V(0, f, ztop), V(0, f - 0.15, ztop + 0.35 - 0.04 * abs(k - 2)), 0.18, 0.18, chit(0.85), taper=(0.2, 0.2))
# underside (checked from below): ribbed belly plates and spinnerets, lighter than the shell so they read
for k in range(4):
    f = AF + 0.9 - 0.55 * k
    zb = AZ - RZ * math.sqrt(max(0.0, 1 - ((f - AF) / RF) ** 2)) - 0.04
    box("Abdomen", 0, f, zb, 1.6 - 0.15 * abs(k - 1.5), 0.3, 0.14, chit(0.5 + 0.05 * k))
for (dx, dz) in ((-0.18, 0), (0.18, 0), (0, -0.16)):
    stick("Abdomen", V(dx, AF - RF * 0.75, AZ - RZ * 0.55 + dz), V(dx * 1.3, AF - RF * 0.95, AZ - RZ * 0.7 + dz), 0.14, 0.14, chit(0.7), taper=(0.5, 0.5))
# the skull on the back: plates standing proud of the shell, facing backward (-f)
SB = AF - RF - 0.05  # the back surface
SZ = AZ + 0.05
SK = 1.25  # skull drawn 1.25x to fill the bigger abdomen


def sk(x, z, w, h, d, col, kind="studs", back=0.0):
    """A skull plate on the back: x sideways, z height, w x h its face, d its depth, back = how far proud."""
    box("Abdomen", x * SK, SB + d / 2 - back - 0.02, SZ + z * SK, w * SK, d, h * SK, col, kind)


sk(0, 0.75, 1.6, 0.4, 0.4, bone(0.95), back=0.12)  # brow / cranium top
sk(0, 1.05, 1.1, 0.3, 0.35, bone(1.0), back=0.08)
for s in (1, -1):
    sk(s * 0.82, 0.25, 0.32, 1.1, 0.4, bone(0.8), back=0.1)  # temples
    sk(s * 0.62, -0.38, 0.5, 0.32, 0.42, bone(0.85), back=0.16)  # cheekbones
    # eye socket: dark, deep; magenta light stepped from the back of the socket toward the viewer
    sk(s * 0.42, 0.28, 0.62, 0.62, 0.2, SOCKET, "smooth", back=-0.15)
    sk(s * 0.42, 0.28, 0.5, 0.5, 0.12, GL0, "neon", back=-0.05)
    sk(s * 0.42, 0.28, 0.32, 0.32, 0.12, GL1, "neon", back=0.02)
    sk(s * 0.42, 0.3, 0.14, 0.14, 0.12, GL2, "neon", back=0.08)
    sk(s * 0.42, 0.68, 0.7, 0.14, 0.42, bone(0.9), back=0.14)  # rim above the socket
    sk(s * 0.12, 0.28, 0.12, 0.62, 0.4, bone(0.75), back=0.12)  # bridge between the sockets
sk(0, -0.22, 0.3, 0.32, 0.2, SOCKET, "smooth", back=-0.05)  # nasal hole
sk(0, -0.05, 0.16, 0.14, 0.38, bone(0.8), back=0.1)
sk(0, -0.62, 1.2, 0.2, 0.4, bone(0.7), back=0.12)  # upper jaw
for t in range(6):  # teeth
    sk(-0.5 + t * 0.2, -0.82, 0.14, 0.24, 0.3, FANG, "smooth", back=0.1)
sk(0, -1.0, 0.9, 0.16, 0.36, bone(0.55), back=0.08)  # under-jaw

# ---------------------------------------------------------------- Legs: eight, three segments, glowing joints
LEGS = [("A", 1.15, 58), ("B", 0.7, 22), ("C", 0.25, -16), ("D", -0.2, -52)]  # pair, hip f, yaw (+ = forward)


def leg(pair, s, hf, yaw):
    global MIR
    MIR = s < 0
    L = "Leg" + pair + ("L" if s > 0 else "R")
    ca, sa = math.cos(math.radians(yaw)), math.sin(math.radians(yaw))
    def out(r, z):  # a point r studs out from the hip along the leg's yaw, at height z
        return V(0.75 + r * ca, hf + r * sa, z)
    hip, knee, ank, tip = out(0, BZ), out(1.45, BZ + 2.0), out(3.05, 0.95), out(3.55, 0.0)
    F1, F2, F3 = seg_frame(hip, knee), seg_frame(knee, ank), seg_frame(ank, tip)
    rig.bone(L, V(s * 0.75, hf, BZ), "Body", frame=mf(F1))
    rig.piece(L + "_2", L, mf(F2))
    rig.piece(L + "_3", L, mf(F3))
    for (tg, p0, p1, F, th, t0) in ((L, hip, knee, F1, 0.34, 0.4), (L + "_2", knee, ank, F2, 0.28, 0.32), (L + "_3", ank, tip, F3, 0.2, 0.25)):
        B = Matrix.Translation(p0) @ F
        ln = (p1 - p0).length
        lbox(tg, B, 0, 0, ln / 2, th, th, ln + 0.05, chit(t0), taper=(0.8, 0.8))  # shaft
        lbox(tg, B, th * 0.45, 0, ln * 0.45, 0.1, th * 0.8, ln * 0.6, chit(t0 + 0.35))  # lighter plate on top (local x ~ up)
        for q in range(2):  # small spines along the segment
            lbox(tg, B, th * 0.5, 0, ln * (0.3 + 0.35 * q), 0.16, 0.06, 0.06, chit(0.9))
    for (p, th) in ((knee, 0.42), (ank, 0.34)):  # joints: knuckle knob + a magenta slice between the segments
        box(L, p.x, -p.y, p.z, th, th, th, chit(0.6))
    for (pa, pb, th) in ((hip, knee, 0.4), (knee, ank, 0.32)):
        d = (pb - pa).normalized()
        q = pb + d * 0.02
        M = Matrix.Translation(q) @ seg_frame(pb - d, pb)
        _put(L, (th + 0.08, th + 0.08, 0.06), M, GL1, "neon")
    stick(L + "_3", tip + (tip - ank).normalized() * -0.05, tip + Vector((0, 0, -0.05)), 0.12, 0.12, CLAW, taper=(0.3, 0.3))
    box(L, hip.x, -hip.y, hip.z, 0.42, 0.42, 0.42, chit(0.5))  # hip socket
    MIR = False


for (pair, hf, yaw) in LEGS:
    leg(pair, 1, hf, yaw)
    leg(pair, -1, hf, yaw)

objs = rig.build()
show_only("ExampleInsect_Parts")
report(objs)
