# join 2 with mu=0: does U grow without bound?
n,N=2,4
places=[(i,j) for i in range(N) for j in range(n) if j<=i]
sh=lambda p: 0.5 if p[0]==p[1] else 1.0
cnt={p:sh(p)*(p[0]+.5)/n**3 for p in places}
P=set(places); rate={}
for (i,j) in places:
    if (i+1,j) in P: rate[((i,j),(i+1,j))]=2*(i+1)/(2*i+1)/sh((i,j)); rate[((i+1,j),(i,j))]=2*(i+1)/(2*i+3)/sh((i+1,j))
    if (i,j+1) in P: rate[((i,j),(i,j+1))]=1/sh((i,j)); rate[((i,j+1),(i,j))]=1/sh((i,j+1))
core=[p for p in places if p[0]<=n-1]
M=lambda x,k:(.5 if x[0]==k else 0)+(.5 if x[1]==k else 0)
om=[(k+.5)/n/n for k in range(n)]
reach=[sum(cnt[y]*M(y,k) for y in core) for k in range(n)]
print('sum count core',sum(cnt[x] for x in core),'sum omega',sum(om))
def sim(gam,kap,lam,tau,alpha,mu,u0,T=4000,dt=0.01):
    u={p:u0*cnt[p] if p in cnt and p[0]<=n-1 else 0.0 for p in places}; s=[0.5]*n
    for step in range(int(T/dt)):
        r=[max(0,min(1,x)) for x in s]
        arr=[alpha*u[(k,k)]/om[k] for k in range(n)]
        b={x:sum(M(x,k)*om[k]/reach[k]*r[k]*arr[k] for k in range(n)) for x in core}
        du={p:-mu*u[p] for p in places}
        for (x,y),q in rate.items(): du[x]-=q*u[x]; du[y]+=q*u[x]
        for x in core: du[x]+=tau*cnt[x]*gam*b[x]/(1+b[x])
        for k in range(n): du[(k,k)]-=(1-r[k])*om[k]*arr[k]
        ds=[kap*(1-r[k])*arr[k]-lam*s[k] for k in range(n)]
        for p in places: u[p]+=dt*du[p]
        s=[s[k]+dt*ds[k] for k in range(n)]
    return sum(u.values()), s
for u0 in [0.1,10,1000]:
    print('u0',u0, sim(3,1,0.75,1,0.4,0.0,u0))
