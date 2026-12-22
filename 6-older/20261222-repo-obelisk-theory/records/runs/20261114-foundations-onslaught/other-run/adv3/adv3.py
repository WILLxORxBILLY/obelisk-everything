import math, random, sys
sys.path.insert(0,'/tmp/obelisk-foundations-onslaught-20261114')
from common_num import simpson
# ---------- Derrick
print("== Derrick")
T_exact = 3*math.sqrt(math.pi)/8
V_exact = math.sqrt(math.pi)/(4*2**1.5)
print("closed forms T,V", T_exact, V_exact)
print("code-style T+3V", T_exact+3*V_exact)
print("with 1/2 on gradient: T/2+3V", T_exact/2+3*V_exact, " dE/dlam =", -(T_exact/2+3*V_exact))
# any lump with V>=0, nonzero: sign is forced, test random profiles
random.seed(1)
def lump(a,b,c):
    N=4000; rmax=15; rs=[];Tp=[];Vp=[]
    for i in range(N+1):
        r=rmax*i/N
        phi=math.exp(-a*r*r)+b*math.exp(-c*(r-1.5)**2)
        h=1e-5
        d=(math.exp(-a*(r+h)**2)+b*math.exp(-c*(r+h-1.5)**2)-math.exp(-a*(r-h)**2)-b*math.exp(-c*(r-h-1.5)**2))/(2*h)
        rs.append(r);Tp.append(d*d*r*r);Vp.append(phi**4*r*r)
    return simpson(rs,Tp),simpson(rs,Vp)
mn=1e9
for _ in range(20):
    T,V=lump(random.uniform(.05,3),random.uniform(-2,2),random.uniform(.05,3))
    mn=min(mn,T/2+3*V)
print("min over 20 random profiles of T/2+3V (all positive => test non-discriminating):",mn)
# true static solution test: does a real solution exist? 3D, -lap phi + 4 phi^3=0 radial: shoot phi(0)=1 and see decay
def shoot(p0,rmax=30,h=1e-3):
    # phi''+2/r phi' = 4 phi^3 (V=phi^4, V'=4phi^3), RK4 in r
    r=1e-6;p=p0;q=0.0
    def f(r,p,q): return q, 4*p**3-2*q/r
    while r<rmax:
        k1=f(r,p,q);k2=f(r+h/2,p+h/2*k1[0],q+h/2*k1[1]);k3=f(r+h/2,p+h/2*k2[0],q+h/2*k2[1]);k4=f(r+h,p+h*k3[0],q+h*k3[1])
        p+=h/6*(k1[0]+2*k2[0]+2*k3[0]+k4[0]);q+=h/6*(k1[1]+2*k2[1]+2*k3[1]+k4[1]);r+=h
        if abs(p)>1e3: return r,p
    return r,p
print("static radial solution phi(0)=1, phi'(0)=0: ends at", shoot(1.0,rmax=10,h=2e-3), "(grows, never decays: no localized static solution)")
# ---------- Vortex independent
print("== Vortex")
def J(n,z):
    s=0;t=(z/2)**n/math.factorial(n)
    for k in range(60):
        s+=t; t*=-(z/2)**2/((k+1)*(k+1+n))
    return s
def K(n,z):
    N=4000;tm=12.0;h=tm/N
    f=lambda t: math.exp(-z*math.cosh(t))*math.cosh(n*t)
    return simpson([i*h for i in range(N+1)],[f(i*h) for i in range(N+1)])
def match(E,V0=6.0,R=2.0,m=1):
    q=math.sqrt(V0+E);kp=math.sqrt(-E)
    J_=J(m,q*R); Jp=q*(J(m-1,q*R)-m/(q*R)*J_) if m>0 else -q*J(1,q*R)
    K_=K(m,kp*R); Kp=-kp*(K(m-1,kp*R)+m/(kp*R)*K_) if m>0 else -kp*K(1,kp*R)
    return Jp*K_-Kp*J_   # zero when logderivs match
# scan
Es=[-5.99+0.01*i for i in range(0,598)]
vals=[match(E) for E in Es]
roots=[]
for i in range(len(Es)-1):
    if vals[i]*vals[i+1]<0:
        a,b=Es[i],Es[i+1]
        for _ in range(60):
            c=(a+b)/2
            if match(a)*match(c)<=0:b=c
            else:a=c
        roots.append((a+b)/2)
