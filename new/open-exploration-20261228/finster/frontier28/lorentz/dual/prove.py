from fractions import Fraction as F
from math import comb, lcm
import sympy as s
if not __debug__:raise SystemExit("enable assertions")
z,y=s.symbols("z y")
def poly(c):return sum(F(v,1000)*y**i for i,v in enumerate(c))
def coeff(p):
    p=s.Poly(p,z,y,domain="QQ")
    d,pi=p.clear_denoms(convert=True)
    return [[int(pi.nth(i,j)) for j in range(p.degree(y)+1)]for i in range(p.degree(z)+1)]
def convert(v,x0,x1):
    n=len(v)-1
    return [sum(v[j]*sum(comb(i,k)*comb(n-i,j-k)*x1**k*x0**(j-k)for k in range(j+1))/comb(n,j)for j in range(n+1))for i in range(n+1)]
def bern(p,a,b,c,d):
    return [[int(v*l) for v in t]for t,l in norm([[*convert(col,a,b)]for col in zip(*(convert(row,c,d)for row in coeff(p)))])]
def norm(arr):
    l=lcm(*(x.denominator for r in arr for x in r))
    return [(r,l)for r in arr]
def halve(v):
    n=len(v)-1
    return [sum(comb(i,j)*v[j]for j in range(i+1))<<(n-i)for i in range(n+1)]
def split(p,axis):
    if axis: p=list(zip(*p))
    for i in [0,1]:
        q=[halve(r[::-1])[::-1]if i else halve(r)for r in p]
        yield list(zip(*q))if axis else q
def check(p,b,depth,alt,alt2):
    if min(map(min,p))>=0 or min(map(min,alt))>=0 or min(map(min,alt2))>=0:return [b]
    if depth>=30 :raise ValueError(b,depth)
    return sum((check(q,b+str(i),depth+1,r,s)for i,(q,r,s) in enumerate(zip(split(p,depth%2),split(alt,depth%2),split(alt2,depth%2)))),[])
def prove(name,p,a,b,c,d):
    p=s.cancel(p)
    leaves=check(bern(p,a,b,c,d),"",0,bern(-N if name.endswith("g") else -1,a,b,c,d),bern(P*(D+L)-h*N if name.endswith("g") else -1,a,b,c,d))
    print(name,len(leaves))
    for path in leaves:rows.append(name+','+path)
rows=['chart,path']
for q,n,Y,seq in [
(1,10,F(1415,1000),[(0,[-592,0,1245,0]),(1000,[-830,1643,1882,-1078])]),
(F(3,2),16,F(1291,1000),[(0,[-733,0,2042,0,0]),(500,[-814,711,2304,-442,0]),(750,[-836,1725,2358,-1391,66]),(900,[-704,1985,1351,-1728,639])])]:
    a=1+q; h=F(8*a,n)+F(7,25)*q*q
    c=F(64*a,n*n); beta=-2*q*(F(64,n*n)+F(112*q,25*n))
    D=1-z**2; L=q*(1+z*y)**2; N=h*D-F(7,25)*q*L
    assert Y*Y*q>=a
    for i,((u,C),(v,E)) in enumerate(zip(seq,seq[1:])):
        for f in [C,E]:
            assert len(f)==4 or f[4]>=0
            mu=F(f[0])+F(f[2]*a,5*q)+(F(f[4]*4418,11637)if n==16 else 0)
            assert mu<-10
        u=F(u,1000);v=F(v,1000)
        P=c+beta*z*y+z**2*(poly(C)*(v-z)+poly(E)*(z-u))/(v-u)
        name=str(n)+'x'+str(i)
        prove(name+'p',P,u,v,-Y,Y)
        prove(name+"lg",(P*D*(D+L)-N**2)/z**2,u,v,-Y,F(-1))
        prove(name+"rg",(P*D*(D+L)-N**2)/z**2,u,v,F(-1),Y)
    if n==16:
        K=(7758*y**2-9375*y+539)/3125
        Q=(c/h*K)**2
        B=poly([380,-2300,3780,4050,-4480])
        P=Q+(1-z)*B
        t=F(9,10)
        prove('edge',Q+B/10,t,F(1),-Y,Y)
        G=P*(D+L)-h*N
        prove('left',G,t,F(1),-Y,F(-1))
        prove("mid",G,t,F(99,100),F(-1),F(-9,10))
        s0=F(999,1000)
        prove("mid2",G,F(99,100),s0,F(-1),F(-9,10))
        prove("mid3",G,s0,F(1),-s0,F(-9,10))
        prove("right",G-6*(1+y-F(3,5)*(1-z))**2,s0,F(1),F(-1),-s0)
        prove('far',G,t,F(1),F(-9,10),Y)
from pathlib import Path
import sys
ledger='\n'.join(rows)+'\n'
if sys.argv[1:]==['--write']:Path('cover.csv').write_text(ledger)
assert Path('cover.csv').read_text()==ledger
print('PASS',len(rows)-1,'boxes')
