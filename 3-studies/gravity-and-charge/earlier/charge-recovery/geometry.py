"""Exact boundary examples over Q(sqrt(5)), using SymPy. No floating-point tests."""
import sympy as s
from itertools import product

I = s.eye(3)
D = [s.diag(*v) for v in product([-1,1], repeat=3) if v[0]*v[1]*v[2]==1]

def eq(a,b):
    return all(s.expand(t)==0 for t in a-b)

def rotation(M,n):
    assert eq(M.T*M,I) and s.expand(M.det())==1
    assert eq(M**n,I)
    assert all(not eq(M**k,sign*I) for k in range(1,n) for sign in (-1,1))

def mixes(M):
    return all(any(s.expand(M[j,i])!=0 for j in range(3) if i!=j) for i in range(3))

def orbit(points,gate):
    return all(any(eq(gate*x,y) for y in points) for x in points)

# Rotation through 60 degrees around (1,1,1)
W=s.Matrix([[2,-1,2],[2,2,-1],[-1,2,2]])/3
rotation(W,6)
assert mixes(W)
print('Passing witness: order 6, no coordinate line preserved, orthogonal, det +1.')
phi=(1+s.sqrt(5))/2
A=s.Matrix([[phi-1,-phi,1],[phi,1,phi-1],[-1,phi-1,phi]])/2
rotation(A,5)
assert mixes(A)
points=[(s.Matrix(v)*(phi-1)).applyfunc(s.expand) for a,b in product([-1,1],repeat=2)
        for v in ((0,a,b*phi),(b*phi,0,a),(a,b*phi,0))]
assert all(orbit(points,T) for T in D+[A])
for i in range(3):
    assert all(s.simplify(abs(v[i]))<=1 for v in points)
    for e in [I[:,i],-I[:,i]]:
        assert any(eq((x+y)/2,e) for x,y in product(points,repeat=2))
assert all(s.simplify(v.dot(v))>1 for v in points)
print('Order 5 obstruction: all signs and gate permute 12 vertices. All six unit axis points attained. Vertices outside ball.')
B=s.Matrix([[1,-s.sqrt(3),0],[s.sqrt(3),1,0],[0,0,2]])/2
rotation(B,6)
assert not mixes(B) and eq(B[:,2],I[:,2])
print('Axis obstruction: order 6 around Z, compatible with a solid cylinder.')
# Distinguish a cube and a ball by taking W of a cube vertex.
v=W*s.Matrix([1,-1,1])
assert v[0]==s.Rational(5,3)
print('Cube excluded by passing witness: transformed first response =',v[0])

def gram(seq):
    return s.Matrix(len(seq),len(seq),lambda i,j:seq[abs(i-j)])
x,y,z=s.symbols("x y z")
target=[1,s.Rational(2,3),0,-s.Rational(1,3)]
assert [(W**k)[2,2] for k in range(4)]==target
assert gram(target).rank()==3 and gram(target[:3]).det()==s.Rational(1,9)
assert s.expand(gram([1,target[1],0,z]).det()+(3*z+1)*(15*z+11)/81)==0
print('Order 6 returns:', target, 'Gram rank 3. Third-return roots -1/3 and -11/15.')
def block(c):
    t=s.sqrt(1-c*c)
    return s.Matrix([[c,-t],[t,c]])
T=s.diag(block(s.Rational(1,3)),block(s.Rational(5,6)))
v=s.Matrix([s.sqrt(3)/3,0,s.sqrt(6)/3,0])
J=s.eye(4)
flip=2*v*v.T-J
assert eq(T.T*T,J) and eq(flip.T*flip,J)
assert eq((J+flip)/2,v*v.T)
history=[s.simplify(v.dot(T**k*v)) for k in range(4)]
assert history==target[:3]+[-s.Rational(11,27)]
assert gram(history).rank()==4
print('4D control:',history, 'Gram rank 4. Same first two returns.')
# Only reversibility and the return values, without the dephasing identity:
# preserve a hexagonal prism about the axis (1,1,1) with Z maximum on e_z.
u=s.ones(3,1)/3
hexagon=[W**k*(I[:,2]-u) for k in range(6)]
prism=[a*u+b for a,b in product([-1,1],hexagon)]
assert orbit(prism,W)
assert max(p[2] for p in prism)==1 and min(p[2] for p in prism)==-1
assert any(eq(p,I[:,2]) for p in prism) and any(eq(p,-I[:,2]) for p in prism)
assert not orbit(prism,s.diag(-1,-1,1))
print('All order 6 returns persist in a finite prism without the dephasing symmetry.')
