"""Run with Blender on the saved Studio.blend to export the fifteen model solids."""
import bpy as b,struct,json,os
from pathlib import Path
b.ops.object.select_all(action='DESELECT')
parts=json.loads(Path('assembly.json').read_text())['parts']
for name in parts:
    o=b.data.objects[name];o.select_set(True)
    # Blender imports in display units. Convert to metres for glTF.
    o.scale*=.04
    for modifier in o.modifiers:
        if modifier.type=='BEVEL':modifier.show_viewport=False;modifier.show_render=False
out=Path('Contact.glb').resolve()
b.ops.export_scene.gltf(filepath=str(out),export_format='GLB',use_selection=True,export_apply=False,export_extras=False,export_yup=True)
raw=out.read_bytes()
assert raw[:4]==b'glTF' and len(raw)==struct.unpack_from('<I',raw,8)[0]
scene=json.loads(raw[20:20+struct.unpack_from('<I',raw,12)[0]])
assert {n['name'] for n in scene['nodes']}==set(parts)
assert len(scene['meshes'])==15
b.ops.wm.read_factory_settings(use_empty=True)
b.ops.import_scene.gltf(filepath=str(out))
bounds=[o.matrix_world@__import__('mathutils').Vector(c)for o in b.context.scene.objects for c in o.bound_box]
sizes=[max(c[i]for c in bounds)-min(c[i]for c in bounds)for i in range(3)]
print('round trip, metres',sizes)
assert max(abs(x-y)for x,y in zip(sizes,[.11992,.108,.152]))<.0001
