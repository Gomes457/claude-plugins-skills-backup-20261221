# Fenix Azul Neon - VOXEL. Rode na aba Scripting do Blender (re-executavel).
import bpy, math, random, os
from mathutils import Vector

OUT = os.path.dirname(bpy.data.filepath) if bpy.data.filepath else os.path.expanduser("~")
OUT = globals().get("OUT_DIR", OUT)
R = math.radians

# ---------- cena propria (nao mexe nas outras cenas) ----------
sc = bpy.data.scenes.get("Fenix") or bpy.data.scenes.new("Fenix")
bpy.context.window.scene = sc
for o in list(sc.collection.all_objects):
    bpy.data.objects.remove(o, do_unlink=True)
col = bpy.data.collections.get("Fenix_Col") or bpy.data.collections.new("Fenix_Col")
if col.name not in sc.collection.children:
    sc.collection.children.link(col)

# ---------- cores (do Step 1) ----------
HEX = {
    "Body": "1E3BE6", "BodyMid": "2D6BFF", "Cyan": "22C8FF", "CyanLight": "7AF2FF",
    "Dark": "0B1A7A", "EyeWhite": "FFFFFF", "Pupil": "111111",
}
def lin(h):
    c = [int(h[i:i+2], 16) / 255 for i in (0, 2, 4)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c]

def pixel_img(name, hexc):
    img = bpy.data.images.get("px_" + name) or bpy.data.images.new("px_" + name, 16, 16)
    rnd = random.Random(name)
    base = lin(hexc); px = []
    for i in range(256):
        f = rnd.choice([1, 1, 1, 1, 1, 0.88, 1.12])
        px += [min(1, c * f) for c in base] + [1]
    img.pixels = px
    return img

def mat(name, hexc, textured=True):
    m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree; nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    bs = nt.nodes.new("ShaderNodeBsdfPrincipled")
    bs.inputs["Roughness"].default_value = 0.75
    nt.links.new(bs.outputs[0], out.inputs[0])
    if textured:
        tc = nt.nodes.new("ShaderNodeTexCoord")
        mp = nt.nodes.new("ShaderNodeMapping"); mp.inputs["Scale"].default_value = (2.5, 2.5, 2.5)
        im = nt.nodes.new("ShaderNodeTexImage"); im.image = pixel_img(name, hexc)
        im.interpolation = "Closest"; im.projection = "BOX"
        nt.links.new(tc.outputs["Object"], mp.inputs[0])
        nt.links.new(mp.outputs[0], im.inputs[0])
        nt.links.new(im.outputs[0], bs.inputs["Base Color"])
    else:
        bs.inputs["Base Color"].default_value = lin(hexc) + [1]
    return m

M = {k: mat(k, v, k not in ("EyeWhite", "Pupil")) for k, v in HEX.items()}
OUTL = bpy.data.materials.get("Outline") or bpy.data.materials.new("Outline")
OUTL.use_nodes = True
OUTL.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = lin("0A1238") + [1]
OUTL.use_backface_culling = True

# ---------- helpers ----------
def empty(name, parent=None):
    e = bpy.data.objects.new(name, None); col.objects.link(e); e.parent = parent; return e

ROOT = empty("Fenix_Root")
G = {g: empty(g, ROOT) for g in ("Torso_Grp", "Head_Grp", "Legs_Grp", "Tail_Grp", "Wings_Grp")}

def box(name, size, loc, rot=(0, 0, 0), m="Body", grp="Torso_Grp", outline=True):
    bpy.ops.mesh.primitive_cube_add(size=1)
    o = bpy.context.active_object; o.name = name
    for c in o.users_collection: c.objects.unlink(o)
    col.objects.link(o)
    o.scale = size; o.location = loc; o.rotation_euler = [R(a) for a in rot]
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    o.data.materials.append(M[m])
    bv = o.modifiers.new("Bevel", "BEVEL"); bv.width = min(size) * 0.07; bv.segments = 1
    if outline:
        o.data.materials.append(OUTL)
        s = o.modifiers.new("Outline", "SOLIDIFY")
        s.thickness = 0.022; s.offset = 1; s.use_flip_normals = True
        s.use_rim = False; s.material_offset = 1
    for p in o.data.polygons: p.use_smooth = False
    o.parent = G[grp]
    return o

