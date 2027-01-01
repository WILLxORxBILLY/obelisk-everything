"""OCCT can permute face arrays. Compare placed boundary data and analytic solids."""
from pathlib import Path
import sys,json
import cadquery as cq
import math
old=Path(__file__).parent
new=Path(sys.argv[1])
a,b=(json.loads((f/'mesh.json').read_bytes())for f in (old,new))
assert all(a[k]==b[k] for k in ['parts','texts','pal'])
assert a['shapes'].keys()==b['shapes'].keys()
for k,(verts,faces)in a['shapes'].items():
    u,v=b['shapes'][k]
    assert sorted(verts)==sorted(u) and len(faces)==len(v)
def invariant(base):
    for s in cq.importers.importStep(str(base/'Bench.step')).solids().vals():
        assert s.isValid()
        yield (*s.Center().toTuple(),s.Volume(),s.Area())
x,y=map(list,map(invariant,(old,new)))
assert len(x)==len(y)==359
for row in x:
    j=next(j for j,r in enumerate(y) if all(math.isclose(u,v,rel_tol=1e-8,abs_tol=1e-6)for u,v in zip(row,r)))
    y.pop(j)
print('STEP mass properties and placed tessellation vertices agree')
