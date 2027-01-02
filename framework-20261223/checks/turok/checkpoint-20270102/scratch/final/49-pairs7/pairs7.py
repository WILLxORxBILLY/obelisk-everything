"""The other non-swap hidden block pairs of section 7y (the 1/8 pair d6^4 e7^2 / d4^4 d8^2 d10 is done).  For each pattern:
build codes (glue grown at random, every weight-4 word a block word; checked over all 2^24 words), then A8, t, t mod 48.
A pair can agree for two words only if some (A8, t) occurs in both patterns."""
import json, sys, collections, numpy as np
from concurrent.futures import ProcessPoolExecutor
from build48 import attempt
PAIRS=[('1/8',['d4']+['d6']*4+['e7']*2,['d4']*5+['d8']*2+['d10']),
       ('1/8',['d6']*5+['e7']*2,['d4']*4+['d6']+['d8']*2+['d10']),
       ('1/4',['d4']*3+['d8']+['e7']*4,['d4']+['d6']*2+['d10']*3),
       ('1/4',['d4']*2+['d8']+['e7']*4,['d6']*2+['d10']*3),
       ('1/2',['d4']*2+['e8']+['d10']*3,['d4']+['d6']*3+['d12','d14']),
       ('1/2',['d4']+['e8']+['d10']*3,['d6']*3+['d12','d14'])]
def job(a):
    pat,seed=a; B=attempt((pat,seed,400))
    if B is None: return pat,None
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    W=D[np.bitwise_count(D)==8]; t=0
    for i in range(0,len(W),2000): t+=int((np.bitwise_count(W[i:i+2000,None]&W[None])==4).sum())
    return pat,(len(W),t,B)
if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 12
    tasks=[(p,1000*i+s) for i,(c,p1,p2) in enumerate(PAIRS) for p in (p1,p2) for s in range(n)]
    out=collections.defaultdict(list)
    with ProcessPoolExecutor(4) as ex, open('pairs7.jsonl','w') as f:
        for pat,r in ex.map(job,tasks):
            if r: out['+'.join(pat)].append(r[:2]); f.write(json.dumps({'pattern':'+'.join(pat),'A8':r[0],'t':r[1],'basis':r[2]})+'\n'); f.flush()
    for c,p1,p2 in PAIRS:
        a,b='+'.join(p1),'+'.join(p2); A=out[a]; Bv=out[b]
        print('c = %s: %s (%d codes) vs %s (%d codes)'%(c,a,len(A),b,len(Bv)))
        print('   t mod 48: %s vs %s;  t mod 16: %s vs %s'%(sorted({t%48 for _,t in A}),sorted({t%48 for _,t in Bv}),sorted({t%16 for _,t in A}),sorted({t%16 for _,t in Bv})))
        print('   A8 values in both: %s; equal (A8, t): %d'%(sorted({x for x,_ in A}&{x for x,_ in Bv}),len(set(A)&set(Bv))))
