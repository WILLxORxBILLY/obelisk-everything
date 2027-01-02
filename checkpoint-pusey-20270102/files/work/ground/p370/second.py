"""scratch: one order further. A law comes from a sum W over cells of a function of the squares of lengths. u: change of the squares. W = L u u / 2 + Q u u u / 6. All flat placements must be at rest under it:
points moved by w (lower index): the square of link b changes by 2 b.Dw + Dw G Dw, G = inverse of the metric g of the lengths. Order 1: L (2 b.Dw) = 0. Order 2: L (Dw G Dw) + Q (2 b.Dw)(2 c.Dw) / 2 = 0."""
import itertools, sys, time, numpy as np; t0=time.time()
def run(d,G):
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; cells=[]
    for p in itertools.permutations(range(d)):
        v=[(0,)*d]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        cells.append([(E[tuple(y-x for x,y in zip(v[i],v[j]))],v[i]) for i,j in itertools.combinations(range(d+1),2)])
    sub=lambda x,y:tuple(a-b for a,b in zip(x,y)); add=lambda x,y:tuple(a+b for a,b in zip(x,y))
    key=lambda *q:min(tuple(sorted((k,sub(o,r)) for k,o in q)) for _,r in q)
    two={};three={};near=[set() for _ in V]
    for c in cells:
        for x,y in itertools.product(c,c): two.setdefault(key(x,y),0)
        for a,o in c: near[a].add(tuple((k,sub(q,o)) for k,q in c))
    L={k:i for i,k in enumerate(sorted(two))}; nL=len(L); Q={}; rows={}
    def put(r,j,x): q=rows.setdefault(r,{}); q[j]=q.get(j,0.)+x
    for a in range(len(V)):
        o=(0,)*d; B=set(); C=set()
        for c in near[a]:
            for x in c: B.add(x)
            for x,y in itertools.product(c,c): C.add((x,y))
        for b,ob in B:
            j=L[key((a,o),(b,ob))]; ends=((add(ob,V[b]),1.),(ob,-1.))
            for p,s in ends:
                for i in range(d):
                    if V[b][i]: put(('1',a,p,i),j,s)
            for (p,s),(q,t) in itertools.product(ends,ends):
                for i in range(d):
                    for k in range(d):
                        if G[i][k]: put(('2',a)+tuple(sorted(((p,i),(q,k)))),j,s*t*G[i][k])
        for (b,ob),(c,oc) in C:
            j=nL+Q.setdefault(key((a,o),(b,ob),(c,oc)),len(Q))
            for (p,s),(q,t) in itertools.product(((add(ob,V[b]),1.),(ob,-1.)),((add(oc,V[c]),1.),(oc,-1.))):
                for i in range(d):
                    if V[b][i]:
                        for k in range(d):
                            if V[c][k]: put(('2',a)+tuple(sorted(((p,i),(q,k)))),j,2*s*t)
    n=nL+len(Q); M=np.zeros((n,n))
    for r in rows.values(): j=np.fromiter(r,int); x=np.fromiter(r.values(),float); M[np.ix_(j,j)]+=np.outer(x,x)
    e,U=np.linalg.eigh(M); z=int((e<1e-9*e[-1]).sum()); N=U[:,:z]; s=np.linalg.svd(N[:nL],compute_uv=False); k=int((s>1e-6).sum())
    return dict(directions=d,pair_weights=nL,triple_weights=len(Q),solutions=z,that_have_a_first_order_law=k,next_eigenvalue=float('%.1g'%(e[z]/e[-1])),law=N[:nL]@np.linalg.svd(N[:nL])[2][0] if k else None,N=N,Q=Q),L,V
if __name__=='__main__':
    for d,G in ((3,np.eye(3)),(3,np.array([[3,1,0],[1,2,1],[0,1,4]])),(4,np.eye(4)),(4,np.array([[3,1,0,1],[1,2,1,0],[0,1,4,1],[1,0,1,5]])),(4,np.array([[3,1,0,1],[1,2,1,0],[0,1,4,1],[1,0,1,-5]]))):
        r,_,_=run(d,G); r.pop('law'); r.pop('N'); r.pop('Q'); print(r,round(time.time()-t0,1),flush=True)
