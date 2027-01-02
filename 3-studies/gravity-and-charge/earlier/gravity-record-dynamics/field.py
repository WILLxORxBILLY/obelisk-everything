"""Symbolic checks. Start with an undetermined metric function and charge.
No predetermined Einstein solution is supplied to the connection or Ricci routines.
"""
from functools import lru_cache
from itertools import product
import sympy as s
v,r,t,p=s.symbols('v r theta phi',real=True,positive=True)
Y=v,r,t,p
f=s.Function('f')(v,r)
psi=s.Function('psi')(v,r)
q=s.Function('q')(v)
rho=s.Function('rho')(v,r)
ell=s.Function('ell')(v)
m=s.Function('m')(v)
k=s.symbols('kappa',real=True)
I=range(4)
def check(a,b=0):
    if a==b: return
    d=s.factor(s.trigsimp(s.simplify(a-b)))
    if d!=0: raise ArithmeticError((a,b,d))
def mat(A,B):
    for v in A-B: check(v)
def eta_metric(psi):
    g=s.diag(-s.exp(2*psi)*f,0,r*r,r*r*s.sin(t)**2)
    g[0,1]=g[1,0]=s.exp(psi)
    return g

def geometry(g):
    gi=g.inv()
    @lru_cache(None)
    def G(i,j,k):
        return s.factor(sum(gi[i,l]*(s.diff(g[l,k],Y[j])+s.diff(g[l,j],Y[k])
                                  -s.diff(g[j,k],Y[l])) for l in I)/2)
    def Ric(i,j):
        return s.factor(sum(s.diff(G(l,j,i),Y[l])-s.diff(G(l,l,i),Y[j])
              +sum(G(l,l,a)*G(a,j,i)-G(l,j,a)*G(a,l,i) for a in I) for l in I))
    def div(T):
        T=gi*T
        return s.Matrix([s.factor(sum(s.diff(T[i,j],Y[i])+
             sum(G(i,i,l)*T[l,j]-G(l,i,j)*T[i,l] for l in I) for i in I)) for j in I])
    return G,Ric,div
_,Ric,_=geometry(eta_metric(psi))
check(Ric(1,1),2*s.diff(psi,r)/r)
g=eta_metric(0)
gi=g.inv()
G,Ric,div=geometry(g)
R=s.Matrix(4,4,Ric)
u,h=s.symbols('u h',nonzero=True)
ray=s.Matrix([u,(f*u*u-h*h)/(2*u),h/r,0])
def null(T):
    return (ray.T*T*ray)[0]
def D(a):
    return s.diff(a,r,2)/2-a/r**2
check(null(g))
check(null(R),-s.diff(f,v)/r*u*u+D(f-1)*h*h)
F=s.zeros(4)
F[0,1]=q/r**2
F[1,0]=-F[0,1]
S=F*gi*F.T
T=S-g*s.trace(gi*S)/4
N=s.diag(rho,0,0,0)
w=q*s.diff(q,v)
check(null(T),q**2/r**4*h*h)
mat(div(T),s.Matrix([-w/r**4,0,0,0]))
mat(div(N),s.Matrix([s.diff(r*r*rho,r)/r**2,0,0,0]))
source=ell/r**2-w/r**3
check(s.diff(source*r*r,r),w/r**2)
print('General spherical rr, null Ricci and separate divergences passed')
check(D(1/r))
check(D(r**2))
check(D(1/r**2),2/r**4)
a,b=s.symbols('a b')
E=q/r**2
A=s.Function('A')
check(D(A(E)/r), (5*E*s.diff(A(a),a).subs(a,E)+2*E**2*s.diff(A(a),a,2).subs(a,E))/r**3)
sol=1-2*m/r+k*q**2/(2*r**2)
check(-s.diff(sol,v)/r-k*source,(2*s.diff(m,v)-k*ell)/r**2)
check(D(sol-1),k*E**2)
def apply_sol(expr):
    return expr.subs(f,sol).doit().subs(s.diff(m,v),k*ell/2).subs(rho,source)
Ein=R-g*s.trace(gi*R)/2
for i,j in product(I,repeat=2):
    check(apply_sol((Ein-k*(T+N))[i,j]))
print('Radial modes, electric forcing and all 16 Einstein components passed')
# A horizon-regular coframe and connection. Check Cartan and the tetrad postulate.
a,b=(1+f)/2,(1-f)/2
e=s.Matrix([[a,-1,0,0],[b,1,0,0],[0,0,r,0],[0,0,0,r*s.sin(t)]])
eta=s.diag(-1,1,1,1)
mat(e.T*eta*e,g)
def unit(i,j):
    A=s.zeros(4); A[i,j]=1
    return A
def K(i):
    return unit(i,0)+unit(0,i)
def L(i,j):
    return unit(i,j)-unit(j,i)
O=[s.diff(f,r)*K(1)/2,s.zeros(4),-b*K(2)+a*L(2,1),
   s.sin(t)*(-b*K(3)+a*L(3,1))+s.cos(t)*L(3,2)]
for i in I:
    mat(eta*O[i]+O[i].T*eta,s.zeros(4))
    mat(e.diff(Y[i])+O[i]*e,e*s.Matrix(4,4,lambda j,k:G(j,i,k)))
def curvature(i,j):
    return O[j].diff(Y[i])-O[i].diff(Y[j])+O[i]*O[j]-O[j]*O[i]
mat(curvature(0,1),-s.diff(f,r,2)*K(1)/2)
mat(curvature(0,2),s.diff(f,v)*(K(2)+L(2,1))/2+
    s.diff(f,r)*(-a*K(2)+b*L(2,1))/2)
print('Horizon-regular coframe and 64 connection coefficients checked')
# Infinitesimal Lorentz symmetry on two-forms. Commutant has dimension two.
pairs=[(0,1),(0,2),(0,3),(2,3),(3,1),(1,2)]
two=[L(i,j) for i,j in pairs]
def rep(B):
    return s.Matrix.hstack(*(s.Matrix([(B.T*M+M*B)[i,j] for i,j in pairs]) for M in two))
coeff=s.symbols('c0:36')
U=s.Matrix(6,6,coeff)
eqs=[]
for B in [K(1),K(2),K(3),L(1,2),L(2,3),L(3,1)]:
    C=rep(B)
    eqs.extend(U*C-C*U)
M,_=s.linear_eq_to_matrix(eqs,coeff)
star=s.kronecker_product(s.Matrix([[0,1],[-1,0]]),s.eye(3))
assert M.rank()==34
assert M*s.Matrix(list(star))==s.zeros(M.rows,1)
assert M*s.Matrix(list(s.eye(6)))==s.zeros(M.rows,1)
print('Lorentz commutant on real two-forms has dimension 2 (rank 34/36)')
