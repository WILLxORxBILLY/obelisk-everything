"""Every code of the first pattern in hand (all448.json): pairs (u, v) of weight-8 words sharing 4 places, by orbit size f
under the swap group (section 7ai).  Is each bucket f = 1, 2, 4, 8 a multiple of 16?  Is the f = 1 bucket always 12,336,
and does it consist only of pairs inside T?"""
import json, collections, numpy as np
from split import run
from orbits16 import span, blocks_of
def inT(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4])
    T=np.zeros(1,np.uint64)
    for name,places,pairs in bl:
        if name=='d4': gens=[sum(1<<p for p in places)]
        else: gens=[(1<<pairs[0][0])|(1<<pairs[0][1])|(1<<pairs[i][0])|(1<<pairs[i][1]) for i in range(1,len(pairs))]
        for g in gens: T=np.concatenate([T,T^np.uint64(g)])
    W=T[np.bitwise_count(T)==8]; return int((np.bitwise_count(W[:,None]&W[None])==4).sum())
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    res=json.load(open('all448.json')); codes=[r[3] for r in res if r[0]=='d4^4 d8^2 d10']
    with ProcessPoolExecutor(4) as ex: out=list(ex.map(run,codes,chunksize=16))
    bad=collections.Counter(); f1=collections.Counter()
    for t,byf,_ in out:
        for f in (1,2,4,8):
            if byf.get(f,0)%16: bad[f]+=1
        f1[byf.get(1,0)]+=1
    print('codes: %d; t multiple of 16 in all: %s'%(len(out),all(t%16==0 for t,_,_ in out)))
    print('buckets f = 1, 2, 4, 8 that are not a multiple of 16: %s'%(dict(bad) or 'none'))
    print('f = 1 bucket values: %s;  pairs inside T (from the blocks alone): %d'%(dict(f1),inT(codes[0])))
