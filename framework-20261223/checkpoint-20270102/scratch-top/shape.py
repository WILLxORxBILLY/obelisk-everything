# Pre-check of step 302's shape order (framework session, own code): acts compared by the shapes of their makers' pasts only.
# Shape: a start thing is level 0 (all alike); [u, v] has shape (shape u, shape v). Shapes are ranked by first appearance.
# Key of an act: (rank of the younger maker's shape, rank of the older maker's shape); equal keys are a free choice,
# given here to an adversary that pushes one meaning's share up. Two linked pairs, start 1, 2, 4, 8, 5.
import heapq, sys
def Bf(a,b): return ((a&1)*(b>>1&1)+(a>>1&1)*(b&1)+(a>>2&1)*(b>>3&1)+(a>>3&1)*(b>>2&1))%2
N=int(sys.argv[1]); target=int(sys.argv[2]); way=sys.argv[3]
K=[1,2,4,8,5]; SH=[()]*5; rank={():0}; cnt={}
for k in K: cnt[k]=cnt.get(k,0)+1
buckets={}; keys=[]
def add_acts(j):
    for i in range(len(K)):
        if i==j: continue
        for a,b in ((i,j),(j,i)):
            if Bf(K[a],K[b]):
                ra,rb=rank[SH[a]],rank[SH[b]]; key=(max(ra,rb),min(ra,rb))
                if key not in buckets: buckets[key]=[]; heapq.heappush(keys,key)
                buckets[key].append((a,b))
done=set()
for j in range(5): 
    for i in range(j):
        for a,b in ((i,j),(j,i)):
            if Bf(K[a],K[b]):
                key=(0,0); buckets.setdefault(key,[]); buckets[key].append((a,b))
keys=[(0,0)]
dev=[]
while len(K)<N and keys:
    key=keys[0]; L=[t for t in buckets[key] if t not in done]
    if not L: heapq.heappop(keys); continue
    best=max(L,key=lambda t:((K[t[0]]^K[t[1]])==target)==(way=='up'))
    done.add(best); a,b=best; K.append(K[a]^K[b]); s=(SH[a],SH[b]); SH.append(s)
    if s not in rank: rank[s]=len(rank)
    cnt[K[-1]]=cnt.get(K[-1],0)+1; add_acts(len(K)-1)
    n=len(K); dev.append((n,max(abs(cnt.get(m,0)/n-1/15) for m in range(1,16))))
for lo,hi in ((100,400),(400,1600),(1600,N)):
    v=[d for n,d in dev if lo<n<=hi]
    if v: print(f'{way} {lo}-{hi}: largest distance of any share from 1/15: {max(v):.4f}')
