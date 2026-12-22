def sim(n,N,gam,kap,lam,tau,mu,T,dt=0.005,u0=5.0):
    places=[(i,j) for i in range(N) for j in range(n) if j<=i]
    sh=lambda p: 0.5 if p[0]==p[1] else 1.0
    cnt={p:sh(p)*(p[0]+.5)/n**3 for p in places}
    P=set(places); rate=[]
    for (i,j) in places:
        if (i+1,j) in P: rate+= [((i,j),(i+1,j),2*(i+1)/(2*i+1)/sh((i,j))),((i+1,j),(i,j),2*(i+1)/(2*i+3)/sh((i+1,j)))]
        if (i,j+1) in P: rate+= [((i,j),(i,j+1),1/sh((i,j))),((i,j+1),(i,j),1/sh((i,j+1)))]
    core=[p for p in places if p[0]<=n-1]
    M=lambda x,k:(.5 if x[0]==k else 0)+(.5 if x[1]==k else 0)
    om=[(k+.5)/n/n for k in range(n)]
    reach=[sum(cnt[y]*M(y,k) for y in core) for k in range(n)]
    u={p:(u0*cnt[p] if p[0]<=n-1 else 0.0) for p in places}; s=[0.9]*n
    for step in range(int(T/dt)):
        r=[max(0,min(1,x)) for x in s]
        arr=[sum(M(x,k)*u[x] for x in core)/om[k] for k in range(n)]
        du={p:-mu*u[p] for p in places}
        for x,y,q in rate: du[x]-=q*u[x]; du[y]+=q*u[x]
        for x in core:
            b=sum(M(x,k)*om[k]/reach[k]*r[k]*arr[k] for k in range(n))
            du[x]+=tau*(cnt[x]*gam*b/(1+b)-u[x])
        ds=[kap*(1-r[k])*arr[k]-lam*s[k] for k in range(n)]
        for p in places: u[p]+=dt*du[p]
        s=[s[k]+dt*ds[k] for k in range(n)]
    Uc=sum(u[x] for x in core); return round(Uc,4), round(sum(u.values()),4)
for N in [3,6,12]:
    for mu in [0.0,0.01]:
        print('N',N,'mu',mu,[sim(2,N,8,1,0.75,1,mu,T) for T in [200,800]])
