"""Print-scale 16 x 16 contact atlas, heights 7 and 2 mm. Origin at plate centre."""
from universal import *
import cadquery as cq
from itertools import combinations
d=json.load(open('data/cuts.json'))
C={int(a) for a in d['restored']}
folder=Path('cad')
assembly=cq.Assembly(name='Unavoidable')
parts=[]
def add(name,shape,c):
 v=shape.val();assert v.isValid()
 assembly.add(v,name=name,color=cq.Color(*[int(c[i:i+2],16)/255 for i in (0,2,4)]))
 parts.append(v)
p=cq.Workplane('XY').box(176,176,4).edges('|Z').fillet(5).translate((0,0,-2)).faces('>Z').workplane().pushPoints([(x,y) for x in (-82,82) for y in (-82,82)]).hole(4)
add('Base',p,'192e42')
table=[]
for a in range(1,256):
 x,y=10*(a%16)-75,75-10*(a//16)
 hot=a in C
 assert hot==(q0(a)==B(d['chosen'],a))
 h=7 if hot else 2
 profile=cq.Workplane('XY').center(x,y)
 s=profile.circle(3.9) if hot else profile.rect(7.8,7.8)
 add('Port%03d'%a,s.extrude(h),'ffac59' if hot else '4e819f')
 table.append([a,x,y,h])
assembly.save(str(folder/'Unavoidable.step'))
back=cq.importers.importStep(str(folder/'Unavoidable.step')).val()
assert back.isValid() and len(back.Solids())==len(parts)==256
boxes=[s.BoundingBox() for s in parts]
for a,b in combinations(boxes,2):
 assert any(min(getattr(a,k+'max'),getattr(b,k+'max'))-max(getattr(a,k+'min'),getattr(b,k+'min'))<1e-5 for k in 'xyz')
assert abs(back.Volume()-sum(v.Volume() for v in parts))<.001
report=dict(valid=True,parts=len(parts),extents=[round(getattr(back.BoundingBox(),k+'len'),4) for k in 'xyz'],volume=round(back.Volume(),4),pairs=32640,columns=['profile','x','y','height'],values=table)
(folder/'validation.json').write_text(json.dumps(report,indent=1))
print('STEP 256 bodies',report['extents'],'millimetres. All box interiors disjoint.')
