"""One surface patch under the conserving split: returned = r(s) I, taken in = (1 - r(s)) I.
Taken-in work changes the structure s beneath:  ds/dt = k (1 - r(s)) I - lam s.
Case H ('hardening', the sign seen when an amorphous film crystallises, LCO, arXiv 2604.21842,
or a semiconductor melts, SiGe, arXiv 2303.15977): r increasing in s.
Case S ('softening', the sign seen in snow aging, Warren 1982 / Wiscombe-Warren 1980: grain growth
lowers albedo): r decreasing in s.
PROVED in RESULT.md: in case H the right side is strictly decreasing in s, so exactly one rest
state, globally attracting. Here: case S shows two stable states, a fold, hysteresis in I, and
recovery rate -> 0 at the fold (critical slowing).
"""
import numpy as np
k,lam=1.0,1.0
rH=lambda s:0.2+0.6/(1+np.exp(-20*(s-0.5)))
rS=lambda s:0.8-0.6/(1+np.exp(-20*(s-0.5)))
def rest(r,I,n=40001):
    s=np.linspace(0,3,n)+1e-7; f=k*(1-r(s))*I-lam*s; out=[]
    for i in range(n-1):
        if f[i]*f[i+1]<0:
            x=s[i]-f[i]*(s[i+1]-s[i])/(f[i+1]-f[i]); fp=(f[i+1]-f[i])/(s[i+1]-s[i])
            out.append((round(x,4),round(fp,4)))   # fp<0 stable; -fp = recovery rate
    return out
print("I    | case H rest states (s, slope) | case S rest states (s, slope)")
for I in [0.4,0.6,0.7,0.8,0.9,1.0,1.1,1.2,1.4,2.0]:
    print(f"{I:4.2f} | {rest(rH,I)} | {rest(rS,I)}")
def sweep(r,Is,s0):
    s=s0; out=[]
    for I in Is:
        for _ in range(4000): s+=0.01*(k*(1-r(s))*I-lam*s)
        out.append(s)
    return np.array(out)
Is=np.round(np.arange(0.4,2.61,0.05),3)
up=sweep(rS,Is,0.0); dn=sweep(rS,Is[::-1],3.0)[::-1]
gap=[(I,round(u,3),round(d,3)) for I,u,d in zip(Is,up,dn) if abs(u-d)>0.05]
print("case S hysteresis window (I, s_up, s_down):",gap)
# recovery rate along the lower branch approaching the fold
for I in [1.0,1.3,1.4,1.45,1.5,1.52,1.53]:
    print("  lower-branch recovery rate at I=%.2f:"%I, [ -fp for s,fp in rest(rS,I) if s<0.4 and fp<0])
upH=sweep(rH,Is,0.0); dnH=sweep(rH,Is[::-1],3.0)[::-1]
print("case H max |up-down| =",round(float(np.max(np.abs(upH-dnH))),5))
