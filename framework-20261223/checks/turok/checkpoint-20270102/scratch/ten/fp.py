"""Stage-2 fingerprint of a code: the word-only three-vector tables (8 length patterns) at K fixed random points mod p."""
import numpy as np, random, time
from gf import *
K=12; rnd=random.Random(2026); PTS=[tuple(rnd.randrange(2,p-1) for _ in range(3)) for _ in range(K)]
PAT=sorted({(a,b,c) for a in (2,4) for b in (2,4) for c in (2,4)})
def fingerprint(B,N=48):
    C=triple_classes(words(B,N)); out=[]
    for pt in PTS:
        t=tables(C,N,pt); out+=[t.get(k,0) for k in PAT]
    return out
if __name__=='__main__':
    import json; M=json.load(open('match48.json')); t0=time.time(); f=fingerprint(M['d4^4 d8^2 d10']); print('one code: %.1f s, %d numbers'%(time.time()-t0,len(f)))
