from fractions import Fraction as F
import random
random.seed(1)
def places(n): return [(i,j) for i in range(n) for j in range(i+1)]
def coneA(x): return F(1) if x[1]<x[0] else F(1,2)
def rates(n,pD,qD,pA,qA):
    P=places(n); S=set(P); k={}
    def add(x,y,r):
        if x in S and y in S: k[(x,y)]=k.get((x,y),0)+r/coneA(x)
    for (i,j) in P:
        add((i,j),(i+1,j),pD(i)); add((i+1,j),(i,j),qD(i))
        add((i,j),(i,j+1),pA(j)); add((i,j+1),(i,j),qA(j))
    return P,k
def netflow(P,k,u):
    nf={x:F(0) for x in P}
    for (x,y),r in k.items(): nf[y]+=r*u[x]; nf[x]-=r*u[x]
    return nf
def solve(A,b):
    m=len(b); M=[row[:]+[b[i]] for i,row in enumerate(A)]
    for c in range(m):
        p=next(r for r in range(c,m) if M[r][c]!=0); M[c],M[p]=M[p],M[c]
        for r in range(m):
            if r!=c and M[r][c]!=0:
                f=M[r][c]/M[c][c]; M[r]=[a-f*bb for a,bb in zip(M[r],M[c])]
    return [M[i][m]/M[i][i] for i in range(m)]
def ring(n):
    return rates(n,lambda i:F(2*(i+1),2*i+1),lambda i:F(2*(i+1),2*i+3),lambda j:F(1),lambda j:F(1))
def rnd(n):
    t={};g=lambda key:t.setdefault(key,F(random.randint(1,9),random.randint(1,9)))
    return rates(n,lambda i:g(('pD',i)),lambda i:g(('qD',i)),lambda j:g(('pA',j)),lambda j:g(('qA',j)))
ok=True
for n in range(2,8):
  for name,(P,k) in [('ring',ring(n)),('rand',rnd(n))]:
    d={x:F(x[0]-x[1],n) for x in P}
    lev=lambda x:x[0]-x[1]
    # every link neighbouring levels
    assert all(abs(lev(x)-lev(y))==1 for (x,y) in k)
    u={x:F(random.randint(0,9),random.randint(1,5)) for x in P}
    a={kk:F(random.randint(1,5),random.randint(1,5)) for kk in range(n)}
    rho={kk:F(random.randint(0,4),5) for kk in range(n)}
    own={kk:F(random.randint(0,3),random.randint(1,3)) for kk in range(n)}
    supply={x:(F(random.randint(0,3)) if random.random()<.3 else F(0)) for x in P}
    def du(u,sup=True):
        nf=netflow(P,k,u); r=dict(nf)
        for kk in range(n): r[(kk,kk)]-= (1-rho[kk])*a[kk]*u[(kk,kk)]-own[kk]
        if sup:
            for x in P: r[x]+=supply[x]
        return r
    Y=sum((1-rho[kk])*a[kk]*u[(kk,kk)]-own[kk] for kk in range(n))
    D=du(u,False)
    dG=sum(d[x]*D[x] for x in P)
    c={x:sum(r*(d[y]-d[x]) for (xx,y),r in k.items() if xx==x) for x in P}
    assert dG==sum(c[x]*u[x] for x in P)
    # level currents
    Fl={}
    for l in range(1,n):
        Fl[l]=sum(r*u[x] for (x,y),r in k.items() if lev(x)==l and lev(y)==l-1)-sum(r*u[x] for (x,y),r in k.items() if lev(x)==l-1 and lev(y)==l)
        below=sum(D[x] for x in P if lev(x)<l)
        assert Fl[l]==Y+below
    assert -dG==sum(Fl.values())/n
    # with supply: F_l = Y - supply below + d(below)
    Ds=du(u,True)
    for l in range(1,n):
        assert Fl[l]==Y-sum(supply[x] for x in P if lev(x)<l)+sum(Ds[x] for x in P if lev(x)<l)
    # second derivative (no supply)
    nf=netflow(P,k,u)
    D2=sum(c[x]*D[x] for x in P)
    Yk={kk:(1-rho[kk])*a[kk]*u[(kk,kk)]-own[kk] for kk in range(n)}
    assert D2==sum(c[x]*nf[x] for x in P)-sum(c[(kk,kk)]*Yk[kk] for kk in range(n))
    # c at surface
    for kk in range(n):
        exp=F(0)
        if kk+1<n: exp+=2*k[((kk,kk),(kk+1,kk))]/2  # 2 pD
        exp=F(0)
        P_=None
    print(n,name,'first/second order ok; c(0,0)=',c[(0,0)],'c(n-1,n-1)=',c[(n-1,n-1)])
