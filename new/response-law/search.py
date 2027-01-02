"""Independent circuit search over pairs of supplied configurations."""
from study import *
def spaces(G):
    L={frozenset([0])}
    for x in G:L.update([A|frozenset(x^y for y in A)for A in L if x not in A])
    return L
def exact(M,X,Y):
    # Use actual grades in both banks. State is a span containing every available pair.
    r=M.r;mask=(1<<r)-1
    SX,SY=span(X),span(Y)
    S=frozenset(u|(v<<r) for u,v in zip(SX,SY))
    total=frozenset(u|(v<<r)for u in set(SX) for v in set(SY))
    keys={x:min(x^y for y in S)for x in total}
    Q=set(keys.values())
    costs={S:0};front=[S]
    for space in front:
        if space==total:continue
        for a in space:
            for b in space:
                z=M.T(a&mask,b&mask)|(M.T(a>>r,b>>r)<<r)
                if z in space:continue
                nxt=space|frozenset(z^u for u in space)
                if nxt not in costs:costs[nxt]=costs[space]+1;front.append(nxt)
    for space,d in costs.items():assert len(space)==len(S)<<d
    # Predict all possible shared-output demands using the quotient theorem.
    rows=[M.read(x,X)^M.read(y,Y)for x,y in zip(X,Y)]
    visible={keys[v<<r]for v,c in zip(SY,span(rows)) if c}
    if visible: assert total in costs
    else:assert len(costs)==1
    assert Q=={keys[v<<r] for v in SY}
    attainable=[({keys[u] for u in W},costs[W])for W in costs]
    hist=collections.Counter()
    for L in spaces(sorted(Q)):
        t=len(L).bit_length()-1
        predicted=0 if t==0 else -1 if not visible else t+int(not L&visible)
        measured=min((d for W,d in attainable if L<=W),default=-1)
        assert predicted==measured,(X,Y,L,predicted,measured)
        hist[t,measured]+=1
    # Which individual output pairs are attainable from each old grade?
    grid=[[min((i for W,i in costs.items() if u|(v<<r) in W),default=-1)
           for v in sorted(set(SY))]for u in sorted(set(SX))]
    return hist,dict(xs=sorted(set(SX)),ys=sorted(set(SY)),grid=grid,states=len(costs))
def sweep(M,n,thin):
    counts=collections.Counter(); reps={}
    for X in it.product(M.V,repeat=n):
        G=tuple(M.read(x,X)for x in X)
        kernel=tuple(i for i,u in enumerate(span(X)) if not u)
        reps.setdefault((G,kernel)if thin else X,X)
    for X,Y in it.product(reps.values(),repeat=2):
        h,_=exact(M,X,Y)
        counts+=h
    print('Rank',M.r,'tuple length',n,'ordered configuration pairs',len(reps)**2,'output subspaces',sum(counts.values()),'by (dimension, cost)',sorted(counts.items()))
if __name__=='__main__':
    sweep(small,3,False)
    sweep(four,3,True)
    tables=[exact(small if t['r']==2 else four,t['X'],t['Y'])[1]for t in demos()]
    assert tables[2]['grid'][0][1]==2
    save('costs',tables)
