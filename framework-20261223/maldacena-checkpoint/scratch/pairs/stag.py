import numpy as np, itertools
def roots(n,edges):
    G=2*np.eye(n,dtype=int)
    for a,b in edges: G[a,b]=G[b,a]=-1
    R={tuple(s*int(x) for x in np.eye(n,dtype=int)[k]) for k in range(n) for s in (1,-1)}; todo=list(R)
    while todo:
        v=np.array(todo.pop())
        for k in range(n):
            u=v.copy(); u[k]-=G[k]@v; u=tuple(int(x) for x in u)
            if u not in R: R.add(u); todo.append(u)
    return np.array(sorted(R))
def by_two(R):      # classes of places by twos: a sum "direction b, sign by place and beat" is kept if b is square to every way that keeps the sign
    n=R.shape[1]; c=[]
    for q in itertools.product((0,1),repeat=n):
        if any(q): keep=R[(R@np.array(q))%2==0]; c.append(n-(np.linalg.matrix_rank(keep) if len(keep) else 0))
    return sum(c),len(c)
def full(R,L):      # all waves of an L-ring net, all changes with the beat, count and directions kept at a place
    n=R.shape[1]; V=np.vstack([np.ones(len(R)),R.T]).astype(float); Q=np.linalg.svd(V,full_matrices=False)[2].T.astype(complex); tot=0
    for q in itertools.product(range(L),repeat=n):
        S=np.exp(2j*np.pi*(R@np.array(q))/L); X=Q
        while X.shape[1]:
            Y=S[:,None]*X; Y=Y-X@(X.conj().T@Y); s,vh=np.linalg.svd(Y)[1:]; r=int((s>1e-9).sum())
            if r==0: break
            X=np.linalg.qr(X@vh[r:].conj().T)[0] if r<X.shape[1] else X[:,:0]
        tot+=X.shape[1]
    return tot
row=lambda n:[(i,i+1) for i in range(n-1)]; br=lambda n:row(n-1)+[(2,n-1)]; star=[(0,1),(0,2),(0,3)]; fork=lambda n:row(n-1)+[(n-3,n-1)]
for nm,n,e,Ls in [("pair",2,row(2),(4,6)),("row of 3",3,row(3),(4,6)),("row of 4",4,row(4),(4,)),("row of 5",5,row(5),()),("one in the middle of three",4,star,(4,6)),("fork of 5",5,fork(5),()),("branch 6",6,br(6),()),("branch 7",7,br(7),()),("branch 8",8,br(8),())]:
    R=roots(n,e); s,m=by_two(R); print(f"{nm}: {len(R)} ways, {n} directions; staggered sums {s} of {m} = 2^{n}-1",{f"all sums, L={L}":(full(R,L),1+n+s) for L in Ls})
