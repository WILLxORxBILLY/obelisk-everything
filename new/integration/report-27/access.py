"""Exact common-effect tests using signed Pauli labels rather than state samples."""
from itertools import product
import json
site=lambda i:i if i<73 else 0
def datafirst(b,a,mask):
    state=[(b,j) for j in range(73)]
    for k in range(7):
        if k==0:state=[state[site(j)]for j in range(128)] # virtual aliasing only
        h=len(state)//2
        i=(a>>(6-k))&1
        state=state[h*i:h*i+h]
        assert len(state)==2**(6-k)
    return state[0],(-1)**mask.bit_count()
def programfirst(b,a,mask):
    prefix=0
    for i in range(7):prefix=prefix*2+((a>>(6-i))&1)
    program=(b,site(prefix))
    past=None
    for j in range(73):
        if program and program[1]==j:
            past=(program[0],j)
            program=None
    sign=1
    for j in range(39):sign*=1-2*((mask>>j)&1)
    return past,sign
s=set();cases=0
for b,a in product(range(2),range(128)):
    s.add((b,site(a)))
    for mask in [0]+[1<<j for j in range(39)]+[(1<<39)-1]:
        assert datafirst(b,a,mask)==programfirst(b,a,mask)==((b,site(a)),(-1)**mask.bit_count())
        cases+=1
assert len(s)==146
A=[2**k for k in range(74)]+[2**73]+[2**(2**k)for k in reversed(range(7))]+[2]*38+[1]
B=[2**k for k in range(8)]+[146]+[2*(73-k)+2 for k in range(1,74)]+[2]*38+[1]
assert len(A)==len(B)==121 and max(A)==2**73 and max(B)==146
print(json.dumps(dict(data=list(map(str,A)),program=B,programs=len(s),trials=cases),sort_keys=True))
