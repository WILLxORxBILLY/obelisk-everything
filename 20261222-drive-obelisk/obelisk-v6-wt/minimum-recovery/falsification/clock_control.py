"""Independent scalar checks on Review 36's competing smooth metrics."""
from sympy import symbols, pi, cos, sin, log, diff, integrate, simplify, Rational
m = symbols('m', integer=True, positive=True)
s, a = symbols('s a', real=True)
F = 1 + (cos(m*s)-cos(2*m*s))/(6*m**2)
# The correction has absolute value <= 1/(3m²) <= 1/3 for integer m >= 1.
f = log(F)/2
delta = 2*pi/m
duration = simplify(integrate(F, (s, a, a+delta)))
assert simplify(duration-delta) == 0
assert F.subs(s,0) == 1 and diff(F,s).subs(s,0) == 0
second = diff(f,s,2).subs(s,0).simplify()
assert second == Rational(1,4)
ric = Rational(1,2)-2*second+2*diff(f,s).subs(s,0)**2
assert ric == 0
q = (1 - sin(s)/3)/2
H = -(q*log(q)+(1-q)*log(1-q))/log(2)
affine_H2 = (diff(diff(H,s)/F,s)/F).subs(s,0).simplify()
assert simplify(affine_H2-diff(H,s,2).subs(s,0)) == 0
print('Affine duration for arbitrary start =', duration)
print('Conformal f second derivative at identity =',second)
print('Both entropy second derivatives =',affine_H2)
print('Null Ricci at identity, baseline = 1/2, rescaled =',ric)
