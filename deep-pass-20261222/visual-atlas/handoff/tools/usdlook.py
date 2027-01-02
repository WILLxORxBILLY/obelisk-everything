import bpy, sys, math
from mathutils import Vector
n, out = sys.argv[1:3]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.wm.usd_import(filepath=n)
S = bpy.context.scene; S.view_layers[0].update()
M = [o for o in S.objects if o.type == 'MESH']; pts = [o.matrix_world @ Vector(c) for o in M for c in o.bound_box]
lo, hi = [Vector(f(p[i] for p in pts) for i in range(3)) for f in (min, max)]
print(len(M), 'meshes; box in metres', [round(v, 4) for v in lo], [round(v, 4) for v in hi], sorted({m.name for o in M for m in o.data.materials})[:8])
c = (lo + hi) / 2; size = (hi - lo).length
W = bpy.data.worlds.new('w'); S.world = W; W.use_nodes = True; W.node_tree.nodes['Background'].inputs[0].default_value = (.8, .8, .8, 1)
cam = bpy.data.cameras.new('c'); C = bpy.data.objects.new('c', cam); S.collection.objects.link(C); S.camera = C; cam.lens = 70; cam.clip_start = size * .01
b = Vector((.45, -.8, .42)).normalized(); C.location = c + b * size * 2.1; C.rotation_euler = b.to_track_quat('Z', 'Y').to_euler()
L = bpy.data.lights.new('l', 'SUN'); L.energy = 3; o = bpy.data.objects.new('l', L); o.rotation_euler = (math.radians(40), 0, math.radians(30)); S.collection.objects.link(o)
S.render.engine = 'CYCLES'; S.cycles.device = 'CPU'; S.cycles.samples = 12; S.cycles.use_denoising = True; S.render.resolution_x, S.render.resolution_y = 700, 480; S.render.filepath = out
bpy.ops.render.render(write_still=True)
