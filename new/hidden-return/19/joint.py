"""Charge the actual phase carried with the physical signal and the clean query."""
from live import *
def calc(keys):
    # Enumerate with the physical words, not lookup transitions.
    ops=[(g,g[::-1]),(a,a[::-1])]
    Dinv=[orbit(x,D)[-1] for x in (1,2,4,8,16,32)]
    assert all(lin(Dinv,lin(D,x))==x for x in C)
    def step(p,L,M):
        z,y=p
        return word(L,z),lin(M,y)
    components=[]
    pending=set(C)
    while pending:
        x=min(pending)
        q=[(x,x)];seen=set(q)
        for p in q:
            for L,Linv in [ops[j] for j in keys]:
                v=step(p,L,D)
                assert step(v,Linv,Dinv)==p
                if v not in seen:seen.add(v);q.append(v)
        origins=[z for z,y in q if y==z]
        assert set(origins)<=pending
        pending-=set(origins)
        components.append((sorted(q),origins))
    assert sum(len(i) for i,_ in components)==(1300 if len(keys)>1 else 436)
    # Independent tagged BFS distinguishes an original index from the index within an entrance.
    def patch(now):
        bill=Counter()
        for q,origins in components:
            price=(sum if now else max)(C[i] for i in origins)
            for p in q:bill[p]=price
        paths=[]
        rr=Counter()
        for j,x in enumerate(X):
            paths.append((x,x,j if now else rr[x]));rr[x]+=1
        counted=set(paths)
        for z,y,i in paths:
            for e in keys:
                s=(*step((z,y),ops[e][0],D),i)
                if s not in counted: counted.add(s);paths.append(s)
        assert Counter((z,y) for z,y,i in counted)==bill
        def peak(dec):
            d=Counter()
            for (z,y),n in bill.items():d[dec(z,y)]+=n
            return max(d.values())
        labels=[peak(lambda z,y:r['labels'][y]) for r in records[:-1]]
        return dict(total=len(paths),overZ=peak(lambda z,y:z),overPair=max(bill.values()),
                    private=labels,best=[i+1 for i,k in enumerate(labels) if k==min(labels)])
    return dict(orbits=len(components),onReturn=patch(False),immediate=patch(True))
if __name__=='__main__':
    d={name:calc(k) for name,k in [('G',[0]),('A',[1]),('both',[0,1])]}
    for name,v in d.items():print(name,v)
    save('joint',d)

def full(h,K):
    w=2160;W=1+3*(2*((7**(7+h)-1)//6)-720)
    weights=[W*w**j for j in range(K)]+[w**K]
    def peak(n):
        return max(sum(weights[j::n]) for j in range(n))
    ready=Counter({(x,x):C[x] for x in C})
    zCosts=Counter();pairCosts=Counter()
    for j in range(K+1):
        nxt=Counter()
        for (z,y),cost in ready.items():
            v=cost*(W if j<K else 1)
            zCosts[z]+=v;pairCosts[z,y]+=v
            for op in (G,G,A):nxt[lin(op,z),lin(D,y)]+=720*cost
        ready=nxt
    N=sum(weights)
    assert sum(pairCosts.values())==sum(zCosts.values())==512*N
    assert max(zCosts.values())==max(14*N,15*peak(2))==15*peak(2)
    assert max(pairCosts.values())==max(14*N,15*peak(8))==15*peak(8)
    return dict(n=str(N),h=h,k=K,overZ=str(max(zCosts.values())),overPair=str(max(pairCosts.values())))
if __name__=='__main__':
    assert sorted((len(orbit(x,A)),len(orbit(x,D))) for x in C if C[x]==15)==[(2,8)]*2+[(4,4)]*2+[(8,8)]*6
    assert C[0]==14 and C[3]+C[48]==5 and C[21]==15
    assert len(orbit(21,A))==2 and len(orbit(21,D))==8
    costs=[full(h,k) for h in range(6) for k in range(1,9)]
    print('Exact phase plus history, prices at slack 3',costs[26])
    save('full',costs)
