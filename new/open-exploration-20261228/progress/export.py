"""Extract integer obstruction witnesses for the 31 ambiguous orbit representatives."""
import json, math, ast
from pathlib import Path
import z3
from learning import V,hit,cuts

def certificate(Y,L):
    A={x for x in V if all(hit(x,y)==(y in Y) for y in L)}
    shared={y:z3.Real('m%d'%y) for y in V-L}
    rows={}
    s=z3.SolverFor('QF_LRA')
    for x in sorted(V-A):
        m=shared | {y:z3.Real('t%d_%d'%(x,y)) for y in L}
        rows[x]=m
        C=cuts(m)
        s.add(*[m[y]>=1 if y in Y else m[y]<=0 for y in V])
        s.add(*[v>=0 for v in C.values()])
        s.add(C[x]==0)
    assert s.check()==z3.sat
    sol=s.model()
    raw={x:[sol.eval(m[y]).as_fraction() for y in sorted(V)] for x,m in rows.items()}
    scale=math.lcm(*(a.denominator for row in raw.values() for a in row))
    unique=[]
    for row in raw.values():
        m=[int(a*scale) for a in row]
        if m not in unique:
            unique.append(m)
    if len(unique)==1:
        m=unique[0].copy()
        m[min(L)-1]+=1
        unique.append(m)
    return dict(locked=sorted(L),margins=unique)

data={}
for row in Path('learning.log').read_text().splitlines()[1:-1]:
    mask,_,_,_,_,kind,_,_,last=row.split(maxsplit=8)
    if kind=='ambiguous':
        Y={y for y in V if int(mask,16)>>(y-1)&1}
        data[mask]=certificate(Y,set(ast.literal_eval(last)))
Path('obstructions.json').write_text('{\n'+',\n'.join(
    json.dumps(k)+': '+json.dumps(v,separators=(',',':')) for k,v in data.items())+'\n}\n')
