from scalars import *
import mpmath as mp
L=reduced('flat'); s=simplify(solveA(L)); w=symbols('w2')
for nm,yy,mm in (('ghost part',0,F2*M2/2),('curvature wave',3*F0*M2,F0*M2/2)):
    print('flat',nm,': A/P =',factor(simplify(s.subs({y1:0,p1:0,y:yy,p0:1}))))
# ---- de Sitter
L=reduced('ds'); s=simplify(solveA(L)); Lr=expand(simplify(L.subs(a0,s))); q=[p0,y]; v=[p1,y1]
K=Matrix(2,2,lambda i,j:diff(Lr,v[i],v[j])); B=Matrix(2,2,lambda i,j:diff(Lr,v[i],q[j])); C=Matrix(2,2,lambda i,j:diff(Lr,q[i],q[j]))
print('de Sitter: det of kinetic matrix =',factor(simplify(K.det())))
fK,fB,fC,fdK,fdB=[lambdify((t,k,H,M2,F0,F2),X,'mpmath') for X in (K,B,C,diff(K,t),diff(B,t))]
# exact curvature-free solution: y=0 for all time. Its two equations:
sub={p0:Pk,p1:diff(Pk,t),y:0,y1:0}
mom=[K[i,0]*diff(Pk,t)+B[i,0]*Pk for i in (0,1)]
eq=[simplify(diff(mom[i],t)-(B[0,i]*diff(Pk,t)+C[i,0]*Pk)) for i in (0,1)]
m2=2*H**2+4*H**2*F2/F0+F2*M2/2
sols=[simplify(solve(x,diff(Pk,t,2))[0]) for x in eq]; print('curvature-free wave: both equations agree:',simplify(sols[0]-sols[1])==0)
ode=sols[0]; print("   P'' =",factor(ode))
# late time powers -> mass
n=symbols('n'); lead=simplify((ode.subs(k,0)).subs(Pk,(-t)**n).doit()*t**2/(-t)**n); r=solve(simplify(n*(n-1)-lead),n); print('   late-time powers',[simplify(x) for x in r],' from mass formula m^2:',simplify(simplify(r[0]*r[1])),' vs m2/H^2 =',expand(m2/H**2))
# conserved length: W=conj(P) p - ... ; p=(K00 P'+B00 P); positive frequency exp(-ikt) at early times
W0=simplify(K[0,0]); print('   K00 on y=0:',factor(W0))
def length(vals,kk=1.):
    f=lambdify((t,Pk,diff(Pk,t)),ode.subs(vals).subs(k,kk),'numpy'); k00=lambdify(t,K[0,0].subs(vals).subs(k,kk),'numpy'); out=[]
    # leading behaviour P ~ (-t)^s exp(-ikt): put it in through the first derivative with s from the ODE friction term
    fr=lambdify(t,ode.coeff(diff(Pk,t)).subs(vals).subs(k,kk) if ode.has(diff(Pk,t)) else 0,'numpy')
    T0=-60.; u0=[1.,-1j*kk+fr(T0)/2]
    g=lambda T,u:[u[1],f(T,u[0],u[1])]; so=solve_ivp(g,(T0,-.3),np.array(u0,complex),rtol=1e-10,atol=1e-14,t_eval=[T0,-30,-10,-3,-1,-.3])
    N=[float((1j*(np.conj(p)*k00(T)*d-p*k00(T)*np.conj(d))).real) for T,p,d in zip(so.t,*so.y)]; return N
kg=solve(1,1) if False else None
print('scale-free world (M=0, H=1): f0^2, f2^2, m^2/H^2, length of the ghost spin-0 part at 6 times, length of the graviton, signs of kinetic matrix')
for a_,b_ in ((1,.1),(1,1),(.1,1),(-1,.05),(-1,.2),(-1,.45),(-1,.6),(-1,2)):
    vals={H:1,M2:0,F0:a_,F2:b_}; mm=float(m2.subs(vals)); N=length(vals); sg=[np.sign(float(x)) for x in np.linalg.eigvalsh(np.array(K.subs(vals).subs({k:1.,t:-2.}).evalf().tolist(),float))]
    print('  %5s %5s  %6.2f   %s   graviton %+.1f   %s'%(a_,b_,mm,' '.join('%+.3f'%x for x in N),2*mm/b_,sg))
print('with a Planck mass added, m^2 >> 2H^2:'); vals={H:.05,M2:1,F0:.5,F2:.5}; print('   m2/H2 = %.0f'%float((m2/H**2).subs(vals)),' '.join('%+.3f'%x for x in length(vals)))
