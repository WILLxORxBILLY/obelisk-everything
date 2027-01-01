"""Generate the twin-history assembly from the Core bank. Millimetres."""
from pathlib import Path
import json,cadquery as cq
from itertools import combinations
folder=Path('figures')
d=json.load(open('data/derived.json'));a=d['raw'].index('AACBEBC')
L=[s for s,k in zip(d['raw'],d['log']) if k==d['log'][a]]
assert len(L)==4
assy=cq.Assembly(name='Incidence')
shapes=[];mesh=[]
def put(name,w,c,layer=0):
 b=w.val();assert b.isValid()
 shapes.append(b)
 assy.add(b,name=name,color=cq.Color(*[int(c[j:j+2],16)/255 for j in (0,2,4)]))
 vs,fs=b.tessellate(.06,.18)
 mesh.append(dict(name=name,layer=layer,c='#'+c,v=[round(x,3) for p in vs for x in p.toTuple()],f=[p for t in fs for p in t]))
def box(x,y,z,u,v,w,r):
 return cq.Workplane('XY').box(u,v,w).edges('|Z').fillet(r).translate((x,y,z))
base=box(0,0,2.5,226,102,5,6)
holes=[(i,j) for i in (-104,104) for j in (-43,43)]
base=base.faces('>Z').workplane().pushPoints(holes).cboreHole(4.4,8,2)
put('Datum',base,'526682')
for x in [-54,0,54]:
 put('Guide'+str(x+54),box(x,0,5.3,12,90,.6,1),'8d6546')
for i,h in enumerate(L):
 y=33-i*22;pos=0;last=None
 for j,ch in enumerate(h):
  name=f'Lane{i}_step{j+1}_{ch}'
  if ch in 'ABC':
   x=27*(pos-2.5);pos+=1
   xb=x;yb=y
   put(name,box(x,y,8.5,11.5,14,7,2),dict(A='40d8bc',B='76a9fa',C='b49aff')[ch],1)
   for k in range('ABC'.index(ch)+1):
    put(name+'dot'+str(k),cq.Workplane('XY').circle(.92).extrude(.45).translate((x,y-3+k*3,12)),'e5f1fa',1)
  if ch=='D':
   x=27*(pos-3);xb=x+(-2.75 if h[:j].count('D')==0 else 2.75);yb=y
   put(name,box(xb,y,12.6,4.6,13,14,.95),'ffb852',2)
  if ch=='E':
   put(name,cq.Workplane('XY').circle(1.8).extrude(3).translate((xb,y+3.5,19.6 if last=='D' else 12)),'fc6b62',3)
  last=ch
 put('Outcome'+str(i),cq.Workplane('XY').circle(4.4).extrude(4).translate((91,y,5)),'56e4cb' if len(h)==9 else 'fe756a',1)
put('Index',box(-93,0,6,5,84,2,1),'1c3044')
for i in range(4):
 put('Lane'+str(i),box(-93,33-i*22,7.35,3,11,.7,.8),'ffe7bc',1)
assy.save(str(folder/'HiddenPair.step'))
back=cq.importers.importStep(str(folder/'HiddenPair.step')).val()
assert back.isValid() and len(back.Solids())==len(mesh)
boxes=[b.BoundingBox() for b in shapes]
for i,j in combinations(range(len(shapes)),2):
 a,b=boxes[i],boxes[j]
 if all(min(getattr(a,k+'max'),getattr(b,k+'max'))-max(getattr(a,k+'min'),getattr(b,k+'min'))>1e-6 for k in 'xyz'):
  assert shapes[i].intersect(shapes[j]).Volume()<1e-6
info=dict(words=L,solids=len(shapes),extent_mm=[round(getattr(back.BoundingBox(),k+'len'),4) for k in 'xyz'],volume_mm3=round(back.Volume(),4),valid=True,pairs=len(shapes)*(len(shapes)-1)//2)
(folder/'mesh.json').write_text(json.dumps(mesh,separators=(',',':')))
(folder/'cad.json').write_text(json.dumps(info,indent=1))
print(info)
