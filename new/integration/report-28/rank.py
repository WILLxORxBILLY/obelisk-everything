"""Check the nested device by exact Gaussian rational linear algebra."""
import json
import sympy as s
I=s.I
def vector(z):return s.Matrix([2,2*z,z,z*z])
# Common squared norm ten. A direct certificate of the inclusion V -> qubit tensor tag.
V=[vector(z)for z in [1,-1,I,-I]]
A=s.Matrix.hstack(*V)
G=A.H*A
assert G.rank()==3 and A[:,::2].rank()==2
assert G[0,1]==G[2,3]==0
assert all(G[i,i]==10 for i in range(4))
for i,z in enumerate([1,-1,I,-I]):
    tag=s.Matrix([1,z]);psi=s.Matrix([2,z])
    assert V[i]==s.kronecker_product(psi,tag)
    assert (V[i].reshape(2,2)*V[i].reshape(2,2).H)==2*psi*psi.H
# Obtain a rational orthogonal basis, keeping norms distinct, nesting the first two.
frame=[]
for v in [V[0],V[2],V[1]]:
    w=v
    for x in frame:w=(w-x*(x.dot(w,hermitian=True)/x.dot(x,hermitian=True))).applyfunc(s.simplify)
    frame.append(w)
B=s.Matrix.hstack(*frame)
L=(B.H*B).applyfunc(s.simplify)
assert L.is_diagonal()and L.det()!=0
C=(L.inv()*B.H*A).applyfunc(s.simplify)
assert (B*C-A).applyfunc(s.simplify)==s.zeros(4)
assert C[2,0]==C[2,2]==0
# In a normalized basis the coordinates are sqrt(L) C / sqrt(10).
# Check isometry on all columns used in either destination, then all reachable depths.
cert=[]
for a in range(2):
    f=C[:,2*a:2*a+2]
    assert (f.H*L*f).applyfunc(s.simplify)==10*s.eye(2)
    for T in range(2,6):
        width=2*3**(T-2)
        H=s.kronecker_product(s.eye(width),f)
        D=s.kronecker_product(s.eye(width),L)
        assert (H.H*D*H-10*s.eye(2*width)).applyfunc(s.simplify)==s.zeros(2*width)
        # Interleaved input basis columns. Output position is written in groups of three.
        for t in range(1,T):
            r=2*3**(t-1)
            assert H[:,:2*r].rank()==2*r and H[3*r:,:2*r].is_zero_matrix
        cert.append([a,T,H.cols,H.rows])
# X and Y chords at z=3/5. A second plane at -3/5 has no common density.
assert len(set([s.Rational(3,5),-s.Rational(3,5)]))==2
def v(x,y,z):return s.Matrix([1,x,y,z])
x1,x2=v(4,0,3),v(-4,0,3)
y1,y2=v(0,4,3),v(0,-4,3)
assert x1+x2==y1+y2 and s.Matrix.hstack(x1,x2,y1,y2).rank()==3
assert s.Matrix.hstack(x1,x2,v(0,4,-3),v(0,-4,-3)).rank()==4
assert s.Matrix.hstack(x1,x2,x2,x1).rank()==2
events=[dict(name='coincident',r=2,h=1),dict(name='swapped',r=2,h=2),
        dict(name='crossing',r=3,h=2),dict(name='endpoint',r=3,h=1),dict(name='skew',r=4,h=2)]
for e in events:e['cost']=[str(2*e['h']*e['r']**i)for i in range(32)]
print(json.dumps(dict(frame=[[str(v) for v in r]for r in B.tolist()],gram=[[str(v)for v in r]for r in G.tolist()],checks=cert,curves=events),sort_keys=True))
