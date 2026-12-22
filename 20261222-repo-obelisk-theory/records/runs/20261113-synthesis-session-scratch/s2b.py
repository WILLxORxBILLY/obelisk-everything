from s2 import *
import random
random.seed(7)
def gen(n,kind):
    if kind=='ring':
        f=(lambda i:F(2*(i+1),2*i+1),lambda i:F(2*(i+1),2*i+3),lambda j:F(1),lambda j:F(1))
    else:
        t={}
        g=lambda key:t.setdefault(key,F(random.randint(1,9),random.randint(1,9)))
        f=(lambda i:g(('pD',i)),lambda i:g(('qD',i)),lambda j:g(('pA',j)),lambda j:g(('qA',j)))
    P,k=rates(n,*f); return P,k,f
def stationary(P,k,n,a,rho,own,supply):
    idx={x:i for i,x in enumerate(P)}; m=len(P)
    A=[[F(0)]*m for _ in range(m)]; b=[F(0)]*m
    for (x,y),r in k.items():
        A[idx[y]][idx[x]]+=r; A[idx[x]][idx[x]]-=r
    for kk in range(n):
        A[idx[(kk,kk)]][idx[(kk,kk)]]-=(1-rho[kk])*a[kk]; b[idx[(kk,kk)]]-=own[kk]
    for x in P: b[idx[x]]-=supply.get(x,F(0))
    s=solve(A,b); return {x:s[idx[x]] for x in P}
for n in range(2,8):
  for kind in ['ring','rand']:
    P,k,(pD,qD,pA,qA)=gen(n,kind)
    d={x:F(x[0]-x[1],n) for x in P}; lev=lambda x:x[0]-x[1]
    c={x:sum(r*(d[y]-d[x]) for (xx,y),r in k.items() if xx==x) for x in P}
    for kk in range(n):
        e=F(0)
        if kk+1<n: e+=pD(kk)
        if kk>=1: e+=qA(kk-1)
        assert c[(kk,kk)]==F(2,n)*e
    a={kk:F(random.randint(1,5),random.randint(1,3)) for kk in range(n)}
    rho={kk:F(random.randint(0,4),5) for kk in range(n)}
    own={kk:F(0) for kk in range(n)}
    def Fl(u):
        return {l:sum(r*u[x] for (x,y),r in k.items() if lev(x)==l and lev(y)==l-1)-sum(r*u[x] for (x,y),r in k.items() if lev(x)==l-1 and lev(y)==l) for l in range(1,n)}
    # single supply far out at (n-1,0)
    S={(n-1,0):F(3)}
    u=stationary(P,k,n,a,rho,own,S)
    Y=sum((1-rho[kk])*a[kk]*u[(kk,kk)] for kk in range(n))
    fl=Fl(u); assert Y==3
    assert all(fl[l]==Y for l in range(1,n))
    trans=sum(c[x]*u[x] for x in P); assert -trans==Y*d[(n-1,0)]
    # mixed-level supply
    S={x:F(random.randint(0,4)) for x in random.sample(P,min(3,len(P)))}
    if sum(S.values())==0: S[(n-1,0)]=F(1)
    u=stationary(P,k,n,a,rho,own,S)
    Y=sum((1-rho[kk])*a[kk]*u[(kk,kk)] for kk in range(n)); fl=Fl(u)
    tot=sum(S.values()); assert Y==tot
    for l in range(1,n): assert fl[l]==Y-sum(v for x,v in S.items() if lev(x)<l)
    trans=sum(c[x]*u[x] for x in P)
    assert -trans==sum(d[x]*v for x,v in S.items())
    # stores with own>0 and supply anywhere also: -trans = sum d S holds at any stationary state
    own2={kk:F(random.randint(0,3)) for kk in range(n)}
    u=stationary(P,k,n,a,rho,own2,S)
    assert -sum(c[x]*u[x] for x in P)==sum(d[x]*v for x,v in S.items())
  print(n,'steady ok')
# rest of ring: balance, mean departure
for n in range(2,30):
    P,k,_=gen(n,'ring')
    vol={x:coneA(x)*(x[0]+F(1,2))/n**3 for x in P}
    assert all(k[(x,y)]*vol[x]==k[(y,x)]*vol[y] for (x,y) in k)
    md=sum(F(x[0]-x[1],n)*vol[x] for x in P)/sum(vol.values())
    assert md==F(3*(n*n-1),2*(4*n*n-1)), (n,md)
print('ring balanced against volP and mean departure formula ok to n=29')
# mixed sign stationary, no supply: emitter at band 0 (rho=1, own=1), absorber at last band
for n in range(2,8):
    P,k,_=gen(n,'ring')
    a={kk:F(1) for kk in range(n)}; rho={kk:F(1) for kk in range(n)}; rho[n-1]=F(0)
    own={kk:F(0) for kk in range(n)}; own[0]=F(1)
    u=stationary(P,k,n,a,rho,own,{})
    Yk={kk:(1-rho[kk])*a[kk]*u[(kk,kk)]-own[kk] for kk in range(n)}
    tot=sum(u.values()); G=sum(F(x[0]-x[1],n)*u[x] for x in P)
    print(n,'Y_k',[str(Yk[kk]) for kk in range(n)],'mean dep',float(G/tot),'count',float(F(3*(n*n-1),2*(4*n*n-1))))
    # reverse: emitter at rim band, absorber at band 0
    rho={kk:F(1) for kk in range(n)}; rho[0]=F(0); own={kk:F(0) for kk in range(n)}; own[n-1]=F(1)
    u=stationary(P,k,n,a,rho,own,{}); tot=sum(u.values()); G=sum(F(x[0]-x[1],n)*u[x] for x in P)
    print('   reversed mean dep',float(G/tot))
# transient with Y=0 identically (mirror stores) in which G falls
n=4;P,k,_=gen(n,'ring'); u={x:F(0) for x in P}; u[(3,0)]=F(1)
c={x:sum(r*(F(y[0]-y[1],n)-F(x[0]-x[1],n)) for (xx,y),r in k.items() if xx==x) for x in P}
print('mirror stores, all at (3,0): dG/dm =',sum(c[x]*u[x] for x in P))
