#!/usr/bin/env python3
"""Exact E/U separation in the shared native word; continuous density is
proved in the companion note and is conditional on one coherent half-angle."""
from collections import deque
from itertools import product
from fractions import Fraction as F
from pathlib import Path
import json
R=Path(__file__).resolve().parent
E=(22,41,73,134,97,146,148,104);U=(230,217,185,118,110,157,155,103)
roots=[1<<i for i in range(8)];V=range(256)
def B(x,y,g):return sum((g[i]&y).bit_count() for i in range(8) if x>>i&1)%2
def coc(a,b,g):
    return ((a&b).bit_count()+sum(B(1<<i,1<<j,g) for i in range(8) for j in range(i) if a>>i&1 and b>>j&1))%2
def q(a,g):return coc(a,a,g)
def T(a,x,g):return x^(a if B(a,x,g) else 0)
def orbit(a,g):
    d={a:()};Q=deque([a])
    while Q:
        x=Q.popleft()
        for b in roots:
            z=T(b,x,g)
            if z not in d:d[z]=d[x]+(b,);Q.append(z)
    return d
def mul(A,C,g):
    d={}
    for a,b in product(A,C):
        d[a^b]=d.get(a^b,F(0))+A[a]*C[b]*(-1)**coc(a,b,g)
    return {a:k for a,k in d.items() if k}
def commutator(a,b,g):
    D={0:1}
    for c,s in [(a,1),(b,1),(a,-1),(b,-1)]:D=mul(D,{0:1,c:s},g)
    return {a:str(F(x,4)) for a,x in D.items()}
def grade_comm(a,b,x,g):
    for z in [a,b,a,b]:x=T(z,x,g)
    return x
v=6
assert not q(v,E) and not q(v,U)
proof={}
for name,g in [('E',E),('U',U)]:
    charged={a for a in V if q(a,g)};sing={a for a in V if a and not q(a,g)}
    assert len(charged)==120 and len(sing)==135 and set(orbit(v,g))==sing
    w=min(a for a in sing if B(a,v,g))
    assert set(orbit(v^w,g))==charged
    proof[name]=dict(singular_seed=v,partner=w,seed_to_partner=orbit(v,g)[w],charged=v^w,
        pairs_verified=256**2,commutators={})
    for a,b in product(V,repeat=2):
        assert (coc(a,b,g)^coc(b,a,g))==B(a,b,g)
    for a,b in [(1,16),(1,32)]:
        hit=B(a,b,g);c=commutator(a,b,g)
        changed=[x for x in V if grade_comm(a,b,x,g)!=x]
        assert bool(changed)==bool(hit)
        if not hit:assert c=={0:'1'}
        proof[name]['commutators'][f'{a},{b}']=dict(B=hit,word_coefficients=c,changed_grades=len(changed),first_changed=changed[0] if changed else None)
assert proof['E']['commutators']['1,16']['B']==1 and proof['U']['commutators']['1,16']['B']==0
assert proof['E']['commutators']['1,32']['B']==0 and proof['U']['commutators']['1,32']['B']==1
# Generate .obl grade commutator controls on the original native E/U port models.
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=['# Same F18 address commutator acts nontrivially in exactly one table.']
for name,g in [('E',E),('U',U)]:
    lines.append('model '+name+' { port [a0,a1,a2,a3,a4,a5,a6,a7] compare = '+arr([[B(a,b,g) for b in roots] for a in roots])+' }')
    for a,b in [(1,16),(1,32)]:
        for x in roots:
            pa=f'{name}_{a}_{b}_{x}'
            lines.append(f'{pa} = a{x.bit_length()-1}')
            for j,z in enumerate([a,b,a,b]):
                nxt=f'{pa}_{j}'
                lines.append(f'{nxt} = turn(a{z.bit_length()-1},{pa})')
                pa=nxt
            lines.append(f'read ans{name}{a}_{b}_{x} = ['+','.join(f'compare(a{i},{pa})' for i in range(8))+']')
            out=grade_comm(a,b,x,g)
            lines.append(f'prove force('+arr([0]*8)+f',0,other(ans{name}{a}_{b}_{x},'+arr([B(e,out,g) for e in roots])+'),0)')
(R/'SimultaneousControl.obl').write_text('\n'.join(lines)+'\n')
proof['native_judgments']=sum(l.startswith(('prove ','refute ')) for l in lines)
(R/'simultaneous-control.json').write_text(json.dumps(proof,indent=2)+'\n')
print(json.dumps(proof,indent=2))
