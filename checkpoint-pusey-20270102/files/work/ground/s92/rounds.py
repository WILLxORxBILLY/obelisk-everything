from math import log,exp
def setup(gen,edges):
    n=gen; A=[0]*n
    for a,b in edges: A[a]|=1<<b; A[b]|=1<<a
    def B(u,v):
        s=0
        for i in range(n):
            if u>>i&1: s^=bin(A[i]&v).count('1')&1
        return s
    K={1<<i for i in range(n)}
    while True:
        N=K|{u^v for u in K for v in K if B(u,v)}
        if N==K: break
        K=N
    K=sorted(K); ix={k:i for i,k in enumerate(K)}
    L=[[(ix[r],ix[r^m]) for r in K if B(m,r)] for m in K]   # m is made of r and m+r
    return K,L
def spread(x): return max(x)/min(x) if min(x)>0 else float('inf')
def run(name,n,edges,starts=None,rounds=60,theta=None):
    K,L=setup(n,edges); N=len(K); s=[1.0 if bin(k).count('1')==1 else 0.0 for k in K]
    if starts: s=[starts.get(k,0.0) for k in K]
    x=s[:]; out=[]; scale=1.0
    # counts in rounds: x'(m)=s(m)+sum x x ; once large, shares only
    big=False
    for t in range(rounds):
        P=[sum(x[a]*x[b] for a,b in l) for l in L]
        if theta is None:
            y=[p+(0 if big else q) for p,q in zip(P,s)]
        else:
            T=sum(P); S=sum(x); y=[u+theta*S*p/T for u,p in zip(x,P)]
        S=sum(y)
        if S>1e8 or big or theta is not None: big=True; y=[v/S*N for v in y]
        x=y; out.append(spread(x))
    return N,out
path=lambda n:[(i,i+1) for i in range(n-1)]
cases=[('one pair',2,path(2)),('row of 3',3,path(3)),('star: 3 round one',4,[(0,1),(0,2),(0,3)]),('row of 4',4,path(4)),('row of 5',5,path(5)),('row of 6',6,path(6)),('row of 7',7,path(7)),('row of 8',8,path(8)),
 ('ring of 4',4,path(4)+[(3,0)]),('ring of 6',6,path(6)+[(5,0)]),('fork D5',5,[(0,1),(1,2),(2,3),(2,4)]),('E6',6,path(5)+[(2,5)]),('E7',7,path(6)+[(2,6)]),('E8',8,path(7)+[(2,7)])]
for nm,n,e in cases:
    N,o=run(nm,n,e,rounds=80 if n<8 else 40)
    print('%-18s kinds %3d | in rounds, most common / rarest after 5,10,20,40,last:'%(nm,N),' '.join('%.4g'%o[i] for i in (4,9,19,39,len(o)-1)),flush=True)
print('one pair, lots of theta times what is there:')
for th in (.1,1,3,10,100,1000):
    N,o=run('',2,path(2),starts={1:5.0,2:1.0,3:.3},rounds=400,theta=th); print(th,' '.join('%.4g'%o[i] for i in (0,9,39,399)))
