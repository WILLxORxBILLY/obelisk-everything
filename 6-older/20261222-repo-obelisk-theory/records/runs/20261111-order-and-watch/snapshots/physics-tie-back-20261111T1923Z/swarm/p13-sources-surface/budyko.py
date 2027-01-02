"""Budyko energy balance model as stated in Widiasih (arXiv 1105.4918, eqs 2.5, 2.7-2.9):
 R dT/dt = Q s(y)(1-alpha(eta,y)) - (A + B T) - C (T - Tbar),  s(y)=1-0.482(3y^2-1)/2
 equilibrium T*(eta)(y) = [Q s(y)(1-alpha(eta,y)) - A + (C/B)(Q abar(eta) - A)]/(B+C),
 abar(eta)=int_0^1 s(y)(1-alpha(eta,y)) dy ; ice line equilibria: T*(eta)(eta)=Tc.
Parameter values: Tung's set as cited by Widiasih (Q=343, A=202, B=1.9, C=3.04,
alpha1=0.32 water, alpha2=0.62 ice, Tc=-10)  [MEMORY for the numerical values; the paper
only says 'parameters as in [25]' and gives eta1~0.2, eta2~0.95/0.962 at A=202].
Albedo at the ice line: average of the two (step otherwise), as in Widiasih Def 2.1 with M large.
Checks: (1) the two interior equilibria; (2) their stability from the sign of
d/deta [T*(eta)(eta)-Tc] (slow ice-line dynamics d eta/dt = eps (T(eta)-Tc));
(3) the fold (saddle-node) in A where the two merge.
"""
import numpy as np
Q,B,C,a1,a2,Tc=343.0,1.9,3.04,0.32,0.62,-10.0
s=lambda y:1-0.482*(3*y**2-1)/2
def abar(eta):
    # exact integral of s(y)(1-alpha) with step at eta
    S=lambda y: y-0.482*(y**3-y)/2   # antiderivative of s
    return (1-a1)*S(eta)+(1-a2)*(S(1)-S(eta))
def Tline(eta,A):
    al=(a1+a2)/2
    return (Q*s(eta)*(1-al)-A+(C/B)*(Q*abar(eta)-A))/(B+C)
def roots(A,n=20001):
    e=np.linspace(0,1,n); f=Tline(e,A)-Tc
    r=[]
    for i in range(n-1):
        if f[i]==0 or f[i]*f[i+1]<0:
            x=e[i]-f[i]*(e[i+1]-e[i])/(f[i+1]-f[i]); slope=(f[i+1]-f[i])/(e[i+1]-e[i])
            r.append((round(x,4),"stable(sink)" if slope<0 else "unstable(saddle)"))
    return r
for A in [190,198,202,206,210,212,213,214]:
    print("A=%5.1f  interior ice-line equilibria:"%A, roots(A),
          " | snowball eta=0 stable? T(0)-Tc=%.2f (<0 means stays frozen)"%(Tline(0.0,A)-Tc),
          " | ice-free eta=1: T(1)-Tc=%.2f (>0 means stays ice-free)"%(Tline(1.0,A)-Tc))
# fold location
As=np.linspace(200,220,20001); last=None
for A in As:
    if len(roots(A,2001))>=2: last=A
print("fold (two interior equilibria merge) at A ~ %.3f"%last)
