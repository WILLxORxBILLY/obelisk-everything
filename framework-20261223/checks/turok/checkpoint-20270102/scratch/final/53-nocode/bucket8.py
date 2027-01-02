"""Bucket f = 8 for codes with blocks d4^4 d8^2 d10.  Classes: (e10 in {0,1}, d8a kind 0..3, d8b kind 0..3, d4 kinds x4, free)
with d8 kinds 0 = E0, 1 = E1, 2 = X0, 3 = X1 (one place from each pair, even / odd count of second places).
(i)   one d8 block (d8a, by symmetry) of kind X in a word, all else fixed: U = F + {0, y}; share K(F, y).
(ii)  three d4 blocks (0, 1, 2 by symmetry) with factor 2 each; Q up to block permutations and split relabelings.
(iii) d4 block 0 with factor 4 and block 1 with factor 2.
Every share is checked mod 16 over every possible U."""
import itertools, collections, math, sys
from functools import lru_cache
from bucket1 import mul
from bucket2k import subspaces_F
from bucket4 import d4pair, f2
from bucket4c import echelon_subspaces
def kind_of(sub,k):            # subset (bitmask over 2k places, pairs (2i, 2i+1)) -> kind or None
    a=[(sub>>(2*i))&1 for i in range(k)]; b=[(sub>>(2*i+1))&1 for i in range(k)]
    if all(x==y for x,y in zip(a,b)): return sum(a)%2
    if all(x!=y for x,y in zip(a,b)): return 2+sum(b)%2
    return None
@lru_cache(None)
def djoint(k,ka,kb):
    mem=collections.defaultdict(list)
    for s in range(1<<(2*k)):
        kd=kind_of(s,k)
        if kd is not None: mem[kd].append(s)
    out=collections.Counter()
    for x in mem[ka]:
        for y in mem[kb]: out[(bin(x).count('1'),bin(y).count('1'),bin(x&y).count('1'))]+=1
    return dict(out)
@lru_cache(None)
def dsingle(k,kd):
    out=collections.Counter()
    for s in range(1<<(2*k)):
        if kind_of(s,k)==kd: out[bin(s).count('1')]+=1
    return dict(out)
@lru_cache(None)
def c(g,h):
    p=collections.Counter({(0,0,0):1})
    p=mul(p,djoint(5,g[0],h[0])); p=mul(p,djoint(4,g[1],h[1])); p=mul(p,djoint(4,g[2],h[2]))
    for a,b in zip(g[3],h[3]): p=mul(p,d4pair(a,b))
    sg,sh=g[4],h[4]; key=(bin(sg).count('1'),bin(sh).count('1'),bin(sg&sh).count('1'))
    return sum(v for (x,y,z),v in p.items() if (x+key[0],y+key[1],z+key[2])==(8,8,4))
@lru_cache(None)
def adm(g):
    poly=collections.Counter({0:1})
    def m1(p,q):
        o=collections.Counter()
        for a,u in p.items():
            for b,v in q.items(): o[a+b]+=u*v
        return o
    poly=m1(poly,dsingle(5,g[0])); poly=m1(poly,dsingle(4,g[1])); poly=m1(poly,dsingle(4,g[2]))
    for d in g[3]: poly=m1(poly,{0:1,4:1} if d==0 else {2:2})
    ws=[w+bin(g[4]).count('1') for w in poly]
    if any(w%4 for w in ws): return False
    return g==(0,0,0,(0,0,0,0),0) or min(ws)>=8
def add(x,y): return (x[0]^y[0],x[1]^y[1],x[2]^y[2],tuple(a^b for a,b in zip(x[3],y[3])),x[4]^y[4])
ZERO=(0,0,0,(0,0,0,0),0)
FS=[[(g[0],g[1],g[2],(0,0,0,0),g[3]) for g in F] for F in subspaces_F()]
def case_i():
    res=collections.Counter()
    for F in FS:
        rep=lambda x:min(add(g,x) for g in F); seen=set()
        for e10,kb,ka,s in itertools.product((0,1),(0,1),(2,3),range(64)):
            y=(e10,ka,kb,(0,0,0,0),s)
            if not all(adm(add(g,y)) for g in F): continue
            r=rep(y)
            if r in seen: continue
            seen.add(r)
            K=sum(c(g,add(h,y))+c(add(g,y),h)+c(add(g,y),add(h,y)) for g in F for h in F); res[K%16]+=1
    return res
