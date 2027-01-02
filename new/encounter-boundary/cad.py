"""Two segmentations of one fine word. Dimensions are purely graphical."""
import sys, json, cadquery as cq, math
from pathlib import Path
from bank import *
b=json.loads(Path('evidence/parses.json').read_text())
w=b['blocks'][0]
x=b['trace'][:9]
# Slabs are (lower x, lower y, lower z, length, width, height, role, value).
parts=[]
for j,T in enumerate([w,x]):
 for i,a in enumerate(T):parts.append([i*20+10*(1-j)-4,25*j-4,0,8,8,6+a/8,j,a])
for j,k in enumerate([1,7]):
 for l,r in [(0,k),(k,8)]:parts.append([l*20+1,48+j*23,0,(r-l)*20-2,13,7,2+j,113 if r-l==1 else 19])
Path('evidence/cad.json').write_text(json.dumps(parts,separators=(',',':'))+'\n')
def check(f):
 solids=cq.importers.importStep(str(f)).solids().vals()
 assert len(solids)==len(parts)==21 and all(s.isValid()for s in solids)
 def key(s):
  d=s.BoundingBox()
  return tuple(round(v,5) for v in [d.xmin,d.ymin,d.zmin,d.xlen,d.ylen,d.zlen])
 assert sorted(map(key,solids))==sorted(tuple(r[:6])for r in parts)
 a=[[],[],[],[]]
 for s in sorted(solids,key=key):
  l,y,z,u,v,h=key(s)
  j=[-4,21,48,71].index(y)
  assert abs(u*v*h-s.Volume())<1e-6
  a[j].append(round((h-6)*8)if j<2 else int((u+2)/20))
 assert a==[w,x,[1,7],[7,1]]
if len(sys.argv)==1:
 plates=[cq.Solid.makeBox(u,v,h,(l,y,z))for l,y,z,u,v,h,_,_ in parts]
 f=Path('plates/Boundary.step')
 cq.exporters.export(cq.Compound.makeCompound(plates),str(f))
 f.write_text(''.join(t.rstrip()+'\n'for t in f.read_text().splitlines()));check(f)
else:check(sys.argv[1])
print('CadQuery',cq.__version__,'STEP checked, 21 solids, word, states and both segmentations recovered')
