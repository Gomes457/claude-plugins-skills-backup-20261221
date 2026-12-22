"""Pre-export check of a Blender scene for Roblox. Runs inside Blender (bpy).

    exec(open(path, encoding="utf-8").read())          # Blender MCP / Python console
    blender -b scene.blend --python roblox_preflight.py  # headless

Checks the selected meshes, or every mesh when nothing is selected. Prints one JSON report and leaves it in
REPORT; "ok" is false when something under "issues" must be fixed before export.
"""
import json

import bpy
from mathutils import Vector

MAX_TRIS = 20000      # per MeshPart
PHONE_TRIS = 10000    # above this, warn about mobile
MAX_TEX = 1024        # larger images are downscaled on upload
MAX_STUDS = 2048      # per axis


def _images(obj):
    seen = {}
    for slot in obj.material_slots:
        mat = slot.material
        if mat and mat.use_nodes and mat.node_tree:
            for node in mat.node_tree.nodes:
                if node.type == "TEX_IMAGE" and node.image:
                    seen[node.image.name] = tuple(node.image.size)
    return seen


def check_object(obj, depsgraph):
    ev = obj.evaluated_get(depsgraph)
    mesh = ev.to_mesh()
    tris = sum(len(p.vertices) - 2 for p in mesh.polygons)
    ev.to_mesh_clear()

    dims = [round(d, 3) for d in obj.dimensions]
    _, rot, scale = obj.matrix_basis.decompose()
    mats = [s.material.name for s in obj.material_slots if s.material]
    issues, notes = [], []

    if tris > MAX_TRIS:
        issues.append(f"{tris} triangles, over {MAX_TRIS}: decimate or split")
    elif tris > PHONE_TRIS:
        notes.append(f"{tris} triangles: heavy on phones")
    if any(abs(s - 1) > 1e-4 for s in scale):
        issues.append("scale not applied (Ctrl+A > Scale)")
    if rot.angle > 1e-4:
        issues.append("rotation not applied (Ctrl+A > Rotation)")
    if len(mats) > 1:
        issues.append(f"{len(mats)} materials: one SurfaceAppearance per MeshPart, split by material")
    if max(dims) > MAX_STUDS:
        issues.append(f"{max(dims)} studs on one axis, over {MAX_STUDS}: split")
    if tris == 0:
        issues.append("no faces")

    for name, (w, h) in _images(obj).items():
        if max(w, h) > MAX_TEX:
            issues.append(f"texture {name} is {w}x{h}: over {MAX_TEX}, will be downscaled")

    corners = [obj.matrix_world @ Vector(c) for c in obj.bound_box]
    bottom = min(c.z for c in corners)
    origin = obj.matrix_world.translation
    if abs(origin.z - bottom) > 0.05 * max(max(dims), 1):
        notes.append("origin is not at the base: PivotTo will not sit it on the ground")

    return {"name": obj.name, "triangles": tris, "size_studs": dims, "materials": mats,
            "issues": issues, "notes": notes}


def run():
    objs = [o for o in bpy.context.selected_objects if o.type == "MESH"]
    if not objs:
        objs = [o for o in bpy.context.scene.objects if o.type == "MESH"]
    depsgraph = bpy.context.evaluated_depsgraph_get()
    rows = [check_object(o, depsgraph) for o in objs]
    return {"ok": bool(rows) and not any(r["issues"] for r in rows),
            "objects": len(rows), "total_triangles": sum(r["triangles"] for r in rows), "meshes": rows}


REPORT = run()
print(json.dumps(REPORT, indent=2, ensure_ascii=False))
