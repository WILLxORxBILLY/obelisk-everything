"""Exact census. Indices are for replay. No routine uses a coordinate to choose an actor."""
from itertools import combinations,permutations
from functools import reduce,lru_cache
from operator import xor
from collections import Counter
from pathlib import Path
import json,sys
V=range(256)
C=tuple(1<<i for i in range(8))
T=(14,13,11,7,16,32,64,128)
def add(X):return reduce(xor,X,0)
def dot(x,y):return (x&y).bit_count()&1
L=[add(1<<(i^d) for i in range(8) if x>>i&1 for d in (1,2,4)) for x in V]
def b(x,y):return dot(L[x],y)
def q(x):return (x.bit_count()+sum(b(i,j) for i,j in combinations([a for a in C if x&a],2)))&1
odd={x for x in V if q(x)}
def act(cols,x):return add(v for e,v in zip(C,cols) if x&e)
def gram(F):return tuple(sum(b(v,w)<<i for i,w in enumerate(F)) for v in F)
def edges(F):return sum(z.bit_count() for z in gram(F))//2
def hits(F,x):return tuple(a for a in F if b(a,x))
def turn(a,x):return x^a if b(a,x) else x
def generates(F):
    seen=set(F);queue=list(F)
    for x in queue:
        for y in tuple(seen):
            if b(x,y) and x^y not in seen:queue.append(x^y);seen.add(x^y)
        if len(seen)==120:break
    return seen==odd
def frames(pool,F=()):
    if len(F)==8:yield F;return
    for j,a in enumerate(pool):
        if len(pool)-j<8-len(F):break
        yield from frames([v for v in pool[j+1:] if not dot(a,v)],F+(a,))
def iso(F,G):
    """All graph isomorphisms as ordered images of F, with no quotient by names."""
    def go(P,left):
        i=len(P)
        if not left:yield P;return
        for a in left:
            if all(b(a,t)==b(F[i],s) for s,t in zip(F,P)):
                yield from go(P+(a,),left-{a})
    return go((),set(G))
def cycles(A,p):
    seen=set();R=[]
    for a in A:
        if a in seen:continue
        R.append([])
        while a not in seen:seen.add(a);R[-1].append(a);a=p[A.index(a)]
    return R
def image(F,A):
    return {tuple(p[F.index(a)] for a in A) for p in iso(F,F)
            if all(p[F.index(a)] in A for a in A)}
def stats(F,x):
    A=hits(F,x)
    J=image(F,A)
    fixed=[a for a in A if all(p[i]==a for p in J for i in [A.index(a)])]
    orbits=[{p[i] for p in J} for i in range(len(A))]
    r=min(map(len,orbits),default=0)
    k=min(len(cycles(A,p)) for p in J)
    return dict(active=list(A),fixed=fixed,first=r,orders=len(J),periodic=len(J)*k)
def controller(F):
    J=sorted(image(F,F))
    p=min(J,key=lambda g:len(cycles(F,g)))
    reps=[c[0] for c in cycles(F,p)]
    m=len(reps)
    states=[(g,i) for g in J for i in range(m)]
    def prod(g,h):return tuple(g[F.index(a)] for a in h)
    pay={(g,i):g[F.index(reps[i])] for g,i in states}
    nxt={(g,i):((prod(g,p),0) if i==m-1 else (g,i+1)) for g,i in states}
    assert set(nxt.values())==set(states)
    for g,i in states:
        for h in J:
            hg=prod(h,g)
            v,j=nxt[g,i]
            assert nxt[hg,i]==(prod(h,v),j)
            assert pay[hg,i]==h[F.index(pay[g,i])]
    tours=cycles(states,tuple(nxt[s] for s in states))
    assert all({pay[u] for u in c}==set(F) for c in tours)
    return dict(size=len(states),twist=p,section=reps,tours=[[pay[u] for u in c] for c in tours])
def main():
    assert len(odd)==120 and all(L[L[x]]==x for x in V)
    assert len(list(frames([v for v in V if dot(v,v)])))==4608
    Fs=list(frames(sorted(v for v in odd if dot(v,v))))
    law=[F for F in Fs if generates(F)]
    print('Unordered orthonormal bases 4608 | charge compatible',len(Fs),'| positive closure',len(law))
    # Every full ambient symmetry takes C to such a frame with the cube Gram.
    H=[p for F in law if edges(F)==12 for p in iso(C,F)]
    assert len(set(H))==len(H)
    maps=[tuple(act(p,x) for x in V) for p in H]
    assert all(all(h[L[x]]==L[h[x]] and q(x)==q(h[x]) for x in V) for h in maps)
    print('Ambient group',len(H),'| fix common four pointwise',sum(p[4:]==C[4:] for p in H),
          '| setwise',sum(set(p[4:])==set(C[4:]) for p in H))
    def canon(F):return tuple(sorted(F))
    rest=set(law);summary=[]
    while rest:
        F=min(rest)
        orbit={canon(h[v] for v in F) for h in maps}
        assert orbit<=rest
        rest-=orbit
        summary.append((edges(F),len(orbit),len(H)//len(orbit),F))
    print('Frame orbits (edges, size, stabilizer, representative)',sorted(summary))
    pins=set(C[4:])
    assert {F for F in law if pins<=set(F)}=={C,canon(T)}
    fixed=[x for x in V if L[x]==x]
    print('Stationary',fixed,'| charge one',sorted(set(fixed)&odd))
    print('Common-frame symmetry',sum({h[a] for a in C}==set(C) and {h[a] for a in T}==set(T) for h in maps))
    for x in [23,255]:
        R=[h for h in maps if h[x]==x]
        print('Launch',x,'| ambient stabilizer',len(R),'| universally active sites',
              sorted(set.intersection(*(set(hits(F,x)) for F in law))))
    from common import check
    check(law,maps)
    out={'format':'Obelisk-Aperture-1','L':L,'fixed':fixed,'ambient':len(H),'frames':[]}
    for F in C,T:
        I=list(iso(F,F));K=controller(F)
        rows={x:stats(F,x) for x in V}
        for x in V:
            A=hits(F,x)
            assert add(A)==L[x]
            assert all(b(x,turn(v,x))==b(v,x) and b(L[v],L[x])==b(v,x) for v in F)
        print('Frame',edges(F),'| graph symmetries',len(I),'| at 23',rows[23],'| at 255',rows[255])
        print('Launches admitting fixed hit',sum(bool(y['fixed']) for y in rows.values()),
              '| nonzero stationary',sum(bool(rows[x]['fixed']) for x in fixed))
        print('Stationary types (charge, active, fixed, first, orders, periodic)',
              sorted(Counter((q(x),len(y['active']),len(y['fixed']),y['first'],y['orders'],y['periodic'])
                     for x,y in rows.items() if x and x in fixed).items()))
        print('Periodic',K['size'],'states | laps',sorted(Counter(map(len,K['tours'])).items()),'| first lap',K['tours'][0])
        out['frames'].append(dict(sites=F,gram=gram(F),edges=edges(F),autos=I,control=K,
                                  launches={x:rows[x] for x in fixed}))
    payload=json.dumps(out,separators=(',',':'))+'\n'
    path=Path('twins.json')
    if '--write' in sys.argv:path.write_text(payload)
    assert path.read_text()==payload
if __name__=='__main__':main()
