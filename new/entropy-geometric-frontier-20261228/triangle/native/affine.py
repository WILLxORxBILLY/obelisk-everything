"""Elementary fixed turn words and exact stabilizer counts in the raw frame."""
from collections import Counter
from fractions import Fraction as Q
from math import prod
from pathlib import Path
import runpy

if not __debug__:
    raise RuntimeError('enable assertions')
src=runpy.run_path(str(Path(__file__).with_name('physical.py')))
bit,raw,dual,mask,c,n=(src[k] for k in ['bit','raw','dual','mask','c','n'])

# q first, then A. The affine constant one on this boundary is leaf nine.
words=[raw(i&511,i>>9) for i in range(4096)]
probes=[mask(1<<i) for i in range(9)]+[73<<(n+j) for j in range(3)]+[512]
assert all(bit(dual(a)&x)==((i|4096)>>j&1)
           for j,a in enumerate(probes) for i,x in enumerate(words))
def ops(actors):return [(a,dual(a)) for a in actors]
def go(x,operations):
    for a,b in operations:x^=a*bit(b&x)
    return x
def shear(i,j):
    d=words[1<<i]^c
    a=probes[j]
    assert i!=j and bit(d)==0 and bit(dual(a)&d)==0
    return ops([a,a^d])
for i in range(1,12):
    for j in range(13):
        if i==j:continue
        W=shear(i,j)
        assert all(go(x,W)==words[k^((((k|4096)>>j)&1)<<i)]
                   for k,x in enumerate(words))
assert all(go(x,ops([512]))==words[k^1] for k,x in enumerate(words))
print('133 elementary permutations on all 4096 points including the sign flip')

def check(word,rank):
    idx={x:i for i,x in enumerate(words)}
    Z=Counter()
    for x in words:
        y=go(x,word)
        assert go(y,reversed(word))==x
        Z[idx[x]>>9,idx[y]>>9]+=1
    assert set(Z.values())=={512>>rank}
    # K* K is an exact averaging projection on 2^(3-rank) classes.
    K=[[Q(Z[a,b],512) for b in range(8)] for a in range(8)]
    P=[[sum(u[i]*u[j] for u in K) for j in range(8)] for i in range(8)]
    assert all(sum(P[i][k]*P[k][j] for k in range(8))==P[i][j]
               for i in range(8) for j in range(8))
    assert sum(P[i][i] for i in range(8))==8>>rank
for r in range(4):
    check(sum((shear(9+i,1+i) for i in range(r)),[]),r)
check(shear(9,1)+shear(1,9)+shear(9,1),1) # singular address block
print('Projection ranks 8,4,2,1 and address-code exchange passed')

def menu(U):
    R=Counter((i>>9,tuple(bit(u&i) for u in U),i&1) for i in range(4096))
    P=Counter()
    for (A,r,s),v in R.items():P[A,r]+=v
    assert len(set(P.values()))==1
    V=sum(Q((R[A,r,0]-R[A,r,1])**2,v*150528) for (A,r),v in P.items())
    return 286+len(P),Q(4,147)-V

for r in range(9):
    hidden=[2<<i for i in range(r)]
    assert menu(hidden)==(286+(8<<r),Q(4,147))
    assert menu(hidden+[1])==(286+(16<<r),0)
assert menu([128])==menu([129])==(302,Q(4,147))
assert menu([128,129])==(318,0)
print('Affine refinements through all ranks, masks 128 and 129 separately and jointly passed')

def GL(d):return prod((1<<d)-(1<<j) for j in range(d))
def count(d):
    return prod(Q((1<<11)-(1<<j),(1<<d)-(1<<j)) for j in range(d))*(1<<d)
orbits=[count(d) for d in range(3,12)]
G=4096*GL(11)*(1<<11)
assert all(x.denominator==1 and G%x==0 for x in orbits)
assert all(x>orbits[-1] for x in orbits[:-1]) and orbits[-1]==2048
assert G/orbits[-1]==4096*GL(11)
assert len([i for i in range(4096) if i&1 and i>>9==0])==256
print('Orbit sizes by final span dimension 3 through 11',list(map(int,orbits)))
print('Maximum bank cardinalities with hidden sign, without advance')
print('Raw affine',4096*GL(11),'fixed q',8*GL(3)*(1<<24))
