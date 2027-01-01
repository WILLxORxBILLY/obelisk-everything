"""Blender 4.3, Cycles catalogue render and portable mesh. CAD units mm, glTF units m."""
import bpy as b,json,math,sys,os
from mathutils import Vector
from pathlib import Path
folder=Path(os.environ.get('GEOMETRY',Path(__file__).parent)).resolve()
d=json.loads((folder/'mesh.json').read_text())
b.ops.wm.read_factory_settings(use_empty=True)
s=b.context.scene;s.render.engine='CYCLES';s.cycles.samples=int(os.environ.get('SPP','128'));s.cycles.max_bounces=5
s.cycles.use_denoising=False
s.render.resolution_x=int(os.environ.get('PX','2560'))
s.render.resolution_y=round(s.render.resolution_x*.62)
s.render.resolution_percentage=100
s.render.threads_mode='FIXED';s.render.threads=4
s.view_settings.view_transform='AgX';s.view_settings.look='AgX - Medium High Contrast'
def color(v):
 return tuple(((int(v[i:i+2],16)/255+.055)/1.055)**2.4 for i in (0,2,4))+(1,)
mats={}
for k,(v,metal,rough) in d['pal'].items():
 m=b.data.materials.new(k);m.use_nodes=True;mat=m.node_tree.nodes.get('Principled BSDF')
 mat.inputs['Base Color'].default_value=color(v);mat.inputs['Metallic'].default_value=metal;mat.inputs['Roughness'].default_value=rough
 mats[k]=m
scale=.001
def point(x):return Vector(x)*scale
def item(name,mesh,xyz,mat):
 o=b.data.objects.new(name,mesh);s.collection.objects.link(o)
 o.location=point(xyz)
 o.data.materials.append(mats[mat]);return o
for g,k,m,pos,key in d['parts']:
 v,f=d['shapes'][key];me=b.data.meshes.new(k)
 me.from_pydata([point(u)for u in v],[],f);me.update()
 obj=item(k,me,pos,m)
for g,t,x,y,z,size,m in d['texts']:
 f=b.data.curves.new('lettering','FONT');f.body=t;f.size=size*.00128;f.align_x='CENTER';f.align_y='CENTER';f.extrude=.000035
 o=item('legend',f,(x,y,z+.02),m)
b.ops.object.select_all(action='SELECT')
b.context.view_layer.objects.active=o
b.ops.object.convert(target='MESH')
b.ops.export_scene.gltf(filepath=str(folder/'Bench.glb'),export_format='GLB',export_yup=True,export_cameras=False)
s.world=b.data.worlds.new('Ambient');s.world.use_nodes=True
w=s.world.node_tree.nodes.get('Background')
w.inputs[0].default_value=(.59,.76,.9,1);w.inputs[1].default_value=.56
def aim(o,at):o.rotation_euler=(point(at)-o.location).to_track_quat('-Z','Y').to_euler()
def lamp(x,y,z,r,power,tint):
 e=b.data.lights.new('softbox',type='AREA');e.shape='DISK';e.size=r*scale;e.energy=power;e.color=tint
 q=b.data.objects.new('softbox',e);s.collection.objects.link(q);q.location=point((x,y,z));aim(q,(0,0,25))
lamp(-175,-170,320,285,2.75,(1,.965,.86))
lamp(75,215,190,240,2.6,(.77,.92,1))
lamp(285,-60,170,125,1.25,(1,.81,.61))
b.ops.mesh.primitive_plane_add(size=10,location=(0,0,-.00005))
floor=b.context.object
floor.data.materials.append(mats['ink'])
cam=b.data.cameras.new('Orthographic');cam.type='ORTHO';cam.ortho_scale=.400
q=b.data.objects.new('Camera',cam);s.collection.objects.link(q);s.camera=q;q.location=point((152,-418,421));aim(q,(0,-4,12))
cam.clip_start=.005;cam.clip_end=6
s.render.image_settings.file_format='PNG'
s.render.filepath=str(folder/'Studio.png')
b.ops.render.render(write_still=True)
