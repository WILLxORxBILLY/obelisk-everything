from fractions import Fraction as F
import random
random.seed(1)
def run(n):
    P=[(i,j) for i in range(n) for j in range(i+1)]
    A=lambda x: F(1) if x[1]<x[0] else F(1,2)
    pD=lambda i: F(2*(i+1),2*i+1); qD=lambda i: F(2*(i+1),2*i+3)
    pA=lambda j: F(1); qA=lambda j: F(1)
    def w(x,y):
        (i,j),(k,l)=x,y; r=F(0)
        if l==j and k==i+1: r+=pD(i)
        if l==j and i==k+1: r+=qD(k)
        if k==i and l==j+1: r+=pA(j)
        if k==i and j==l+1: r+=qA(l)
        return r
    K=lambda x,y: w(x,y)/A(x)
    d=lambda x: F(x[0]-x[1],n)
    vol={x:A(x)*F(2*x[0]+1,2)/n**3 for x in P}
    # balance check: detailed balance of vol
    db=all(K(x,y)*vol[x]==K(y,x)*vol[y] for x in P for y in P)
    nf=lambda u,x: sum(K(y,x)*u[y]-K(x,y)*u[x] for y in P)
    # exit links: (x, rate, weight) one per missing outward link
    exits=[]
    for x in P:
        if x[0]==n-1: exits.append((x,pD(n-1)/A(x)))   # past r=1
        if x[1]==0: exits.append((x,F(1)/A(x)))         # past h=1, qA(-1)=1 assumed
    u={x:F(random.randint(1,9)) for x in P}
    du={x:nf(u,x) for x in P}
    for x,r in exits: du[x]-=r*u[x]
    dU=sum(du.values()); lam=sum(r*u[x] for x,r in exits)
    dG=sum(d(x)*du[x] for x in P); predG=sum(d(x)*nf(u,x) for x in P)-sum(d(x)*r*u[x] for x,r in exits)
    # normalized gap change at rest pattern vol
    U=sum(vol.values()); G=sum(d(x)*vol[x] for x in P); mbar=G/U
    contrib={}
    for x,r in exits:
        contrib.setdefault(x,F(0)); contrib[x]+= r*vol[x]*(mbar-d(x))/U
    raise_=[x for x in contrib if contrib[x]>0]
    tot=sum(contrib.values())
    corner=[(x,r) for x,r in exits if x==(n-1,0)]
    print(n,"db",db,"dU ok",dU==-lam,"dG ok",dG==predG,"mbar",mbar, "3(n2-1)/(2(4n2-1))",F(3*(n*n-1),2*(4*n*n-1)),
          "places raising G/U:",sorted(raise_),"d(G/U) all exits:",float(tot),"corner exits:",len(corner))
for n in range(3,7): run(n)
