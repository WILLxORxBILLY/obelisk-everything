"""Compare the peer's actual edge table by rooted labelled isomorphism."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from joint import *
stats,code,F,R=compile0()
seq={};table={};changed=0
for row in open('blueprint.tsv').read().splitlines()[1:]:
    i,g,c,q,loc,j,size,parent,l,h,s=map(int,row.split())
    u=seq[parent]+str(l) if i else ''
    assert i not in seq and (g,c) not in table
    seq[i]=u;table[g,c]=code[u];changed+=int((g,c)!=code[u])
    assert grade(u)==g and s==(sum(a>b for t,a in enumerate(u) for b in u[t+1:] if '4' not in (a,b))%2)
    if i:assert h==(l!=4) and R[code[u]]==(code[seq[parent]],l)
assert len(table)==len(set(table.values()))==231
print('PASS Blueprint 24 conjugacy, 231 vertices, 230 labelled edges, changed addresses',changed)
# For the restricted X,W fault family, no other actor errors.
for P,d,w in product([0,1],repeat=3):
    relation=P^d^w
    temporal=P^d
    assert (P^temporal,relation^temporal)==(d,w)
# Neither arbitrary series nor repeated readback of a pure word separates
# implementations with three independent silent realization choices.
worlds=list(product([0,1],repeat=3))
for mask0 in range(8):
    partition={tuple(w[i] for i in range(3) if mask0>>i&1)for w in worlds}
    assert len(partition)==1<<mask0.bit_count()
tables=list(product([0,1],repeat=4))
injective=[f for f in tables if all(f[a]!=f[2+a]for a in [0,1])]
equivariant=[f for f in tables if all(f[2*(x^u)+(y^v)]==f[2*x+y]^u^v for x,y,u,v in tables)]
assert len(injective)==4 and len(equivariant)==2
print('PASS restricted X,W decoder, eight realization flags, 4/16 injective, 2/16 covariant')
