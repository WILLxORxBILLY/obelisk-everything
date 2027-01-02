"""The stretch wave with the constraints kept: gauge A,P (no other scalar parts), all constraint equations used.
Normal form: one auxiliary field y = first-order curvature change."""
import sympy as sp, pickle, numpy as np, sys
from sympy import *
from geom import t,z
from scipy.integrate import solve_ivp
H=symbols('H',positive=True); k=symbols('k',positive=True); M2,F0,F2,c=symbols('M2 F0 F2 c')
A=Function('A')(t,z);P=Function('P')(t,z); S={i:sympify(j) for i,j in pickle.load(open('scalar.pkl','rb')).items()}
a0,a1,p0,p1,p2,y,y1=symbols('a0 a1 p0 p1 p2 y y1')
Ak,Pk,yk=[Function(n)(t) for n in ('Ak','Pk','yk')]
def four(L):
    L=expand(L).subs({A:Ak*cos(k*z),P:Pk*cos(k*z)}).doit(); L=expand(L).subs({sin(k*z)**2:1,cos(k*z)**2:1})
    return expand(simplify(L)).subs({diff(Pk,t,2):p2}).subs({diff(Pk,t):p1,diff(Ak,t):a1}).subs({Pk:p0,Ak:a0})
def lin(R): R=expand(R.subs({A:Ak*cos(k*z),P:Pk*cos(k*z)}).doit()/cos(k*z)); return simplify(R).subs({diff(Pk,t,2):p2}).subs({diff(Pk,t):p1,diff(Ak,t):a1}).subs({Pk:p0,Ak:a0})
def reduced(bg):
    if bg=='flat': L=four(M2/2*S['fR']-S['C2']/(2*F2)); R1=lin(S['fR1']); L+=(2*y*R1-y**2)/(6*F0)
    else:
        g=1/(H*t)**4; L=four(M2/2*(S['sR']-6*H**2*S['s'])+S['sR2']/(6*F0)-S['C2']/(2*F2)); R1=lin(S['R1']); L=expand(L-g*(R1-y)**2/(6*F0))
    f={a0:Ak,p0:Pk,y:yk}
    def ibp(X,co,rest):  # co*X'*rest -> remove derivative of X
        return -diff(co*rest,t)
    L=expand(L); 
    for v in (p2,): # p2 linear
        co=L.coeff(p2,1); assert L.coeff(p2,2)==0; L=L.coeff(p2,0); cc=co.subs({a1:diff(Ak,t),p1:diff(Pk,t)}).subs(f)
        ex=expand(-diff(cc,t)*diff(Pk,t)); ex=ex.subs({diff(Pk,t,2):p2}); ex=ex.subs({diff(Pk,t):p1,diff(Ak,t):a1,diff(yk,t):y1}).subs({Pk:p0,Ak:a0,yk:y})
        q=ex.coeff(p2,1); ex=ex.coeff(p2,0); assert q==0,q
        L=expand(L+ex)
    # a1 terms: a1*(alpha a0 + beta p0 + gamma y + delta p1)
    co=L.coeff(a1,1); assert L.coeff(a1,2)==0; L=L.coeff(a1,0); assert simplify(co.coeff(p1,1))==0
    al,be,ga=[co.coeff(v,1) for v in (a0,p0,y)]
    L=expand(L-diff(al,t)/2*a0**2-a0*(diff(be,t)*p0+be*p1+diff(ga,t)*y+ga*y1))
    return L
def solveA(L):
    s=solve(diff(L,a0),a0); return s[0]
def analyse(bg,vals,t0,te,show=True):
    L=reduced(bg).subs(vals); s=simplify(solveA(L)); Lr=expand(simplify(L.subs(a0,s))); q=[p0,y]; v=[p1,y1]
    K=Matrix(2,2,lambda i,j:diff(Lr,v[i],v[j])); B=Matrix(2,2,lambda i,j:diff(Lr,v[i],q[j])); C=Matrix(2,2,lambda i,j:diff(Lr,q[i],q[j]))
    return simplify(K),simplify(B),simplify(C),s
if __name__=='__main__':
    # ---------- flat, symbolic
    L=reduced('flat'); s=simplify(solveA(L)); Lr=expand(simplify(L.subs(a0,s))); q=[p0,y]; v=[p1,y1]
    K=Matrix(2,2,lambda i,j:diff(Lr,v[i],v[j])); B=Matrix(2,2,lambda i,j:diff(Lr,v[i],q[j])); C=Matrix(2,2,lambda i,j:diff(Lr,q[i],q[j])); w=symbols('w2')
    print('flat: is velocity-field mixing symmetric?',simplify(B-B.T)==zeros(2,2)); D=simplify(w*K+C)
    dt=factor(simplify(D.det())); sol=[simplify(x) for x in solve(numer(together(dt)),w)]; print(' squared frequencies minus k^2:',[factor(simplify(x-k**2)) for x in sol])
    for x in sol:
        n=(D.subs(w,x)).applyfunc(simplify).nullspace()[0]; N=factor(simplify((n.T*K*n)[0])); print('  mass^2',factor(simplify(x-k**2)),' curvature part y =',factor(simplify(n[1]/n[0])) if n[0]!=0 else 'only y',' length:',factor(simplify(N/n[0]**2)) if n[0]!=0 else N)
    # no Weyl term
    L0=reduced('flat').subs(F2,1/c); L0=expand(L0).subs(c,0); e1=diff(L0,a0); print('flat, no Weyl term: A appears linearly, constraint:',factor(e1),'= 0')
    L1=expand(L0.subs(y,solve(e1,y)[0]).subs(y1,solve(e1,y)[0].subs(p0,p1))); print('   left over: kinetic',factor(L1.coeff(p1,2)),' potential',factor(L1.coeff(p0,2)))
