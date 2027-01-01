"""Headless Blender 4.x scene using the STEP model's own tessellated solids."""
from pathlib import Path
import sys,json,math
import bpy
from mathutils import Vector
argv=sys.argv[sys.argv.index('--')+1:]
dest=Path(argv[0]).resolve()
mode=argv[1]
pct=int(argv[2])if len(argv)>2 else 100
exploded=mode=='exploded'
scene=json.loads((dest/'draw.json').read_text())
bpy.ops.wm.read_factory_settings(use_empty=True)
s=bpy.context.scene
s.unit_settings.system='METRIC'
s.render.engine='CYCLES'
s.cycles.samples=(14 if exploded else 24) if pct==100 else 5
s.cycles.use_denoising=False
s.cycles.seed=44
s.cycles.max_bounces=3
s.cycles.diffuse_bounces=2
s.cycles.glossy_bounces=3
s.cycles.sample_clamp_indirect=3
s.cycles.use_adaptive_sampling=True
s.cycles.adaptive_threshold=.055
s.render.resolution_x,s.render.resolution_y=(1800,1750)if exploded else(2304,1728)
s.render.resolution_percentage=pct
s.render.image_settings.file_format='PNG'
s.render.image_settings.color_mode='RGB'
s.render.image_settings.compression=42
s.render.film_transparent=False
s.view_settings.view_transform='AgX'
s.view_settings.look='AgX - Medium High Contrast'
s.view_settings.exposure=-.35
s.view_layers[0].use_pass_diffuse_color=True
s.use_nodes=True
nodes=s.node_tree.nodes
bil=nodes.new('CompositorNodeBilateralblur')
bil.iterations=1
bil.sigma_color=.1
bil.sigma_space=1.7
for f,t in [(nodes['Render Layers'].outputs['Image'],bil.inputs[0]),
            (nodes['Render Layers'].outputs['DiffCol'],bil.inputs[1]),
            (bil.outputs[0],nodes['Composite'].inputs['Image'])]:
    s.node_tree.links.new(f,t)
s.world=bpy.data.worlds.new('Gallery')
s.world.use_nodes=True
s.world.node_tree.nodes['Background'].inputs[1].default_value=.65
s.world.node_tree.nodes['Background'].inputs[0].default_value=(.93,.96,1,1)
def rgb(hexcode):
    channels=[int(hexcode[i:i+2],16)/255 for i in (0,2,4)]
    return (*(u/12.92 if u<.04045 else ((u+.055)/1.055)**2.4 for u in channels),1)
def mat(key,fill):
    m=bpy.data.materials.new(key)
    m.use_nodes=True
    shader=m.node_tree.nodes['Principled BSDF']
    shader.inputs['Base Color'].default_value=rgb(fill)
    shader.inputs['Metallic'].default_value={'gold':.83,'silver':.85,'body':.45,'grey':.58,'ink':.35}.get(key,.07)
    shader.inputs['Roughness'].default_value={'gold':.25,'silver':.29,'body':.31,'grey':.28,'ink':.36}.get(key,.44)
    if key in ('gold','ink','body','grey','teal','ochre','paper','silver'):
        tex=m.node_tree.nodes.new('ShaderNodeTexNoise')
        tex.inputs['Scale'].default_value=800
        tex.inputs['Detail'].default_value=2
        pp=m.node_tree.nodes.new('ShaderNodeBump')
        pp.inputs['Strength'].default_value=.22
        pp.inputs['Distance'].default_value=.000019
        m.node_tree.links.new(tex.outputs['Fac'],pp.inputs['Height'])
        m.node_tree.links.new(pp.outputs['Normal'],shader.inputs['Normal'])
    return m
M={k:mat(k,c)for k,c in scene['colors'].items()}
M['floor']=mat('floor','e6e7e1')
lift=[0,26,51,74,98,125]if exploded else[0]*6
def mm(p):
    return Vector(p)*.001