# frente = -Y, altura em Z. Cabeca ~0.55 m = 1 "cabeca".
# ---------- TORSO ----------
box("Torso", (0.72, 0.62, 0.78), (0, 0, 0.78))
box("Chest_Upper", (0.6, 0.5, 0.3), (0, -0.04, 1.14))
box("Belly_Heart_L", (0.18, 0.02, 0.14), (-0.1, -0.31, 0.92), m="Cyan", outline=False)
box("Belly_Heart_R", (0.18, 0.02, 0.14), (0.1, -0.31, 0.92), m="Cyan", outline=False)
box("Belly_Heart_B", (0.2, 0.02, 0.12), (0, -0.31, 0.82), m="Cyan", outline=False)
for s in (-1, 1):
    box(f"Hip_Feathers_{'LR'[s>0]}", (0.18, 0.4, 0.42), (s * 0.38, 0.02, 0.5), (0, s * -10, 0), m="BodyMid")

# ---------- CABECA ----------
box("Head", (0.66, 0.56, 0.56), (0, -0.06, 1.5), grp="Head_Grp")
box("Beak_Top", (0.16, 0.2, 0.14), (0, -0.42, 1.44), (-15, 0, 0), m="Cyan", grp="Head_Grp")
box("Beak_Tip", (0.1, 0.12, 0.14), (0, -0.47, 1.33), (-25, 0, 0), m="Cyan", grp="Head_Grp")
for s in (-1, 1):
    k = "LR"[s > 0]
    box(f"Eye_{k}", (0.17, 0.02, 0.2), (s * 0.17, -0.345, 1.52), m="EyeWhite", grp="Head_Grp", outline=False)
    box(f"Pupil_{k}", (0.09, 0.02, 0.15), (s * 0.14, -0.355, 1.51), m="Pupil", grp="Head_Grp", outline=False)
    box(f"EyeHi_{k}", (0.03, 0.02, 0.04), (s * 0.125, -0.365, 1.55), m="EyeWhite", grp="Head_Grp", outline=False)
    box(f"Brow_{k}", (0.17, 0.05, 0.05), (s * 0.17, -0.35, 1.65), (0, s * -12, 0), m="Dark", grp="Head_Grp", outline=False)
    box(f"Cheek_{k}", (0.12, 0.3, 0.22), (s * 0.31, -0.05, 1.47), (0, 0, s * 10), m="BodyMid", grp="Head_Grp")
# crista: 7 penas em leque
for i, (x, h, tilt, m) in enumerate([(0, .46, 0, "CyanLight"), (-.1, .38, 18, "Cyan"), (.1, .38, -18, "Cyan"),
                                     (-.2, .28, 35, "BodyMid"), (.2, .28, -35, "BodyMid"),
                                     (-.05, .32, 8, "Cyan"), (.05, .32, -8, "CyanLight")]):
    y = 0.02 + (i % 3) * 0.08
    box(f"Crest_{i}", (0.1, 0.12, h), (x, y, 1.75 + h / 2 - 0.04), (-15, tilt, 0), m=m, grp="Head_Grp")

# ---------- PERNAS ----------
for s in (-1, 1):
    k = "LR"[s > 0]
    box(f"Leg_{k}", (0.15, 0.15, 0.34), (s * 0.17, 0, 0.27), grp="Legs_Grp")
    box(f"Foot_{k}", (0.24, 0.24, 0.1), (s * 0.17, -0.06, 0.05), m="Cyan", grp="Legs_Grp")
    for t in (-1, 0, 1):
        box(f"Toe_{k}{t+1}", (0.06, 0.1, 0.07), (s * 0.17 + t * 0.08, -0.21, 0.035), m="CyanLight", grp="Legs_Grp")

# ---------- ASAS (abertas, para cima/fora, levemente para tras) ----------
for s in (-1, 1):
    k = "LR"[s > 0]
    box(f"Wing_Arm_{k}", (0.6, 0.16, 0.2), (s * 0.55, 0.12, 1.35), (0, s * -50, 0), grp="Wings_Grp")
    box(f"Wing_Fore_{k}", (0.5, 0.14, 0.18), (s * 0.9, 0.18, 1.85), (0, s * -65, 0), grp="Wings_Grp")
    # penas: fileiras escalonadas (perto do corpo = curtas/azuis, ponta = longas/cianas)
    for j in range(7):
        t = j / 6
        root = Vector((s * (0.42 + 0.62 * t), 0.15 + 0.06 * t, 1.25 + 0.85 * t))
        L = 0.5 + 0.35 * t
        ang = s * (-15 + 85 * t)  # do quase vertical para baixo ate apontar para fora
        dirv = Vector((math.sin(R(ang)), 0, -math.cos(R(ang))))
        c = root + dirv * (L / 2)
        box(f"Feather_{k}{j}", (0.13, 0.08, L), tuple(c), (0, ang, 0),
            m="Cyan" if j % 2 else "CyanLight", grp="Wings_Grp")
        box(f"Covert_{k}{j}", (0.14, 0.1, L * 0.55), tuple(root + dirv * (L * 0.27) + Vector((0, -0.04, 0))),
            (0, ang, 0), m="Body" if j % 2 else "BodyMid", grp="Wings_Grp")

