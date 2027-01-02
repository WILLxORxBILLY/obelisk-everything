"""Does the ghost decay into two normal quanta?  Two versions of the mass split b, tree level and one loop."""
import sympy as sp, numpy as np
lam,b,s2,s3,d23,c=sp.symbols('lam b s2 s3 d23 c',real=True)
d12=-s2-d23; d13=-s3-d23; s1=s2+s3+2*d23
V=-2*lam*(s1*d23+s2*d13+s3*d12)          # from -lam box(f)(df)^2
E=-2*b*lam*(d12+d13+d23)                 # from  b lam f (df)^2, the cubic part of (b/2) e^{2 lam f}(df)^2
on={s2:0,s3:0,d23:b/2}
print('A. tree vertex on shell: plain split',sp.simplify(V.subs(on)),'| gravity split',sp.simplify((V+E).subs(on)))
# gravity split, exact two-field form: check L[f] = L[u,psi] after eliminating psi, using symbols for box(phi), (d phi)^2
bp,dp,ph,ps=sp.symbols('boxphi dphi2 phi psi')
L=-ps*bp+ps**2*ph**2/2+b/2*dp
print('B. auxiliary-field form agrees:',sp.simplify(L.subs(ps,sp.solve(sp.diff(L,ps),ps)[0])-(-(bp/ph)**2/2+b/2*dp))==0)
u,ch,f=sp.symbols('u chi f')
P=sp.Poly(sp.expand(ch**2*(1+f*(u-ch))**2/2),ch); print('   smallest power of the ghost field in the potential:',min(m[0] for m in P.monoms()),'-> no tree decay to normal quanta at any order')
# one loop: coincident propagator of the ghost in the background A = 1+f w, box w = 0, second order in w
x,y,t=sp.symbols('x y t',positive=True)
from scipy.integrate import quad,dblquad
def K(t):
    B=quad(lambda x:np.log(1-x*(1-x)*t),0,1,epsabs=1e-13)[0]
    C=dblquad(lambda y,x:1/(1-x*y*t),0,1,0,lambda x:1-x,epsabs=1e-12)[0]
    return B+4*C-2
k1=np.pi/np.sqrt(3)+2*np.pi**2/9-4
print('C. one-loop K at p^2=m^2: numeric %.9f, closed form pi/sqrt3+2pi^2/9-4 = %.9f'%(K(1.),k1))
ser=sp.integrate(sp.series(sp.log(1-x*(1-x)*t),t,0,4).removeO(),(x,0,1))+4*sum(sp.integrate(sp.integrate((x*y)**n,(y,0,1-x)),(x,0,1))*t**n for n in range(4))-2
print('   series in p^2/m^2:',sp.expand(ser),' (t^2 coefficient should be 1/180, the known curvature-squared heat-kernel number)')
print('   flat-space regulator: K+1 = %.6f'%(k1+1))
for n,k in (('gravity regulator',k1),('flat regulator',k1+1)):
    r=6*k/(16*np.pi**2); print('   %s: amplitude = %.3e * lam^3 * m ; width/mass = %.3e * lam^6'%(n,r,r*r/(32*np.pi)))
print('   plain split: width/mass = %.3e * lam^2'%(1/(32*np.pi)))
# D. leading-log two-point function of the b=0 theory: 1/lam^2(Q)=5 ln(Q^2/L^2) from beta=-5 lam^3
l=sp.Function('l'); m=sp.symbols('m',positive=True); g=1/sp.sqrt(10*sp.log(m)); print('D. running solves beta=-5 lam^3:',sp.simplify(m*sp.diff(g,m)+5*g**3)==0)
