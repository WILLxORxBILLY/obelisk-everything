"""Blender 4.3 headless Cycles render from the per-solid CAD tessellations."""
import bpy as b, sys, math, json
from pathlib import Path
from mathutils import Vector
src=Path(sys.argv[-1])
b.ops.wm.read_factory_settings(use_empty=True)
s=b.context.scene
s.render.engine='CYCLES'
s.cycles.samples=42
s.cycles.max_bounces=4
s.cycles.use_denoising=False
s.render.resolution_x=1920;s.render.resolution_y=1600;s.render.resolution_percentage=100
s.render.image_settings.file_format='PNG'
s.world=b.data.worlds.new('Studio')
s.world.use_nodes=True
s.world.node_tree.nodes['Background'].inputs[0].default_value=(.52,.63,.7,1)
s.world.node_tree.nodes['Background'].inputs[1].default_value=.42
s.view_settings.look='AgX - Medium High Contrast'
def mat(n,c,m=.68,r=.235):
    a=b.data.materials.new(n);a.use_nodes=True
    p=a.node_tree.nodes.get('Principled BSDF')
    for k,v in [('Base Color',(*c,1)),('Metallic',m),('Roughness',r),('Coat Weight',.22)]:p.inputs[k].default_value=v
    return a
paints=dict(teal=mat('Verdigris',(.009,.38,.325)),darkorange=mat('Copper',(.94,.185,.034)),goldenrod=mat('Brass',(.93,.52,.12)),slategray=mat('Titanium',(.095,.139,.175)),lightsteelblue=mat('Aluminium',(.44,.52,.56),.84,.30))
for name,v in json.load(open('assembly.json'))['parts'].items():
    b.ops.wm.stl_import(filepath=str(src/(name+'.stl')),global_scale=.025)
    o=b.context.object;o.name=name;o.data.materials.append(paints[v['colour']])
    for p in o.data.polygons:p.use_smooth=True
    for e in o.data.edges:e.use_edge_sharp=False
    b.ops.object.shade_smooth_by_angle(angle=math.radians(36))
    a=o.modifiers.new('Finishing bevel','BEVEL');a.width=.005;a.segments=3;a.limit_method='ANGLE'
b.ops.mesh.primitive_plane_add(size=200,location=(0,0,-1.9))
o=b.context.object;o.name='Display ground';o.data.materials.append(mat('Porcelain',(.65,.705,.69),.02,.66))
def aim(o,target=(0,0,0)):o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
b.ops.object.camera_add(location=(-4.1,-10,3.35));o=b.context.object
s.camera=o;o.data.type='ORTHO';o.data.ortho_scale=5.64;aim(o,(0,0,-.035))
for pos,power,h,w,c in [((-4,-3,6),650,4,2,(1,.97,.91)),((5,-2,4),520,1.35,6,(.79,.94,1)),((0,5,6),780,4,3,(1,.98,.95)),((-5,3,1),230,.55,5,(.83,1,.99)),((0,-5,1),110,4,.6,(1,1,1))]:
    b.ops.object.light_add(type='AREA',location=pos);a=b.context.object;aim(a);a.data.shape='RECTANGLE';a.data.size=h;a.data.size_y=w;a.data.energy=power;a.data.color=c
b.ops.wm.save_as_mainfile(filepath=str(src.parent/'Studio.blend'))
s.render.filepath=str(Path('Studio.png').absolute())
b.ops.render.render(write_still=True)
