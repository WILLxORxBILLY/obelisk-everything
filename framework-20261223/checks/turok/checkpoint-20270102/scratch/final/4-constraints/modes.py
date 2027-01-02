"""Waves of full quadratic gravity with its constraints: masses and sign of the length (norm).
L = M^2/2 (R - 2 Lam) + R^2/(6 f0sq) - C^2/(2 f2sq)."""
import sympy as sp, pickle, numpy as np
from sympy import *
from geom import t,z,e
from scipy.integrate import solve_ivp
H=symbols('H',positive=True); k=symbols('k',positive=True); M2,F0,F2,m2,w=symbols('M2 F0 F2 m2 omega')
A=Function('A');P=Function('P');h=Function('h'); a=-1/(H*t)
def load(n): return {i:sympify(j) for i,j in pickle.load(open(n+'.pkl','rb')).items()}
def four(L,fs):                                 # average over a plane wave in z
    L=expand(L.doit()); s,c=symbols('s c'); L=L.subs({f(t,z):Function(f.__name__+'k')(t)*cos(k*z) for f in fs}).doit()
    return simplify(expand(expand(L).subs({sin(k*z)**2:1,cos(k*z)**2:1,sin(k*z)*cos(k*z):0})))
T=load('tensor'); S=load('scalar')
hk=Function('hk')(t)
def ostro(L,q):
    d1,d2=diff(q,t),diff(q,t,2); a1,a2,a0=symbols('a1 a2 a0'); l=expand(L).subs(d2,a2).subs(d1,a1).subs(q,a0)
    b=lambda x:x.subs({a2:d2,a1:d1,a0:q}); p2=b(diff(l,a2)); p1=b(diff(l,a1))-diff(p2,t); eom=b(diff(l,a0))-diff(p1,t); return p1,p2,simplify(eom)
print('== spin 2 ==')
for name,L in (('flat',M2/2*T['fR']+0-T['C2']/(2*F2)),('de Sitter',M2/2*(T['sR']-6*H**2*T['s'])+T['sR2']/(6*F0)-T['C2']/(2*F2))):
    L=four(L,[h]); p1,p2,E=ostro(L,hk)
    if name=='flat':
        d=simplify(E.subs(hk,exp(-I*w*t)).doit()*exp(I*w*t)); print(' flat equation:',factor(d))
        so=exp(-I*k*t); con=exp(I*k*t)
    else:
        # does a spin-2 field of mass m obey the full equation?  h'' = (2/t) h' - k^2 h - m2/(H^2 t^2) h
        q0,q1=symbols('q0 q1'); r2=lambda u,v:2/t*v-k**2*u-m2/(H**2*t**2)*u
        def D(x): return diff(x,t)+diff(x,q0)*q1+diff(x,q1)*r2(q0,q1)
        ders=[q0]; 
        for _ in range(4): ders.append(D(ders[-1]))
        EE=E
        for n in (4,3,2,1): EE=EE.subs(diff(hk,t,n) if n>1 else diff(hk,t),symbols('D%d'%n))
        EE=EE.subs(hk,q0).subs({symbols('D%d'%n):ders[n] for n in (1,2,3,4)})
        print(' de Sitter: masses that solve the full equation:',[factor(x) for x in set(solve(Poly(numer(together(expand(EE))),q0,q1).coeffs(),m2,dict=False)) ] if True else '')
        so=(1+I*k*t)*exp(-I*k*t); con=(1-I*k*t)*exp(I*k*t)
    g=lambda p,s:p.subs(hk,s).doit(); N=simplify(I*(con*g(p1,so)+diff(con,t)*g(p2,so)-so*g(p1,con)-diff(so,t)*g(p2,con)))
    print(' length of the massless graviton:',factor(N))
