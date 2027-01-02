"""Reissue closing peer specimens then test composition of two calibrated error marks."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
import sympy as sy
def git(s):return sp.check_output(['git','show',s]).decode()
for n,w in [('Packet','817964f7ea3fc18e60a736d5b45fe9be74995342:new/correspondences/34/Meter.obl')]+[
        (n.title(),'f2ef357a80540c97e8ee2f330474690400566447:new/native-twist-sign/native/twist-'+n+'.obl') for n in ['minus','unsigned']]:
    values=test('Peer'+n,git(w))
# Four cells for unknown twist and a return mark j. With phase error j,
# the odd comparison reports t XOR j. Generate the required recovery.
src="""model Sector { case 4 }
read twist = [0,1,0,1]
read mark = [0,0,1,1]
read detector = other(twist,mark)
prove covers(detector,twist)
prove covers(mark,twist)
prove covers([detector,mark],twist)
prove derive([detector,mark],twist)
prove force(detector,0,twist,"free")
prove force([detector,mark],0,twist,0)
"""
r,t=panel('Sector',src)
assert r['detector']==[0,1,1,0]
print('determination twins',[w['evidence']['collision'] for w in t[:2]])
def kron(*A):return functools.reduce(np.kron,A)
I=np.eye(2,dtype=int);Z=np.diag([1,-1]);X=I[::-1];J=X@Z
C=kron(I,Z,I);W=kron(I,X,I);A=kron(X,I,I);H=kron(I,I,J)
G=H@A;V=H@kron(Z,I,I);K=G@V
U=np.eye(8,dtype=int)
e=[C@W,-V@K@W,-G@K@W,K@W]
assert all(np.array_equal(x@y+y@x,-2*U*int(i==j)) for i,x in enumerate(e) for j,y in enumerate(e))
assert np.array_equal(e[0]@e[1]@e[2]@e[3],C)
R=U+e[0]
for t in range(2):
    T=(A@(U+C)+(-1)**t*(U-C))//2
    assert np.array_equal(T@T,U) and (U+T).trace()==[12,4][t]
    for j in range(2):
        x=U[:,0]+U[:,4]
        z=R.T@T@np.linalg.matrix_power(C,j)@R@x
        assert np.array_equal(z,2*(W@x if r['detector'][t+2*j] else x))
print('Clifford, 6/2 projector ranks, four error outputs PASS')
# Conditional purge. Hidden blocks 9:1 and 1:9, accessible purifications.
# Filter on the sector and purification label. Compare exact trace norm.
for k in range(1,11):
    a=sy.Rational(k,10)
    low=min(a,sy.Rational(1,5))/2;high=a-low
    assert high<=sy.Rational(9,10) and low<=sy.Rational(1,10)
    u=sy.diag(sy.sqrt(high/2),sy.sqrt(low/2))
    v=sy.diag(sy.sqrt(low/2),sy.sqrt(high/2))
    def state(z):
        w=u.col_join(z*v);return w*w.T
    M=state(1)-state(-1)
    assert state(1).trace()==a
    assert sy.simplify(sum(abs(x)*m for x,m in M.eigenvals().items())-4*sy.sqrt(high*low))==0
print('ten exact acceptance and fidelity points PASS')
print('closing native judgments',sum(r[0] for n,r in receipts.items() if not n.endswith('-opposite')))
save('annulus-receipts',receipts)
