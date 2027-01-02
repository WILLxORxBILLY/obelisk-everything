"""Exhaustive classification, fast.  Classes as integers: 2 bits per d block (kind, XOR law) and 1 bit per free place.
A code = subspace of dimension (glue dim)/2 containing the all-ones class g1, all of whose nonzero classes pass the weight
tests.  Depth-first search with candidate sets: cand(S) = {v not in S : v ^ x passes for all x in S}, smallest vector of each
coset of S only, and a visited set; so each subspace is reached once.  Then A8 and t per code from block counts."""
import itertools, collections, sys, time
from classify import setup, single, joint
def enc(P,g):
    ks=P[0]; v=0
    for i,kd in enumerate(g[0]): v|=kd<<(2*i)
    return v|(g[1]<<(2*len(ks)))
def dec(P,v):
    ks=P[0]; return (tuple((v>>(2*i))&3 for i in range(len(ks))),v>>(2*len(ks)))
def classify(pattern,nf,g1t,log=print):
    P=setup(pattern,nf); ks=P[0]; dim=2*len(ks)+nf; half=dim//2
    allv=range(1,1<<dim); sing={}
    for v in allv: sing[v]=single(P,dec(P,v))
    adm={v for v in allv if all(w%4==0 for w in sing[v]) and min(sing[v])>=8}
    g1=enc(P,g1t); assert g1 in adm
    codes=[]; seen=set(); t0=time.time()
    def dfs(S,cand,depth):
        if depth==half: codes.append(S); return
        for v in sorted(cand):
            if v!=min(v^x for x in S): continue          # smallest vector of its coset of S
            T=S|frozenset(x^v for x in S)
            if T in seen: continue
            seen.add(T)
            nc={w for w in cand if w not in T and all((w^x) in adm for x in T)}
            dfs(T,nc,depth+1)
    S0=frozenset({0,g1}); cand0={v for v in adm if v not in S0 and (v^g1) in adm}
    dfs(S0,cand0,1)
    log('   search: %d codes, %d subspaces visited, %.0f s'%(len(codes),len(seen),time.time()-t0))
    jc={}
    res=[]
    for C in codes:
        A8=sum(sing[v].get(8,0) for v in C if v)+single(P,dec(P,0)).get(8,0)     # the zero class T counts too
        t=0
        for g in C:
            for h in C:
                k=(g,h)
                if k not in jc: jc[k]=joint(P,dec(P,g),dec(P,h))
                t+=jc[k]
        res.append((A8,t))
    return dim,len(adm),len(codes),res
if __name__=='__main__':
    pats={'d4^2 e8 d10^3':(['d4','d4','e8','d10','d10','d10'],2,((0,0,1,1,1),3)),'d4 d6^3 d12 d14':(['d4','d6','d6','d6','d12','d14'],0,((0,1,1,1,0,1),0))}
    out={}
    for name,(pat,nf,g1) in pats.items():
        dim,na,nc,res=classify(pat,nf,g1)
        c=collections.Counter(res); out[name]=c
        print('%-18s glue dimension %d; passing classes %d; possible codes %d; (A8, t): %s'%(name,dim,na,nc,dict(c)),flush=True)
    a,b=out.values()
    print('(A8, t) in both patterns: %s'%sorted(set(a)&set(b)))
