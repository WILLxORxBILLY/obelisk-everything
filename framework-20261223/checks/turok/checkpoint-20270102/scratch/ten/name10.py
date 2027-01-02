"""Name the 10 numbers: exact rank of the variation of the stage-2 tables, and 10 table cells that carry it.  The table is
symmetric under the 6 orders of the three vectors, so cells are taken in a fixed order (lengths sorted with their products)."""
import json
from fractions import Fraction as F
rows=[json.loads(l) for l in open('fps.jsonl')]; E=json.load(open('exact.json'))
cells=sorted(set().union(*E),key=lambda s:tuple(map(int,s.split(','))))
T=[[e.get(c,0) for c in cells] for e in E]
var=[c for i,c in enumerate(cells) if len({t[i] for t in T})>1]
print('table cells: %d; cells that vary across the 120 codes: %d'%(len(cells),len(var)))
idx={c:i for i,c in enumerate(cells)}
D=[[t[idx[c]]-T[0][idx[c]] for c in var] for t in T]
# exact column rank and pivot cells (prefer cells with small lengths first: they come first in the sort)
cols=list(zip(*D)); red=[]; piv=[]
for ci,col in enumerate(cols):
    w=[F(x) for x in col]
    for pc_,b in red:
        if w[pc_]: c=w[pc_]/b[pc_]; w=[x-c*y for x,y in zip(w,b)]
    nz=next((j for j,x in enumerate(w) if x),None)
    if nz is not None: red.append((nz,w)); piv.append(var[ci])
print('exact rank of the variation: %d'%len(piv))
print('ten cells that carry it (lengths^2 of x,y,z; x.y, x.z, y.z):')
for c in piv:
    v=[t[idx[c]] for t in T]; print('   %-22s range over codes %d .. %d'%(c,min(v),max(v)))
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
a=E[0]; b=next(e for e,r in zip(E,rows) if r['pattern']==P2 and r['A8']==886 and r['t']==63120)
print('the new pair: cells that differ %d of %d; differences in the ten cells: %s'%(sum(a.get(c,0)!=b.get(c,0) for c in cells),len(cells),[b.get(c,0)-a.get(c,0) for c in piv]))
json.dump({'piv':piv,'var':var},open('ten.json','w'))
