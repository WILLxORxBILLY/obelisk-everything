import numpy as np, itertools, sys
sys.dont_write_bytecode=True
I=np.eye(2); X=np.array([[0,1],[1,0.]]); Z=np.diag([1.,-1]); J=np.array([[0,-1.],[1,0]])
def kron(*a):
    m=np.eye(1)
    for x in a: m=np.kron(m,x)
    return m
def start(adj):   # start things as real or complex words that square to -1, other just where adj says
    n=len(adj); k=0
    Ps={(0,0):np.eye(2,dtype=complex),(1,0):X.astype(complex),(0,1):Z.astype(complex),(1,1):np.array([[0,-1j],[1j,0]])}
    for k in range(1,6):
        V=[v for v in itertools.product((0,1),repeat=2*k) if any(v)]; om=lambda a,b: sum(a[i]*b[i+k]+a[i+k]*b[i] for i in range(k))&1; got=[]
        def go():
            if len(got)==n: return True
            for v in V:
                if v not in got and all(om(v,got[j])==(j in adj[len(got)]) for j in range(len(got))):
                    got.append(v)
                    if go(): return True
                    got.pop()
            return False
        if go(): return [1j*kron(*[Ps[v[i],v[i+k]] for i in range(k)]) for v in got]
def tree(E,n): return [[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
def spread(U): s=np.linalg.svd(U,compute_uv=False); return s.min()/s.max()
W={'row of 2':tree([(0,1)],2),'row of 3':tree([(0,1),(1,2)],3),'row of 4':tree([(i,i+1) for i in range(3)],4),'row of 6':tree([(i,i+1) for i in range(5)],6),'five each other':[[j for j in range(5) if j!=i] for i in range(5)],'E6':tree([(0,1),(0,2),(2,3),(0,4),(4,5)],6),'E7':tree([(0,1),(0,2),(2,3),(0,4),(4,5),(5,6)],7)}
for nm,adj in W.items():
    w=start(adj); n=len(w); d=w[0].shape[0]; E=np.eye(d)
    a=E+sum(w)                                   # one of all acts, or none
    # every set of things in every order, each at most once: all ways
    from math import factorial
    b=np.zeros((d,d),complex)
    def rec(M,left):
        global b
        b=b+M
        for i in left: rec(w[i]@M,[j for j in left if j!=i])
    if n<=7: rec(E.astype(complex),list(range(n)))
    c=E.astype(complex)                          # one after the other, each acts or not: a product of turns in some order
    for x in w: c=(E+x)@c
    # two halves: first all of one set that is silent inside, then the others (trees are two such sets)
    print(nm,'; cells-space',d,'; smallest part over largest: one or none %.4f ; all sets in all orders %.4f ; one after the other %.4f'%(spread(a),spread(b),spread(c)))
