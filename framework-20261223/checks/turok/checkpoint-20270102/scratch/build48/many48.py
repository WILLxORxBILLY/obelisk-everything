"""Many codes for each pattern (new random glue each time); record each code's number of weight-8 words (A8).
A common A8 for the two patterns would give a pair with equal weight counts (length 48: A4 and A8 fix all weight counts)."""
import numpy as np, json, collections, time
from concurrent.futures import ProcessPoolExecutor
from build48 import attempt, pc
def one(args):
    pat,seed=args; B=attempt((pat,seed,400))
    if B is None: return None
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=pc(D); return int((w==8).sum()),int((w==4).sum()),B
if __name__=='__main__':
    pats={'d4^4 d8^2 d10':['d4']*4+['d8']*2+['d10'],'d6^4 e7^2':['d6']*4+['e7']*2}; res={}
    with ProcessPoolExecutor(4) as ex:
        jobs={name:list(ex.map(one,[(pat,1000+s) for s in range(24)])) for name,pat in pats.items()}
    for name,r in jobs.items():
        ok=[x for x in r if x]; res[name]=ok
        print('%-15s built %d of 24; A4 always 26: %s; A8 values: %s'%(name,len(ok),all(x[1]==26 for x in ok),sorted(collections.Counter(x[0] for x in ok).items())))
    common=set(x[0] for x in res['d4^4 d8^2 d10'])&set(x[0] for x in res['d6^4 e7^2'])
    print('A8 values found for both patterns: %s'%sorted(common))
    if common:
        a=min(common); json.dump({'d4^4 d8^2 d10':next(x[2] for x in res['d4^4 d8^2 d10'] if x[0]==a),'d6^4 e7^2':next(x[2] for x in res['d6^4 e7^2'] if x[0]==a)},open('pair48.json','w'))
