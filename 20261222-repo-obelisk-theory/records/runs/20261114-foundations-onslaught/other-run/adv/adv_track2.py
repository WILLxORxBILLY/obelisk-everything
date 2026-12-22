import math, cmath, random
from fractions import Fraction
import sys
sys.path.insert(0,'/tmp/obelisk-foundations-onslaught-20261114')
from common_num import places, kernel_vector, angular_weights, apply_weights

def R(k1,k2,L):
    return abs(math.sinh(math.pi*L*(k1-k2))/math.sinh(math.pi*L*(k1+k2)))
def rho(k1,k2,L): return R(k1,k2,L)**2

# 1. independent derivative: central difference over random grid, also analytic via cosh form
random.seed(1); bad=0; n=0
for _ in range(20000):
    k2=random.uniform(0.01,5); k1=k2+random.uniform(1e-3,5); L=random.uniform(0.005,3)
    if math.pi*L*(k1+k2)>300: continue
    h=1e-6*max(1,k1)
    fd=(rho(k1+h,k2,L)-rho(k1-h,k2,L))/(2*h)
    u=math.pi*L
    an=2*(math.sinh(u*(k1-k2))/math.sinh(u*(k1+k2)))*u*(math.cosh(u*(k1-k2))*math.sinh(u*(k1+k2))-math.sinh(u*(k1-k2))*math.cosh(u*(k1+k2)))/math.sinh(u*(k1+k2))**2
    n+=1
    if fd<=0 and rho(k1,k2,L)>1e-20 and abs(fd)>1e-12: bad+=1
    if abs(fd-an)>1e-4*max(abs(an),1e-9)+1e-10: bad+=1
print("1. sign/derivative random",n,"bad",bad)
# edges
print(" k2->0:", [ (k2, rho(1.5,k2,0.5)) for k2 in (1e-1,1e-3,1e-6)])
print(" k1 slightly > k2 dRho/dk1 ->0:", (rho(1+1e-4,1,0.5)-rho(1,1,0.5))/1e-4)
# d rho/dk2 sign (should be negative)
print(" drho/dk2 (k1=2,k2=1,L=.3):", (rho(2,1+1e-6,.3)-rho(2,1-1e-6,.3))/2e-6)

# 2. Fresnel limit, tight tolerance, scaling
k1,k2=1.7,0.9
fr=(k1-k2)/(k1+k2)
for L in (1e-1,1e-2,1e-3,1e-4,1e-6):
    print(" L",L,"R",R(k1,k2,L),"err",R(k1,k2,L)-fr, "err/L^2", (R(k1,k2,L)-fr)/L**2)
# L monotone
Ls=[0.001*1.2**i for i in range(60)]
Rs=[R(1.7,0.9,L) for L in Ls]
print(" R monotone decreasing in L:", all(b<a for a,b in zip(Rs,Rs[1:])))

# independent Helmholtz via transfer matrix of many thin constant slabs
def tm_R(k1,k2,L,Z=None,N=200000):
    if Z is None: Z=max(14*L,6)
    kk=lambda z: math.sqrt(0.5*(k1*k1+k2*k2)+0.5*(k2*k2-k1*k1)*math.tanh(z/(2*L)))
    zs=[-Z+2*Z*(i+0.5)/N for i in range(N)]; dz=2*Z/N
    # state (psi,psi') propagate from -Z to Z across constant-k slabs (real rotation)
    # Take incoming side psi = e^{ik1 z}+r e^{-ik1 z}, transmitted t e^{ik2 z}; compute via two independent solutions
    def prop(psi,dpsi,k):
        c,s=math.cos(k*dz),math.sin(k*dz)
        return psi*c+dpsi*s/k, -psi*k*s+dpsi*c
    # solution transmitted-like: start at -Z with e^{ik1 z}: (psi, dpsi)
    out=[]
    for sgn in (1,-1):
        psi=cmath.exp(sgn*1j*k1*(-Z)); dpsi=sgn*1j*k1*psi
        for z in zs: psi,dpsi=prop(psi,dpsi,kk(z))
        out.append((psi,dpsi))
    # at +Z: a e^{ik1 z} solution -> alpha e^{ik2 z}+beta e^{-ik2 z}; transmitted-only requires beta=0
    def beta(psi,dpsi): return 0.5*(psi - dpsi/(1j*k2))*cmath.exp(1j*k2*Z)
    b1,b2=beta(*out[0]),beta(*out[1])
    # incident coefficient a1=1, reflected a2=r: b1 + r b2=0
    return abs(b1/b2)
for (a,b,L) in [(1.6,1.0,0.35),(2.5,0.7,0.2),(1.2,1.1,1.0)]:
    print(" TM",a,b,L,tm_R(a,b,L,N=60000),R(a,b,L))
# reversed direction (k_in<k_out)
print(" swap symmetric:",R(1.0,1.6,.35),R(1.6,1.0,.35))

# 3. closure dependence
def fixed_points(rhofun,alpha=.5,gamma=.2,I=1.0,Emax=60,N=60000):
    rhs=lambda E: alpha*(1-rhofun(E))*I-gamma*E
    pts=[]
    prev=rhs(0); 
    for i in range(1,N+1):
        E=Emax*i/N; v=rhs(E)
        if prev*v<0:
            lo,hi=Emax*(i-1)/N,E
            for _ in range(80):
                m=.5*(lo+hi)
                if rhs(lo)*rhs(m)<=0: hi=m
                else: lo=m
            Er=.5*(lo+hi); h=1e-6
            slope=(rhs(Er+h)-rhs(Er-h))/(2*h)
            pts.append((round(Er,4),"stable" if slope<0 else "UNSTABLE",round(slope,4)))
        prev=v
    return pts
