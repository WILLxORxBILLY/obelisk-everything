"""Path-traced stills of the algebra models, from models/*.glb. Needs the bpy module (Blender 5.3) in an environment of its own.
usage: python tools/render_cycles.py OUT_DIR NAME light|dark [samples] [width]      writes OUT_DIR/NAME-light.webp or NAME-dark.webp
       python tools/render_cycles.py OUT_DIR NAME light turn SAMPLES WIDTH FRAMES FROM EL [STEP OF]   the frames of a film: the object stands on a
turntable and turns from FROM degrees to the view of the still picture, the camera rises from EL degrees. Writes OUT_DIR/NAME-0000.png and so on, and leaves
out the frames that are there. STEP OF: only each OF-th frame, from STEP on, so that several runs can share the work. tools/film.py joins them.
For the home page: OUT_DIR is stills, NAME is 'algebra' (all eight on one table), 56 samples, 1680 wide; about two minutes each on four cores.
NAME can also be one exhibit, 'families', the five families of meanings, 'insulator', the insulator cut in three, 'twin-o1' to 'twin-o4', the twin boxes from behind, or 'verdict', the slab on its countermodels. Every lamp, the sky and the backdrop are pure
greys, so the only colours in a picture are those of the roles: in the algebra and the families the amber of supplied premises. The dark picture of the verdict has the
colours of the dark palette, as the key beside it.
For 'verdict' the file renders.json also says where the camera sees each claim, from 0 to 1 across and down, so that the home page can put its name and its link there."""
import math, os, sys
import bpy
from mathutils import Vector
HERE = os.path.dirname(os.path.abspath(__file__))
OUT, NAME, THEME = sys.argv[1:4]
TURN_TABLE = len(sys.argv) > 4 and sys.argv[4] == 'turn'
if TURN_TABLE:
    del sys.argv[4]
SAMPLES, WIDTH = int(sys.argv[4]) if len(sys.argv) > 4 else 64, int(sys.argv[5]) if len(sys.argv) > 5 else 1400
DARK = THEME == 'dark'
# direction the camera looks from (azimuth, elevation in degrees), lens in mm, aspect, tightness
VIEW = {**{'twin-o%d' % i: (203, 25, 80, 16 / 9, .97) for i in (1, 2, 3, 4)}, 'insulator': (24, 27, 80, 16 / 9, .96), 'cover': (16, 9, 70, 16 / 9, .98), 'cross': (22, 12, 70, 16 / 9, 1.0), 'turns': (22, 15, 70, 16 / 9, 1.0), 'band': (10, 30, 75, 21 / 9, 1.0), 'ring': (14, 38, 70, 16 / 9, 1.0), 'charts': (17, 11, 70, 16 / 9, 1.0), 'lap': (19, 17, 70, 16 / 9, 1.0), 'apart': (24, 15, 70, 16 / 9, 1.0), 'algebra': (4, 21, 95, 21 / 9, .93), 'verdict': (0, 9, 135, 2.14, .97), 'families': (23, 15, 95, 2.8, .93)}
# where each model stands in the family portrait: x, y in millimetres, turn in degrees. The places carry no fact
TABLE = {'cross': (-140, 70, -17), 'cover': (4, 76, -13), 'charts': (120, 92, 8), 'apart': (262, 84, -26), 'turns': (392, 84, -20), 'lap': (-90, -118, 6), 'band': (128, -100, 0), 'ring': (300, -96, 0)}
az, el, lens, aspect, tight = VIEW[NAME]
bpy.ops.wm.read_factory_settings(use_empty=True)
S = bpy.context.scene
for n in (TABLE if NAME == 'algebra' else [NAME]):
    was = set(S.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(HERE, '..', 'models', n + '.glb'))
    if NAME == 'algebra':
        new = [o for o in S.objects if o not in was]
        S.view_layers[0].update()
        low = min((o.matrix_world @ Vector(c)).z for o in new if o.type == 'MESH' for c in o.bound_box)
        x, y, turn = TABLE[n]
        for o in new:
            if o.parent is None:
                o.rotation_mode = 'XYZ'
                o.location = (x / 1000, y / 1000, -low)
                o.rotation_euler = (o.rotation_euler.x, o.rotation_euler.y, o.rotation_euler.z + math.radians(turn))
for o in S.objects:                                          # smooth normals come with the file; only the materials get a little more body
    o.select_set(False)
# the key beside the picture of the verdict turns its tones round in dark mode, and so must the picture: the roles in the dark colours, and the rings in the light ink
TURN = {}
if NAME == 'verdict' and DARK:
    sys.path.insert(0, HERE)
    import palette
    TURN = {r: palette.lin(h) for r, h in palette.colours('dark').items()}
    TURN['black'] = (.86, .86, .86)
