import sympy as s
X=s.diag(1+s.sqrt(2),1+s.sqrt(2),1-s.sqrt(2),1-s.sqrt(2))
v=s.Matrix([1,0,1+s.sqrt(2),0])
Y=s.simplify(4*v*v.T/v.dot(v))
assert s.simplify((X*Y)**2)==s.zeros(4) and s.simplify(Y.trace())==4 and Y.rank()==1
assert s.simplify((X*Y).norm())!=0
print('Unbalanced probe weights negative control, nilpotent product price zero')
assert s.Rational(19,50)+s.Rational(2,3)*s.Rational(49,50)>s.Rational(103,100)
print('Mixed self-price lower floor > 1.03')
