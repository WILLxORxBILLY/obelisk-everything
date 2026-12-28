import random, math, cmath
random.seed(1)
def comp(a,b): return (a-b)/(a+b)
for _ in range(1000):
    a,b,c=[random.uniform(0.01,50) for _ in range(3)]
    assert abs(comp(a,b)-math.tanh(0.5*math.log(a/b)))<1e-12
    x,y=comp(a,b),comp(b,c); assert abs((x+y)/(1+x*y)-comp(a,c))<1e-12
    s=random.uniform(.1,10); assert abs(comp(s*a,s*b)-comp(a,b))<1e-12
print("2->1",comp(2,1),"11->10",comp(11,10))
x,y=comp(3,0),comp(0,4); print("mid zero",x,y,"1+xy",1+x*y,"direct",comp(3,4))
x,y=comp(0,2),comp(2,0); print("both ends zero",x,y,"num",x+y,"den",1+x*y)
# tanh L3 composition, exact via atanh (moderate args)
for _ in range(1000):
    cU=random.uniform(.5,5);d1,d2=random.uniform(-5,5),random.uniform(-5,5)
    n=lambda D: math.tanh(D/(2*cU)); x,y=n(d1),n(d2)
    v=(x+y)/(1+x*y); assert abs(v-n(d1+d2))<1e-9 and abs(v)<1
m0=0.7;G=lambda m:2+math.sin(m);dl=math.cos(m0)/G(m0)
for dm in [1e-1,1e-2,1e-3]:
    v=comp(G(m0-dm),G(m0)); print("dm",dm,"val",v,"ratio to -(1/2)dlnG*dm",v/(-0.5*dl*dm))
for R,A in [(3,1),(10,8),(2.0001,0.0001)]: print("stream net",R-A,"form",(R-A)/(R+A))
# book
X,S=4,3
inS=[[random.uniform(0,.3) for s in range(S)] for x in range(X)]
outS=[[random.uniform(0,.3) for x in range(X)] for s in range(S)]
cast=[random.uniform(0,2) for x in range(X)]
arr=[sum(inS[x][s]*cast[x] for x in range(X)) for s in range(S)]
back=[random.uniform(-1,2)*arr[s] for s in range(S)]
taken=[arr[s]-back[s] for s in range(S)]
own=[random.uniform(0,1) for s in range(S)]
sup=[random.uniform(0,1) for x in range(X)];lp=[random.uniform(0,1) for x in range(X)]
ret=[sum(outS[s][x]*(back[s]+own[s]) for s in range(S)) for x in range(X)]
dU=sum(sup[x]-cast[x]+ret[x]-lp[x] for x in range(X))
lostIn=sum((1-sum(inS[x]))*cast[x] for x in range(X))
lostOut=sum((1-sum(outS[s]))*(back[s]+own[s]) for s in range(S))
rest=lostIn+lostOut+sum(lp)-sum(sup)
print("book -dU",-dU,"sec4 claim",sum(taken[s]-own[s] for s in range(S))+rest)
print("break surface line (taken+1 each): claim",sum(taken[s]+1-own[s] for s in range(S))+rest,"-dU unchanged",-dU)
# IBP in cylindrical (r,h), g=d, outside cone 0<h<1, r<2
def J(r,h): return (math.sin(r+2*h), math.cos(3*r-h)*r+0.3)
g=lambda r,h:r+h-1
def divJ(r,h,e=1e-6):
    return ((r+e)*J(r+e,h)[0]-(r-e)*J(r-e,h)[0])/(2*e)/r+(J(r,h+e)[1]-J(r,h-e)[1])/(2*e)
M=800;lhs=0;vol=0
for i in range(M):
  h=(i+.5)/M
  for j in range(M):
    r=2*(j+.5)/M
    if r+h>1:
      dV=r*(1/M)*(2/M); lhs+=g(r,h)*divJ(r,h)*dV; vol+=(J(r,h)[0]*1+J(r,h)[1]*1)*dV
K=4000
b=sum(g(2,(k+.5)/K)*J(2,(k+.5)/K)[0]*2/K for k in range(K))
b+=sum(g(2*(k+.5)/K,1)*J(2*(k+.5)/K,1)[1]*(2*(k+.5)/K)*2/K for k in range(K))
b-=sum(g(1+(k+.5)/K,0)*J(1+(k+.5)/K,0)[1]*(1+(k+.5)/K)/K for k in range(K))
print("int g divJ",lhs,"leak - int J.grad g (cone term 0)",b-vol)
k=1.7
for _ in range(4):
    A=complex(random.gauss(0,1),random.gauss(0,1));B=complex(random.gauss(0,1),random.gauss(0,1));xi=random.uniform(-3,3)
    psi=A*cmath.exp(-1j*k*xi)+B*cmath.exp(1j*k*xi); dp=-1j*k*A*cmath.exp(-1j*k*xi)+1j*k*B*cmath.exp(1j*k*xi)
    pin=.5*(psi+1j/k*dp);pout=.5*(psi-1j/k*dp); z=dp/psi
    print("flux",round((psi.conjugate()*dp).imag,9),round(k*(abs(pout)**2-abs(pin)**2),9),"ratio",round((abs(pin)**2-abs(pout)**2)/(abs(pin)**2+abs(pout)**2),9),round(-2*k*z.imag/(k*k+abs(z)**2),9))
