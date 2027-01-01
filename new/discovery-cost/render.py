# Run with blender -b -t 3 -P render.py -- /path/to/Obelisk-Lab
import bpy,sys,json,math
from mathutils import Vector
from pathlib import Path
out=Path(sys.argv[-1])
bpy.ops.wm.read_factory_settings(use_empty=True)
s=bpy.context.scene
s.render.engine='CYCLES';s.cycles.samples=28;s.cycles.use_denoising=False
s.cycles.max_bounces=5;s.cycles.device='CPU'
s.render.resolution_x=1380;s.render.resolution_y=1720;s.render.resolution_percentage=100
s.render.film_transparent=True
s.render.image_settings.file_format='PNG'
s.view_settings.view_transform='AgX'
s.view_settings.look='AgX - Medium High Contrast'
s.world=bpy.data.worlds.new('Studio')
s.world.color=(.24,.32,.42)
def rgb(c):
 return [float(int(c[i:i+2],16)/255)**2.2 for i in (1,3,5)]+[1.]
for p in json.loads((out/'mesh/parts.json').read_text()):
 bpy.ops.wm.stl_import(filepath=str(out/'mesh'/(p['name']+'.stl')))
 o=bpy.context.object
 o.name=p['name']
 hi='High' in p['name'] or 'Index' in p['name']
 low='Low' in p['name']
 mat=bpy.data.materials.new(o.name);mat.use_nodes=True
 m=mat.node_tree.nodes.get('Principled BSDF')
 m.inputs['Base Color'].default_value=rgb(p['color'])
 m.inputs['Metallic'].default_value=.22 if hi else (.55 if low else .73)
 m.inputs['Roughness'].default_value=.29 if hi else .33
 if hi:
    m.inputs['Emission Color'].default_value=rgb(p['color'])
    m.inputs['Emission Strength'].default_value=.55
 o.data.materials.append(mat)
 for f in o.data.polygons:
    f.use_smooth=abs(f.normal.z)<.005
 mod=o.modifiers.new('Edge radius','BEVEL');mod.width=.16;mod.segments=3;mod.limit_method='ANGLE'
 mod.harden_normals=True
def aim(o,p=(0,0,73)):
 o.rotation_euler=(Vector(p)-o.location).to_track_quat('-Z','Y').to_euler()
def lamp(p,color,w,size):
 bpy.ops.object.light_add(type='AREA',location=p)
 o=bpy.context.object;aim(o);o.data.energy=w;o.data.color=color;o.data.shape='DISK';o.data.size=size
lamp((40,-110,275),(.92,.96,1),620000,135)
lamp((-160,55,160),(.50,.77,1),610000,100)
lamp((150,140,115),(.64,.85,1),630000,120)
lamp((-35,-165,35),(.75,.85,1),185000,90)
lamp((100,-60,5),(1,.74,.53),80000,55)
bpy.ops.object.camera_add(location=(165,-310,193))
cam=bpy.context.object;aim(cam)
cam.data.type='ORTHO';cam.data.ortho_scale=205;s.camera=cam
s.render.filepath=str(out/'Assembly.png')
bpy.ops.wm.save_as_mainfile(filepath=str(out/'Obelisk.blend'))
bpy.ops.render.render(write_still=True)
