# signed amounts: both orders of a pair done together keep the start's signed amounts (CHAIN step 73); single ordered acts do not.
# So can two starts meet in SIGNED amounts? yes with single acts (levelling again), never if both orders go together and the signed starts differ.
import random
def mul(p,q): return (p[0]^q[0],p[1]^q[1],p[2]^q[2]^(p[1]&q[0]))   # words (x,z,minus)
def B(p,q): return (p[0]&q[1])^(p[1]&q[0])
from collections import Counter
W=[(x,z,m) for x,z in ((1,0),(0,1),(1,1)) for m in (0,1)]
def lev(start,K):
    c=Counter(start); used=Counter(); acts=0
    def pairs(w): return sum(c[u]*c[v] for u in W for v in W if B(u,v) and mul(u,v)==w)
    while any(c[w]!=K for w in W):
        can=[w for w in W if c[w]<K and pairs(w)>used[w]]
        if not can: return None
        w=min(can,key=lambda s:c[s]); c[w]+=1; used[w]+=1; acts+=1
    return acts
X,Z=(1,0,0),(0,1,0)
for K in (1,2,3,5): print('signed, single acts: level',K,'from {x,y}:',lev([X,Z],K),' from {x,x,y}:',lev([X,X,Z],K))
def both(start,n,seed):
    r=random.Random(seed); it=list(start); done=set()
    for _ in range(n):
        P=[(i,j) for i in range(len(it)) for j in range(i) if B(it[i],it[j]) and (i,j) not in done]
        i,j=r.choice(P); done.add((i,j)); it+= [mul(it[i],it[j]),mul(it[j],it[i])]
    net={m:sum((-1)**w[2] for w in it if w[:2]==m) for m in ((1,0),(0,1),(1,1))}; un=Counter(w[:2] for w in it); return net,{m:un[m]%2 for m in net}
print('both orders together, 40 comparisons, net signed and parity of plain amounts:',[both([X,Z],40,s) for s in (1,2)],[both([X,X,Z],40,s) for s in (1,2)])
