"""Blender 4.3, meshes are tessellated directly from the STEP source solids."""
import bpy,os,sys,math,json
from pathlib import Path
from mathutils import Vector
base=Path(os.environ['MESH'])
root=Path(os.environ.get('OUT','plates')).resolve()
def aim(o,point):o.rotation_euler=(Vector(point)-o.location).to_track_quat('-Z','Y').to_euler()
def mat(name,h):
    m=bpy.data.materials.new(name);m.use_nodes=True;q=m.node_tree.nodes.get('Principled BSDF')
    rgb=[(int(h[i:i+2],16)/255)**2.2 for i in (0,2,4)]
    q.inputs['Base Color'].default_value=rgb+[1]
    metal=name.split('_')[0] in ['station','insert','bush','ferrule','plate']
    q.inputs['Metallic'].default_value=.72 if metal else .18
    q.inputs['Roughness'].default_value=.28 if metal else .235
    q.inputs['Coat Weight'].default_value=.18
    return m
def render(twin):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene=bpy.context.scene;scene.render.engine='CYCLES';scene.cycles.samples=28
    scene.cycles.max_bounces=5;scene.cycles.use_denoising=False
    scene.render.film_transparent=True
    scene.render.resolution_x,scene.render.resolution_y=(2400,1300) if twin else (1400,1760)
    scene.render.resolution_percentage=int(os.environ.get('PERCENT','100'))
    scene.world=bpy.data.worlds.new('Stage');scene.world.use_nodes=True
    bg=scene.world.node_tree.nodes.get('Background')
    bg.inputs[0].default_value=(.65,.75,.88,1);bg.inputs[1].default_value=.65
    scene.view_settings.view_transform='AgX';scene.view_settings.look='AgX - Medium High Contrast'
    for src,dx in ([('Left',-84),('Right',84)] if twin else [('Return',0)]):
        for name,h,v,f in json.loads((base/(src+'.json')).read_bytes()):
            m=bpy.data.meshes.new(src+name);m.from_pydata(v,[],f);m.update()
            o=bpy.data.objects.new(src+name,m);scene.collection.objects.link(o);o.location.x=dx
            o.data.materials.append(mat(name,h))
            for face in m.polygons:face.use_smooth=True
            o.modifiers.new('Planar normals','WEIGHTED_NORMAL').keep_sharp=True
    def light(pos,col,r,p):
        bpy.ops.object.light_add(type='AREA',location=pos);o=bpy.context.object
        aim(o,(0,0,62));o.data.color=col;o.data.energy=p;o.data.shape='RECTANGLE';o.data.size=r;o.data.size_y=r*1.8
    light((-120,-185,275),(1,.92,.81),140,1280000)
    light((130,155,195),(.77,.89,1),100,1700000)
    light((206,-40,90),(1,.81,.68),70,410000)
    light((-210,-30,52),(.57,.87,1),105,730000)
    bpy.ops.object.camera_add(location=(90,-550,197) if twin else (166,-365,183))
    camera=bpy.context.object;scene.camera=camera
    camera.data.type='ORTHO';camera.data.ortho_scale=354 if twin else 188
    camera.data.clip_end=2000;aim(camera,(0,0,64))
    scene.render.image_settings.file_format='PNG'
    scene.render.filepath=str(root/('twins.png' if twin else 'return.png'))
    bpy.ops.render.render(write_still=True)
for key in os.environ.get('SHOTS','01'):render(key=='1')