def subspace_reps(nb):
    """subspaces of Z2^(2 nb) up to block permutations and split relabelings (GL(2,2) per block)"""
    perms3=list(itertools.permutations([1,2,3]))
    def act(v,bp,sp):
        parts=[(v>>(2*j))&3 for j in range(nb)]
        new=[0]*nb
        for j in range(nb): new[bp[j]]=0 if parts[j]==0 else sp[j][parts[j]-1]
        return sum(p<<(2*j) for j,p in enumerate(new))
    G=[(bp,sp) for bp in itertools.permutations(range(nb)) for sp in itertools.product(perms3,repeat=nb)]
    reps=[]; seen=set()
    for basis in echelon_subspaces(2*nb):
        sp={0}
        for b in basis: sp|={x^b for x in sp}
        key=tuple(sorted(sp))
        if key in seen: continue
        orb={tuple(sorted(act(v,bp,s) for v in sp)) for bp,s in G}
        seen|=orb; reps.append(basis)
    return reps
def enum_U(F,nb,cond,bases):
    rep=lambda x:min(add(g,x) for g in F)
    parts=lambda q:tuple(((q>>(2*j))&3) if j<nb else 0 for j in range(4))
    cos={}
    for q in range(1,4**nb):
        lst=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if all(adm(add(g,x)) for g in F): lst.add(rep(x))
        cos[q]=sorted(lst)
    Bc={}
    def B(r1,r2):
        k=(r1,r2)
        if k not in Bc: Bc[k]=sum(c(add(g,r1),add(h,r2)) for g in F for h in F)
        return Bc[k]
    out=collections.Counter(); n=0
    for basis in bases:
        if any(not cos[b] for b in basis): continue
        for lifts in itertools.product(*[cos[b] for b in basis]):
            xs={0:ZERO}
            for b,l in zip(basis,lifts): xs.update({q^b:add(x,l) for q,x in list(xs.items())})
            reps={q:(rep(x) if q else ZERO) for q,x in xs.items()}
            if any(reps[q] not in cos[q] for q in reps if q): continue
            v=sum(B(reps[q1],reps[q2]) for q1 in reps for q2 in reps if cond(parts(q1),parts(q2)))
            out[v%16]+=1; n+=1
    return out
def f4(a,b): return a!=0 and b!=0 and a!=b
if __name__=='__main__':
    which=sys.argv[1] if len(sys.argv)>1 else 'all'
    if which in ('i','all'): print('(i) one d8 block of kind X: shares mod 16: %s'%dict(case_i()),flush=True)
    if which in ('iii','all'):
        tot=collections.Counter(); bases=echelon_subspaces(4)
        for F in FS: tot.update(enum_U(F,2,lambda p,q:f4(p[0],q[0]) and f2(p[1],q[1]),bases))
        print('(iii) d4 factor 4 and factor 2: possible U %d; shares mod 16: %s'%(sum(tot.values()),dict(tot)),flush=True)
    if which in ('ii','all'):
        reps=subspace_reps(3); print('(ii) subspaces of Z2^6 up to symmetry: %d (all: %d)'%(len(reps),len(echelon_subspaces(6))),flush=True)
        tot=collections.Counter()
        for F in FS: tot.update(enum_U(F,3,lambda p,q:f2(p[0],q[0]) and f2(p[1],q[1]) and f2(p[2],q[2]),reps))
        print('(ii) three d4 blocks, factor 2 each: possible U (up to symmetry) %d; shares mod 16: %s'%(sum(tot.values()),dict(tot)),flush=True)
