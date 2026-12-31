"""Lift two independent operands on the same chart. The meter rides the left."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from machine import *
# Unital product extension. Allocate 17 odd copies of the first atom in the
# abstract atom chart. Pull back by an invertible binary linear map.
def atoms_to_mask(bank,x):
    labels=lin(bank,x&63) if bank==base(6) else sum(dot(v,x&63)<<i for i,v in enumerate(bank))
    return labels+(((x>>6)^(65535*(labels&1)))<<6)
def mask_to_atoms(bank,a):
    return lin(bank,a&63)+(((a>>6)^(65535*(a&1)))<<6)
def mul(bank,x,y):
    return mask_to_atoms(bank,atoms_to_mask(bank,x)&atoms_to_mask(bank,y))
def run_echo(bank,X,Y,x,y):
    c=B(x,y)
    pooled=0
    for v in bank:
        h=walk([v,x],y)
        end=walk([v],h)
        pooled^=end^h
        assert walk([v,x,v],end)==y
    assert not pooled>>6
    return pooled^Y^(c*X)
summary=[]
for bank in (base(6),[14,13,11,7,16,32]):
    assert atoms_to_mask(bank,63)==(1<<22)-1
    assert all(mask_to_atoms(bank,atoms_to_mask(bank,x))==x for x in base(22))
    assert all(dot(atoms_to_mask(bank,x),atoms_to_mask(bank,y))==dot(x,y) for x in base(6) for y in base(6))
    counts=[]
    for i,j in [(0,0),(0,1),(2,1)]:
        failures=0
        for X,Y in product(range(64),repeat=2):
            z=code(Y,X)
            x=walk(actors[i],X^z);y=walk(actors[j],Y)
            assert walk(actors[i][::-1],x)==X^z and walk(actors[j][::-1],y)==Y
            if i==j:assert B(x,y)==B(X,Y)
            if Y==63 and j==1:assert B(x,y)==B(d[X],d[Y])
            e=run_echo(bank,X,Y,x,y)
            failures+=B(x,y)!=B(X,Y)
            assert e==mul(bank,X,Y)==add(v for v in bank if dot(X,v)*dot(Y,v))
            assert mul(bank,X,e)==e
        counts.append(failures)
    assert counts==[0,1536,1536]
    summary.append(counts)
print(json.dumps(summary))
