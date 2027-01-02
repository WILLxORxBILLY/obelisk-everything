"""t = 6 x (number of triangles {u, v, u + v} of weight-8 words with pairwise overlap 4), in any binary linear code.
Check: count triangles directly (unordered sets of three words, each pair sharing 4 places, the three summing to 0) and
compare with t / 6, on real codes of both patterns and on random codes of lengths 24 to 48."""
import json, numpy as np
from rand3 import span, start, turn, tcount
import random
def tri(W):
    idx={int(x):i for i,x in enumerate(W)}; n=0
    for i in range(len(W)):
        O=np.bitwise_count(W[i]&W)==4
        for j in np.nonzero(O)[0]:
            if j<=i: continue
            k=idx.get(int(W[i]^W[j]))
            if k is not None and k>j: n+=1
    return n
ok=0; tot=0
rows=[json.loads(l) for l in open('fps.jsonl')]
for r in rows[::10]:
    D=span(r['basis']); W=D[np.bitwise_count(D)==8]; t=tcount(W); T=tri(W); tot+=1; ok+=(t==6*T)
print('real codes (both patterns): %d; t = 6 x triangles in all: %s'%(tot,ok==tot))
ok=0; tot=0
for n in (24,32,40,48):
    for s in range(3):
        rng=random.Random(7*n+s); B=start(n)
        for _ in range(60):
            while True:
                u=rng.getrandbits(n)
                if bin(u).count('1')%4==2: break
            B=turn(B,u)
        D=span(B); W=D[np.bitwise_count(D)==8]; t=tcount(W); T=tri(W); tot+=1; ok+=(t==6*T)
print('random codes, lengths 24 to 48: %d; t = 6 x triangles in all: %s'%(tot,ok==tot))
