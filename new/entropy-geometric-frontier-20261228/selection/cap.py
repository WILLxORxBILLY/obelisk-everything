"""Exact relaxation and sharp lift on the original twelve signs.
No solver, stochastic search, or numerical tolerances."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb
from pathlib import Path
import contextlib,io,runpy
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent

# One visible negative triple. The z-minus count is 1+2j.
zcounts=(3,19,33,9)
total=(3,9,28,60,90,118,108,60,27,9)
def possible(d):
    # d is the label multiplicity at each z word.
    # R_j is the sum of the three pair products of the hidden signs.
    for first in range(2*zcounts[0]+1):
        r=4*first-d*zcounts[0]
        choices=[]
        for j,a in enumerate(zcounts):
            cells=[]
            for b in range(a+1):
                for c in range(a+1):
                    # b and c are extreme hidden weights 0 and 3, respectively.
                    if 4*(b+c)-d*a!=(-1)**j*comb(3,j)*r:continue
                    if d in (2,6) and b!=c:continue
                    row=(b,d*a//2-2*b+c,d*a//2+b-2*c,c)
                    if min(row)<0 or max(row[1:3])>3*a:continue
                    assert sum(row)==d*a and sum(n*(3-2*h) for h,n in enumerate(row))==0
                    cells.append(row)
            choices.append(cells)
        for rows in product(*choices):
            if sum((4*j-7)*(b-c) for j,(b,_,_,c) in enumerate(rows))!=0: continue
            bins=[0]*10
            for j,row in enumerate(rows):
                for h,k in enumerate(row):bins[2*j+h]+=k
            assert sum(bins)==64*d
            yield tuple(bins)

def maximum(bins):
    # Per size, at most the smaller number of cells can change in each direction.
    x=Counter(h for row in bins for h in row[::2] if h)
    y=Counter(h for row in bins for h in row[1::2] if h)
    return sum(2*t*h for h,t in (x&y).items())

def bound():
    opts={d:set(possible(d)) for d in (2,4,6,8)}
    assert opts[8]=={total}
    print("Possible single-label histograms in relaxation", {d:len(v) for d,v in opts.items()})
    best=0
    for partition in ((8,),(2,6),(4,4),(2,2,4),(2,2,2,2)):
        n=0
        peak=0
        for first in product(*(opts[d] for d in partition[:-1])):
            last=tuple(total[i]-sum(y[i] for y in first) for i in range(10))
            if last not in opts[partition[-1]]:continue
            n+=1
            peak=max(peak,maximum(first+(last,)))
        best=max(best,peak)
        print("multiplicities",partition,"ordered candidates",n,"upper bound",peak)
    assert best==494
    return best

# Explicit one-bit code, indexed in lexicographic order on the three
# normalized z triples. +,- read hidden triple product, P,N a pair product.
# Signs +,P select no complement and -,N select complement.
codes=(
    '+------+--++-+++-+-++-+-+--++----++-++------+++--+-+--+++++-----',
    'PN-+NP+-++-+-+++NP+-PN-+-++++-+++++-++++---+--+++++-+-+-++-+++--')
assert all(len(c)==64 for c in codes)
def view(x):
    return tuple((x & (73<<j)).bit_count()%2 for j in range(3))
def slot(z):
    assert z in [0,3,5,6]
    return (0,3,5,6).index(z)
def label(x):
    # Reflect all signs if necessary. Move the lone odd group to the front.
    if sum(view(x))>1:x^=4095
    t=view(x)
    ix=0
    for j in sorted(range(3),key=lambda j:-t[j]):
        bits=sum(((x>>(j+3*h))&1)<<h for h in range(3))
        ix=ix*4+slot(bits^(7*t[j]))
    c=codes[sum(t)][ix]
    return ((x>>9)&(3 if c in 'PN' else 7)).bit_count()%2 ^ int(c in '-N')

def checks():
    with contextlib.redirect_stdout(io.StringIO()):
        src=runpy.run_path(str(root.parent/'intrinsic'/'packet'/'check.py'))
    assert all(view(w)==src['view'](w) for w in range(4096))
    probes=[w for w in range(4096) if w.bit_count() in (1,2,4)]
    assert len(probes)==573
    atoms=defaultdict(list)
    classes=defaultdict(list)
    idof={}
    for x in range(4096):
        t=view(x)
        a=label(x)
        j=x.bit_count()
        atoms[t,a,j].append(x)
        classes[t,a].append(x)
        idof[x]=(t,a,j)
    assert len(classes)==16
    for B in classes.values():
        assert len(B)==256
        for u in probes:assert sum((-1)**((w&u).bit_count()) for w in B)==0
    print("Checks on all 16 labelled classes",len(probes)*len(classes))
    # Pair same-size atoms of different parities, always within the same v.
    # Lift by matching their ordered raw words. Unused atoms stay fixed.
    perm=list(range(4096))
    for v in product([0,1],repeat=3):
        pools=defaultdict(lambda:[[],[]])
        for k,B in sorted(atoms.items()):
            if k[0]==v:pools[len(B)][k[2]%2].append(B)
        for left,right in pools.values():
            for a,b in zip(left,right):
                for x,y in zip(a,b,strict=True):perm[x],perm[y]=y,x
        bins=[tuple(len(atoms.get((v,l,j),())) for j in range(sum(v),sum(v)+10)) for l in (0,1)]
        count=sum((x.bit_count()^perm[x].bit_count())&1 for x in perm if view(x)==v)
        assert count==maximum(bins)==(512 if sum(v) in (0,3) else 494)
        print('v',''.join(map(str,v)),'pivots',count,'slices',*bins)
    assert sorted(perm)==list(range(4096))
    for x,y in enumerate(perm):
        assert perm[y]==x and view(x)==view(y)
    assert all(len({idof[perm[x]] for x in B})==1 for B in atoms.values())
    n=sum((x.bit_count()^y.bit_count())&1 for x,y in enumerate(perm))
    print("Pivots",n,"rate",F(n,4096),"miss",4096-n)
    assert n==3988
    return perm,atoms

if __name__=='__main__':
    assert 2*512+6*bound()==3988
    checks()
    print('PASS')
