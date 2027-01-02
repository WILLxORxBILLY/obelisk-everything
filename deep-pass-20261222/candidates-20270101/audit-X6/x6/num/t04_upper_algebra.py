"""T04: exact algebra of the proof of Theorem 3 (sympy, own code)."""
import sympy as sp
e, s, lam = sp.symbols('eta s lambda', real=True)
pr, pi_, mr, mi = sp.symbols('pr pi mr mi', real=True)
I = sp.I
# the two Hermitian matrices of the estimate
H0 = sp.Matrix([[sp.Rational(2,3) - s, -(1+I)*s/2], [-(1-I)*s/2, sp.Rational(5,3)]])
H1 = H0 + lam * sp.Matrix([[1, I], [-I, 1]])
d0 = sp.simplify(H0.det()); d1 = sp.simplify(H1.det())
print('det H0 =', sp.expand(d0), '| claimed 10/9 - 5s/3 - s^2/2:', sp.simplify(d0 - (sp.Rational(10,9) - sp.Rational(5,3)*s - s**2/2)) == 0)
print('det H0 at s=1/2 =', d0.subs(s, sp.Rational(1,2)), '(claimed 11/72); derivative in s:', sp.diff(d0, s))
print('Delta claimed:', sp.simplify(d1 - (sp.Rational(10,9) + sp.Rational(7,3)*lam - sp.Rational(5,3)*s - s**2/2)) == 0)
Hinv = sp.simplify(H1.inv())
ssum = sp.simplify(sum(Hinv))
print('sum of entries of inverse = (7/3+2 lam)/Delta:', sp.simplify(ssum - (sp.Rational(7,3) + 2*lam)/d1) == 0)
# check that q(p,m) restricted to the x-direction is v^* H1 v with the claimed matrices: expand the form by hand
p = pr + I*pi_; m = mr + I*mi
qx = (sp.Rational(2,3) - s)*(pr**2+pi_**2) + sp.Rational(5,3)*(mr**2+mi**2) - s*sp.re(sp.expand((1+I)*sp.conjugate(p)*m)) + lam*sp.Abs(p + I*m)**2
v = sp.Matrix([p, m])
form = sp.expand((v.H * H1 * v)[0])
print('x-part form matches v^*H1 v:', sp.simplify(sp.expand(qx.rewrite(sp.re)) - sp.re(form)) == 0 and sp.simplify(sp.im(form)) == 0)
# the maximum of 5/3 Re(p+m) - q over the x-part, by the stationarity equations, against 1/4 b^* H^-1 b
bvec = sp.Matrix([sp.Rational(5,3), sp.Rational(5,3)])
maxval = sp.simplify((bvec.T * Hinv * bvec)[0] / 4)
print('max = 25/36 (7/3+2lam)/Delta:', sp.simplify(maxval - sp.Rational(25,36)*(sp.Rational(7,3)+2*lam)/d1) == 0)
sub = {s: 2*e/(1+3*e)}; sub2 = {lam: (2*e/(1+3*e))/(1-e)}
B = sp.simplify(maxval.subs(sub2).subs(sub))
claimed = 25*(1+3*e)*(7+26*e-21*e**2)/(24*(5+31*e+39*e**2+9*e**3))
print('(11) bound matches:', sp.simplify(B - claimed) == 0)
gap = sp.Rational(125,81) - (1+e**2)*claimed
claimed_gap = 25*(3*e-1)**2*(189*e**3-45*e**2+37*e+11)/(648*(5+31*e+39*e**2+9*e**3))
print('gap identity:', sp.simplify(gap - claimed_gap) == 0)
print('discriminant of 189e^2-45e+37:', 45**2 - 4*189*37, '(negative -> positive for all e)')
print('s <= 1/2 on [0,1]:', sp.simplify(sp.Rational(1,2) - 2*e/(1+3*e)), '= (1-e)/(2(1+3e)) >= 0')
print('bound at eta=0: ', claimed.subs(e, 0), ' at eta=1/3:', claimed.subs(e, sp.Rational(1,3)), ' (1+1/9)*that =', (1+sp.Rational(1,9))*claimed.subs(e, sp.Rational(1,3)))
print('limit of (11) at eta->1:', sp.limit(claimed, e, 1), ' times 2 =', 2*sp.limit(claimed, e, 1), '< 125/81 =', sp.N(sp.Rational(125,81)))
# equality point at eta = 1/3
H13 = H1.subs(lam, sp.Rational(1,2)).subs(s, sp.Rational(1,3))
opt = sp.simplify(H13.inv() * bvec / 2)
print('maximizer (p_x, m_x) at eta=1/3:', list(opt), ' claimed (7-i)/6, (3+i)/6')
g = (opt[0] + opt[1]) / 2; Tsg = opt[0] - g
print('g =', sp.simplify(g), ' T^*g =', sp.simplify(Tsg), ' Tx = (x-g)/(T^*g/x)... =', sp.simplify((1 - g) / Tsg))
# moments and the support argument
m0, m1 = sp.Rational(7,10), sp.Rational(1,10); m2 = 1 - m0; m3 = sp.Rational(1,3) - m1
print('moments', m0, m1, m2, m3, '; integral of (u+1/3)^2(1-u)/(1+u^2):', sp.Rational(1,9)*m0 + sp.Rational(5,9)*m1 + sp.Rational(1,3)*m2 - m3)
u = sp.symbols('u'); print('expand (u+1/3)^2(1-u) =', sp.expand((u+sp.Rational(1,3))**2*(1-u)))
print('<x,(y^-1)_A x> = (1+Tx)/2 =', sp.simplify((1 + (2+I)/5)/2))
