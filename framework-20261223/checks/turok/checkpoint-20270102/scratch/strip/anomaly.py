"""How strongly does a gravitational wave create pairs of each kind of field?  One loop, traceless-transverse wave h, momentum q.
Field with law  box^2 + a R^{mn} d_m d_n + b R box  (box^2 matter).  For such waves R=0 at first order, so b drops out.
Vertex = (h.p.p) [ p1^2 + p2^2 + (a/2) q^2 ],  propagators 1/p^4.
Derivation of the sign: action (1/2)[(box f)^2 - a R^{mn} d_m f d_n f]; box f -> d^2 f - h^{mn}d_m d_n f ; R_{mn} -> (1/2) q^2 h_{mn}.  Ordinary scalar: vertex (h.p.p), propagators 1/p^2.
The coefficient of q^4 ln q^2 is the rate; for ordinary fields it is the anomaly number c (scalar = 1/120)."""
import sympy as sp
x,a,u,D=sp.symbols('x a u Delta',positive=True)
def logc(n):                                     # coefficient of ln(L^2/Delta) in  int u^3 du/(u+Delta)^n , times Delta^(n-4)
    return sp.binomial(3,n-1)*(-1)**(4-n)        # from the partial-fraction term (u+Delta)^-1
def chk(n):
    e=sp.apart(sp.expand((u-D)**3)/u**n,u); return sp.simplify(e.coeff(u,-1)/D**(4-n)-logc(n))==0
print('log coefficients verified:',all(chk(n) for n in (2,3,4)))
def I(al,be):                                    # Feynman parameters; Delta = x(1-x) q^2
    n=al+be; w=sp.gamma(n)/sp.gamma(al)/sp.gamma(be)*x**(al-1)*(1-x)**(be-1); return sp.integrate(w*logc(n)*(x*(1-x))**(4-n),(x,0,1))
norm=sp.Rational(1,120)/I(1,1)
# expansion of [p1^2+p2^2+(a/2)q^2]^2/(p1^4 p2^4): 2/(p1^2 p2^2) + a q^2 (1/(p1^2 p2^4)+1/(p1^4 p2^2)) + (a^2/4) q^4/(p1^4 p2^4) + pieces without scale (zero)
c=sp.expand(norm*(2*I(1,1)+a*(I(1,2)+I(2,1))+a**2/4*I(2,2)))
print('c(a) =',c,'  completed square:',sp.Rational(1,48),'*(a-2)^2 -',sp.simplify(-(c-(a-2)**2/48)))
print('a=0 (minimal coupling; Turok\'s perfect square):',c.subs(a,0),'= +2 ordinary scalars')
print('a=2 (Weyl-invariant, "dimension zero" field)   :',c.subs(a,2),'= -8 ordinary scalars')
print('negative for a between',[sp.N(r,4) for r in sp.solve(c,a)])
sm=48*sp.Rational(3,120)+12*sp.Rational(12,120); print('Standard Model with 48 fermions and 12 vectors: c =',sm,'; fields needed to cancel at a=2:',sm/-c.subs(a,2),'(the fewest possible, because a=2 is the minimum)')
# b4 heat-kernel cross-check for box^2 + V^{mn} d_m d_n , V = a R^{mn}:  2*b4(box) - V.Ric/6 + V.V/24 ;  Ric^2 -> C^2/2
print('cross-check with the general heat-kernel formula:',sp.simplify(c-(sp.Rational(2,120)-a/6/2+a**2/24/2))==0)
