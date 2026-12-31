"""Symbolically differentiate the three contact comparisons."""
import csv
from sympy import Rational as R, symbols, sqrt, Integer, expand, simplify, solve
if not __debug__: raise SystemExit(2)
mass,rho,mu,slope=zip(*[tuple(map(R,r[1:])) for r in list(csv.reader(open('contacts.csv')))[1:]])
assert mass==(1,10,5) and sum(m*r for m,r in zip(mass,rho))==0
x,y,w,z=symbols('x y w z')
k,C,H,Z,h=symbols('k C H Z h')
a,t,r,u=symbols('a t r u')
tx=sqrt(R(2,5)-x/2)
ty=sqrt(R(2,5)-y/2)
qx=sqrt(R(3,5)+x/2)
qy=sqrt(R(3,5)+y/2)
l=qx*qy-tx*ty
b=qx*qy+tx*ty
G=R(1,10)-R(23,100)*(x+y)+x*y/5
A=(1+r*x)*(1+r*y)/5
D=R(-3,5)+w
def leaf(v,e):
    return (-D+v*e)**2/(1+v**2)-(1-e**2)
def both(vx,vy):
    return sqrt(leaf(tx*(R(5,3)+vx),ty)*leaf(ty*(R(5,3)+vy),tx))
kk=k+a*(x+y)
base=[kk*((1+b)*(1-l)-G)-A*(1-l),-kk*G,-kk*G+A*both(t*x,t*y)]
modes=[z,z*z-R(1,5),z**3-3*z/7,(715*z**7-1001*z**5+385*z**3-35*z)/64]
def at(f):return simplify(f.subs({x:0,y:0,w:0}))
def jet(f):
    return [at(hh)for hh in [f,f.diff(x),f.diff(x,x)/2,f.diff(x,y),f.diff(w),f.diff(w,w)/2,f.diff(x,w)]]
co=[]
for i,m in enumerate([Integer(1),l,D]):
    assert at(m.diff(x)+m.diff(w)*(slope[i] if i==2 else 0))==slope[i]
    co.append([jet(base[i])]+[jet(g.subs(z,m)) for g in modes])
def slack(i,j):
    block=co[i]
    return block[0][j]-sum(b0*row[j] for b0,row in zip([C,H,Z,h],block[1:]))
eq=[slack(i,0) for i in range(3)]+[slack(2,4),sum(mass[i]*slack(i,1) for i in range(3))]
sol=solve(eq,(k,C,H,Z),dict=True)[0]
print('Contact solution',sol)
assert sol=={k:R(25,9)-1144*h/75,C:R(1187,1050)-150124*h/21875,H:R(317,144)-190333*h/15000,Z:R(281,144)-36047*h/3000}
def test(i,n):
    c=co[i][n]
    d=slope[i] if i==2 else 0
    return c[2]+rho[i]*c[3]/2+(d*c[6]+d*d*c[5])*(1+rho[i])+mu[i]*c[1]
cost=sum(mass[i]*test(i,0) for i in range(3)).expand()
assert cost.coeff(a)==0
v=both(u,u)
assert at(v.diff(u)).subs(u,0)==0
assert at(v.diff(u,2)).subs(u,0)/4==R(-81,2375)
print('Price and cap',cost)
for n,label in enumerate([C,H,Z,h],1):
    L=sum(mass[i]*(mu[i]*g[n][0]+(1+rho[i])*(g[n][1]+(slope[i]*g[n][4] if i==2 else 0))) for i,g in enumerate(co))
    A=sum(mass[i]*rho[i]*g[n][0]/2 for i,g in enumerate(co))
    K=sum(mass[i]*test(i,n) for i in range(3))
    print(label,A,L,K)
    assert A>0
    cost-=label*(K-L**2/(4*A))
cost=cost.subs(sol).expand()
mx=solve([cost.diff(r),cost.diff(t)],(r,t))
print('Maximizers',mx)
print('Upper bound',cost.subs(mx).simplify())
assert simplify(cost+R(64390169139383,55094490000000)+R(109130408545301,14622906250000)*h+R(58,625)*(r+R(491,290))**2+R(81,2375)*(t-R(1327,600))**2)==0
print('PASS all symbolic identities')
