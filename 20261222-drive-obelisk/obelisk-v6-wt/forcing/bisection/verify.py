"""Exact checks supplementary to the proofs. Only one cyclic group is held at a time."""
from itertools import product
from math import gcd
import sympy as s

if not __debug__:
    raise RuntimeError("Run without Python optimization so assertions are checked")

I = s.eye(3)
A, B, C = I.columnspace()
F = s.Matrix.hstack(A,C,-B)
G = s.Matrix.hstack(B,-A,C)
P = G * F**2 * G.T
assert P == s.diag(-1,1,-1) and F*P == s.Matrix.hstack(-A,C,B)
r = s.sqrt(2)
MX = s.Matrix([[3,0,0],[0,-1,-2*r],[0,2*r,-1]])/3
MZ = s.Matrix([[-1,0,2*r],[0,3,0],[-2*r,0,-1]])/3

def eq(x,y):
    assert (x-y).applyfunc(s.simplify).is_zero_matrix, (x,y)

def quat(w,x,y,z):
    assert s.simplify(w*w+x*x+y*y+z*z-1)==0
    return s.Matrix([[1-2*(y*y+z*z), 2*(x*y-w*z), 2*(x*z+w*y)],
                     [2*(x*y+w*z), 1-2*(x*x+z*z), 2*(y*z-w*x)],
                     [2*(x*z-w*y), 2*(y*z+w*x), 1-2*(x*x+y*y)]]).applyfunc(s.simplify)

signed = {s.ImmutableMatrix(I)}
todo = list(signed)
while todo:
    h = todo.pop()
    for g in (F,G):
        t = s.ImmutableMatrix(g*h)
        if t not in signed:
            signed.add(t)
            todo.append(t)
assert len(signed)==24 and all(t*t != F for t in signed)
K = {h for h in signed if h*F==F*h}
assert K=={s.ImmutableMatrix(F**i) for i in range(4)}
assert len({s.ImmutableMatrix(h*P*h.T) for h in K})==2
print("Signed controls: 24. Centralizer: 4. No square root. Orbit of P under centralizer: 2.")

# Model C_n in exponents. Take F = n/4. The map k -> 2k is the
# conjugation action on the offset of P, with P acting by inversion.
for n in range(4,257,4):
    f = n//4
    squares = {(2*k)%n for k in range(n)}
    bit = [int(k not in squares) for k in range(n)]
    assert all(bit[(k+l)%n]==bit[k]^bit[l] for k,l in product(range(n),repeat=2))
    v2 = (n & -n).bit_length()-1
    for k in range(n):
        order = n//gcd(k,n)
        assert bit[k] == (order % 2**v2 == 0)
    assert (f in squares) == (n%8==0) == (not bit[f])
    assert all((v2-2>=j) == (f in {(2**j*k)%n for k in range(n)}) for j in range(9))
print("All 64 cyclic orders divisible by 4 through 256: parity, depth and all pair products passed.")

# Map a + b*sqrt(2) with odd denominator to a modulo two.
def residue(x):
    a,b = s.expand(x).as_coeff_Add()
    b = s.cancel(b/r)
    assert all(c.is_Rational and c.q % 2 == 1 for c in (a,b))
    return int(a.p % 2)
for h in (MX,MZ,F,G):
    eq(h.T*h,I)
    assert h.det()==1
    m = h.applyfunc(residue)
    assert m == (I if h in (MX,MZ) else h.applyfunc(abs))
    assert m.det() == (1 if h in (MX,MZ) else -1)
print("Reduction modulo sqrt(2): MX,MZ -> identity. F,G -> odd permutations.")

# Actual integer recipes and recurrence, verified on all 624 nonzero tiny bags.
def scores(v):
    a,b,u,t = v
    return (a*a+b*b+u*u+t*t, s.Matrix([2*a*b+u*u-t*t,a*a-b*b+2*u*t,
                                      r*(a*(u-t)-b*(u+t))]))
def H(v):
    a,b,u,t = v
    return s.Matrix([-u-t,t-u,a+b,a-b])
for a,b,u,t in product(range(-2,3),repeat=4):
    v = s.Matrix([a,b,u,t])
    N,q = scores(v)
    if not N:
        continue
    assert q.dot(q)==N**2
    for h,g in ((s.Matrix([b,a,u,-t]),MX),(s.Matrix([a,-b,t,u]),MZ)):
        N1,q1 = scores(v+H(h))
        assert N1==3*N and q1==3*g*q
print("624 signed integer bags: both raw substitutions agree with the rotations.")

# Certified upper bounds on the uniform error on unit vectors.
# For both controls around A it suffices to follow B.
z,y,N = 1,0,1
for k in range(1,521):
    z,y,N = -z-4*y,2*z-y,3*N
    assert 2*z%3 == 1 and z*z+2*y*y==N*N
    if k in (7,349,520):
        d = {7:10,349:100,520:1000}[k]
        rhs = (2*d*d-1)*N-2*y*d*d
        assert z>0 and rhs>0 and 2*(z*d*d)**2>rhs**2
        print(f"MX^{k} approximates the positive half, uniform error < 1/{d}.")
    if k==104:
        assert z<0 and y<0
        d = 1000
        rhs = (2*d*d-1)*N+2*y*d*d
        assert rhs>0 and 2*(z*d*d)**2>rhs**2
        print("F^2 MX^104 approximates the positive half, uniform error < 1/1000.")

# A genuine halfway output in a group with no square root of F.
eq(quat(r/2,r/2,0,0),F)
eq(quat(r/2,0,0,r/2),G)
V = quat((2+r)/4,r/4,r/4,(2-r)/4)
eq(V*B,(B+C)/r)
eq(V*P*V.T,F*P)
assert V*A!=A and V*F!=F*V and V**2!=F
for sign in (1,-1):
    c = sign*r/2
    R = s.Matrix([[1,0,0],[0,c,-c],[0,c,c]])
    eq(R*R,F)
    eq(R*P*R.T,F*P)
    w2 = s.simplify((1+s.trace(R))/4)
    assert w2==(2+sign*r)/4
    norm = s.expand(w2*w2.xreplace({r:-r}))
    assert norm==s.Rational(1,8) and s.sqrt(norm).is_rational is False
print("Exact midpoint V reaches (B+C)/sqrt(2), conjugates P to FP, and moves A.")
print("Both candidate lift squares have field norm 1/8, excluding either exact root in the lift group.")
