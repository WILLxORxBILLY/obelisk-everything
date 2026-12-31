"""Check an explicit 252-state local code without relying on the matching search."""
from pathlib import Path
from itertools import product
from collections import Counter
import json
V=range(256)
def Q(x):return (x&(x>>4)).bit_count()&1
def B(a,x):return ((a&(x>>4))^((a>>4)&x)).bit_count()&1
def T(a,x):return x^(a*B(a,x))
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a>=64:a^=67
    return z
M=sorted(tuple(map(int,l.split())) for l in Path("pairs.txt").read_text().splitlines())
A={x^y for x,y in M}
assert A=={77,142,79,34,21,168,124}
assert len(M)==126 and len(set(v for e in M for v in e))==252
assert all(0<u<v<256 and B(u,v) and Q(u^v) for u,v in M)
assert all(Q(T(a,x))==Q(x) for a,x in product(A,V))
H=[0]
for a in A:
    if a not in H:H+=[x^a for x in H]
free=set(V)-set(v for e in M for v in e)
assert free=={x for x in V if all(not B(a,x) for a in A)}=={0,21,140,153}
assert len(H)==64 and not any(all(B(w,a) for a in A) for w in V)
assert len([x for x in V if Q(x)])==120
assert {sum(B(w,x)*Q(x) for x in V) for w in V if w}=={56,64}
# Pair the sorted quotient labels at 63 places of separation.
M.sort(key=lambda p:(p[0]^p[1])>>4)
assert max(Counter((x^y)>>4 for x,y in M).values())<=63
panel=[];record={};read={};rule={}
for i,(e,f) in enumerate(zip(M,M[63:]),1):
    def orient(x,y):
        return [x,x^y,T(x^y,x)]
    z,w=next((x,y) for x in e for y in f if B(64,x)!=B(64,y))
    bank=sorted([orient(z,sum(e)-z),orient(w,sum(f)-w)],key=lambda o:B(64,o[0]))
    panel.append(bank)
    for b,(p,a,q) in enumerate(bank):
        assert B(64,p)==b and B(a,p)==B(a,q)==1 and T(a,q)==p
        y=a>>4;r=y+16*mul(i,y)
        assert p not in read and q not in read and r not in record and y
        read[p]=[i,b,0];read[q]=[i,b,1];record[r]=[i,b];rule[p]=a
assert len(rule)==126 and len(read)==252 and len(record)==126
for i,bank in enumerate(panel,1):
    for b,(p,a,q) in enumerate(bank):
        assert p in rule and q not in rule and rule[p]==a
        assert read[T(a,q)]==[i,b,0] and read[T(a,p)]==[i,b,1]
        y=(p^q)>>4
        assert record[y+16*mul(i,y)]==[i,b]
assert all(k%2==0 for k in Counter(rule.values()).values())
print('7 actors',sorted(A),'rank 6 | unused',sorted(free))
print('126 matched edges | 252 disjoint local states | 126 different sparse receipts')
print('Actor multiplicities',sorted(Counter(rule.values()).items()))
print('Countermodel at site 1. Flipping twice restores',panel[0][0][0],'under',panel[0][0][1])
Path('panel.json').write_text(json.dumps(panel,separators=(',',':'))+'\n')
