"""Many glue choices for both length-48 patterns.  For each finished code: a fingerprint = counts of ordered pairs of nonzero
words of weight 4 and 8, by both weights and overlap (this includes A4 and A8).  Results are appended to glue.jsonl as found."""
import numpy as np, json, sys
from concurrent.futures import ProcessPoolExecutor, as_completed
from build48 import attempt, pc
PATS={'d4^4 d8^2 d10':['d4']*4+['d8']*2+['d10'],'d6^4 e7^2':['d6']*4+['e7']*2}
def one(args):
    name,seed=args; B=attempt((PATS[name],seed,400))
    if B is None: return name,seed,None,None
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=pc(D); L=D[(w==4)|(w==8)]; lw=pc(L).astype(np.int64)
    k=(lw[:,None]*49+lw[None])*49+pc(L[:,None]&L[None]).astype(np.int64)
    u,c=np.unique(k,return_counts=True)
    fp={'%d,%d,%d'%(a//2401,(a//49)%49,a%49):int(n) for a,n in zip(u.tolist(),c.tolist())}
    return name,seed,B,fp
if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 120
    tasks=[(name,5000+s) for s in range(n) for name in PATS]
    with ProcessPoolExecutor(4) as ex, open('glue.jsonl','w') as f:
        for fu in as_completed([ex.submit(one,t) for t in tasks]):
            name,seed,B,fp=fu.result()
            f.write(json.dumps({'pattern':name,'seed':seed,'basis':B,'fp':fp})+'\n'); f.flush()
