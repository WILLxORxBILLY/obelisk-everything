"""Exact peak within a specified reversible checkpoint discipline."""
from lower import *
import numpy as np,heapq
from parallel import execute,columns,codes
from audit import records
N=len(G)
last=[-1]*N
for j,(_,a,b) in enumerate(G):
    for x in [a,b]:
        if x>=65:last[x-65]=j
for name,x in O.items():
    if name.startswith(('out','valid')):last[x-65]=N
last=np.array(last,dtype=np.int32)
def feasible(B):
    # Prefix cost K[i] = fewest retained checkpoint wires. All remain allocated.
    K=np.full(N+1,N+1,dtype=np.int32);K[0]=0
    slots=np.arange(N+1,dtype=np.int32)+B
    P=[-1]*(N+1)
    for j in range(1,N+1):
        l=max(0,j-B)
        a=K[l:j]
        valid=a+j<=slots[l:j]
        if not valid.any():return None
        c=(last[l:j][::-1]>=j).cumsum(dtype=np.int32)[::-1]+a
        c[~valid]=N+1
        k=int(c.argmin());P[j]=k+l;K[j]=c[k]
    R=[N]
    while R[-1]:R.append(P[R[-1]])
    return R[::-1],int(K[N])
def minimum():
    lo,hi=0,6000
    assert feasible(hi)
    while hi-lo>1:
        b=(lo+hi)//2
        if feasible(b):hi=b
        else:lo=b
    return hi,*feasible(hi)
def compiler(pins,start):
    free=list(range(start,start+B))
    v=[None,None]+pins
    w=[]
    for i,j in zip(R,R[1:]):
        undo=[];release=[]
        for k in range(i,j):
            x=heapq.heappop(free)
            prod,a,b=G[k]
            assert v[b] is not None and (v[a] is not None or a==1)
            gates=[(x,v[a],v[b])] if prod else [(x,v[b]),(x,v[a]) if a!=1 else (x,)]
            w+=gates
            v.append(x)
            if last[k]<j:
                undo+=gates;release.append(x)
        w+=inv(undo)
        for x in release:heapq.heappush(free,x)
        for k in range(i,j):
            if last[k]<j:v[k+65]=None
    assert len(free)==B-K
    return w,{s:v[x] for s,x in O.items() if s.startswith(('out','valid'))}
def program():
    global B,K,R
    d=json.loads((HERE/'space.json').read_text())
    B,R,K=d['width'],d['cuts'],d['retained']
    return build('edge',compiler,B)
if __name__=='__main__':
    B,R,K=minimum()
    assert feasible(B-1) is None
    n,st=build('edge',compiler,B)
    w=[op for _,l in st for op in l]
    assert n==B+130
    assert all(0<=target(t)<n and target(t) not in c and all(0<=j<n for j in c) for t,*c in w)
    X,Y=records()
    pairs=[]
    for x,y in zip(X,Y):
        if (x>>62)!=int((x>>56&63)==0):continue
        p=x%(1<<62)
        pairs.append((p,p if y is None else y['code']+((y['actor'] if x>>62 else 0)<<56)+(1<<62)))
    I,Z=zip(*pairs)
    a=execute(w,columns(I,62),n,len(I))
    assert not any(a[63:]) and codes(a[:63],len(I))==list(Z)
    q=count(w)
    data=dict(width=B,slots=n,retained=K,cuts=R,sha=digest(w),narrow=q,fast=count(w,FAST),checked=len(I),
        adjacentTurns=q['turns']+84*sum(map(move,w)))
    print('optimal interval schedule',data,flush=True)
    (HERE/'space.json').write_text(json.dumps(data,indent=2)+'\n')
