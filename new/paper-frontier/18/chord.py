"""Witness the all-ones correction via routing unused labels once through a chord."""
import networkx as nx,itertools,json
from random import Random
def route(T,a,b,keep=False):
    n=len(T);assert n%2==0
    d=[dict(nx.single_source_shortest_path_length(T,j)) for j in [a,b]]
    A=sorted(T,key=lambda v:d[0][v]-d[1][v])
    assignment={v:int(i>=n//2)for i,v in enumerate(A)}
    budget=sum(d[k][v]for v,k in assignment.items())
    P=list(range(n));W=[];vis=set()
    def swap(x,y,c=0):
        if not c:assert T.has_edge(x,y)
        P[x],P[y]=P[y],P[x];W.append([x,y,c])
    for _ in range(n//2):
        def supply(t,k):
            if t in assignment:
                if assignment[t]!=k:
                    j=next(z for z in assignment if assignment[z]==k)
                    assignment[t],assignment[j]=k,assignment[t]
                del assignment[t];return t
        u,v=supply(a,0),supply(b,1)
        for x,s,k in [(a,u,0),(b,v,1)]:
            if s is not None:continue
            s=next(j for j in assignment if assignment[j]==k)
            del assignment[s]
            path=nx.shortest_path(T,s,x)
            q=len(path)-1
            while q:
                j=max(i for i in range(q)if P[path[i]]not in vis)
                for k in range(j,q):swap(path[k],path[k+1])
                q=j
        assert P[a] not in vis and P[b] not in vis
        vis.update([P[a],P[b]]);swap(a,b,1)
        assert set(assignment)=={i for i,v in enumerate(P)if v not in vis}
    assert len(W)-n//2<=budget<=n*(n-1)//2
    t=T.copy()
    while len(t)>1:
        v=next(j for j in t if t.degree(j)==1)
        path=nx.shortest_path(t,P.index(v),v)
        for x,y in zip(path,path[1:]):swap(x,y)
        t.remove_node(v)
    assert P==list(range(n)) and len(W)<=n*(n-1)+n//2
    # Every chord operation costs one too. The theorem includes this linear term.
    for delta in (0,1):
        A=[1<<i for i in range(n)];z=0
        for x,y,c in W:
            e=(delta*c)<<n
            if c:z^=A[x]^A[y]^e
            A[x],A[y]=A[y]^e,A[x]^e
        assert z==(1<<n)-1+(delta*(n//2%2)<<n)
        assert A==[(1<<i)^(delta<<n)for i in range(n)]
    return W
if __name__=='__main__':
    r=Random(180)
    for n in (4,6,8,10):
        prices=[len(route(t,a,b))for t in nx.nonisomorphic_trees(n)for a,b in itertools.combinations(range(n),2)]
        print(n,len(prices),max(prices))
    for _ in range(250):
        n=r.randrange(3,50)*2
        route(nx.from_prufer_sequence(r.choices(range(n),k=n-2)),*r.sample(range(n),2))
    print('random trees passed')

