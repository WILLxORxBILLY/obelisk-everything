# First come, first served on two linked pairs, all 120 orders of the five start things (framework session check).
import heapq, itertools
def Bf(a,b): return ((a&1)*(b>>1&1)+(a>>1&1)*(b&1)+(a>>2&1)*(b>>3&1)+(a>>3&1)*(b>>2&1))%2
def run(start, N):
    K=list(start); cnt={}; hist={}
    for k in K: cnt[k]=cnt.get(k,0)+1
    heap=[]
    def push(j):
        for i in range(j):
            for a,b in ((i,j),(j,i)):
                if Bf(K[a],K[b]): heapq.heappush(heap,(max(a,b),min(a,b),a!=min(a,b),a,b))
    for j in range(1,len(K)): push(j)
    while len(K)<N and heap:
        _,_,_,a,b=heapq.heappop(heap); K.append(K[a]^K[b]); cnt[K[-1]]=cnt.get(K[-1],0)+1; push(len(K)-1)
        hist[len(K)]=dict(cnt)
    return hist
base=(1,2,4,8,5); H=[run(p,85) for p in itertools.permutations(base)]
for t in (13,85):
    S={tuple(sorted(h[t].items())) for h in H}
    print(f'at {t} things: {len(S)} distinct count vector(s) over the 120 orders')
md=0
for t in range(14,85):
    for m in range(1,16):
        v=[h[t].get(m,0)/t for h in H]; md=max(md,max(v)-min(v))
print(f'inside the round 13 to 85: largest difference of one share between two orders {md:.3f}')
