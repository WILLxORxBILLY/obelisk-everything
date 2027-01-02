"""Stage 2 for the new length-48 pair (match48.json): the word-only parts of three vectors, by length pattern, compared at
4 random points mod p.  Also the same for the twins (a known pair that agrees) and for the 7z pair (pair48.json, which
differs for two weight-8 words) as controls."""
import numpy as np, json, random, time
from gf import *
def reduce_rows(c):
    piv=[]
    for x in map(int,c):
        for q in piv: x=min(x,x^q)
        if x: piv.append(x)
    return piv
def run(B1,B2,N,label,k=4,seed=17):
    t0=time.time(); W1,W2=words(B1,N),words(B2,N); C1,C2=triple_classes(W1),triple_classes(W2)
    rnd=random.Random(seed); diff=set(); allk=set()
    for _ in range(k):
        pt=tuple(rnd.randrange(2,p-1) for _ in range(3)); a,b=tables(C1,N,pt),tables(C2,N,pt)
        for key in set(a)|set(b):
            allk.add(key)
            if a.get(key,0)!=b.get(key,0): diff.add(key)
    print('%s: words of weight 4 and 8: %d and %d; overlap classes of word triples: %d and %d; same class counts: %s'%(label,len(W1),len(W2),len(C1),len(C2),C1==C2))
    print('   length patterns (lengths^2 of the three vectors): %d; patterns where the word-only part differs: %s  (%.0f s)'%(len(allk),sorted(diff) if diff else 'none',time.time()-t0),flush=True)
    return diff
if __name__=='__main__':
    M=json.load(open('match48.json')); ks=sorted(M)
    d=run(M['d4^4 d8^2 d10'],M['d6^4 e7^2'],48,'new pair (886, t=63120)')
    from check16 import codes
    tw=list(codes.values())
    run(*[[int(x) for x in reduce_rows(c)] for c in tw],16,'control: the twins E8+E8 and D16+ (known to agree)')
    P=json.load(open('pair48.json')); kp=sorted(P)
    run(P[kp[0]],P[kp[1]],48,'control: the 7z pair (differs for two weight-8 words)',k=1)
    run(M['d4^4 d8^2 d10'],M['d6^4 e7^2'],48,'new pair again, 4 fresh points',seed=99)
