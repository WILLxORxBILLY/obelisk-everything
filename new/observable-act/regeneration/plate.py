"""Physical-scale realization of the preheight 16 window. Coordinates in mm."""
from orders import *
import cadquery as cq
from itertools import combinations
folder=Path('cad')
folder.mkdir(exist_ok=True)
a=cq.Assembly(name='Window')
parts=[]
def add(name,w,col):
 s=w.val();assert s.isValid()
 a.add(s,name=name,color=cq.Color(*[int(col[i:i+2],16)/255 for i in (0,2,4)]))
 parts.append(s)
E,D,I=bounds(8)
latest=json.load(open('data/tape.json'))['orders']['latest']['events'][:len(E)]
bits={((s,i),t):b for s,i,t,*_,b,f in latest}
assert set(E)==bits.keys()
add('Plate',cq.Workplane('XY').box(256,144,4).translate((0,0,-2)),'193047')
posts=[]
for j,e in enumerate(E):
 (s,i),h=e;x=8*i;y=8*(8-h);b=bits[e]
 role='target' if h==16 else 'required' if e in I else 'optional'
 z=19 if h==16 else (11 if e in I else 4)+3*b
 c='ffab47' if h==16 else ('39d9c4' if b else '1b9f9a') if e in I else ('90baff' if b else '537fc0')
 add(role+str(j),cq.Workplane('XY').center(x,y).polygon(6,6.5).extrude(z),c)
 posts.append(dict(i=i,h=h,x=x,y=y,z=z,color=c,role=role,bit=b))
p=folder/'Window.step'
a.save(str(p))
s=cq.importers.importStep(str(p)).val()
assert s.isValid() and len(s.Solids())==len(parts)==258
B=[u.BoundingBox() for u in parts]
for u,v in combinations(B,2):
 assert any(min(getattr(u,k+'max'),getattr(v,k+'max'))<=max(getattr(u,k+'min'),getattr(v,k+'min'))+1e-6 for k in 'xyz')
assert abs(s.Volume()-sum(t.Volume() for t in parts))<0.001
r=dict(solids=len(parts),volume=round(s.Volume(),5),extents=[round(getattr(s.BoundingBox(),k+'len'),4) for k in 'xyz'],pairs=len(B)*(len(B)-1)//2,posts=posts)
(folder/'validation.json').write_text(json.dumps(r,indent=1)+'\n')
print(r['solids'],r['volume'],r['extents'],r['pairs'])
