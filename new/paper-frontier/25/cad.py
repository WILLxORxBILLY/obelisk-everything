import cadquery as cq
from pathlib import Path
import json,sys
g=json.loads(Path('../24/delay.txt').read_text().split('graph ')[1])
w=[ord(c)-48 for c in next(l.split()[-1] for l in Path('full159.txt').read_text().splitlines() if l.startswith('witness 21'))]
q=cq.Assembly(name='GuardHistories')
for j in range(11):
 x=0
 pts=[cq.Vector(0,5*j,0)]
 for t,i in enumerate(w,1):
  if ((j==i)^(x&g[i]).bit_count())&1:
   x^=1<<i
   pts.append(cq.Vector(t,5*j,x.bit_count()*2))
 c=cq.Color(*((.1,.75,.63) if j in [0,2,5,7,10] else (.4,.55,.86)))
 q.add(cq.Compound.makeCompound([cq.Solid.makeCylinder(.18,(b-a).Length,a,b-a) for a,b in zip(pts,pts[1:])]),name=f'guard_{j}_hits',color=c)
 bad=x!=1181*(1181>>j&1)
 assert bad==(j in [6,8,9])
 q.add(cq.Solid.makeSphere(.9,pts[-1],angleDegrees1=-90),name=f'guard_{j}_last_hit',color=cq.Color(*((1,.45,.2) if bad else (.8,1,.84))))
p=Path(sys.argv[1])
q.export(str(p))
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
s=cq.importers.importStep(str(p)).solids().vals()
assert len(s)>300 and all(x.isValid() and x.Volume()>0 for x in s)
print(len(s)-11,'hit segments and 11 last-hit markers. Every STEP solid valid.')
