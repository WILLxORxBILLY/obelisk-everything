import cadquery as cq
from pathlib import Path
import sys
pts=[cq.Vector(*[15 if i>>j&1 else -15 for j in (2,1,0)]) for i in range(8)]
Q=cq.Assembly(name="Binary_pairs")
def rod(i,j,r,c,name):
 x=pts[i];v=pts[j]-x
 Q.add(cq.Solid.makeCylinder(r,v.Length,x,v),name=name,color=c)
for i in range(8):
 for h in [1,2,4]:
  if not i&h:rod(i,i^h,.095,cq.Color(.37,.48,.6),f'frame_{i}_{i^h}')
for j,path in enumerate([[0,6,5,3,0],[7,1,2,4,7]]):
 c=cq.Color(*[(.14,.8,.69),(.99,.58,.31)][j])
 for k,(a,b) in enumerate(zip(path,path[1:])):
  Q.add(cq.Solid.makeSphere(1.36,pts[a],angleDegrees1=-90),name='slot_'+format(a,'03b'),color=c)
  rod(a,b,.39,c,f'loop_{j}_step_{k+1}')
  v=pts[b]-pts[a]
  Q.add(cq.Solid.makeCone(1.26,0,3.6,pts[a]+v.multiply(.73)-v.normalized().multiply(1.8),v),name=f'direction_{j}_{k+1}',color=c)
Q.export(sys.argv[1])
p=Path(sys.argv[1])
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
S=cq.importers.importStep(str(p)).solids().vals()
assert len(S)==36 and all(x.isValid() and x.Volume()>0 for x in S)
print('8 vertices, 12 guides, 8 directed paths and 8 heads, all 36 STEP solids valid.')
