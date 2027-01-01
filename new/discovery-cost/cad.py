"""Generate the indexed truth stack in millimetres from the replay, and re-import the solids."""
import cadquery as cq
import os,sys,json,csv,math,struct
from pathlib import Path
out=Path(sys.argv[1]).resolve(); out.mkdir(exist_ok=True)
t=json.loads(Path('evidence/truth.json').read_text())
keys=[row for row in t if row[1]]
colors=['#30daca','#ffb25e','#ad97ff','#70c6ff']
model=cq.Assembly(name='Obelisk_231')
def rgb(c):return [int(c[i:i+2],16)/255 for i in (1,3,5)]
manifest=[]
mesh=out/'mesh';mesh.mkdir(exist_ok=True)
def group(name,solids,color):
    solid=cq.Compound.makeCompound(solids)
    assert solid.isValid()
    model.add(solid,name=name,color=cq.Color(*rgb(color)))
    solid.exportStl(str(mesh/(name+'.stl')),tolerance=.04,angularTolerance=.24)
    manifest.append(dict(name=name,color=color,n=len(solids)))
def cyl(x,y,z,r,h):
    return cq.Solid.makeCylinder(r,h,cq.Vector(x,y,z))
def ring(x,y,z,r,h,r2):
    return cyl(x,y,z,r,h).cut(cyl(x,y,z-1,r2,h+2)).Solids()[0]
corners=[(x,y) for x in (-48,48) for y in (-48,48)]
def plate(i,z):
    w=cq.Workplane('XY').box(108,108,3.6,centered=(True,True,False)).edges('|Z').fillet(7)
    w=w.faces('>Z').workplane().pushPoints(corners).hole(5.6)
    w=w.faces('>Z').workplane().pushPoints([(-32+6*n,-49) for n in range(i+1)]).hole(2.7)
    return w.edges('>Z').chamfer(.35).translate((0,0,z)).val()
rows=[]
for i in range(4):
    z=i*47
    group('G%d_Carrier'%(i+1),[plate(i,z)],'#233950')
    group('G%d_Bushings'%(i+1),[ring(x,y,z+3.6,4,1,2.8) for x,y in corners],'#a7bbc9')
    groups=[[],[]]
    for j,(key,_,ref,got,mask) in enumerate(keys):
        a,b=j%16,j//16
        x,y=(a-7.5)*5.55,(7.5-b)*5.55
        bit=mask>>i&1
        height=5.4 if bit else .68
        groups[bit].append(cyl(x,y,z+3.6,2.03 if bit else 1.69,height))
        rows.append([key,j,a,b,i+1,bit,round(x,3),round(y,3),round(z+3.6,3),height])
    group('G%d_Low'%(i+1),groups[0],'#60768b')
    group('G%d_High'%(i+1),groups[1],colors[i])
    group('G%d_Index'%(i+1),[cq.Workplane('XY').box(20,.35,1.4).translate((29,-54.175,z+1.75)).val()],colors[i])
group('Guides',[cyl(x,y,-3,2.15,153) for x,y in corners],'#8299a9')
group('Caps',[cyl(x,y,150,3.6,1.35) for x,y in corners]+[cyl(x,y,-4.35,3.6,1.35) for x,y in corners],'#becbd6')
with (out/'coordinates.csv').open('w') as f:
    w=csv.writer(f);w.writerow('key index col row gate value x_mm y_mm base_mm height_mm'.split());w.writerows(rows)
(mesh/'parts.json').write_text(json.dumps(manifest))
model.export(str(out/'Obelisk.step'),exportType='STEP')
model.export(str(out/'Obelisk.glb'),exportType='GLTF',tolerance=.06,angularTolerance=.3)
shape=cq.importers.importStep(str(out/'Obelisk.step')).val()
assert shape.isValid()
solids=shape.Solids()
assert len(solids)==sum(m['n'] for m in manifest)
def key(x,y,z,h):return tuple(round(k,3) for k in (x,y,z,h))
pads=[]
for s in solids:
    b=s.BoundingBox()
    if (abs(b.zlen-.68)<.001 or abs(b.zlen-5.4)<.001):pads.append(key(b.center.x,b.center.y,b.zmin,b.zlen))
assert sorted(pads)==sorted(key(x,y,z,h) for *_,x,y,z,h in rows)
with (out/'Obelisk.glb').open('rb') as f:
    magic,v,size=struct.unpack('<4sII',f.read(12))
    assert magic==b'glTF' and v==2 and size==(out/'Obelisk.glb').stat().st_size
    length,typ=struct.unpack('<II',f.read(8));doc=json.loads(f.read(length))
    assert len(doc['meshes'])>=len(manifest)
report=dict(CadQuery=cq.__version__,stepSolids=len(solids),padCoordinatesMatched=len(pads),glbMeshes=len(doc['meshes']),groups=manifest)
(out/'cad-check.json').write_text(json.dumps(report,indent=2))
print(len(solids),len(pads),len(doc['meshes']))
