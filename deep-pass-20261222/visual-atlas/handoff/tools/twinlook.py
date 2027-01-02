import bpy, sys, math
from mathutils import Vector
n, out, az, el = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
bpy.ops.wm.read_factory_settings(use_empty=True); bpy.ops.wm.usd_import(filepath=n)
S = bpy.context.scene; S.view_layers[0].update()
pts = [o.matrix_world @ Vector(c) for o in S.objects if o.type == 'MESH' for c in o.bound_box]; lo, hi = [Vector(f(p[i] for p in pts) for i in range(3)) for f in (min, max)]; c = (lo + hi) / 2; size = (hi - lo).length
W = bpy.data.worlds.new('w'); S.world = W; W.use_nodes = True; W.node_tree.nodes['Background'].inputs[0].default_value = (.85, .85, .85, 1)
cam = bpy.data.cameras.new('c'); C = bpy.data.objects.new('c', cam); S.collection.objects.link(C); S.camera = C; cam.lens = 75; cam.clip_start = size * .01
a, e = math.radians(az), math.radians(el); b = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e))); C.location = c + b * size * 2.05; C.rotation_euler = b.to_track_quat('Z', 'Y').to_euler()
L = bpy.data.lights.new('l', 'SUN'); L.energy = 2.2; o = bpy.data.objects.new('l', L); o.rotation_euler = (math.radians(35), 0, math.radians(az + 25)); S.collection.objects.link(o)
S.render.engine = 'CYCLES'; S.cycles.device = 'CPU'; S.cycles.samples = 10; S.cycles.use_denoising = True; S.render.resolution_x, S.render.resolution_y = 900, 500; S.render.filepath = out; S.view_settings.view_transform = 'Standard'
bpy.ops.render.render(write_still=True)
