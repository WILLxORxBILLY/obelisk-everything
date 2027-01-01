"""All five alternatives at each of ten cuts on two paths sharing six commands."""
from landscape import *
import cadquery as cq
from itertools import combinations
folder=Path('cad')
assy=cq.Assembly(name='SlopeComparator')
pieces=[];mesh=[];table=[]
def put(name,wp,color):
 s=wp.val()
 assert s.isValid()
 pieces.append(s)
 assy.add(s,name=name,color=cq.Color(*[int(color[j:j+2],16)/255 for j in (0,2,4)]))
 v,f=s.tessellate(.08,.23)
 mesh.append(dict(name=name,c='#'+color,v=[round(x,4) for p in v for x in p.toTuple()],f=[i for t in f for i in t]))
def block(x,y,z,w,h,t,r):
 return cq.Workplane('XY').box(w,h,t).edges('|Z').fillet(r).translate((x,y,z+t/2))
base=block(0,0,0,207,180,5,7).faces('>Z').workplane().pushPoints([(x,y) for x in (-95,95) for y in (-81,81)]).cboreHole(4.4,8,2)
put('Datum',base,'233d50')
for key,y in [('Plus',43),('Minus',-43)]:
 word=json.load(open('data/energy.json'))[key]['routes'][0]
 for j in range(10):
  z=at(word[:j]);x=(j-4.5)*18
  for i,a in enumerate(V):
   t=transition(z,a);d=twice(z,key)-twice(t,key)
   assert d%2==0 and (d==2)==(a in policy(*z,int(key=='Minus')))
   rise=-d//2
   height=5+2*rise
   name=key+'_'+str(j)+'_'+a
   c='25c3a4' if rise<0 else 'bad3e0' if rise==0 else 'df9c48'
   yp=y+(2-i)*14
   put(name,block(x,yp,5,14,11,height,1.4).edges('>Z').fillet(.45),c)
   table.append(dict(name=name,cut=j,word=word,x=z[0],w=z[1],rise=rise,height=height,actor=a))
  if j<9:
   put(key+'Taken'+str(j),cq.Workplane('XY').circle(1.9).extrude(.6).translate((x,y+(2-'ABCDE'.index(word[j]))*14,8)),'103646')
 for side in (-1,1):
  put(key+'Fork'+str(side+1),block(27+side*8.9,y,5,1.2,72,1.5,.48),'ff776b')
assy.save(str(folder/'Contact.step'))
back=cq.importers.importStep(str(folder/'Contact.step')).val()
assert back.isValid() and len(back.Solids())==len(pieces)
boxes=[s.BoundingBox() for s in pieces]
for i,j in combinations(range(len(pieces)),2):
 a,b=boxes[i],boxes[j]
 if all(min(getattr(a,k+'max'),getattr(b,k+'max'))-max(getattr(a,k+'min'),getattr(b,k+'min'))>1e-6 for k in 'xyz'):
  assert pieces[i].intersect(pieces[j]).Volume()<1e-6
assert abs(sum(s.Volume() for s in pieces)-back.Volume())<.01
report=dict(solids=len(pieces),extent_mm=[round(getattr(back.BoundingBox(),k+'len'),4) for k in 'xyz'],volume_mm3=round(back.Volume(),4),valid=True,pairs=len(pieces)*(len(pieces)-1)//2,table=table)
(folder/'model.json').write_text(json.dumps(mesh,separators=(',',':')))
(folder/'validation.json').write_text(json.dumps(report,indent=1))
print('STEP passed',report['solids'],report['extent_mm'],report['pairs'])
