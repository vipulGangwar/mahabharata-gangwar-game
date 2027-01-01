"""
Blender 4.x Asset Generator for Mahabharata - The Eternal Epic
Run headless: blender --background --python tools/blender/generate_mahabharata_assets.py
Exports original .glb meshes to godot/assets/models/
"""
import os
import math
import bpy

OUT_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../godot/assets/models"))
os.makedirs(OUT_DIR, exist_ok=True)


def clear_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def export_glb(filename: str):
    path = os.path.join(OUT_DIR, filename)
    bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=False)
    print(f"Exported: {path}")


def create_gandiva_bow():
    clear_scene()
    curve_data = bpy.data.curves.new("GandivaCurve", type="CURVE")
    curve_data.dimensions = "3D"
    curve_data.bevel_depth = 0.035
    spline = curve_data.splines.new("BEZIER")
    pts = [(-0.4, 0, 0.9), (0.05, 0, 0.45), (0.12, 0, 0.0), (0.05, 0, -0.45), (-0.4, 0, -0.9)]
    spline.bezier_points.add(len(pts) - 1)
    for i, p in enumerate(pts):
        bp = spline.bezier_points[i]
        bp.co = p
        bp.handle_left_type = "AUTO"
        bp.handle_right_type = "AUTO"
    obj = bpy.data.objects.new("GandivaBow", curve_data)
    bpy.context.collection.objects.link(obj)
    export_glb("wpn_gandiva.glb")


def create_royal_gada():
    clear_scene()
    bpy.ops.mesh.primitive_cylinder_add(radius=0.04, depth=1.3, location=(0, 0, 0.65))
    bpy.ops.mesh.primitive_uv_sphere_add(radius=0.22, location=(0, 0, 1.35))
    export_glb("wpn_gada.glb")


if __name__ == "__main__":
    create_gandiva_bow()
    create_royal_gada()