ko=1.0
cl={
 "k_in=k_out+E (md)":lambda E: rho(ko+E,ko,0.02),
 "k_in=k_out/(1+E) [user ex.]":lambda E: rho(ko/(1+E),ko,0.02),
 "k_in=k_out+0.5E":lambda E: rho(ko+.5*E,ko,0.02),
 "k_in=k_out+3/(1+E) (closes gap)":lambda E: rho(ko+3/(1+E),ko,0.02),
 "k_in=k_out+3/(1+E^2/.2)":lambda E: rho(ko+3/(1+E*E/.2),ko,0.02),
 "k_in=k_out+3exp(-E/.3)":lambda E: rho(ko+3*math.exp(-E/.3),ko,0.02),
}
for name,f in cl.items():
    for L in (0.02,):
        print("3.",name,"->",fixed_points(f))
# bistability closure: sweep I with dynamic ODE (state carried) vs the script's state-function method
def closeGap(E): return rho(ko+6*math.exp(-(E/0.4)**2*3),ko,0.02)
for I in (0.3,0.6,1.0,1.5,2.0,3.0):
    print("  I",I,fixed_points(closeGap,I=I))
def dyn_sweep(rhofun,Is,alpha=.5,gamma=.2,dt=0.01,hold=300):
    E=0.0; out=[]
    for I in Is:
        for _ in range(int(hold/dt)):
            E+= dt*(alpha*(1-rhofun(E))*I-gamma*E)
        out.append(E)
    return out
Is=[0.2+0.1*i for i in range(40)]
up=dyn_sweep(closeGap,Is,hold=200,dt=0.02)
# continue from state: down sweep
def dyn_updown(rhofun,Is,hold=200,dt=0.02,alpha=.5,gamma=.2):
    E=0.0; up=[];dn=[]
    for I in Is:
        for _ in range(int(hold/dt)): E+=dt*(alpha*(1-rhofun(E))*I-gamma*E)
        up.append(E)
    for I in reversed(Is):
        for _ in range(int(hold/dt)): E+=dt*(alpha*(1-rhofun(E))*I-gamma*E)
        dn.append(E)
    return up,dn[::-1]
Is=[0.1+0.1*i for i in range(30)]
u,d=dyn_updown(closeGap,Is)
print(" dynamic up/down loop area (closing-gap closure):",sum(abs(a-b) for a,b in zip(u,d))*0.1, "max gap",max(abs(a-b) for a,b in zip(u,d)))
u,d=dyn_updown(cl["k_in=k_out+E (md)"],Is)
print(" dynamic up/down area (md closure):",sum(abs(a-b) for a,b in zip(u,d))*0.1)
# script's method tautology on bistable closure
def Estar_script(rhofun,I_,alpha=.5,gamma=.2):
    lo,hi=0.0,8.0
    r=lambda E: alpha*(1-rhofun(E))*I_-gamma*E
    if r(0)<=0: return 0.0
    for _ in range(50):
        mid=.5*(lo+hi)
        if r(mid)>0: lo=mid
        else: hi=mid
    return .5*(lo+hi)
Is2=[0.2+0.1*i for i in range(20)]
upS=[Estar_script(closeGap,i) for i in Is2]; dnS=[Estar_script(closeGap,i) for i in reversed(Is2)]
print(" script-style loop test on BISTABLE closure area:",sum(abs(a-b) for a,b in zip(upS,reversed(dnS))))

# monotone-closure large rhoprime check: uniqueness for ranges of beta, L, alpha, gamma random
random.seed(3); multi=0;tot=0
for _ in range(300):
    beta=random.uniform(0.05,5);L=random.uniform(0.005,1.0);al=random.uniform(.05,1);ga=random.uniform(.01,2);I=random.uniform(.1,10)
    f=lambda E: rho(ko+beta*E,ko,L)
    fp=fixed_points(f,alpha=al,gamma=ga,I=I,Emax=max(60,al*I/ga*2),N=4000)
    tot+=1
    if len(fp)!=1 or fp[0][1]!="stable": multi+=1
print("3b. monotone closure random params: non-unique/non-stable",multi,"of",tot)
# saturation of rho at finite L
print(" rho(E->inf) at L=.02:",rho(1+1e6,1,.02)," e^{-4piL}=",math.exp(-4*math.pi*.02)**1)

# 4. hysteresis rate scaling
def sweep(cubic,T,dt=0.02,h_amp=.6):
    m=0.0;steps=int(T/dt);area=0.0;hp=None;mp=0.0
    for s in range(steps):
        ph=s/steps
        h=-h_amp+4*h_amp*ph if ph<.5 else h_amp-4*h_amp*(ph-.5)
        dm=(-m**3+m+h) if cubic else (-m+h)
        m+=dt*dm
        if hp is not None: area+=.5*(m+mp)*(h-hp)
        hp,mp=h,m
    return area
for T in (100,400,1600,6400):
    print("4. T",T,"cubic",sweep(True,T,dt=0.05),"convex",sweep(False,T,dt=0.05))
# cubic with h_amp below spinodal 0.385
print("  cubic h_amp=0.3 (below spinodal):",sweep(True,3200,dt=.05,h_amp=.3))
# also initial condition: script starts m=0 at h=-0.6 transient; check area start-up artifact
