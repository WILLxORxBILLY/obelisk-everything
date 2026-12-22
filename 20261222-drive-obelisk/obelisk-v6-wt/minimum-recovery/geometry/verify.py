"""Exact cross-checks for matrix comparisons, timing and transport."""
from sympy import Matrix, diag, simplify, symbols, zeros, eye, I, Rational, cos, sin, pi, diff, exp, log, trigsimp

def iszero(M):
    return M.applyfunc(lambda v: trigsimp(simplify(v))) == zeros(*M.shape)

X=Matrix([[0,1],[1,0]])
Z=diag(1,-1)
Y=I*X*Z
C=eye(2)
P=(C+Z)/2
Q=(C+X)/2
A,B=-I*P,-I*Q
def br(a,b):
    return a*b-b*a

def coords(a):
    return Matrix([(I*m*a).trace() for m in [C,X,Y,Z]])
W=Matrix.hstack(*(coords(a) for a in [A,B,br(A,B),br(B,br(A,B))]))
assert abs(W.det())==1
print("Lie span of two phase clocks, determinant =",W.det())

t,c,x,y,w = symbols("t c x y w",real=True)
G=diag(cos(t)-I*sin(t),1)
V=x*X+y*Y
D=(G*V+V*G)/2
loss=(1+cos(t))/2
assert iszero(D.H*D-loss*(x*x+y*y)*C)
assert iszero(G*X*G.H-cos(t)*X-sin(t)*Y)
J=G.H*D
components=[(m*J).trace()/2 for m in (X,Y)]
jac=Matrix(components).jacobian([x,y])
assert trigsimp(jac.det()-loss)==0
assert trigsimp(4*loss*(1-loss)-sin(t)**2)==0
print("det of the two real output columns =",loss)
# Coherent merging and classical mixing differ at a half-turn.
assert iszero(D.subs(t,pi))
assert iszero((((G*X).H*(G*X)+(X*G).H*(X*G))/2).subs(t,pi)-C)
print("At pi, coherent output for X = 0, incoherent norm squared = 1.")
q=(1-sin(w*t)/3)/2
H=-(q*log(q)+(1-q)*log(1-q))/log(2)
h2=simplify(diff(H,t,2).subs(t,0))
assert simplify(h2*9*log(2)+w*w)==0
print("Pooled entropy second derivative in bits =",h2)

# One marked projector clock preserves a nonconstant scale.
# In a left-invariant frame and at the identity, df=0. The relative
# conformal Ricci term along the opposite null ray is -2 Hess_f(k,k).
f=c*(1-cos(t))
assert diff(f,t).subs(t,0)==0
r=Rational(1,2)-2*diff(f,t,2).subs(t,0)
print('Opposite null Ricci at identity for f=c(1-Re U22) =',r)
assert r.subs(c,Rational(1,4))==0
# A per-clock discretization control. Even checking all starting points,
# finitely many dyadic subdivisions can hide a varying scale.
N=8
delta=pi/N
g=exp(2*c*cos(2*N*t))
assert simplify(g.subs(t,t+delta)-g)==0
assert simplify(g.subs(t,delta/2)-g.subs(t,0))!=0
print("A scale with period pi/8 evades midpoint tests with halves of length pi/8.")

# Reversal of a left-frame velocity, computed to first order by matrices.
a=Matrix(2,2,symbols('a0:4'))
b=Matrix(2,2,symbols('b0:4'))
m=Matrix(2,2,symbols('m0:4'))
inverse_body=-(C+t*a)*(b-t*m)*(C-t*a)
assert iszero(inverse_body.diff(t).subs(t,0)-(m-br(a,b)))
print("Inversion derivative = m - [a,b].")
