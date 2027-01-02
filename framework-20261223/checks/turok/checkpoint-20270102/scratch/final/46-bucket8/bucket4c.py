"""Bucket f = 4, fast.  As bucket4b.py, with one echelon basis per subspace Q of split kinds, coset-pair sums
B(r, r') = sum over g in F + r, h in F + r' of c(g, h) precomputed, and shares summed over coset pairs (q, q') that meet the
condition:  (a) blocks 0 and 1 each give factor 2;  (b) block 0 gives factor 4."""
import itertools, collections
from functools import lru_cache
from bucket2 import admissible as _adm, add
from bucket2k import subspaces_F, lift
from bucket4 import c, f2
adm=lru_cache(None)(_adm)
def echelon_subspaces(n):
    """all subspaces of Z2^n, each with its reduced echelon basis"""
    out=[]
    for k in range(n+1):
        for basis in itertools.combinations(range(1,2**n),k):
            piv=[b.bit_length()-1 for b in basis]
            if len(set(piv))<k: continue
            if any(b>>p&1 for i,b in enumerate(basis) for j,p in enumerate(piv) if j!=i): continue
            out.append(basis)
    return out
def run(F,nb):
    Fs=sorted(F); rep=lambda x:min(add(g,x) for g in Fs)
    parts=lambda q:((q&3,q>>2,0,0) if nb==2 else (q,0,0,0))
    cos={}
    for q in range(1,4**nb):
        lst=set()
        for a,b,cc,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(a,b,cc,parts(q),s)
            if all(adm(add(g,x)) for g in Fs): lst.add(rep(x))
        cos[q]=sorted(lst)
    Bc={}
    def B(r1,r2):
        k=(r1,r2)
        if k not in Bc: Bc[k]=sum(c(add(g,r1),add(h,r2)) for g in Fs for h in Fs)
        return Bc[k]
    zero=(0,0,0,(0,0,0,0),0)
    def cond(q1,q2):
        p1,p2=parts(q1),parts(q2)
        if nb==2: return f2(p1[0],p2[0]) and f2(p1[1],p2[1])
        return p1[0] and p2[0] and p1[0]!=p2[0]
    shares=[]; nsub=0
    for basis in echelon_subspaces(2*nb):
        for lifts in itertools.product(*[cos[b] for b in basis]):
            xs={0:zero}
            for b,l in zip(basis,lifts):
                xs.update({q^b:add(x,l) for q,x in list(xs.items())})
            reps={q:(rep(x) if q else zero) for q,x in xs.items()}
            if any(reps[q] not in cos[q] for q in reps if q): continue
            nsub+=1
            shares.append(sum(B(reps[q1],reps[q2]) for q1 in reps for q2 in reps if cond(q1,q2)))
    return shares
if __name__=='__main__':
    import time; t0=time.time()
    Fs=[[lift(g) for g in F] for F in subspaces_F()]
    ra=collections.Counter(); rb=collections.Counter()
    for F in Fs:
        for v in run(F,2): ra[v%16]+=1
        for v in run(F,1): rb[v%16]+=1
    print('(a) two d4 blocks, factor 2 each: possible U over all F: %d; share mod 16: %s'%(sum(ra.values()),dict(ra)))
    print('(b) one d4 block, factor 4: possible U over all F: %d; share mod 16: %s'%(sum(rb.values()),dict(rb)))
