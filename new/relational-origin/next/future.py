"""Future-sensitive refinement and the minimal recurrence hypotheses on a finite pending graph."""
from guards import *
def colors(keys):
    ids={}
    return [ids.setdefault(k,len(ids))for k in keys]
def refine_future(seed,edges):
    layers=[colors(seed)]
    while True:
        P=layers[-1]
        Q=colors([(p,tuple((r,None if u is None else P[u])for r,u in E)) for p,E in zip(P,edges)])
        if P==Q:return layers
        layers.append(Q)

def future():
    b=pair(8)
    # Two copies of the actual E circuit. In one copy 64 is denied at (103,71).
    # The index here encodes held operands. No round variable is supplied to the controller.
    square=[(7,39),(39,103),(103,71),(71,7)]
    P=square*2
    E=bank(8)[1]; graphdata=[]
    for i,(x,y)in enumerate(P):
        t=i//4;active=[u for u in E if b[u][x] and b[u][y] and b[35][x^y^u]]
        assert len(active)==1
        v=active[0]
        denied=bool(t and (x,y)==(103,71))
        graphdata.append([('denied',None) if denied else ('served',4*t+square.index((y,y^v)))])
    labels=[(b[35][x],b[35][y])for x,y in P]
    legal=[(label,edge[0][0])for label,edge in zip(labels,graphdata)]
    A=refine_future(labels,graphdata);B=refine_future(legal,graphdata)
    assert [len(set(r))for r in A]==[4,5,6,7,8] and A[1:]==B
    print('permission now optional',A,'readable now',B)
    # Explicit minimum equal-rank discrepancy for a marked resident claim
    for n in (2,4):
        F=list(frames(n));X=[1,(1<<n)-2]
        J=[((1<<n)-1)^(1<<i)for i in range(n)]
        choices=[[v for v in f if dot(apply(J,v),X[1])] for f in F]
        assert len(set(parity(sig(v,X)for v in f)for f in F))==1
        assert list(map(len,choices))==([1]if n==2 else [1,3])
        print('rank',n,'same scalar futures, positive resident options',choices)
    return dict(pairs=P,labels=labels,layers=A,edges=graphdata)

def masks_for(n,edges):
    reach=[1<<i for i in range(n)]
    for i,j,a in edges:reach[i]|=1<<j
    for k in range(n):
        for i in range(n):
            if reach[i]>>k&1:reach[i]|=reach[k]
    possible={0} # if stopping is allowed
    for v in range(n):
        if not (reach[0]>>v&1):continue
        S={i for i in range(n)if reach[v]>>i&1 and reach[i]>>v&1}
        w=0
        for i,j,a in edges:
            if i in S and j in S:w|=a
        possible.add(w)
    return sorted(v for v in possible if not any(v!=u and v&u==v for u in possible))

def progress(m,M):
    P=range(1<<m)
    safe=[z for z in P if all(z&~d for d in M)]
    return safe,[v for v in safe if not any(w!=v and v&w==w for w in safe)]
def run():
    # Different enabled activities may be trapped separately even when all contacts are genuine.
    labs=['stop only','competing activity','exclusive loops','switchable loops','two overlapping loops']
    graphs=[(1,[]),(1,[(0,0,1)]),(3,[(0,1,1),(0,2,2),(1,1,1),(2,2,2)]),
       (2,[(0,1,1),(1,0,2)]),(3,[(0,1,1),(0,2,2),(1,1,3),(2,2,6)])]
    R=[]
    for name,(n,e)in zip(labs,graphs):
        m=3 if n==3 and e[-1][-1]==6 else 2
        T=masks_for(n,e);S,L=progress(m,T)
        print(name,'maximal threats',T,'accepted',S,'minimal conjunctions',L)
        R.append(dict(name=name,n=n,edges=e,m=m,maximal=T,safe=S,minimal=L))
    # All nonempty antichains of maximal recurring supports on up to four labels.
    for m in range(1,5):
        N=1<<m
        count=0
        for f in range(1,1<<N):
            M=[i for i in range(N) if f>>i&1]
            if any(i!=j and i&j==i for i in M for j in M):continue
            count+=1
            S,L=progress(m,M)
            assert all((v in S)==any(v&j==j for j in L)for v in range(N))
            assert all((v in S)==all(v&(N-1-z) for z in M)for v in range(N))
            assert all(all(i&~j for j in M if i!=j)for i in M)
        assert count==[2,5,19,167][m-1]
        print(m,'labels',count,'nonempty antichains')
    save('future.json',json.dumps(dict(contracts=R,future=future()),indent=1)+'\n')
if __name__=='__main__':run()
