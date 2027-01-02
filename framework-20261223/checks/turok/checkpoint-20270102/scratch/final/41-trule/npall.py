"""n_p mod 4 (weight-8 words through each place) for both patterns, and t mod 16 and mod 3."""
import json, numpy as np, collections
from orbits16 import span, blocks_of
def run(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4]); A=D[w==8]
    n=[int(((A>>np.uint64(p))&np.uint64(1)).sum()) for p in range(48)]
    typ=['free']*48
    for name,places,_ in bl:
        for p in places: typ[p]=name
    t=int((np.bitwise_count(A[:,None]&A[None])==4).sum())
    return collections.Counter((typ[p],n[p]%4) for p in range(48)),t
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    for pat in ('d4^4 d8^2 d10','d6^4 e7^2'):
        codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']==pat]
        with ProcessPoolExecutor(4) as ex: res=list(ex.map(run,codes))
        by=collections.defaultdict(set)
        for c,_ in res:
            for (ty,m) in c: by[ty].add(m)
        print('%-15s codes %d; n_p mod 4 by place type: %s; t mod 16: %s; t mod 3: %s'%(pat,len(res),{k:sorted(v) for k,v in by.items()},sorted({t%16 for _,t in res}),sorted({t%3 for _,t in res})))
