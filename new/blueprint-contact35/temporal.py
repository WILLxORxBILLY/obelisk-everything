"""Exact scheduled-contact compiler. Pure Python, including independent cut and path checks."""
from itertools import product,combinations,permutations
from collections import deque
def layout(bounds,offers):
    m=len(offers);n=len(bounds)
    assert m and all(0<=l<=h<=m for l,h in bounds)
    idx=lambda i,t:2+i*m+t
    arcs=[]
    for i,(l,h) in enumerate(bounds):
        if h<m:arcs.append((0,idx(i,h),-1))
        if l:arcs.append((idx(i,l-1),1,-1))
        for t in range(m-1):arcs.append((idx(i,t),idx(i,t+1),-1))
    for t,(i,j) in enumerate(offers):
        assert i!=j and 0<=min(i,j)<=max(i,j)<n
        arcs.extend([(idx(i,t),idx(j,t),t),(idx(j,t),idx(i,t),t)])
    return 2+n*m,arcs
def compile_flow(bounds,offers,want):
    # source=0 sink=1. Paired directed unit arcs may be cancelled at no loss.
    n,arcs=layout(bounds,offers);m=len(offers)
    cap=[(m+1 if j<0 else 1) for x,y,j in arcs]
    cost=[int(j>=0) for x,y,j in arcs]
    f=[0]*len(arcs)
    assert want>=1
    paths=[]
    def reachable():
        seen={0}
        while True:
            prev=len(seen)
            for i,(x,y,t) in enumerate(arcs):
                if x in seen and f[i]<cap[i]:seen.add(y)
                if y in seen and f[i]:seen.add(x)
            if len(seen)==prev:return seen
    def residual():
        for i,(x,y,t) in enumerate(arcs):
            if f[i]<cap[i]:yield x,y,i,1,cost[i]
            if f[i]:yield y,x,i,-1,-cost[i]
    value=0
    while value<want:
        # Bellman-Ford. Tie breaking deterministic, input order.
        dist=[n+1]*n;dist[0]=0;parent={}
        for _ in range(n-1):
            changed=False
            for u,v,i,d,w in residual():
                if dist[u]<=n and dist[u]+w<dist[v]:
                    dist[v]=dist[u]+w;parent[v]=(i,d,u);changed=True
            if not changed:break
        if 1 not in parent:break
        at=1
        while at:
            i,d,at=parent[at];f[i]+=d
        value+=1
    # Dual witness: shortest distances from an artificial all-node source.
    pi=[0]*n
    for _ in range(n-1):
        for x,y,i,d,c in residual():pi[y]=min(pi[y],pi[x]+c)
    assert all(c+pi[x]-pi[y]>=0 for x,y,i,d,c in residual())
    cut=None
    if value<want:
        seen=reachable()
        assert 1 not in seen
        cut=[next((j for j in range(m) if 2+i*m+j in seen),m) for i in range(len(bounds))]
        assert all(lo<=s<=hi for s,(lo,hi) in zip(cut,bounds))
        assert sum(report(cut,offers))==value
    left=f[:]
    for _ in range(value):
        node=0;p=[];nodes=[node]
        while node!=1:
            i=next(i for i,(x,y,t) in enumerate(arcs) if left[i] and x==node)
            left[i]-=1;x,node,t=arcs[i]
            if t>=0:p.append([t,(x-2)//m,(node-2)//m])
            nodes.append(node)
        assert len(set(nodes))==len(nodes)
        paths.append(p)
    assert not any(left)
    chosen=sorted(t for p in paths for t,i,j in p)
    assert len(chosen)==len(set(chosen))==sum(w*d for w,d in zip(cost,f))
    for p in paths:
        assert len({p[0][1]}|{j for t,i,j in p})==1+len(p)
        assert bounds[p[0][1]][1]<=p[0][0] and p[-1][0]<bounds[p[-1][2]][0]
        for (t,i,j),(u,v,w) in zip(p,p[1:]):assert u>t and j==v
    return dict(value=value,chosen=chosen,paths=paths,cut=cut,flow=f,dual=pi)
def report(s,offers):
    return [int((s[i]<=t)!=(s[j]<=t)) for t,(i,j) in enumerate(offers)]
def schedules(bounds):
    return product(*(range(lo,hi+1) for lo,hi in bounds))
def fan(k=3,reverse=False):
    E=[(0,j) for j in range(1,k+1)]+[(j,k+1) for j in range(1,k+1)]
    return [(0,0)]+[(0,2*k)]*k+[(2*k,2*k)], E[::-1] if reverse else E
def check():
    tally=0
    for E in permutations(combinations(range(4),2)):
        b=[(0,0),(0,6),(0,6),(6,6)]
        masks={sum(v<<t for t,v in enumerate(report(z,E))) for z in schedules(b)}
        for d in range(1,5):
            best=min((i.bit_count() for i in range(64) if all((i&x).bit_count()>=d for x in masks)),default=None)
            r=compile_flow(b,E,d)
            assert best==(len(r['chosen']) if r['value']==d else None)
            tally+=1
    print('K4 all 720 temporal orders, four requested distances, all 64 subsets:',tally)
    for k in (1,2,3,8,32):
        for rev in (False,True):
            b,E=fan(k,rev);r=compile_flow(b,E,k+1)
            assert r['value']==(0 if rev else k)
            print('branches',k,'backwards',rev,'guaranteed weight',r['value'],'min sensors for that weight',len(r['chosen']))
if __name__=='__main__':check()
