import math, random
def R(k1,k2,L):
    a=math.pi*L*(k1-k2); b=math.pi*L*(k1+k2)
    if b>600: return math.exp(a-b)*(1-math.exp(-2*a))/(1-math.exp(-2*b))
    return abs(math.sinh(a)/math.sinh(b))
def rho(k1,k2,L): return R(k1,k2,L)**2
ko=1.0
def roots(rhofun,alpha=.5,gamma=.2,I=1.0,Emax=60,N=60000):
    rhs=lambda E: alpha*(1-rhofun(E))*I-gamma*E
    pts=[];prev=rhs(0)
    for i in range(1,N+1):
        E=Emax*i/N; v=rhs(E)
        if (prev>0)!=(v>0):
            lo,hi=Emax*(i-1)/N,E
            for _ in range(80):
                m=.5*(lo+hi)
                if (rhs(lo)>0)==(rhs(m)>0): lo=m
                else: hi=m
            Er=.5*(lo+hi);h=1e-6
            sl=(rhs(Er+h)-rhs(Er-h))/(2*h)
            pts.append((round(Er,3),"stable" if sl<0 else "UNSTABLE"))
        prev=v
    return pts
# closure 1: opposite, work closes the gap, sharp step-like
def closeGap(E,k0=30.0,E1=1.0,p=8): return rho(ko+k0/(1+(E/E1)**p),ko,0.02)
print("rho(0)=",closeGap(0),"rho(2)=",closeGap(2))
for I in (0.5,1.0,1.5,2.0,3.0,4.0,5.0,8.0):
    print(" I",I,roots(closeGap,I=I,N=20000))
def updown(rhofun,Is,hold=400,dt=0.02,alpha=.5,gamma=.2):
    E=0.0;up=[];dn=[]
    f=lambda E,I: alpha*(1-rhofun(E))*I-gamma*E
    for I in Is:
        for _ in range(int(hold/dt)): E+=dt*f(E,I)
        up.append(E)
    for I in reversed(Is):
        for _ in range(int(hold/dt)): E+=dt*f(E,I)
        dn.append(E)
    return up,dn[::-1]
Is=[0.5+0.5*i for i in range(16)]
u,d=updown(closeGap,Is,hold=300,dt=0.05)
print("dynamic loop (closing-gap): max |up-down|",max(abs(a-b) for a,b in zip(u,d)),"area",sum(abs(a-b) for a,b in zip(u,d))*0.5)
print(" up",[round(x,2) for x in u]); print(" dn",[round(x,2) for x in d])
# md closure same protocol
mdc=lambda E: rho(ko+E,ko,0.02)
u,d=updown(mdc,Is,hold=300,dt=0.05)
print("dynamic loop (md closure): max",max(abs(a-b) for a,b in zip(u,d)))
# script-style test (state function by bisection) on bistable closure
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
print("script-style loop area on bistable closure:",sum(abs(a-b) for a,b in zip(upS,reversed(dnS))))
# also user example k_in = k_out/(1+E) AND "approach k_out" variants
for name,f in {"ko/(1+E)":lambda E: rho(ko/(1+E),ko,.02),
               "ko/(1+E) near-sharp L=.2":lambda E: rho(ko/(1+E),ko,.2),
               "ko+1/(1+E)":lambda E: rho(ko+1/(1+E),ko,.02),
               "ko+0.3/(1+E)  (weak gap)":lambda E: rho(ko+.3/(1+E),ko,.02)}.items():
    print(name,roots(f,N=20000))
# random monotone-closure uniqueness
random.seed(3);bad=0;tot=0
for _ in range(400):
    beta=random.uniform(0.05,5);L=random.uniform(0.005,1.0);al=random.uniform(.05,1);ga=random.uniform(.01,2);I=random.uniform(.1,10)
    f=lambda E: rho(ko+beta*E,ko,L)
    r=roots(f,alpha=al,gamma=ga,I=I,Emax=al*I/ga*1.01+1e-9,N=3000)
    tot+=1
    if len(r)!=1 or r[0][1]!="stable": bad+=1
print("monotone closure random params nonunique/unstable:",bad,"/",tot)
print("rho(E->inf), L=.02:",rho(1+1e7,1,.02),"vs e^{-4 pi L k_out}^2 =",math.exp(-4*math.pi*.02*2/2*1)**1)
# hysteresis rate scaling
def sweep(cubic,T,dt=0.05,h_amp=.6):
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
    print("T",T,"cubic",round(sweep(True,T),4),"convex",round(sweep(False,T),5))
print("cubic h_amp=.3 (below spinodal .385), T=3200:",sweep(True,3200,h_amp=.3))
print("cubic h_amp=.3 T=800:",sweep(True,800,h_amp=.3))
# closed-form quasi-static cubic loop magnitude
