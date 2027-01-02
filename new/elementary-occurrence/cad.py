"""The same branch geometry in two labelings. Dimensions encode region membership only."""
import math,sys,json,cadquery as cq
from pathlib import Path
parts=[]
# Width = 108 / 3^depth minus 1, active height 7, null height 2.
for mode in range(2):
 for d in range(4):
  n=3**d
  w=108//n
  for j in range(n):
   active=int(mode==0 or j==n//2)
   parts.append([j*w+0.5,mode*45,13*d,w-1,27,2+5*active,mode,d,j,active])
Path('evidence/cad.json').write_text(json.dumps(parts,separators=(',',':'))+'\n')
def check(f):
 solids=cq.importers.importStep(str(f)).solids().vals()
 def key(s):
  d=s.BoundingBox()
  return tuple(round(v,5) for v in [d.xmin,d.ymin,d.zmin,d.xlen,d.ylen,d.zlen])
 assert len(solids)==80 and all(s.isValid() for s in solids)
 assert sorted(map(key,solids))==sorted(tuple(a[:6])for a in parts)
 totals=[[0]*4 for _ in range(2)]
 for s in solids:
  x,y,z,w,b,h=key(s)
  assert abs(w*b*h-s.Volume())<1e-6
  totals[int(y//45)][int(z//13)]+=int(h==7)
 assert totals==[[1,3,9,27],[1,1,1,1]]
if len(sys.argv)==1:
 f=Path('plates/Parts.step')
 cq.exporters.export(cq.Compound.makeCompound([cq.Solid.makeBox(w,b,h,(x,y,z))for x,y,z,w,b,h,*_ in parts]),str(f))
 f.write_text(''.join(t.rstrip()+'\n' for t in f.read_text().splitlines()))
 check(f)
else:check(sys.argv[1])
print('CadQuery',cq.__version__,'STEP, 80 solids, both active-cell sequences recovered')
