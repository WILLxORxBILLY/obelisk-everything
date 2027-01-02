import math, sys
sys.path.insert(0,'.')
exec(open('adv3.py').read().split("# ---------- Derrick")[0])  # imports only
# reuse J,K,match from adv3 by exec of the vortex defs
src=open('adv3.py').read()
start=src.index("def J(n,z)"); end=src.index("# scan")
exec(src[start:end])
def root(m,lo,hi,steps=800):
    Es=[lo+(hi-lo)*i/steps for i in range(steps+1)];v=[match(E,m=m) for E in Es]
    for i in range(steps):
        if v[i]*v[i+1]<0:
            a,b=Es[i],Es[i+1]
            for _ in range(60):
                c=(a+b)/2
                if match(a,m=m)*match(c,m=m)<=0:b=c
                else:a=c
            return (a+b)/2
print("exact ground E: m=0",root(0,-5.99,-0.01),"m=1",root(1,-5.99,-0.01),"m=2",root(2,-5.99,-0.01))
# finite-volume radial (cell-centred), f regular, g=sqrt(r) f symmetric form
def fv(m,N,V0=6.0,R=2.0,rmax=14.0):
    dx=rmax/N; r=[(i+.5)*dx for i in range(N)]
    rp=[(i+1)*dx for i in range(N)]       # r_{i+1/2}
    rm=[i*dx for i in range(N)]           # r_{i-1/2}
    diag=[(rp[i]+rm[i])/(r[i]*dx*dx)+m*m/r[i]**2-(V0 if r[i]<R else 0) for i in range(N)]
    off=[-rp[i]/(dx*dx*math.sqrt(r[i]*r[i+1])) for i in range(N-1)]
    # sturm
    def cnt(x):
        c=0;d=diag[0]-x
        if d<0:c+=1
        for i in range(1,N):
            d=diag[i]-x-off[i-1]**2/d
            if d<0:c+=1
        return c
    a,b=-20,0
    for _ in range(80):
        c=(a+b)/2
        if cnt(c)>=1:b=c
        else:a=c
    E=(a+b)/2
    sh=E-1e-7;dd=[x-sh for x in diag];g=[1.0]*N
    for _ in range(6):
        c=off[:];bb=dd[:];d=g[:]
        for i in range(1,N):
            w=c[i-1]/bb[i-1];bb[i]-=w*c[i-1];d[i]-=w*d[i-1]
        x=[0]*N;x[-1]=d[-1]/bb[-1]
        for i in range(N-2,-1,-1):x[i]=(d[i]-c[i]*x[i+1])/bb[i]
        nr=math.sqrt(sum(y*y for y in x));g=[y/nr for y in x]
    f=[g[i]/math.sqrt(r[i]) for i in range(N)]
    if f[5]<0:f=[-y for y in f]
    pk=max(range(N),key=lambda i:f[i]**2)
    return E,r[pk],f[0]/max(f)
for m in (0,1):
    for N in (250,500,1000):
        print("FV m",m,"N",N,fv(m,N))
# Zeldovich: solve BC as WRITTEN
import cmath
g=0.7
for om,Om in [(1.2,.4),(.3,1.0)]:
    m=1;beta=g*(om-m*Om)/om
    # as written psi' = -i g (w-mO) psi, psi=e^{ikx}+R e^{-ikx}, k=w
    # ik(1-R) = -i g (w-mO)(1+R)  -> (1-R)= -beta(1+R) -> R=(1+beta)/(1-beta)
    Rw=(1+beta)/(1-beta); Rp=(1-beta)/(1+beta)
    print("w,Om",om,Om,"beta",beta,"R from BC as written",Rw,"1-R^2",1-Rw**2,"| R claimed",Rp,"1-R^2",1-Rp**2)
# verify claimed R solves psi'=+i g (w-mO) psi
for om,Om in [(1.2,.4),(.3,1.0),(.5,.4)]:
    beta=g*(om-Om)/om;R=(1-beta)/(1+beta);k=om
    psi=1+R;dpsi=1j*k*(1-R)
    print(om,Om,"psi'/psi",dpsi/psi,"+i g(w-mO)=",1j*g*(om-Om),"  -i g(w-mO)=",-1j*g*(om-Om))
# closed form random sweep incl. beta<-1
import random
random.seed(2);mx=0
for _ in range(100000):
    b=random.uniform(-5,5)
    if abs(1+b)<1e-3:continue
    R=(1-b)/(1+b);mx=max(mx,abs(1-R*R-4*b/(1+b)**2))
print("max identity err",mx)
# sign change: sign(1-R^2)==sign(beta) always
bad=0
for _ in range(100000):
    b=random.uniform(-5,5)
    if abs(1+b)<1e-3 or abs(b)<1e-9:continue
    R=(1-b)/(1+b)
    if (1-R*R>0)!=(b>0):bad+=1
print("sign mismatches",bad)
# pole
om=1.0;
for Om in [1.5,1.7/0.7*0+ (1+ 1/0.7)]:
    beta=g*(om-Om)/om;print("Omega",Om,"beta",beta)
# shadow
def lam(s,a,b):return (b-a)/((b-s)**2+(s-a)**2)
def I(s,n=200):
    acc=0
    for ia in range(n):
        a=s*(ia+.5)/n
        for ib in range(n):
            b=s+(1-s)*(ib+.5)/n
            acc+=lam(s,a,b)
    return acc*(s/n)*((1-s)/n)
for s in (0.25,0.4,0.45,0.49,0.5,0.51,0.55,0.6,0.75):
    print("I(%.2f)=%.6f"%(s,I(s)))
N=240
v119=I((119+.5)/N);v120=I((120+.5)/N)
print("sigma .49792 vs .50208:",v119,v120,v119-v120)
# analytic: I(s)=int_0^s da int_s^1 db (b-a)/((b-s)^2+(s-a)^2), x=s-a,y=b-s
# check behaviour with fine grid
print("I(.5) n=600",I(0.5,600))
