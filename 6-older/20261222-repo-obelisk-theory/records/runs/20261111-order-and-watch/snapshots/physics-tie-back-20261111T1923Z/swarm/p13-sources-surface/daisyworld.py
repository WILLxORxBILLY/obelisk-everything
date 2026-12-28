"""Watson & Lovelock (1983) Daisyworld, equations as transcribed from the
author-hosted text (jameslovelock.org): 
 da_w/dt = a_w (x beta_w - gamma), da_b/dt = a_b (x beta_b - gamma), x = p - a_w - a_b
 beta(T) = 1 - 0.003265 (22.5 - T)^2   (T in Celsius), zero outside (5,40)
 A = a_g A_g + a_w A_w + a_b A_b,  a_g = p - a_w - a_b (bare fertile ground; p = 1)
 sigma (T_e+273)^4 = S L (1 - A)
 T_i = q' (A - A_i) + T_e   (linearised local temperature, q' = 20 K)
 A_w=0.75, A_g=0.5, A_b=0.25, gamma=0.3, p=1, S = 9.17e5 erg/cm2/s = 917 W/m2.
Sweep L up then down; seed small daisy populations (0.01) where absent.
"""
import numpy as np
sig=5.67e-8; S=917.0; q=20.0; Aw,Ag,Ab=0.75,0.5,0.25; gam=0.3; p=1.0
def beta(T): 
    b=1-0.003265*(22.5-T)**2
    return np.where((T>5)&(T<40),b,0.0)
def temps(aw,ab,L):
    ag=p-aw-ab; A=ag*Ag+aw*Aw+ab*Ab
    Te=(S*L*(1-A)/sig)**0.25-273
    return Te, q*(A-Aw)+Te, q*(A-Ab)+Te, A
def settle(aw,ab,L,dt=0.05,n=20000):
    for _ in range(n):
        aw=max(aw,0.01); ab=max(ab,0.01)  # seeding
        Te,Tw,Tb,A=temps(aw,ab,L); x=p-aw-ab
        aw+=dt*aw*(x*beta(Tw)-gam); ab+=dt*ab*(x*beta(Tb)-gam)
        aw=min(max(aw,0),1); ab=min(max(ab,0),1)
    return aw,ab
Ls=np.round(np.arange(0.5,1.81,0.02),3)
def sweep(order):
    aw,ab=0.01,0.01; out={}
    for L in order:
        aw,ab=settle(aw,ab,L); Te,_,_,A=temps(aw,ab,L); out[L]=(aw,ab,Te)
    return out
up=sweep(Ls); down=sweep(Ls[::-1])
def bare(L): return (S*L*(1-Ag)/sig)**0.25-273
print(" L    | up: aw   ab   Te  | down: aw   ab   Te | bare Te")
for L in Ls[::3]:
    u=up[L]; d=down[L]
    print(f"{L:5.2f} | {u[0]:.2f} {u[1]:.2f} {u[2]:6.1f} | {d[0]:.2f} {d[1]:.2f} {d[2]:6.1f} | {bare(L):6.1f}")
def life(o): 
    ok=[L for L in Ls if o[L][0]+o[L][1]>0.03]; return (min(ok),max(ok)) if ok else None
print("life range (sweep up):",life(up)," (sweep down):",life(down))
# regulation: span of Te where life exists vs bare-planet span over same L
lo,hi=life(up); sel=[L for L in Ls if lo<=L<=hi]
print("Te span with daisies over that range: %.1f..%.1f C; bare planet: %.1f..%.1f C"%(
 min(up[L][2] for L in sel),max(up[L][2] for L in sel),bare(lo),bare(hi)))
hyst=[L for L in Ls if abs((up[L][0]+up[L][1])-(down[L][0]+down[L][1]))>0.05]
print("luminosities with hysteresis (up != down):",hyst)
# abrupt edge: jump in Te at upper end of up-sweep
i=list(Ls).index(hi)
print("Te at L=%.2f (last alive, up) = %.1f ; at L=%.2f = %.1f"%(hi,up[hi][2],Ls[i+1],up[Ls[i+1]][2]))
