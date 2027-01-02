# Independent check of step 294's one-pair curve: first come, first served (framework session).
import heapq
K=[1,2]; n3=0; hist={}
heap=[]; done=set()
def push_new(j):
    for i in range(j):
        for (a,b) in ((i,j),(j,i)):
            if K[a]!=K[b]: heapq.heappush(heap,(max(a,b),min(a,b),a!=min(a,b),a,b))
push_new(1)
while len(K)<5084 and heap:
    _,_,_,a,b=heapq.heappop(heap)
    K.append(K[a]^K[b]); n3+=K[-1]==3; hist[len(K)]=n3/len(K); push_new(len(K)-1)
for lo,hi in ((12,92),(92,5084)):
    v=[hist[t] for t in range(lo+1,hi+1) if t in hist]
    print(f'{lo} to {hi} things: share of x + y from {min(v):.3f} to {max(v):.3f}; at {hi}: {hist[hi]:.4f}')
