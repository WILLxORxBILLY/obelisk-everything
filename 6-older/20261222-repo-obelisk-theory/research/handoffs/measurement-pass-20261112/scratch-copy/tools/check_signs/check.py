import math, random
random.seed(1)

def run(rho0, Ifun, kap, lam, Tend, dt):
    """Euler; returns lists of t, rho, I, K (kept flow), B (sent-back flow)."""
    n = int(round(Tend/dt)); rho = rho0
    ts=[0.0]; rs=[rho]; Is=[]; Ks=[]; Bs=[]
    for i in range(n):
        t = i*dt; I = Ifun(t)
        K = (1-rho)*I; B = rho*I
        Is.append(I); Ks.append(K); Bs.append(B)
        rho = rho + dt*(kap*K - lam*rho)
        ts.append((i+1)*dt); rs.append(rho)
    return ts, rs, Is, Ks, Bs

# ---- 1. Step 1 identity with time-varying I
kap, lam, dt, Tend = 1.3, 0.4, 1e-4, 12.0
Ifun = lambda t: 2 + math.sin(1.7*t) + 1.5*(1 if (t%3)<1 else 0)
ts, rs, Is, Ks, Bs = run(0.8, Ifun, kap, lam, Tend, dt)
n=len(Ks)
# discrete-exact analogue of the integral for Euler: rho_n = rho0 (1-lam dt)^n + kap dt sum K_i (1-lam dt)^(n-1-i)
a = 1-lam*dt
disc = rs[0]*a**n + kap*dt*sum(Ks[i]*a**(n-1-i) for i in range(n))
cont = rs[0]*math.exp(-lam*Tend) + kap*dt*sum(Ks[i]*math.exp(-lam*(Tend-(i+0.5)*dt)) for i in range(n))
# explicit arrival form: rho' = kap I - (kap I + lam) rho
cum = [0.0]*(n+1)
for i in range(n): cum[i+1]=cum[i]+(kap*Is[i]+lam)*dt
expl = rs[0]*math.exp(-cum[n]) + sum(kap*Is[i]*dt*math.exp(-(cum[n]-cum[i+1])) for i in range(n))
print("STEP1 rho(T) euler=%.8f  kept-kernel(discrete)=%.8f  kept-kernel(exp)=%.8f  arrival-form=%.8f"%(rs[-1],disc,cont,expl))
print("STEP1 min/max rho along run: %.4f %.4f"%(min(rs),max(rs)))

# ---- 2. regressions across patches
def ols(X, y):
    p=len(X[0]); A=[[sum(x[i]*x[j] for x in X) for j in range(p)] for i in range(p)]
    b=[sum(x[i]*yy for x,yy in zip(X,y)) for i in range(p)]
    # gaussian elimination
    M=[A[i]+[b[i]] for i in range(p)]
    for c in range(p):
        piv=max(range(c,p),key=lambda r:abs(M[r][c])); M[c],M[piv]=M[piv],M[c]
        for r in range(p):
            if r!=c:
                f=M[r][c]/M[c][c]
                for k in range(c,p+1): M[r][k]-=f*M[c][k]
    return [M[i][p]/M[i][i] for i in range(p)]

def patches(N, w, Ivar, rho0var, kap=1.0, lam=0.5, dt=0.01, Ttot=None, varyI_time=True):
    rows=[]
    Ttot = Ttot or w
    for _ in range(N):
        rho0 = random.random() if rho0var else 0.3
        base = random.uniform(0.5,4.0) if Ivar else 2.0
        # piecewise-constant random arrivals in time
        seg = [base*random.uniform(0.3,1.7) if varyI_time else base for _ in range(int(Ttot)+2)]
        f = lambda t, seg=seg: seg[int(t)]
        ts,rs,Is,Ks,Bs = run(rho0,f,kap,lam,Ttot,dt)
        n=len(Ks); m=int(round(w/dt))
        Kw=sum(Ks[n-m:])*dt; Bw=sum(Bs[n-m:])*dt; Iw=sum(Is[n-m:])*dt
        Kexp=sum(Ks[i]*math.exp(-lam*(n-i)*dt) for i in range(n-m,n))*dt
        rows.append((rs[-1],Kw,Bw,Iw,Kexp))
    return rows

for label,w,Ivar,rv in [("same I level, rho0 varies, w=1",1,False,True),
                        ("same I level, rho0 varies, w=6",6,False,True),
                        ("I level varies, rho0 varies, w=1",1,True,True),
                        ("I level varies, rho0 varies, w=6",6,True,True),
                        ("I level varies, rho0 fixed, w=1",1,True,False)]:
    rows=patches(300,w,Ivar,rv)
    y=[r[0] for r in rows]
    bK=ols([(1,r[1]) for r in rows],y)
    bKB=ols([(1,r[1],r[2]) for r in rows],y)
    bKI=ols([(1,r[1],r[3]) for r in rows],y)
    bEB=ols([(1,r[4],r[2]) for r in rows],y)
    print("%-36s rho~K: K=%+.3f | rho~K+B: K=%+.3f B=%+.3f | rho~K+I: K=%+.3f I=%+.3f | rho~Kexp+B: Kexp=%+.3f B=%+.3f"%(
        label,bK[1],bKB[1],bKB[2],bKI[1],bKI[2],bEB[1],bEB[2]))

# ---- 3. saturation / rest identities at steady I
for I in [0.5,1,2,4,8,16,64]:
    k,l=1.0,0.5; rs_=k*I/(k*I+l); Kst=(1-rs_)*I
    print("I=%5.1f rho*=%.4f kept rate=%.4f (lam/kap=%.2f) (1-rho*)(kI+l)=%.4f"%(I,rs_,Kst,l/k,(1-rs_)*(k*I+l)))
