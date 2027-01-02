"""Per weight-8 word u: N4(u) = number of weight-8 words v with |u & v| = 4.  Distribution of N4(u) mod 16, mod 3, mod 48,
over many codes of each pattern, and by the word's type (how u meets the blocks: per block, the size of u & block)."""
import json, numpy as np, collections, sys
from orbits16 import span, blocks_of
def run(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4]); A=D[w==8]
    N4=(np.bitwise_count(A[:,None]&A[None])==4).sum(1)
    order=sorted(range(len(bl)),key=lambda i:(bl[i][0],bl[i][1]))
    masks=[sum(1<<p for p in bl[i][1]) for i in order]
    typ=[tuple(sorted(zip([bl[i][0] for i in order],[bin(int(u)&m).count('1') for m in masks]))) for u in A]
    return N4.tolist(),typ
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    for pat in ('d4^4 d8^2 d10','d6^4 e7^2'):
        codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']==pat][:30]
        with ProcessPoolExecutor(4) as ex: res=list(ex.map(run,codes))
        m16=collections.Counter(x%16 for N,_ in res for x in N); m3=collections.Counter(x%3 for N,_ in res for x in N)
        print('%s: words %d; N4(u) mod 16: %s; mod 3: %s'%(pat,sum(len(N) for N,_ in res),dict(sorted(m16.items())),dict(sorted(m3.items()))))
        bytype=collections.defaultdict(collections.Counter)
        for N,T in res:
            for x,ty in zip(N,T): bytype[ty][x%16]+=1
        print('   word types: %d; types where N4 mod 16 is not constant: %d'%(len(bytype),sum(1 for c in bytype.values() if len(c)>1)))
        for ty,c in sorted(bytype.items(),key=lambda x:-sum(x[1].values()))[:6]: print('     ',ty,dict(c))
