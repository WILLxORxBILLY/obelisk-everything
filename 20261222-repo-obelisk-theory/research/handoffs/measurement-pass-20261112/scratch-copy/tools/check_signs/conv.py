import math
kap, lam, Tend = 1.3, 0.4, 12.0
Ifun = lambda t: 2 + math.sin(1.7*t) + 1.5*(1 if (t%3)<1 else 0)
for dt in [1e-3,1e-4,2e-5]:
    n=int(round(Tend/dt)); rho=0.8; r0=rho; Is=[]
    for i in range(n):
        I=Ifun(i*dt); Is.append(I); rho+=dt*(kap*(1-rho)*I-lam*rho)
    # exact discrete arrival form: rho_{i+1}=rho_i(1-c_i dt)+kap I_i dt
    P=1.0; acc=0.0
    for i in reversed(range(n)):
        acc+=kap*Is[i]*dt*P; P*=(1-(kap*Is[i]+lam)*dt)
    print(dt, rho, r0*P+acc)