print("continuum matching roots m=1 (E<0):",roots)
# Sturm count for discrete H
def sturm_count(diag,off,x):
    c=0;d=diag[0]-x
    if d<0:c+=1
    for i in range(1,len(diag)):
        if d==0:d=1e-300
        d=diag[i]-x-off[i-1]**2/d
        if d<0:c+=1
    return c
def build(m,V0=6.0,R=2.0,rmax=14.0,N=500):
    dx=rmax/(N+1);rs=[(i+1)*dx for i in range(N)]
    diag=[2/dx**2+(m*m-.25)/r**2+(-V0 if r<R else 0) for r in rs]
    off=[-1/dx**2]*(N-1)
    return dx,rs,diag,off
dx,rs,diag,off=build(1)
print("discrete m=1: #eigs below -3.0:",sturm_count(diag,off,-3.0)," below -3.6:",sturm_count(diag,off,-3.6)," below -3.5:",sturm_count(diag,off,-3.5)," below 0:",sturm_count(diag,off,0.0))
# discrete lowest by bisection
a,b=-10,0
for _ in range(80):
    c=(a+b)/2
    if sturm_count(diag,off,c)>=1:b=c
    else:a=c
print("discrete ground E (m=1):",(a+b)/2)
# resolution check
for N in (250,500,1000,2000):
    dx_,rs_,d_,o_=build(1,N=N)
    a,b=-10,0
    for _ in range(80):
        c=(a+b)/2
        if sturm_count(d_,o_,c)>=1:b=c
        else:a=c
    print(" N",N,"E0",(a+b)/2)
# Rayleigh quotient with a trial vector: continuum exact function sampled
E=roots[0] if roots else -3.5327
q=math.sqrt(6+E);kp=math.sqrt(-E)
# amplitude match
A=1.0; B=J(1,q*2)/K(1,kp*2)
def f_exact(r): return J(1,q*r) if r<2 else B*K(1,kp*r)
u=[math.sqrt(r)*f_exact(r) for r in rs]
nrm=math.sqrt(sum(x*x for x in u));u=[x/nrm for x in u]
Hu=[0]*len(u)
for i in range(len(u)):
    Hu[i]=diag[i]*u[i]+(off[i-1]*u[i-1] if i else 0)+(off[i]*u[i+1] if i+1<len(u) else 0)
print("Rayleigh quotient of exact Bessel trial on the grid:",sum(a*b for a,b in zip(u,Hu)), " exact root:",E)
# tail slope vs exact sqrt(r)K1 log slope
def logu(r): return math.log(math.sqrt(r)*K(1,kp*r))
print("exact sqrt(r)K1 log-slope 6->9:",(logu(9)-logu(6))/3,"  -kappa:",-kp)
# ---------- m=0 one-off (same discretization/Dirichlet)
print("== m=0 one-off")
def ground(m,N=500):
    dx,rs,diag,off=build(m,N=N)
    a,b=-20,0
    for _ in range(80):
        c=(a+b)/2
        if sturm_count(diag,off,c)>=1:b=c
        else:a=c
    E=(a+b)/2
    # eigenvector via inverse iteration with tridiagonal solve
    n=len(diag)
    sh=E-1e-6
    dd=[x-sh for x in diag]
    u=[1.0]*n
    for _ in range(6):
        c=off[:];b_=dd[:];d=u[:]
        for i in range(1,n):
            w=c[i-1]/b_[i-1];b_[i]-=w*c[i-1];d[i]-=w*d[i-1]
        x=[0]*n;x[-1]=d[-1]/b_[-1]
        for i in range(n-2,-1,-1):x[i]=(d[i]-c[i]*x[i+1])/b_[i]
        nr=math.sqrt(sum(y*y for y in x));u=[y/nr for y in x]
    f=[u[i]/math.sqrt(rs[i]) for i in range(n)]
    if f[10]<0:f=[-y for y in f]
    pk=max(range(n),key=lambda i:f[i]**2)
    return E,rs[pk],f[0]/max(f),f[0]/rs[0]**m if m else f[0], f[2]/rs[2]**m if m else f[2]
for m in (0,1,2):
    print("m",m,"E,peak r,f0/fmax,f0/r^m,f2/r^m:",ground(m))
# Frobenius change reported
E1=ground(1); print("m=1 relative change f/r first vs third:",abs(E1[4]-E1[3])/abs(E1[3]))
# m=0 discrete Hardy: refine N to see whether f(0)/fmax tends to nonzero
for N in (250,500,1000,2000):
    print(" m=0 N",N,ground(0,N)[:3])
