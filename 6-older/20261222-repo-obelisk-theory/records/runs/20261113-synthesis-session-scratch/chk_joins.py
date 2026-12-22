from fractions import Fraction as F
import random
random.seed(7)
def run(n, N, diag='file'):
    places=[(i,j) for i in range(N) for j in range(n) if j<=i]
    def share(p):
        i,j=p
        if i!=j: return F(1)
        return F(1,2) if diag=='file' else F(1,2)+F(1,12)/(F(2*i+1,2))
    cnt={p:share(p)*F(2*p[0]+1,2)/n**3 for p in places}
    d={p:F(p[0]-p[1],n) for p in places}
    P=set(places)
    links={}  # (x,y)->whole-cell rate from x to y
    for (i,j) in places:
        if (i+1,j) in P:
            links[((i,j),(i+1,j))]=F(2*(i+1),2*i+1)
            links[((i+1,j),(i,j))]=F(2*(i+1),2*i+3)
        if (i,j+1) in P:
            links[((i,j),(i,j+1))]=F(1); links[((i,j+1),(i,j))]=F(1)
    rate={k:v/share(k[0]) for k,v in links.items()}
    core=[p for p in places if p[0]<=n-1]
    def M(x,k):
        return (F(1,2) if x[0]==k else 0)+(F(1,2) if x[1]==k else 0)
    om=[F(2*k+1,2)/n/n for k in range(n)]  # mid/n
    vol={x:(F(1) if x[0]!=x[1] else F(1,2))*F(2*x[0]+1,2*n)/n**2 for x in core}
    # check count == volP for file share
    if diag=='file': assert all(vol[x]==cnt[x] for x in core)
    reach=[sum(cnt[y]*M(y,k) for y in core) for k in range(n)]
    clamp=lambda s:max(F(0),min(s,F(1)))
    gam,kap,lam,tau,mu,alpha,theta=F(3),F(2),F(3,4),F(5,7),F(1,9),F(2,5),F(3,2)
    g=lambda b: gam*b/(1+b) if b>=0 else F(0)
    u={p:F(random.randint(0,9),97) for p in places}
    sig=[F(random.randint(0,9),10) for k in range(n)]
    def netflow(u,mult=None):
        out={p:F(0) for p in places}
        for (x,y),r in rate.items():
            m=mult(x,y) if mult else 1
            out[x]-=m*r*u[x]; out[y]+=m*r*u[x]
        return out
    def cvec(mult=None):
        return {x:sum((mult(x,y) if mult else 1)*r*(d[y]-d[x]) for (xx,y),r in rate.items() if xx==x) for x in places}
    U=lambda v: sum(v.values()); G=lambda v: sum(d[p]*v[p] for p in places)
    # ---- join 1
    arr=[sum(M(x,k)*u[x] for x in core)/om[k] for k in range(n)]
    R=lambda k,x: M(x,k)*om[k]/reach[k]
    b={x:sum(R(k,x)*clamp(sig[k])*arr[k] for k in range(n)) for x in core}
    nf=netflow(u); c=cvec()
    du={p:nf[p]-mu*u[p]+(tau*(cnt[p]*g(b[p])-u[p]) if p in b else 0) for p in places}
    dU1=-mu*U(u)+tau*sum(cnt[x]*g(b[x])-u[x] for x in core)
    dG1=sum(c[p]*u[p] for p in places)-mu*G(u)+tau*sum(d[x]*(cnt[x]*g(b[x])-u[x]) for x in core)
    print('join1 U',U(du)==dU1,'G',G(du)==dG1)
    # interior drift
    for x in places:
        if x[1]<x[0]-0 and x[0]<N-1 and 0<x[1]<min(x[0],n-1) and x[0]>=1:
            assert c[x]==F(1,n*n)/(F(2*x[0]+1,2*n)), (x,c[x])
    # reduction: medium off, mu=0 : dphi = tau(g(b)-phi) with trunk b
    phi={x:u[x]/cnt[x] for x in core}
    arrT=[sum(cnt[x]*M(x,k)*phi[x] for x in core)/om[k] for k in range(n)]
    bT={x:sum(R(k,x)*clamp(sig[k])*arrT[k] for k in range(n)) for x in core}
    red=all((tau*(cnt[x]*g(b[x])-u[x]))/cnt[x]==tau*(g(bT[x])-phi[x]) for x in core) and arr==arrT
    print('join1 reduces',red)
    # ---- join 2
    arr2=[alpha*u[(k,k)]/om[k] for k in range(n)]
    T=[(1-clamp(sig[k]))*om[k]*arr2[k] for k in range(n)]
    b2={x:sum(R(k,x)*clamp(sig[k])*arr2[k] for k in set([x[0],x[1]])) for x in core}
    du2={p:nf[p]-mu*u[p]+(tau*cnt[p]*g(b2[p]) if p in b2 else 0) for p in places}
    for k in range(n): du2[(k,k)]-=T[k]
    print('join2 U',U(du2)==-mu*U(u)-sum(T)+tau*sum(cnt[x]*g(b2[x]) for x in core),
          'G',G(du2)==sum(c[p]*u[p] for p in places)-mu*G(u)+tau*sum(d[x]*cnt[x]*g(b2[x]) for x in core))
    # ---- join 3
    def mult(x,y):
        if x in b and ((y==(x[0]-1,x[1])) or (y==(x[0],x[1]+1))): return 1+theta*g(b[x])
        return 1
    nf3=netflow(u,mult)
    du3={p:nf3[p]-mu*u[p] for p in places}
    cb={}
    for x in places:
        extra=0
        if x in b:
            for y in [(x[0]-1,x[1]),(x[0],x[1]+1)]:
                if (x,y) in rate: extra+=rate[(x,y)]
            cb[x]=c[x]-theta*g(b[x])/n*extra
        else: cb[x]=c[x]
    print('join3 U',U(du3)==-mu*U(u),'G',G(du3)==sum(cb[p]*u[p] for p in places)-mu*G(u))
    # order of b near silence: scale u by eps, sigma at rest of arrivals
    for eps in [F(1,10),F(1,100)]:
        ue={x:eps*u[x] for x in core}
        a_=[sum(M(x,k)*ue[x] for x in core)/om[k] for k in range(n)]
        # rest store famPatch: kap(1-s)a = lam s -> s = kap a/(lam+kap a)
        s_=[kap*a/(lam+kap*a) for a in a_]
        be=max(sum(R(k,x)*clamp(s_[k])*a_[k] for k in range(n)) for x in core)
        print(' eps',eps,'max b/eps^2',float(be/eps**2))
for n,N in [(2,4),(3,5)]:
    print('n',n,'N',N); run(n,N)
run(3,5,'axis')