def fit(obj,t):
    s.collection.objects.link(obj)
    x,y,z=t['origin']
    obj.location=mm((x,y,z+lift[t['level']]))
    obj.data.materials.append(M[t['finish']])
    obj['level']=t['level']
    obj['rise_mm']=[0,26,51,74,98,125][t['level']]
    obj['role']=t.get('id','print')
    if 'body'in t:obj['caption']=t['body']
for t in scene['components']:
    V,F=scene['geometry'][t['model']]
    mesh=bpy.data.meshes.new(t['id'])
    mesh.from_pydata([mm(p)for p in V],[],F)
    mesh.update()
    obj=bpy.data.objects.new(t['id'],mesh)
    fit(obj,t)
# Surface annotations are graphic decals. CAD bodies are untouched.
fontdir='/usr/share/fonts/truetype/'
fonts=dict(bold=bpy.data.fonts.load(fontdir+'open-sans/OpenSans-Bold.ttf'),
           mono=bpy.data.fonts.load(fontdir+'dejavu/DejaVuSansMono.ttf'))
for n,t in enumerate(scene['labels']):
    cu=bpy.data.curves.new('print_%d'%n,'FONT')
    cu.body=t['body']
    cu.font=fonts['mono' if '→' in cu.body else t['font']]
    cu.align_x=t['align'];cu.align_y='CENTER'
    cu.space_character=t['spacing']
    cu.size=.01
    cu.resolution_u=4
    obj=bpy.data.objects.new('decal_%d'%n,cu)
    fit(obj,t)
    bpy.context.view_layer.update()
    h=max(.00001,obj.dimensions.y)
    cu.size*=.001*t['height']/h
    if t['body']=='?':cu.size*=.78
    if len(t['body'])>1:cu.size*=.88
    if t['body']=='ORIGINAL  E':cu.size*=.85
    if n<2 or n>=len(scene['labels'])-2:
        bpy.context.view_layer.update()
        print('DECAL',t['body'],obj.dimensions[:])
if mode=='viewer':
    # Convert type labels to mesh outlines. The resulting GLB is a viewing proxy.
    bpy.ops.object.select_all(action='SELECT')
    bpy.context.view_layer.objects.active=bpy.context.selected_objects[0]
    bpy.ops.object.convert(target='MESH')
    bpy.ops.export_scene.gltf(filepath=str(dest/'Aperture.glb'),export_format='GLB',export_yup=True,
                              export_materials='EXPORT',export_apply=True,export_extras=True)
else:
    bpy.ops.mesh.primitive_plane_add(size=20,location=(0,0,-.00001))
    bpy.context.object.data.materials.append(M['floor'])
    def area(name,p,power,size,y,colour):
        data=bpy.data.lights.new(name,'AREA')
        data.shape='RECTANGLE'
        data.energy=power
        data.size=size
        data.size_y=y
        data.color=colour
        obj=bpy.data.objects.new(name,data)
        s.collection.objects.link(obj)
        obj.location=Vector(p)
        obj.rotation_euler=(-obj.location).to_track_quat('-Z','Y').to_euler()
    area('Softbox',(-.28,.27,.54),5.4,.26,.26,(1,.96,.91))
    area('Fill',(.4,-.21,.3),2.85,.25,.29,(.84,.92,1))
    area('Rim',(.1,.39,.21),1.9,.42,.044,(1,.89,.74))
    data=bpy.data.cameras.new('Axonometric')
    data.type='ORTHO'
    data.ortho_scale=.423 if exploded else .403
    cam=bpy.data.objects.new('Axonometric',data)
    s.collection.objects.link(cam)
    aim=Vector((0,0,.045 if exploded else .009))
    cam.location=aim+Vector((-.39,-.61,.68)if exploded else(-.24,-.62,1.04))
    cam.rotation_euler=(aim-cam.location).to_track_quat('-Z','Y').to_euler()
    s.camera=cam
    s.render.filepath=str(dest/(mode+'.png'))
    bpy.ops.render.render(write_still=True)
