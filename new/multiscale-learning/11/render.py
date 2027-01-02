"""Run in Blender 4.3.2. The illustration omits fasteners and power source."""
import bpy,json,sys,math
from mathutils import Vector
bpy.ops.wm.read_factory_settings(use_empty=True)
b=bpy.context.scene
b.render.engine='CYCLES';b.cycles.samples=14;b.cycles.use_denoising=False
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
    if n=="Bed":c=(.89,.84,.76);metal=.06
    elif n=="Cross":c=teal
    elif n=="High" or n=="Driver":c=blue
    elif n=="Read" or n.startswith("Fork"):c=ochre
    elif n in ("Pin","Follower"):c=rust
    elif n.startswith("Mark"):c=(1,.98,.88);metal=0
    obj.scale=(.029,)*3;obj.location.z=z*.01
    paint(obj,c,metal,tr)
bpy.ops.mesh.primitive_plane_add(size=100,location=(0,0,-.64))
paint(bpy.context.object,(.70,.737,.74),0)
def aim(obj):obj.rotation_euler=(Vector((.65,0,.22))-obj.location).to_track_quat('-Z','Y').to_euler()
for p,w,size in [((-4,2,8),690,5),((4,-3,6),435,4)]:
    bpy.ops.object.light_add(type='AREA',location=p);lamp=bpy.context.object
    lamp.data.energy=w;lamp.data.shape='DISK';lamp.data.size=size;aim(lamp)
bpy.ops.object.camera_add(location=(3.4,-6.8,8.5))
b.camera=cam=bpy.context.object;aim(cam)
cam.data.type='ORTHO';cam.data.ortho_scale=4.55
b.render.filepath='//XI.png'
import os
b.render.filepath=os.path.abspath('XI.png')
bpy.ops.render.render(write_still=True)
