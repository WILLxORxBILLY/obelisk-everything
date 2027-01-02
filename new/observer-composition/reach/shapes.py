"""Algebraic candidates, no assumed accessibility. Isomorphisms from the pinned walk module."""
import sys,os
from pathlib import Path
from contextlib import chdir
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'encounter'))
with chdir(root.parent/'encounter'):
    from walk import *
E,U=BANKS.values()
hit=step
change=act
isos=maps
def positive(M):return [(i,j) for i,j in OFFERS if M[i]>>j&1]
def move(p,e):return p[e[0]],p[e[1]]
def show(e):return str(e[0])+str(e[1])
def graph():
    V=[];lookup=defaultdict(list)
    @lru_cache(None)
    def idx(M):
        bins=lookup[shape(M)]
        for i in bins:
            p=next(isos(M,V[i]),None)
            if p is not None:return i,p
        i=len(V);V.append(M);bins.append(i)
        return i,tuple(R)
    idx(gram(E))
    orbits=[];each=[];syms=[]
    for n,M in enumerate(V):
        sym=list(isos(M,M));syms.append(sym)
        out={};each.append(out)
        for e in positive(M):
            if e in out:continue
            sets=sorted(set(move(p,e) for p in sym));k=len(orbits)
            v,p=idx(change(M,*e))
            orbits.append([n,sets,v,move(p,e)])
            out.update({a:k for a in sets})
    reverse=[each[z][t] for n,d,z,t in orbits]
    for k,(a,opts,b,t) in enumerate(orbits):
        m=reverse[k]
        assert reverse[m]==k and orbits[m][2]==a
        assert len(syms[a])*len(orbits[m][1])==len(syms[b])*len(opts)
        for e in opts:
            j,p=idx(change(V[a],*e))
            assert j==b and each[b][move(p,e)]==m
    assert len(V)==1242 and len(orbits)==sum(len(set(L.values()))for L in each)
    return V,syms,idx,orbits,each,reverse
V,A,idx,O,P,rev=graph()
roots=[idx(gram(a))[0] for a in [E,U]]
good=[i for i,(u,S,v,e) in enumerate(O) if u!=v and len(O[rev[i]][1])==1]
D=[[] for _ in V];I=[[] for _ in V]
for k in good:
    u,_,v,_=O[k];D[u].append(k);I[v].append(k)
def span(start,ban=None,omit=None):
    q=list(start);d={k:0 for k in q}
    for n in q:
        for k in D[n]:
            if k==omit:continue
            b=O[k][2]
            if b!=ban and b not in d:d[b]=d[n]+1;q.append(b)
    return d
def info():
    print('roots',roots,'shapes',len(V),'marked orbits',len(O),'recoverable incoming arcs',len(good))
    for u in roots:
        print(u,'out',[(k,O[k][:1],O[k][2],len(O[k][1]),len(O[rev[k]][1]))for k in sorted(set(P[u].values()))])
        for k in D[u]:
            n=O[k][2];print('after',n,'aut',len(A[n]),'positive',len(P[n]),'choices',[(j,O[j][2],len(O[j][1]),show(O[j][1][0])) for j in D[n]])
    for start in [[roots[0]],[roots[1]],roots]:
        d=span(start)
        print(start,len(d),sorted(Counter(d.values()).items()),Counter(len(A[x]) for x in d),sum(len(D[x]) for x in d))
if __name__=='__main__':info()
