"""Check  t = (Q' - L - 24 s6 - 48 A8) / 8  with L = sum_p n_p^2, Q' = sum_{p != q} n_pq^2 (ordered), s6 = ordered pairs of
weight-8 words sharing 6 places.  Then n_p mod 16 and n_pq mod 8 by place type, over codes of the first pattern."""
import json, numpy as np, collections
from orbits16 import span, blocks_of
def ptype(bl):
    typ=['free']*48; pid={}
    for name,places,pairs in bl:
        for p in places: typ[p]=name
        if pairs:
            for a,b in pairs: pid[a]=pid[b]=(a,b)
        else: 
            for p in places: pid[p]=tuple(places)
    return typ,pid
def run(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4]); A=D[w==8]; A8=len(A)
    M=np.array([[(int(u)>>p)&1 for p in range(48)] for u in A],dtype=np.int64)    # A8 x 48
    n=M.sum(0); N=M.T@M                                                               # N[p,q] = n_pq
    O=np.bitwise_count(A[:,None]&A[None]); t=int((O==4).sum()); s6=int((O==6).sum())
    L=int((n**2).sum()); Qp=int((N**2).sum()-(np.diag(N)**2).sum())
    ok=(Qp-L-24*s6-48*A8)==8*t
    typ,pid=ptype(bl); blk={}
    for name,places,pairs in bl:
        for p in places: blk[p]=tuple(places)
    np_mod=collections.Counter((typ[p],int(n[p])%16) for p in range(48))
    pq=collections.Counter()
    for p in range(48):
        for q in range(48):
            if p==q: continue
            if typ[p]=='free' or typ[q]=='free': k=('free-'+('free' if typ[p]==typ[q]=='free' else 'block'))
            elif pid.get(p)==pid.get(q): k=typ[p]+' same pair'
            elif blk[p]==blk[q]: k=typ[p]+' same block'
            else: k='different blocks'
            pq[(k,int(N[p,q])%8)]+=1
    return ok,A8,s6,t,np_mod,pq
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:30]
    with ProcessPoolExecutor(4) as ex: res=list(ex.map(run,codes))
    print('identity holds: %d of %d codes'%(sum(r[0] for r in res),len(res)))
    print('A8 mod 16: %s; s6 mod 16: %s'%(sorted({r[1]%16 for r in res}),sorted({r[2]%16 for r in res})))
    tot=collections.Counter(); [tot.update(r[4]) for r in res]
    by=collections.defaultdict(set)
    for (ty,m),c in tot.items(): by[ty].add(m)
    print('n_p mod 16 by place type: %s'%{k:sorted(v) for k,v in by.items()})
    tq=collections.Counter(); [tq.update(r[5]) for r in res]; byq=collections.defaultdict(set)
    for (k,m),c in tq.items(): byq[k].add(m)
    print('n_pq mod 8 by pair type: %s'%{k:sorted(v) for k,v in byq.items()})
