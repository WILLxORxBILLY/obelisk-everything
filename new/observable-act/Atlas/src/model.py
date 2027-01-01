"""A dimensioned teaching model of the four signed reads. All dimensions in mm."""
import cadquery as cq,json
from pathlib import Path
from collections import Counter
out=Path(__file__).resolve().parents[1]/'cad'
assy=cq.Assembly(name='Record')
parts=[];bs=[]
def add(w,kind,color,lift,name=None):
    shape=w.val()
    assert shape.isValid()
    name=name or kind+str(len(parts))
    col=cq.Color(*[int(color[i:i+2],16)/255 for i in (0,2,4)])
    assy.add(shape,name=name,color=col)
    verts,tris=shape.tessellate(.12,.22)
    parts.append(dict(label=name,kind=kind,color=color,lift=lift,xyz=[round(a,3) for p in verts for a in p.toTuple()],idx=[a for t in tris for a in t]))
    bs.append(shape)
def block(x,y,z,dx,dy,dz,rad=0):
    w=cq.Workplane('XY').box(dx,dy,dz)
    if rad:w=w.edges('|Z').fillet(rad)
    return w.translate((x,y,z))
def drill(w,xys,d):
    return w.faces('>Z').workplane(centerOption='CenterOfBoundBox').pushPoints(xys).hole(d)
plate=block(0,0,3,218,88,6,6)
plate=drill(plate,[(x,y) for x in (-100,100) for y in (-36,36)],6)
plate=drill(plate,[(24*i,y) for i in range(-4,5) for y in (-26,26)],3.4)
add(plate,'plate','53677e',0,'Carrier')
for y in [-26,26]:
    w=block(0,y,9,206,12,6,2)
    w=drill(w,[(24*i,0) for i in range(-4,5)],3.4)
    add(w,'rail','b2c7d4',8)
for t in range(1,10):
    x=24*(t-5)
    add(block(x,0,7,17,30,2,1.6),'tile','edac52' if t==5 else '24364a',4,'Epoch'+str(t))
    for i in range(t):
        add(block(x+(i%3-1)*4,10-4*(i//3),8.3,2.5,2.5,.6,.45),'index','d7e7eb' if t!=5 else '394554',4)
for t,v in [(2,68),(3,103),(6,103),(7,68)]:
    x=24*(t-5);col='21c6ba' if v==68 else 'fa795d'
    add(drill(block(x,0,14,17,66,4,2),[(0,-26),(0,26)],3.4),'bar',col,24,'Stage'+str(t)+'_mask'+str(v))
    for y in [-26,26]:
        add(cq.Workplane('XY').circle(3.2).extrude(2).faces('>Z').workplane().polygon(6,3.4).cutBlind(-1.1).translate((x,y,16)),'cap','d9e4ea',39)
        add(cq.Workplane('XY').circle(1.5).extrude(15).translate((x,y,1)),'pin','8895a6',39)
    for bit in range(8):
        add(block(x,(bit-3.5)*5,16.6,10,3.5,1.2,.6),'bit','f4edcf' if v>>bit&1 else '203447',30)
assy.save(str(out/'FourReads.step'))
imp=cq.importers.importStep(str(out/'FourReads.step')).val()
assert imp.isValid() and len(imp.Solids())==len(parts)
# Check solid interference using bounding boxes before booleans
for i,a in enumerate(bs):
    for b in bs[:i]:
        if all(min(getattr(a.BoundingBox(),k+'max'),getattr(b.BoundingBox(),k+'max'))-max(getattr(a.BoundingBox(),k+'min'),getattr(b.BoundingBox(),k+'min'))>1e-5 for k in 'xyz'):
            assert a.intersect(b).Volume()<1e-5
(out/'mesh.json').write_text(json.dumps(parts,separators=(',',':')))
stats=dict(parts=Counter(p['kind'] for p in parts),n=len(parts),step_solids=len(imp.Solids()),bounds=[round(getattr(imp.BoundingBox(),d+'len'),4) for d in 'xyz'],material_volume_mm3=imp.Volume(),interference='no overlap above 1e-5 mm^3')
(out/'validation.json').write_text(json.dumps(stats,indent=2))
print(stats)