# ---------- CAUDA (leque para tras) ----------
box("Tail_Base", (0.4, 0.3, 0.3), (0, 0.42, 0.62), (25, 0, 0), grp="Tail_Grp")
for i in range(7):
    a = (i - 3) * 13
    L = 0.85 - abs(i - 3) * 0.08
    d = Vector((math.sin(R(a)), math.cos(R(a)) * 0.95, 0.25)).normalized()
    c = Vector((0, 0.5, 0.58)) + d * (L / 2)
    o = box(f"Tail_Feather_{i}", (0.12, L, 0.07), tuple(c), (0, 0, 0), m="Cyan" if i % 2 else "BodyMid", grp="Tail_Grp")
    o.rotation_euler = d.to_track_quat("Y", "Z").to_euler()

# ---------- chao: menor ponto em Z = 0 ----------
bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
minz = min((o.evaluated_get(dg).matrix_world @ v.co).z for o in col.objects if o.type == "MESH"
           for v in o.evaluated_get(dg).data.vertices)
ROOT.location.z -= minz

# ---------- estudio ----------
bpy.ops.mesh.primitive_plane_add(size=12); fl = bpy.context.active_object; fl.name = "Floor"
for c in fl.users_collection: c.objects.unlink(fl)
col.objects.link(fl)
fm = bpy.data.materials.get("FloorMat") or bpy.data.materials.new("FloorMat"); fm.use_nodes = True
nt = fm.node_tree; bs = nt.nodes["Principled BSDF"]
if True:
    br = nt.nodes.get("Brick") or nt.nodes.new("ShaderNodeTexChecker"); br.name = "Brick"
    br.inputs["Color1"].default_value = lin("4E4E52") + [1]; br.inputs["Color2"].default_value = lin("47474B") + [1]
    br.inputs["Scale"].default_value = 24
    nt.links.new(br.outputs[0], bs.inputs["Base Color"])
bs.inputs["Roughness"].default_value = 0.9
fl.data.materials.append(fm)

w = sc.world or bpy.data.worlds.new("FenixWorld"); sc.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = lin("26282E") + [1]
w.node_tree.nodes["Background"].inputs[1].default_value = 0.6

def light(name, kind, loc, energy, color=(1, 1, 1), size=3):
    d = bpy.data.lights.new(name, kind); d.energy = energy; d.color = color
    if kind == "AREA": d.size = size
    o = bpy.data.objects.new(name, d); col.objects.link(o); o.location = loc
    o.rotation_euler = (Vector((0, 0, 1.2)) - Vector(loc)).to_track_quat("-Z", "Y").to_euler()
key = light("Key", "AREA", (1.5, -3, 5), 900, size=4)
light("Rim", "AREA", (-1, 4, 3), 600, (0.6, 0.8, 1.0), 3)
light("Fill", "AREA", (-4, -2, 2), 250, size=5)

cam_d = bpy.data.cameras.new("Cam"); cam_d.lens = 50
cam = bpy.data.objects.new("Camera", cam_d); col.objects.link(cam); sc.camera = cam

r = sc.render
for eng in ("BLENDER_EEVEE_NEXT", "BLENDER_EEVEE"):
    try: r.engine = eng; break
    except TypeError: pass
r.resolution_x, r.resolution_y = 1000, 1000
sc.view_settings.view_transform = "Standard"

def shot(name, loc, target=(0, 0, 1.05)):
    cam.location = loc
    cam.rotation_euler = (Vector(target) - Vector(loc)).to_track_quat("-Z", "Y").to_euler()
    r.filepath = os.path.join(OUT, name); bpy.ops.render.render(write_still=True)

shot("fenix_front.png", (0, -6.2, 1.3))
shot("fenix_side.png", (-6.2, 0, 1.3))
shot("fenix_34.png", (-4, -4.6, 2.4))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, "fenix_azul_neon.blend"), copy=True)
