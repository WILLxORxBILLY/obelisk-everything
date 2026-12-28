"""Compile an arbitrary finite injective table on rational projective ports to straight-line exchanges.

Requires only Python standard library. The compiler chooses constants offline.
The decoder only evaluates S. The port None denotes infinity, other ports are Fraction.
"""
from fractions import Fraction as F
from itertools import count

def pair(z):
    return (F(0), F(1)) if z is None else (F(1), F(z))

def ray(a, b):
    assert a or b
    return b / a if a else None

def act(mat, z):
    a,b,c,d = mat
    p,q = pair(z)
    return ray(a*p+b*q, c*p+d*q)

def times(L, R):
    a,b,c,d = L
    e,f,g,h = R
    return (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)

def det(L):
    a,b,c,d = L
    return a*d - b*c

def inv(L):
    a,b,c,d = L
    return tuple(x / det(L) for x in (d,-b,-c,a))

def chart(x, y):
    """Send x to infinity and y to zero."""
    p,q = pair(x)
    r,s = pair(y)
    C = (-q,p,-s,r)
    assert det(C)
    return C

def fixed_anchors(R):
    """Eigenlines of a trace-zero matrix of determinant -1."""
    a,b,c,d = R
    assert a+d == 0 and det(R)==-1
    def line(sign):
        if b or sign!=a:
            return ray(b,sign-a)
        return ray(sign-d,c)
    x,y = line(1),line(-1)
    assert x!=y and act(R,x)==x and act(R,y)==y
    return x,y

def two_exchanges(Q):
    assert det(Q)==1
    a,b,c,d = Q
    if b:
        R = (F(1),F(0),(d-a)/b,F(-1))
    elif c:
        R = (F(1),(d-a)/c,F(0),F(-1))
    else:
        R = (F(0),F(1),F(1),F(0))
    return fixed_anchors(R),fixed_anchors(times(Q,R))

def compile_map(pairs):
    """Compile distinct input/output pairs (Fraction or None), with m >= 2.

    For the first m-2 returned pairs (a, b) update v to S(a, v, b).
    For the final two pairs update v to S(a, b, v).  The straight-line
    decoder never branches on v. Coincident anchors return the target.
    """
    if len(pairs)<2:
        raise ValueError("At least two pairs are required")
    inputs,targets = zip(*pairs)
    m = len(inputs)
    if len(set(inputs)) != m or len(set(targets)) != m:
        raise ValueError("Both the inputs and the outputs must be distinct")
    A, B = chart(*inputs[:2]), chart(*targets[:2])
    k=m-2
    # Keep the first two matches exact under G. Each of the other k
    # desired outputs has a preimage under G outside the input set.
    # At most k*k scale factors are forbidden.
    # In homogeneous coordinates [1:z], diag(1,t) multiplies the slope by t.
    bad = {act(B,y)/act(A,x) for x in inputs[2:] for y in targets[2:]}
    for n in count(1):
        t = F(2**k*n*n)*det(B)/det(A)
        if t not in bad:
            break
    G = times(inv(B),times((1,0,0,t),A))
    assert det(G)==F(2**k*n*n)
    assert all(act(G,x)==y for x,y in zip(inputs[:2],targets[:2]))
    P = (F(1),F(0),F(0),F(1))
    code = []
    for x,y in zip(inputs[2:],targets[2:]):
        z = act(inv(G),y)
        assert z not in inputs
        a,b = act(P,x),act(P,z)
        # If v=a, the coincident anchors leave the target b in place.
        # Else v follows the generic projective map fixing both a and b.
        code.append((a,b))
        C = chart(x,z)
        D = times(inv(C),times((1,0,0,2),C))
        # M(Px,Pz) P = P M(x,z) by projective covariance.
        P = times(P,D)
    Q = tuple(u/n for u in times(G,inv(P)))
    code.extend(two_exchanges(Q))
    assert len(code)==m
    return code