for m in bpy.data.materials:
    b = m.node_tree.nodes.get('Principled BSDF') if m.node_tree else None
    if not b:
        continue
    k = m.name.split('.')[0].split(' ')[0]
    if k in TURN:
        b.inputs['Base Color'].default_value = (*TURN[k], 1)
    if m.name.startswith('grey'):
        b.inputs['Coat Weight'].default_value = .12
        b.inputs['Coat Roughness'].default_value = .3
    if m.name.startswith('white'):
        b.inputs['Coat Weight'].default_value = .5
        b.inputs['Coat Roughness'].default_value = .08
    if m.name.startswith('black'):
        b.inputs['Coat Weight'].default_value = .3
        b.inputs['Coat Roughness'].default_value = .2
S.view_layers[0].update()
pts = [o.matrix_world @ Vector(c) for o in S.objects if o.type == 'MESH' for c in o.bound_box]
lo, hi = [Vector(f(p[i] for p in pts) for i in range(3)) for f in (min, max)]
c, size = (lo + hi) / 2, (hi - lo).length
# a seamless backdrop: floor, a wide curve, and a wall
back_m = bpy.data.materials.new('backdrop')
back_m.use_nodes = True
bb = back_m.node_tree.nodes['Principled BSDF']
bb.inputs['Base Color'].default_value = (.105, .105, .105, 1) if DARK else (.50, .50, .50, 1)
bb.inputs['Roughness'].default_value = .55 if DARK else .8
bb.inputs['Specular IOR Level'].default_value = .35 if DARK else .2
Rb, zf = size * 1.2, lo.z - size * .004
prof = [(-size * 6, zf)] + [(size * 1.6 + Rb * math.sin(t), zf + Rb * (1 - math.cos(t))) for t in [math.pi / 2 * k / 24 for k in range(25)]] + [(size * 1.6 + Rb, zf + size * 8)]
dir_y, dir_x = Vector((-math.sin(math.radians(az)), math.cos(math.radians(az)), 0)), Vector((math.cos(math.radians(az)), math.sin(math.radians(az)), 0))
V, F = [], []
for i, (y, z) in enumerate(prof):
    for sx in (-1, 1):
        p = Vector((c.x, c.y, 0)) + dir_y * y + dir_x * sx * size * 14
        V.append((p.x, p.y, z))
    if i:
        F.append((2 * i - 2, 2 * i - 1, 2 * i + 1, 2 * i))
me = bpy.data.meshes.new('backdrop')
me.from_pydata(V, [], F)
me.polygons.foreach_set('use_smooth', [True] * len(F))
me.materials.append(back_m)
S.collection.objects.link(bpy.data.objects.new('backdrop', me))


def light(a, e, d, w, power):
    p = c + Vector((math.sin(math.radians(a)) * math.cos(math.radians(e)), -math.cos(math.radians(a)) * math.cos(math.radians(e)), math.sin(math.radians(e)))) * size * d
    L = bpy.data.lights.new('soft box', 'AREA')
    L.shape, L.size, L.size_y, L.energy = 'RECTANGLE', size * w, size * w * .7, power * size * size
    o = bpy.data.objects.new('soft box', L)
    o.location = p
    o.rotation_euler = (c - p).to_track_quat('-Z', 'Y').to_euler()
    S.collection.objects.link(o)


light(az - 48, 56, 2.0, 1.3, 32 if DARK else 38)      # the table is a middle grey in both themes, so that white and black both stand out
light(az + 66, 26, 2.1, 1.0, 10 if DARK else 9)
light(az + 172, 46, 2.1, 1.6, 20 if DARK else 16)
W = bpy.data.worlds.new('studio')
S.world = W
W.use_nodes = True
W.node_tree.nodes['Background'].inputs[0].default_value = (.84, .84, .84, 1)
W.node_tree.nodes['Background'].inputs[1].default_value = .34 if DARK else .62
cam = bpy.data.cameras.new('camera')
cam.lens, cam.sensor_width = lens, 36
C = bpy.data.objects.new('camera', cam)
S.collection.objects.link(C)
S.camera = C
a, e = math.radians(az), math.radians(el)
back = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
C.rotation_euler = back.to_track_quat('Z', 'Y').to_euler()
S.render.resolution_x, S.render.resolution_y, S.render.resolution_percentage = WIDTH, round(WIDTH / aspect), 100
right, up = back.to_track_quat('Z', 'Y') @ Vector((1, 0, 0)), back.to_track_quat('Z', 'Y') @ Vector((0, 1, 0))
t = 18 / lens                                                 # half width over distance
d, m = size * 2, c.copy()
for _ in range(12):                                           # move the camera until every corner just fits
    xs = [(p - m).dot(right) / (d - (p - m).dot(back)) / t for p in pts]
    ys = [(p - m).dot(up) / (d - (p - m).dot(back)) / t * aspect for p in pts]
    m += right * (min(xs) + max(xs)) / 2 * d * t + up * (min(ys) + max(ys)) / 2 * d * t / aspect
    d *= max((max(xs) - min(xs)) / 2, (max(ys) - min(ys)) / 2) * 1.16 * tight
