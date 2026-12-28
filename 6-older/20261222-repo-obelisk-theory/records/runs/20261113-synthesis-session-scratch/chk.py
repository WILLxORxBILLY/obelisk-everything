from fractions import Fraction as F
import random
def run(n):
    P=[(i,j) for i in range(n) for j in range(i+1)]
    cA=lambda x: F(1) if x[1]<x[0] else F(1,2)
    pD=lambda i:F(2*(i+1),2*i+1); qD=lambda i:F(2*(i+1),2*i+3)
    k={}
    for x in P:
        i,j=x
        for y,r in [((i+1,j),pD(i)),((i-1,j),qD(i-1) if i>0 else 0),((i,j+1),F(1)),((i,j-1),F(1))]:
            if y in P and r: k[(x,y)]=r/cA(x)
    vol={x:cA(x)*(F(2*x[0]+1,2))/n**3 for x in P}
    bal=all(k[(x,y)]*vol[x]==k[(y,x)]*vol[y] for (x,y) in k)
    d={x:F(x[0]-x[1],n) for x in P}
    mean=sum(d[x]*vol[x] for x in P)/sum(vol.values())
    cf=F(3*(n*n-1),2*(4*n*n-1))
    # d2G check
    u={x:F(random.randint(1,9)) for x in P}
    Y={kk:F(random.randint(-5,5)) for kk in range(n)}
    nf=lambda v,x: sum(k.get((y,x),0)*v[y]-k.get((x,y),0)*v[x] for y in P)
    du={x:nf(u,x)-(Y[x[0]] if x[0]==x[1] else 0) for x in P}
    c={x:sum(k.get((x,y),0)*(d[y]-d[x]) for y in P) for x in P}
    dG=sum(d[x]*du[x] for x in P)
    ok1= dG==sum(c[x]*u[x] for x in P)
    ok_c=all(c[(q,q)]==F(2,n)*((pD(q) if q<n-1 else 0)+(1 if q>0 else 0)) for q in range(n))
    # level identity: F_l = net current level l -> l-1
    lev=lambda x:x[0]-x[1]
    Fl=[sum(k.get((x,y),0)*u[x]-k.get((y,x),0)*u[y] for x in P for y in P if lev(x)==l and lev(y)==l-1) for l in range(n)]
    Ysum=sum(Y.values())
    ok2= -dG==F(1,n)*sum(Fl[1:])
    ok3=all(Fl[l]==Ysum+sum(du[x] for x in P if lev(x)<l) for l in range(1,n))
    return bal,mean==cf,mean,ok1,ok_c,ok2,ok3
for n in range(1,9): print(n,run(n))
