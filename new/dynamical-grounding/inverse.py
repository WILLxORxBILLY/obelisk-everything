"""Graph inverse experiment. All graphs are simple. Pair index names are grounded."""
from path import *
from math import comb,ceil
def edges(m):return [(i,i+1) for i in range(m-1)]
def adj(m,E):
    w=[[0]*m for _ in range(m)]
    for a,b in E:w[a][b]=w[b][a]=1
    return w
def move(M,L):
    return [sum(v*x for v,x in zip(row,L)) for row in M]
def trial(M,c,T):
    m=len(M);v=eye(m)[c]
    H=[v]
    for _ in range(T):H.append(move(M,H[-1]))
    return [[sum(comb(t,k)*H[k][a]*H[t-k][b] for k in range(t+1)) for a,b in pf.cells(m)] for t in range(1,T+1)]
def roots(M,c,T):
    v=eye(len(M))[c];a=[]
    for _ in range(T):v=move(M,v);a.append(v)
    return a
def recover(g,m):
    # Determine a possibly unknown root of positive degree from all pair interventions.
    pairs=pf.cells(m)
    j=next(i for i,x in enumerate(g[0]) if x)
    r=set(pairs[j])
    for u,z in zip(pairs,g[0]):
        if z:r.intersection_update(u)
    if len(r)>1:
        r={x for x in r if any(x in u and z for u,z in zip(pairs,g[1]))}
    c,=r
    N={i for i in range(m) if i!=c and g[0][pairs.index(tuple(sorted((i,c))))]}
    def h(t,i):
        return 0 if t==0 else g[t-1][pairs.index(tuple(sorted((i,c))))]
    A=[eye(m)[c]]
    for t in range(1,len(g)+1):
        row=[0]*m
        for i in range(m):
            if i!=c:row[i]=h(t,i)-sum(comb(t,k)*A[k][c]*A[t-k][i] for k in range(1,t))
        row[c]=sum(A[t-1][v] for v in N)
        A.append(row)
    return c,A[1:]
def infer(m):
    p=pf.cells(m);R=adj(m,edges(m))
    shapes=[]
    for c in range(m):
        moments=trial(R,c,m)
        assert moments==pf.rows(m,[(t,c) for t in range(1,m+1)])
        assert recover(moments,m)==(c,roots(R,c,m))
        shapes.append(moments)
    hist=defaultdict(list)
    # Fix the root at zero. Check all competitors for the labelled path starting there.
    for u in range(1<<len(p)):
        G=adj(m,[e for i,e in enumerate(p) if u>>i&1])
        r=eye(m)[0]
        for t in range(m):
            r=move(G,r)
            if r!=roots0[m][t]:break
            hist[t+1].append(u)
    assert len(hist[m])==1
    allnames=Counter()
    for z in permutations(range(m)):
        r=adj(m,[(z[a],z[b]) for a,b in edges(m)])
        for c in range(m):
            h=trial(r,z[c],m)
            if h==shapes[c]:allnames[c]+=1
    out=[allnames[c]//2 if c*2==m-1 else allnames[c] for c in range(m)]
    assert all(x==(1<<(m//2-1) if c*2==m-1 else 1) for c,x in enumerate(out))
    print('m',m,'path groundings per root',out,'simple graphs at endpoint through ticks',[len(hist[t]) for t in range(1,m+1)])
def panels(m):
    # An endpoint is certified at named vertex 0. Other labels may be permuted.
    pairs=pf.cells(m)
    results=[]
    for limit in sorted(set([m-2,m-1,2*m-3])):
        records={}
        for z in permutations(range(1,m)):
            d=[0]+list(z)
            records[z]=[(s,comb(s,d[i])) if (s:=d[i]+d[j])<=limit else (0,0) for i,j in pairs]
        # Universal fixed panel via intersection of column constraints on permutation pairs.
        def first():
            for k in range(1,m):
                for I in combinations(range(len(pairs)),k):
                    if len({tuple(w[i] for i in I) for w in records.values()})==len(records):return [pairs[i] for i in I]
        L=first()
        assert len(L)==(m-2 if limit<=m-1 else ceil(2*(m-2)/3))
        results.append((limit,L))
    print('Endpoint path fixed-panel optima',m,results)
    return results
def main():
    for m in range(3,7):
        roots0[m]=roots(adj(m,edges(m)),0,m)
        infer(m)
    prices=[panels(m) for m in range(3,7)]
    # Explicit centre degeneracy with one shell flipped, plus an endpoint.
    r=adj(5,edges(5));z=[4,1,2,3,0];u=adj(5,list(zip(z,z[1:])))
    assert r!=u and trial(r,2,15)==trial(u,2,15) and trial(r,0,1)!=trial(u,0,1)
    # Positivity and box metric checks in exact arithmetic
    for s in [Q(0),Q(1,20),Q(1,5)]:
        assert 1-s*s>0 and 2+2*s>0
    dump('inverse',dict(panels=prices,models=[edges(5),list(zip(z,z[1:]))],
           roots=[[[trial(G,c,7)[t] for t in range(7)] for c in range(5)] for G in [r,u]]))
roots0={}
if __name__=='__main__':main()
