"""Blender 4.3.2. Render and export the actual CAD tessellation, units converted on export."""
import bpy, math, json, os,sys
from mathutils import Vector
from pathlib import Path
d=Path(sys.argv[sys.argv.index('--')+1]).resolve()
d.mkdir(exist_ok=True)
base=Path(__file__).parent/'cad'
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
scene.render.engine='CYCLES'
scene.cycles.samples=42
scene.cycles.use_denoising=False
scene.cycles.max_bounces=5
scene.cycles.seed=21
scene.view_settings.view_transform='AgX'
scene.view_settings.look='AgX - Medium High Contrast'
scene.render.resolution_x=1680;scene.render.resolution_y=1280
scene.render.resolution_percentage=100
scene.render.film_transparent=True
scene.render.image_settings.file_format='PNG'
world=bpy.data.worlds.new('Cool studio');world.use_nodes=True;scene.world=world
world.node_tree.nodes['Background'].inputs[0].default_value=(.31,.42,.58,1)
def material(name,base,rough,metal):
    mat=bpy.data.materials.new(name);mat.use_nodes=True
    p=mat.node_tree.nodes.get('Principled BSDF')
    p.inputs['Base Color'].default_value=base+(1,)
    p.inputs['Metallic'].default_value=metal
    p.inputs['Roughness'].default_value=rough
    p.inputs['Coat Weight'].default_value=.28
    return mat
mats=[material('Amber • 63',(.96,.24,.022),.24,.5),material('Jade • 94',(.012,.42,.39),.23,.38),material('Glacier • stock',(.57,.74,.82),.25,.44),material('Titanium',(.13,.218,.30),.3,.76)]
for i,(name,v,faces) in enumerate(json.load(open(base/'mesh.json'))):
    m=bpy.data.meshes.new(name)
    m.from_pydata([tuple(k*.001 for k in pt)for pt in v],[],faces)
    m.update()
    ob=bpy.data.objects.new(name,m);scene.collection.objects.link(ob)
    ob.data.materials.append(mats[0 if i==1 else 1 if i==3 else 2 if i<4 else 3 if i in (5,8) else 0])
    for face in m.polygons:face.use_smooth=True
bpy.ops.export_scene.gltf(filepath=str(d/'Transit.glb'),export_format='GLB',export_apply=True,export_yup=True)
def light(tag,pos,power,size,col):
    data=bpy.data.lights.new(tag,'AREA');data.energy=power;data.shape='DISK';data.size=size;data.color=col
    o=bpy.data.objects.new(tag,data);scene.collection.objects.link(o);o.location=pos;o.rotation_euler=(-Vector(pos)).to_track_quat('-Z','Y').to_euler()
light('Key',(.24,-.12,.27),3.8,.19,(1.,.94,.83))
light('Softbox',(.035,.14,.31),4.3,.17,(.68,.84,1.))
light('Edge',(-.18,-.1,.008),3.4,.14,(.52,.8,1.))
light('Bounce',(.12,.12,-.17),1.25,.08,(1.,.71,.42))
cam=bpy.data.cameras.new('Orthographic');cam.type='ORTHO';cam.ortho_scale=.274
o=bpy.data.objects.new('View',cam);scene.collection.objects.link(o);scene.camera=o
o.location=(.40,.105,.085)
o.rotation_euler=(-Vector(o.location)).to_track_quat('-Z','Y').to_euler()
scene.render.filepath=str(d/'assembly.png')
bpy.ops.render.render(write_still=True)
cam.ortho_scale=.316
o.location=(.12,.37,.11)
o.rotation_euler=(-Vector(o.location)).to_track_quat('-Z','Y').to_euler()
scene.render.filepath=str(d/'orthographic.png')
bpy.ops.render.render(write_still=True)
