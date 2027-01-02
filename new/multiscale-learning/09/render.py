"""Run in Blender 4.3.2. The exploded illustration omits fasteners and drive."""
import bpy,json,sys,math
from mathutils import Vector
bpy.ops.wm.read_factory_settings(use_empty=True)
b=bpy.context.scene
b.render.engine='CYCLES';b.cycles.samples=24;b.cycles.use_denoising=False
b.render.resolution_x=1600;b.render.resolution_y=1060;b.render.resolution_percentage=100
b.world=bpy.data.worlds.new('Sky')
b.world.use_nodes=True
b.world.node_tree.nodes['Background'].inputs[0].default_value=(.55,.62,.7,1)
b.world.node_tree.nodes['Background'].inputs[1].default_value=.56
b.view_settings.view_transform='AgX'
b.view_settings.look='AgX - Medium High Contrast'
def paint(obj,c,metal=.12,trans=0):
    m=bpy.data.materials.new('finish');m.use_nodes=True
    node=m.node_tree.nodes.get('Principled BSDF')
    node.inputs['Base Color'].default_value=(*c,1)
    node.inputs['Metallic'].default_value=metal
    node.inputs['Roughness'].default_value=.32
    node.inputs['Transmission Weight'].default_value=trans
    obj.data.materials.append(m)
blue=(.025,.092,.14);silver=(.37,.44,.51);teal=(.012,.41,.33);ochre=(1,.49,.045);rust=(.85,.125,.045)
for n,(pts,f) in json.load(open(sys.argv[-1])).items():
    m=bpy.data.meshes.new(n);m.from_pydata(pts,[],f);m.update()
    obj=bpy.data.objects.new(n,m);b.collection.objects.link(obj)
    z=0;c=silver;metal=.5;tr=0
    if n=='Bed':c=(.88,.834,.71);metal=.05
    elif n.startswith('zero'):c=blue
    elif n.startswith('pending'):c=ochre
    elif n.startswith('pair'):c=teal
    elif n.startswith('target'):c=rust
    elif n.startswith('Beam'):z=59;c=blue
    elif n.startswith('Flag'):z=99;c=rust
    elif n.startswith('Pin'):z=78;c=silver
    elif n.startswith('Post'):z=95
    elif 'Cover' in n:z=92;tr=.65;c=(.75,.935,1);metal=.01
    elif n in ['N0','N1','R0','R1']:z=78;c=teal if n[0]=='N' else ochre
    elif n[0] in 'NR':z=65
    obj.scale=(.01,)*3;obj.location.z=z*.01
    paint(obj,c,metal,tr)
bpy.ops.mesh.primitive_plane_add(size=100,location=(0,0,-.64))
paint(bpy.context.object,(.70,.737,.74),0)
def aim(obj):obj.rotation_euler=(Vector((0,0,.4))-obj.location).to_track_quat('-Z','Y').to_euler()
for p,w,size in [((-4,2,8),690,5),((4,-3,6),435,4)]:
    bpy.ops.object.light_add(type='AREA',location=p);lamp=bpy.context.object
    lamp.data.energy=w;lamp.data.shape='DISK';lamp.data.size=size;aim(lamp)
bpy.ops.object.camera_add(location=(6,-3.8,5.4))
b.camera=cam=bpy.context.object;aim(cam)
cam.data.type='ORTHO';cam.data.ortho_scale=6.95
b.render.filepath='//IX.png'
import os
b.render.filepath=os.path.abspath('IX.png')
bpy.ops.render.render(write_still=True)
