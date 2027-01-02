"""Bucket f = 4, enumerated by cosets.  For each possible F: for each nonzero q in Z2^4 (= split kinds of d4 blocks 0 and 1),
the passing cosets F + x with x's d4 parts = q.  U = union of chosen cosets over a subspace Q of Z2^4, with the chosen
cosets closed under addition.  Shares (a) and (b) as in bucket4.py, checked mod 16 for every possible U."""
import itertools, collections
from bucket2 import admissible, add
from bucket2k import subspaces_F, lift
from bucket4 import share_a, share_b
def qparts(q): return (q&3, q>>2)          # split kind of block 0, block 1
def run(F,nblocks):
    Fs=sorted(F); Fset=set(F)
    rep=lambda x:min(add(g,x) for g in Fs)
    cos={}
    qs=range(1,4**nblocks)
    for q in qs:
        p0,p1=qparts(q) if nblocks==2 else (q,0)
        lst=set()
        for a,b,cc,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(a,b,cc,(p0,p1,0,0),s)
            if all(admissible(add(g,x)) for g in Fs): lst.add(rep(x))
        cos[q]=sorted(lst)
    seen=set(); shares=[]
    # all subspaces Q of Z2^(2*nblocks), via bases in increasing order
    def span(basis):
        out={0}
        for b in basis: out|={x^b for x in out}
        return out
    Qs=set()
    n=2*nblocks
    for k in range(0,n+1):
        for basis in itertools.combinations(range(1,2**n),k):
            sp=span(basis)
            if len(sp)==2**k: Qs.add((frozenset(sp),basis))
    done=set()
    for Q,basis in Qs:
        if (Q,len(basis)) in done: pass
        for lifts in itertools.product(*[cos[b] for b in basis]):
            elems={0:None}; ok=True; xs={}
            # build x_q for every q in Q
            xs[0]=(0,0,0,(0,0,0,0),0)
            for b,l in zip(basis,lifts):
                new={}
                for q,x in xs.items(): new[q^b]=add(x,l)
                xs.update(new)
            reps={}
            for q,x in xs.items():
                if q==0: continue
                r=rep(x)
                if r not in cos[q]: ok=False; break
                reps[q]=r
            if not ok: continue
            key=frozenset(reps.items())
            if key in seen: continue
            seen.add(key)
            U=set(Fs)
            for q,x in xs.items():
                if q: U|={add(g,x) for g in Fs}
            shares.append(share_a(U) if nblocks==2 else share_b(U))
    return shares
if __name__=='__main__':
    Fs=[[lift(g) for g in F] for F in subspaces_F()]
    ra=collections.Counter(); rb=collections.Counter()
    for F in Fs:
        for v in run(F,2): ra[v%16]+=1
        for v in run(F,1): rb[v%16]+=1
    print('(a) two d4 blocks: possible U over all F: %d; share mod 16: %s'%(sum(ra.values()),dict(ra)))
    print('(b) one d4 block, two splits: possible U over all F: %d; share mod 16: %s'%(sum(rb.values()),dict(rb)))
