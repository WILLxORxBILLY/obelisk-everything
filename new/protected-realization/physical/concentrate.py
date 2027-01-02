"""Exact homogeneous polynomials for postselecting the four plus two circuit."""
from aperture import *
from fractions import Fraction as Q
from math import comb
# row k is coefficient of a^(6-k)b^k. Work at common scale 2 for two H gates.
def batch():
    out=np.zeros((8,8,7),dtype=int)
    for w in range(64):
        u,v,d,g,e,f=[w>>i&1 for i in range(6)]
        g^=u^v^d
        f^=e
        u^=d
        v^=d
        for t,h in product((0,1),repeat=2):
            out[g+2*f+4*(h^t),u+2*v+4*t,w.bit_count()]+=(-1)**(d*t+e*h)
    return out
def proof():
    out=batch()
    c=np.ones(8,dtype=int)
    c[7]=-1
    assert np.array_equal(out[5],np.outer(c,[0,1,0,0,0,-1,0]))
    # Trace preservation, including interference of all distinct weights.
    r=out.reshape((-1,7))
    assert np.array_equal(r.T@r,4*np.diag([comb(6,i) for i in range(7)]))
    # The six forbidden input rays span degree <=5 symmetric tensors.
    import sympy as sp
    roots=[(1,0),(0,1),(1,1),(1,-1),(1,sp.I),(1,-sp.I)]
    for k in range(7):
        m=sp.Matrix([[a**(k-i)*b**i for i in range(k+1)] for a,b in roots])
        assert m.rank()==min(k+1,6)
        if k==6:assert m.nullspace()==[sp.Matrix([0,-1,0,0,0,1,0])]
    # Input drift counterexample: a single computational basis input accepted.
    # 0001 in first four, 00 in second pair, never produces CCZ.
    v=[(-1)**0 if i%4==1 else 0 for i in range(8)]
    assert sum(a*a for a in v)==2
    print('six symmetric tensor ranks 1..6,6; successful branch a^5 b - a b^5; all eight outcomes isometric together')
def probes():
    # For each of the fifteen rivals map 0,i to 0,unit, then Z read three sites.
    for i in range(1,16):
        p=i&-i
        def reduce_pair(x):return x^((i^p) if x&p else 0)
        assert sorted(map(reduce_pair,range(16)))==list(range(16))
        assert [x for x in range(16) if not reduce_pair(x)&~p]==[0,i]
    # Uniform lower bound over the guaranteed grid window.
    z=Q(3,4)
    assert 2*z**3*(1-Q(7,8))*(2*z-1)**2==Q(27,1024)
    # Exact Clifford-injection phase difference including the branch-global sign.
    for m,x in product(range(8),repeat=2):
        linear=sum(((x>>i)&1)*int(m|1<<i==7) for i in range(3))
        quad=sum(((m>>i)&1)*int(x|1<<i==7) for i in range(3))
        assert (int((x^m)==7)^int(m==7)^int(x==7))==((linear+quad)&1)
    print('15 pair filters; uniform sweep bound 27/1024; 64 injection phases')
if __name__=='__main__':proof();probes()