C.location = m + back * d
S.render.engine = 'CYCLES'
S.cycles.device, S.cycles.samples, S.cycles.use_denoising = 'CPU', SAMPLES, True
S.cycles.adaptive_threshold, S.cycles.max_bounces, S.cycles.seed = .02, 8, 1
S.view_settings.view_transform, S.view_settings.exposure = 'Khronos PBR Neutral', .1 if DARK else 0
S.render.image_settings.file_format, S.render.image_settings.color_mode, S.render.image_settings.quality = 'WEBP', 'RGB', 92
S.render.use_stamp = False                                    # no host name or date inside the picture
for k in ('date', 'time', 'render_time', 'filename', 'hostname', 'scene', 'camera', 'frame', 'memory'):
    if hasattr(S.render, 'use_stamp_' + k):
        setattr(S.render, 'use_stamp_' + k, False)
if TURN_TABLE:                                                # a film: only the table turns, and the eye rises. Nothing in the object moves, and light, floor and wall stay
    FRAMES, FROM, LOW = int(sys.argv[6]), float(sys.argv[7]), float(sys.argv[8])
    step, of = (int(sys.argv[9]), int(sys.argv[10])) if len(sys.argv) > 10 else (0, 1)
    plate = bpy.data.objects.new('turntable', None)
    plate.location = (c.x, c.y, 0)
    S.collection.objects.link(plate)
    S.view_layers[0].update()
    for o in [o for o in S.objects if o.parent is None and o.type in ('MESH', 'EMPTY') and o.name not in ('backdrop', 'turntable')]:
        o.parent, o.matrix_parent_inverse = plate, plate.matrix_world.inverted()
    reach = max(math.hypot(p.x - c.x, p.y - c.y) for p in pts)       # the circle that the object sweeps: one distance for the whole film
    cam.lens, cam.shift_y = lens, -.045                              # room for the words below
    S.render.resolution_x, S.render.resolution_y = WIDTH, round(WIDTH * 9 / 16)
    S.render.use_persistent_data = True
    S.render.image_settings.file_format, S.render.image_settings.compression = 'PNG', 40
    S.cycles.adaptive_threshold, S.cycles.max_bounces, S.cycles.diffuse_bounces = .05, 5, 3
    far = reach / (18 / lens) * 1.13
    for k in range(step, FRAMES, of):
        path = os.path.join(OUT, '%s-%04d.png' % (NAME, k))
        if os.path.exists(path):
            continue
        s = k / (FRAMES - 1)
        s = s * s * s * (s * (6 * s - 15) + 10)                      # starts and stops softly
        plate.rotation_euler = (0, 0, math.radians(FROM * (1 - s)))
        e = math.radians(LOW + (el - LOW) * s + 9 * math.sin(math.pi * s) ** 2)
        look = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
        C.rotation_euler, C.location = look.to_track_quat('Z', 'Y').to_euler(), Vector((c.x, c.y, lo.z + (hi.z - lo.z) * .46)) + look * far
        S.render.filepath = path + '.part.png'
        bpy.ops.render.render(write_still=True)
        os.replace(path + '.part.png', path)
    print('turned', NAME, FRAMES)
    sys.exit()
S.render.filepath = os.path.join(OUT, '%s-%s.webp' % (NAME, THEME))
bpy.ops.render.render(write_still=True)
import json
idx = os.path.join(OUT, 'renders.json')
rec = json.load(open(idx)) if os.path.exists(idx) else {}
spec = {r['id']: r['spec'] for r in json.load(open(os.path.join(HERE, '..', 'models', 'index.json')))}
rec['%s-%s' % (NAME, THEME)] = {n: spec[n] for n in (TABLE if NAME == 'algebra' else [NAME])}
if NAME == 'verdict':
    sys.path.insert(0, HERE)
    from common import read_js
    from bpy_extras.object_utils import world_to_camera_view as see
    eye = {i: see(S, C, Vector((x / 1000, -z / 1000, y / 1000))) for i, (x, y, z) in read_js('verdict.js')['at'].items()}
    rec['verdict-at'] = {i: [round(p.x, 4), round(1 - p.y, 4)] for i, p in eye.items()}
json.dump(rec, open(idx, 'w'), indent=1, sort_keys=True)
print('rendered', NAME, S.render.resolution_x, S.render.resolution_y)
