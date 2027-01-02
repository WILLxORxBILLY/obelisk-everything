"""Fourteen free binary axes. Synthesize a common 15-word pencil on seven bits."""
from bridge import run,save,write
from itertools import combinations
import numpy as np
from collections import Counter
from functools import reduce
from operator import xor
def q(g):
    w=g.bit_count()
    return w*(w+1)//2%2
B=lambda a,b:q(a)^q(b)^q(a^b)
def split(W):
    if len(W)==1:return []
    x=next(x for x in W if x and not q(x))
    y=next(y for y in W if not q(y) and B(x,y))
    return [(x,y)]+split([z for z in W if B(x,z)==B(y,z)==0])
basis=split(range(1<<14))
assert len(basis)==7
def label(x):
    return tuple(sum(B(x,p[k])<<j for j,p in enumerate(basis)) for k in (1,0))
P=[label(x)for x in [0]+[1<<i for i in range(14)]+[16383]]
assert reduce(xor,[x for x,y in P])==reduce(xor,[y for x,y in P])==0
def mat(x,z):
    A=np.zeros((128,128),dtype=np.int16)
    for i in range(128):A[i^x,i]=(-1)**(i&z).bit_count()
    return A
G=[mat(*p)for p in P]
H=G[0]
src=['model RealRecovery { case 1 }']
def word(x):return 'word("'+''.join(x[i] for i in range(7))+'")'
for j,(x,z)in enumerate(P):
    a=word(['IX'[x>>i&1]for i in range(7)])
    b=word(['IZ'[z>>i&1]for i in range(7)])
    src.append(f'word r{j} = enact({a},{b})')
    if j:
        assert np.array_equal(G[j].T,-G[j])and np.array_equal(G[j]@G[j],-H)
        src+= [f'read square{j} = [enact(enact(r{j},r{j}),"sign")]',f'prove force([0],0,square{j},1)']
for x,y in combinations(range(1,16),2):
    assert np.array_equal(G[x]@G[y],-G[y]@G[x])
    name=f'c{x}_{y}'
    src+=[f'word {name} = enact(enact(r{x},r{y}),enact(r{x},"inv"),enact(r{y},"inv"))',f'read s{name} = [enact({name},"sign")]',f'prove force([0],0,s{name},1)']
src='\n'.join(src)+'\n';save('Recovery.obl',src)
out,receipt=run('RealRecovery',src)
assert len(receipt['isolated'])==3
# All actual bit columns of all signed matrices. Pair products are orthogonal
# because of the disjoint additional labels, regardless of gamma phase collisions.
for j,(x,z) in enumerate(P):
    w=out['values'][f'r{j}']
    assert int(w['x'][::-1],2)==x and int(w['z'][::-1],2)==z and w['phase']==0,(j,w,x,z)
# Search for a second system with disjoint pair differences by real transvections.
from random import Random
rng=Random(31)
def D(f):return {x^y for x,y in combinations(f,2)}
A=[0]+[1<<i for i in range(14)]+[16383]
odd=[i for i in range(16384)if q(i)]
for attempt in range(1000):
    Y=A.copy();acts=rng.choices(odd,k=30)
    for a in acts:Y=[x^(a*B(x,a)) for x in Y]
    if not D(A)&D(Y):break
assert len({x^y for x in A for y in Y})==256
P2=[label(x)for x in Y]
assert all(q(x) and (a&b).bit_count()%2 for x,(a,b)in zip(Y[1:],P2[1:]))
assert all(B(a,b)for a,b in combinations(Y[1:],2))
counts=[]
for T in range(1,9):
    for k in range(1,T+1):
        Q=128*16**((k-1)//2)
        M=16**(T-k)
        assert M*Q**2==16**T*(1024 if k%2 else 64)
        counts.append([T,k,Q,M])
print('Real gamma columns, orthogonal products',len(P),len(P)*len(P2),'transvection trial',attempt+1)
write('clifford',dict(P=P,P2=P2,turns=acts,basis=basis,pairs=counts,ledger=receipt))
