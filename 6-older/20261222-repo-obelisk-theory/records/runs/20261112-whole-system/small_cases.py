# tracker #166: exact and numerical small cases checked before the Lean work (agent-written, alpha-trion)
from fractions import Fraction as F
import random
# C-049 one place one patch: rho*(I)=I/(I+3/4), Phi(e)=3*b/(b+1), b=rho*(e)*e
def phi1(e):
    rho=e/(e+F(3,4)); b=rho*e; return 3*b/(b+1)
for e in [F(0),F(1,2),F(3,2)]: print(e, phi1(e))
# iterate from bottom and top
x=0.0
for _ in range(200): x=float(phi1(F(x)) if False else 3*(x*x/(x+.75))/((x*x/(x+.75))+1))
print("from bottom",x)
x=3.0
for _ in range(200): x=3*(x*x/(x+.75))/((x*x/(x+.75))+1)
print("from top",x)
# random many-place many-patch with hardening r(s)=s/(s+h); rest store by bisection
def rest(k,lam,h,I):
    lo,hi=0.0,k*I/lam+1e-12
    for _ in range(200):
        m=(lo+hi)/2
        v=k*(1-m/(m+h))*I-lam*m
        if v>0: lo=m
        else: hi=m
    return lo
random.seed(1)
nX,nS=3,4
K=[[random.random() for s in range(nS)] for x in range(nX)]
R=[[random.random() for x in range(nX)] for s in range(nS)]
P=[(random.random()+.5,random.random()+.2,random.random()+.3) for s in range(nS)]
def Phi(e,f=[0]*nX,gam=4):
    I=[sum(K[x][s]*e[x] for x in range(nX)) for s in range(nS)]
    ret=[0]*nX
    for s in range(nS):
        k,lam,h=P[s]; sg=rest(k,lam,h,I[s]); rho=sg/(sg+h)
        for x in range(nX): ret[x]+=R[s][x]*rho*I[s]
    return [gam*(ret[x]+f[x])/(ret[x]+f[x]+1) for x in range(nX)]
bad=0
for t in range(300):
    a=[random.random()*4 for _ in range(nX)]; b=[ai+random.random() for ai in a]
    pa,pb=Phi(a),Phi(b)
    if any(pa[i]>pb[i]+1e-9 for i in range(nX)): bad+=1
print("monotone violations",bad)
e=[0]*nX
for _ in range(500): e=Phi(e)
print("lfp",e)
e=[4]*nX
for _ in range(500): e=Phi(e)
print("gfp",e)
