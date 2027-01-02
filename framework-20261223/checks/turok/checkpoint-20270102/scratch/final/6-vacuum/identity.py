"""Einstein coefficient = -(1/6) x length of the vacuum.  g = phi^2 ghat (mostly minus), R = 6 box(phi)/phi^3 on flat ghat (R>0 for de Sitter).
Action: alpha R^2 + (xi/2) hp^2 R + (1/2)(d hp)^2 - U(hp),  hp = h/phi,  k = -72 alpha.  F = dL/dR = M^2/2."""
import sympy as sp
t=sp.symbols('t'); P=sp.Function('P')(t); h=sp.Function('h')(t)            # any one direction is enough for the product rule
lhs=P**2*sp.diff(h/P,t)**2-sp.diff(h,t)**2; rhs=h**2*sp.diff(P,t,2)/P-sp.diff(h**2*sp.diff(P,t)/P,t)
print('kinetic term of hp = that of h + h^2 box(phi)/phi, up to a total derivative:',sp.simplify(lhs-rhs)==0)
ph,B,al,xi,H,ps=sp.symbols('phi B alpha xi h psi'); k=-72*al; R=6*B/ph**3; hp=H/ph
L=ph**4*(al*R**2+xi/2*hp**2*R)+sp.Rational(1,2)*H**2*B/ph                    # everything that contains box(phi)
s=(6*ph**2/k)*hp**2*(xi/2+sp.Rational(1,12))
first=-k*ps*B+k/2*(ph*ps+s)**2; sol=sp.solve(sp.diff(first,ps),ps)[0]
left=sp.simplify(first.subs(ps,sol)-L); print('first-order form with partner psi gives the same action:',sp.simplify(left)==0)
F=2*al*R+xi/2*hp**2
print('F phi^2 = -(2 k phi psi + h^2)/12, so M^2 = 2F = -(length of vacuum)/(6 phi^2):',sp.simplify(F*ph**2+(2*k*ph*sol+H**2)/12)==0)
f0,Hu=sp.symbols('f0sq H'); print('de Sitter, h=0, psi/phi=2H^2, k=-12/f0^2: M^2 =',sp.simplify(-(2*(-12/f0)*2*Hu**2)/6),'(earlier: 8H^2/f0^2)')
