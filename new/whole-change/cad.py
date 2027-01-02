"""Exact binary addresses displayed at scale 36. Models are charts, not spacetime."""
from pathlib import Path
from itertools import combinations
import cadquery as cq, json, sys, math
from study import small
parts=[]; models=[]
for k in (0,1):
 points=[[small.B[z][x] if z<3 or k else 0 for z in (1,2,3)] for x in small.V]
 assert points==[[0,0,0],[0,1,k],[1,0,k],[1,1,0]]
 coords=[[36*x+95*k,36*y,36*z]for x,y,z in points]
 edges=[]
 for i,j in combinations(range(4),2):
  d=sum((a-b)**2 for a,b in zip(points[i],points[j]))
  if d==1 or k:edges.append([i,j])
  if k:assert d==2
 models.append(dict(points=points,edges=edges))
 for p in coords: parts.append(cq.Solid.makeSphere(3.7,cq.Vector(*p),angleDegrees1=-90))
 for i,j in edges:
  v=cq.Vector(*coords[i])
  d=cq.Vector(*coords[j])-v
  parts.append(cq.Solid.makeCylinder(.9,d.Length-8,v+d.normalized().multiply(4),d))
assert len(parts)==18
Path('evidence/cad.json').write_text(json.dumps(models,separators=(',',':'))+'\n')
if len(sys.argv)==1:
 path=Path('plates/Closure.step')
 cq.exporters.export(cq.Compound.makeCompound(parts),str(path))
 path.write_text(''.join(s.rstrip()+'\n'for s in path.read_text().splitlines()))
else:path=Path(sys.argv[1])
actual=cq.importers.importStep(str(path)).solids().vals()
def key(s):
 box=s.BoundingBox()
 return tuple(round(x,4)for x in (*s.Center().toTuple(),box.xlen,box.ylen,box.zlen,s.Volume()))
assert len(actual)==18 and all(s.isValid() for s in actual)
assert sorted(map(key,parts))==sorted(map(key,actual))
print('CadQuery',cq.__version__,'18 solids, eight grade locations, ten edges, lengths and volumes matched')
