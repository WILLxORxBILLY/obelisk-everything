import sympy as S
I=S.I
U=lambda a:S.Matrix([[1,a],[0,1]])
L=lambda b:S.Matrix([[1,0],[b,1]])
D=lambda a:S.diag(a,1/a)
J=S.Matrix([[0,-1],[1,0]])
a=S.Matrix([1,0]);b=S.Matrix([0,1]);c=S.Matrix([1,1])
def bracket(p,q):return S.det(S.Matrix.hstack(p,q))
def trans(p,s,q):
 def f(v):return bracket(v,s)/bracket(q,s)*q+bracket(p,v)/bracket(p,s)*s
 return S.Matrix.hstack(f(a),f(b))
def square(t):
 if t==1:return S.eye(2)
 d=S.Matrix([1-t,1])
 return S.simplify(trans(d,a,b)*trans(c,d,a)*trans(b,c,d)*trans(a,b,c))
def triangle():return trans(c,a,b)*trans(b,c,a)*trans(a,b,c)
t=S.symbols('t',nonzero=True)
assert S.simplify(square(t)-D(t))==S.zeros(2)
assert triangle()==J
E=lambda t:U(1)*square(t)*U(-1)*square(1/t)
F=lambda t:L(1)*square(t)*L(-1)*square(1/t)
assert S.simplify(E(t)-U(1-t*t))==S.zeros(2)
assert S.simplify(F(t)-L(1-1/(t*t)))==S.zeros(2)
def params(z):
 for k in (1,2,3):
  s=(z/k+k)/2;t=(z/k-k)/2
  if s!=0 and t!=0:return s,t
 raise AssertionError
cnt=0
for z in [S.Rational(i,j)+I*S.Rational(k,3) for i in range(-3,4) for j in range(1,4) for k in range(-3,4)]:
 s,t=params(z)
 assert S.simplify(E(t)*E(s).inv()-U(z))==S.zeros(2)
 assert S.simplify(F(1/t)*F(1/s).inv()-L(z))==S.zeros(2)
 assert S.simplify(J*U(-z)*J.inv()-L(z))==S.zeros(2)
 cnt+=1
print('all-size symbolic square/triangle and two torus identities checked')
print('explicit Gaussian rational upper/lower shear closures',cnt)
