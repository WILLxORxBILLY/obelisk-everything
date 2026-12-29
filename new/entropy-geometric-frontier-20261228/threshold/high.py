"""Exact integer double description on the remaining no-singleton orbits."""
from pathlib import Path
import runpy
from math import gcd
from itertools import product
from collections import Counter
if not __debug__:raise RuntimeError('Use assertions')
root=Path(__file__).resolve().parent
p=runpy.run_path(str(root/'shapes.py'))
V,gl,orbits,names,signs,model,rows,dot=map(p.get,'V gl orbits names signs model rows dot'.split())
u=runpy.run_path(str(root/'unions.py'))
mask,rank,Y,linear=u['mask'],u['p']['rank'],u['p']['Y'],u['p']['linear']

def norm(r):
 g=gcd(*r)
 assert g
 return tuple(x//g for x in r)
def val(a,b):return sum(map(int.__mul__,a,b))
def rays(F,n):
    # Triangularly extract a simplicial subset of inequalities and its positive dual rays.
    residual=[]
    basis=[]
    nulls=[tuple(int(i==j) for j in range(n)) for i in range(n)]
    for f in F:
        u=next((a for a in nulls if val(a,f)),None)
        if not u:residual.append(f);continue
        nulls.remove(u)
        if val(u,f)<0:u=tuple(-x for x in u)
        d=val(u,f)
        def eliminate(w):
            c=val(w,f)
            return norm([x*d-y*c for x,y in zip(w,u)])
        nulls=[eliminate(w) for w in nulls]
        basis=[eliminate(w) for w in basis]+[u]
    assert len(basis)==n
    # Active inequality incidence bitset at each ray.
    allbits=(1<<n)-1
    R=[(v,allbits^(1<<i)) for i,v in enumerate(basis)]
    for step,f in enumerate(residual):
        pos=[];neg=[];new=[]
        for v,a in R:
            x=val(v,f)
            if x>0:pos.append((v,a,x));new.append((v,a))
            if x<0:neg.append((v,a,-x))
            if x==0:new.append((v,a|1<<(n+step)))
        # Edges of the old cone cross the new facet.
        occ=[0]*(n+step)
        for j,(_,a) in enumerate(R):
            m=a
            while m:
                l=m&-m
                occ[l.bit_length()-1]|=1<<j
                m-=l
        for u,a,d in pos:
            for v,b,e in neg:
                c=a&b
                if c.bit_count()<n-2:continue
                m=c;common=(1<<len(R))-1
                while m:
                    l=m&-m
                    common&=occ[l.bit_length()-1]
                    m-=l
                if common.bit_count()==2:
                    w=norm([e*x+d*y for x,y in zip(u,v)])
                    new.append((w,c|1<<(n+step)))
        R=new
    return [v for v,a in R]

def high(H):
    m,D=model(H)
    cells=rows(D,m)
    forms=list(dict.fromkeys(f for row in cells for f in row if any(f)))
    V=rays(forms,m+1)
    kept=[]
    for v in V:
        assert v[0]>0 and min(val(f,v) for f in forms)>=0
        if any(abs(x)>=v[0] for x in v[1:]):continue
        M=[val(f,v) for row in cells for f in row]
        if sum(y>0 for y in M)<=27:kept.append(M)
    return len(V),kept

def survivors(verbose=False):
    # All normalized representative laws in sixty-fourths.
    C=Counter()
    for i,(F,n) in enumerate(orbits(27)):
        for h in signs(F):
            m,A=high(h)
            if verbose:print(i,names(F),n,model(h)[0],m,len(A))
            for M in A:
                assert sum(M)%64==0 and all(v%(sum(M)//64)==0 for v in M)
                M=[v//(sum(M)//64) for v in M]
                law={(s,t^Y[s]):a for (s,t),a in zip(product(V,repeat=2),M) if a}
                assert sum(law.values())==64 and rank(u['freqs'](mask(law)))==len(law)
                C[len(law)]+=1
                if len(law)==26:
                    assert Counter(law.values())=={2:20,4:6}
                    assert F==tuple(1<<(s^1) for s in V)
                    yield law
                else:
                    assert set(law.values())=={4}
                    assert mask(law) in u['build']()
    assert C=={16:1,26:32}

def large(verbose=False):
    # Seven parallel matchings.  For each, move the representative by one
    # linear coordinate change, then vary all alternating affine shifts.
    T=list(survivors(verbose))
    seen={}
    for d in range(1,8):
        g=next(g for g in gl() if g[1]==d)
        h=[next(z for z in V if all(dot(g[s],z)==dot(s,t) for s in V)) for t in V]
        for a,b,c in product(range(2),repeat=3):
            for v in V:
                k=[v^linear(a,b,c,i) for i in V]
                for L in T:
                    law={(g[s],h[t^k[s]]):n for (s,t),n in L.items()}
                    assert law==seen.setdefault(mask(law),law)
    assert len(seen)==1792
    return seen

def profile(L):
    return tuple(sum(n*(-1)**(t>>2) for (r,t),n in L.items() if r==s) for s in range(4))

if __name__=='__main__':
    print('id, pattern, orbit size, dimension, final rays, surviving')
    A=large(True)
    for L in A.values():
        for a,b in product(V,repeat=2):
            if not dot(a,b):
                assert sum(n*(-1)**(dot(a,s)^dot(b,t)) for (s,t),n in L.items())==64*int(a==b==0)
    print('26-point vertices',len(A))
    print('absolute profiles in eighths',Counter(tuple(sorted(map(abs,profile(L)))) for L in A.values()))
    C=Counter()
    small=u['build']()
    for x in A:
        for y in small:
            if (x|y).bit_count()<=27:C[y.bit_count(),(x|y).bit_count()]+=1
        for y in A:
            if y>x and (x|y).bit_count()<=27:C[26,(x|y).bit_count()]+=1
    print('pairs including 26-point vertex through 27',C)
    assert C=={(16,27):10752}
    # The 26-point vertices and their admissible mixtures add no new
    # profiles by 27. Check their relative signs, then exhibit cheaper
    # or equally cheap substitute supports.
    from math import prod
    pairs=Counter()
    for x,L in A.items():
        f=profile(L)
        for y,g in small.items():
            if (x|y).bit_count()>27:continue
            if not any(g):
                assert sorted(map(abs,f))==[0,0,4,4]
                pairs['zero']+=1
            else:
                assert prod(g)==81 and all(abs(t)==3 for t in g)
                p=sorted(a*b for a,b in zip(f,g))
                assert p in ([0,0,12,12],[24]*4)
                pairs[tuple(p)]+=1
    print('possible pairs by aligned profile',pairs)
    blocks={}
    for mask0,g in small.items():
        blocks.setdefault(u['fmt'](g),[]).append(mask0)
    for tags,bound in [(('0000','++-+','+++-'),22),(('++++','++-+','+++-','---+'),27)]:
        from functools import reduce
        witness=next(B for B in product(*(blocks[t] for t in tags))
                     if reduce(int.__or__,B).bit_count()<=bound)
        print(tags,'union at most',bound,witness)
