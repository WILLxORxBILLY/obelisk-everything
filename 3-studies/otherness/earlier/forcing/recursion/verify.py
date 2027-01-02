"""Check total projective maps independently using exact rational arithmetic."""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Assertions are required for this checker")
top, o, e = None, Q(0), Q(1)

def ray(a, b):
    return None if a == 0 else b / a

def pair(t):
    return (Q(0),Q(1)) if t is None else (Q(1),t)

def mul(x,y):
    a,b = pair(x)
    c,d = pair(y)
    return ray(a*c-b*d, a*d+b*c)

def S(a,b,t):
    if a==b:
        return t
    if a is None or b is None:
        x = a if b is None else b
        return None if t is None else 2*x-t
    if t is None:
        return (a+b)/2
    return ray(2*t-a-b,(a+b)*t-2*a*b)

def partner(x):
    return S(top,o,S(e,S(top,o,e),x))

def E(x):
    return S(x,partner(x),o)

def T(x,z):
    return S(x,partner(x),S(o,partner(o),z))

def r(c,t):
    return S(top,c,t)

def j(c,t):
    return S(c,-c,t)

def double(t):
    return r(o,S(top,t,j(Q(2),j(Q(1),t))))

def forward(t):
    return r(Q(-1,2),r(o,double(j(e,r(Q(1,2),t)))))

def swap(t):
    return forward(r(o,t))

def letter(x,y):
    if x==y:
        return Q(1),Q(0),Q(0),Q(1)
    a,b = pair(x)
    c,d = pair(y)
    return a*d+b*c,-2*a*c,2*b*d,-(a*d+b*c)

def act(m,t):
    a,b,c,d=m
    u,v=pair(t)
    return ray(a*u+b*v,c*u+d*v)

def g(t):
    return (1-t*t)/(2*t)

def root_g(t):
    return ray(1+t,1-t)

def check():
    small = [None]+[Q(x) for x in range(-2,3)]+[Q(1,2),Q(-1,2)]
    ports = [None]+sorted({Q(n,d) for n in range(-8,9) for d in range(1,6)})
    for t in ports:
        assert partner(t)==mul(top,t) and partner(partner(t))==t and partner(t)!=t
        assert E(t)==mul(t,t) and E(t)!=e
        assert double(t)==(None if t is None else 2*t)
        assert forward(t)==mul(e,t) and swap(t)==mul(e,r(o,t))
        assert swap(swap(t))==t and swap(t)!=t
        if t is not None and t!=o:
            v=-2*t/3
            x,y=root_g(2*v),root_g(v)
            assert E(x)==g(2*v) and E(y)==g(v)
            assert S(top,E(x),E(y))==t
        for z in small:
            assert T(t,z)==mul(E(t),z)
            assert T(t,T(t,z))==T(E(t),z)
        for a,b in product(small,repeat=2):
            m=letter(a,b)
            assert S(a,b,t)==act(m,t)
            assert S(a,b,S(a,b,t))==t
            assert swap(S(a,b,t))==S(swap(a),swap(b),swap(t))
            assert forward(S(a,b,t))==S(forward(a),forward(b),forward(t))
    assert E(Q(-7))==Q(7,24) and E(Q(5))==Q(-5,12)
    assert S(top,E(Q(-7)),E(Q(5)))==e
    print(f"Checked {len(ports)} rational ports including infinity and both poles.")
    print(f"Checked {len(small)**2*len(ports)} triples for matrix action, involution and both transports.")
    print("Paired replies agree with squaring. Repeating T(x) agrees with T(E(x)).")
    print("Two occurrences implement the translation and swap, including poles.")
    print("E(-7) = 7/24, E(5) = -5/12, shared-anchor exchange returns 1.")
    print("Nonexistence of a rational preimage of 1 is an unbounded Lean theorem.")

if __name__ == "__main__":
    check()
