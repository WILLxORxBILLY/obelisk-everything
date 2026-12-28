"""Exact kernel, signed tangent, and gauge-cutoff checks for the critical margin."""

import argparse
import hashlib
from itertools import product
import subprocess
from pathlib import Path

import sympy as sp

SOURCE = "1d82a40ddbb2dd46bb2795fc0dc1cd779e39123f"
J = sp.sqrt(2)*sp.I
Y = sp.Symbol("y", real=True)
R = sp.Rational


def defect_matrix(y):
    middle = 2*(1-y*y)
    cross = middle/(3*(1-middle+2*J))
    return sp.Matrix([
        [1/(1+2*(y-1)**2)-R(1,9), cross],
        [sp.conjugate(cross), 1/(1+2*(y+1)**2)-R(1,9)],
    ])


def positive_rational(expr, lo, hi, factor=1):
    """Verify strict positivity of expr/factor on the full closed interval."""
    numerator, denominator = map(lambda p: sp.Poly(p,Y), sp.fraction(sp.cancel(expr/factor)))
    for poly in (numerator, denominator):
        assert poly.count_roots(lo,hi) == 0
    assert numerator.eval(lo)*denominator.eval(lo) > 0


def verify_defect():
    W = defect_matrix(Y)
    omega = (1+2*J)/3
    aligned = sp.Matrix([omega,1])
    Qc = sp.eye(2)-aligned*aligned.H/2
    swap = sp.Matrix([[0,1],[1,0]])
    assert (W.subs(Y,-Y)-swap*W.conjugate()*swap).applyfunc(sp.cancel) == sp.zeros(2)
    assert (Qc-swap*Qc.conjugate()*swap).applyfunc(sp.simplify) == sp.zeros(2)

    outside = W-((1-Y)/64)*sp.eye(2)-sp.diag(R(1,24),0)
    positive_rational(outside[0,0],R(1,2),1)
    positive_rational(outside[1,1],R(1,2),1,1-Y)
    positive_rational(outside.det(),R(1,2),1,1-Y)
    inside = W-Y**2*sp.eye(2)/64-Qc/32
    for i in range(2):
        positive_rational(inside[i,i],-R(1,2),R(1,2))
    positive_rational(inside.det(),-R(1,2),R(1,2),Y**2)
    assert inside.subs(Y,0).det().simplify() == 0
    assert outside.subs(Y,1).det().simplify() == 0
    outer_three = W-(1-Y)*sp.eye(2)/16-sp.diag(R(3,4),0)
    positive_rational(outer_three[0,0],R(49,50),1)
    positive_rational(outer_three[1,1],R(49,50),1,1-Y)
    positive_rational(outer_three.det(),R(49,50),1,1-Y)
    middle_three = W-Y**2*sp.eye(2)/128-Qc/128
    for i in range(2):
        positive_rational(middle_three[i,i],-R(7,8),R(7,8))
    positive_rational(middle_three.det(),-R(7,8),R(7,8),Y**2)
    print("Exact outer and middle defect lower matrices, including their zero sets, passed.")


def verify_path_constants():
    c = (2+J*Y)/(3-2*Y*Y+2*J*Y)
    cp = c.diff(Y)
    assert sp.cancel(R(2,3)-c*sp.conjugate(c)
                     -(1-Y**2)*(6-8*Y**2)/(3*(9-4*Y**2+4*Y**4))) == 0
    positive_rational(1-c*sp.conjugate(c),-1,1)
    positive_rational(4-cp*sp.conjugate(cp),-1,1)
    positive_rational(R(9,10)-sp.trace(defect_matrix(Y)),-1,1)
    print("Overlap, derivative, and defect trace caps passed.")


def verify_tail():
    nodes = [-1,0,1,-R(1,6),R(1,6),-R(1,2),R(1,2),-R(5,6),R(5,6)]

    def tail_squared_without(omitted):
        rest = [2*(Y-z)**2/(1+2*(Y-z)**2) for z in nodes if z != omitted]
        return 2*sp.prod(rest)/(1+2*(Y-omitted)**2)

    positive_rational(R(1,144)-tail_squared_without(1),R(1,2),1)
    positive_rational(R(1,10000)-tail_squared_without(0),0,R(7,8))
    full = sp.prod(2*(Y-z)**2/(1+2*(Y-z)**2) for z in nodes)
    positive_rational(R(1,144)*(1-Y)**2-full,R(1,2),1,(1-Y)**2)
    positive_rational(R(1,10000)*Y**2-full,0,R(7,8),Y**2)
    print("Exact tail displacement bounds 1/12 and 1/100 passed.")


def verify_full_tangent():
    """Compute all coefficients, including pure imbalance and the mixed cubic."""
    t,z = sp.symbols("t z", real=True)
    omega = (1+2*J)/3

    def H(a,b,k):
        return sp.Matrix([[a,k],[sp.conjugate(k),b]])

    M = [H(1-t,0,z-t*omega/2), H(t,t,t*omega), H(0,1-t,-z-t*omega/2)]
    levels = [-1,0,1]
    c = [sp.cancel((2+J*y)/(3-2*y*y+2*J*y),extension=J) for y in levels]
    K = [[sp.cancel(1/(1+J*(y-x)),extension=J) for x in levels] for y in levels]
    swap = sp.Matrix([[0,-1],[-1,0]])
    ones = sp.ones(2,1)
    F = 0
    for degree,prefactor in ((2,R(1,6)),(3,R(1,2))):
        for path in product(range(3),repeat=degree+1):
            row = ones.T*M[path[0]].T
            weight = prefactor*sp.conjugate(c[path[0]])*c[path[-1]]
            for i,j in zip(path,path[1:]):
                row = row*swap*M[j].T
                weight *= K[i][j]
            F += weight*(row*ones)[0]
    target = (t*t*(1215+2250*t-1151*t*t)
              +t*z*z*(7776-2520*t)+11664*z**4)
    assert sp.expand(sp.re(F)+4*target/59049) == 0
    assert 2250-1151 > 0 and 7776-2520 > 0
    print("Full signed tangent polynomial and vanishing coefficients passed.")


def verify_tangential_chart():
    """The exact coefficient after the attaining middle amplitude is blown up."""
    a,b,c,k = sp.symbols("a b c k",real=True)
    q = sp.sqrt(2)
    W = defect_matrix(Y)
    p0 = sp.Matrix([(1+sp.I/q)/q,(1-sp.I/q)/q])
    h = -b-q*k-sp.I*q*c
    p1 = sp.Matrix([h,-h])/q
    W0 = W.subs(Y,0)
    D1 = W.diff(Y).subs(Y,0)
    D2 = W.diff(Y,2).subs(Y,0)
    assert (W0*p0).applyfunc(sp.simplify) == sp.zeros(2,1)
    assert sp.simplify((p0.H*D1*p0)[0]) == 0
    mid = (p1.H*W0*p1)[0]+2*b*sp.re((p1.H*D1*p0)[0])+b*b*(p0.H*D2*p0)[0]/2
    SOS = R(2,27)*(2*b*b+8*c*c+8*(k-q*b/4)**2)
    assert sp.expand_complex(mid-SOS).expand() == 0
    wrong_left = a/2-R(1,8)+sp.I/(2*q)
    wrong_right = -a/2-R(1,8)-sp.I/(2*q)
    e = sp.Symbol("e",real=True)

    def trunc(expr):
        poly = sp.Poly(sp.expand(expr),e)
        return sum(poly.nth(i)*e**i for i in range(3))

    v = sp.Matrix([(1+(a-1)*e**2/2)/q,e,(1-(a+1)*e**2/2)/q])
    levels = sp.Matrix([-1,b*e,1])
    mean = trunc(sum(y*x*x for x,y in zip(v,levels)))
    assert mean == -a*e**2
    raw = [trunc((y-mean)*x) for x,y in zip(v,levels)]
    assert trunc(sum(x*x for x in raw)) == 1-e**2
    d = sp.Matrix([trunc(x*(1+e**2/2)) for x in raw])
    u = (-1+e**2/4)*d+(-sp.I+2*k*e)*e*(1-2*c*e)/q*v.cross(d)
    assert sp.simplify(trunc(u[1])-sp.I*e/q-h*e**2) == 0
    assert sp.simplify(trunc((v[0]-u[0])/q)-e**2*wrong_left) == 0
    assert sp.simplify(trunc((v[2]+u[2])/q)-e**2*wrong_right) == 0
    endpoint = R(8,9)*(wrong_left*sp.conjugate(wrong_left)+wrong_right*sp.conjugate(wrong_right))
    assert sp.expand(endpoint) == R(1,4)+R(4,9)*a*a
    assert D1[0,0] == R(4,9) and W.diff(Y)[0,0].subs(Y,-1) == R(8,81)
    assert (R(1,9)-R(11,2700))/4+R(20,243)*R(3,4)**2 == R(263,3600)
    print("Middle second-order defect is the stated sum of squares; the rational value is 263/3600.")


def verify_equality_remainder_constants():
    hi = R(1,10_000_000)
    assert 128 < 12**2 and 512 < 3*14**2
    assert 256 < 3*10**2 and 48 < 7**2 and 24**2*2 < 34**2
    assert 2*34+4*20+R(9,2)*(12+14) == 265
    assert 42+100*hi < 43 and 265*hi < 1
    assert 2*43+265*hi < 87
    total = 26*87*265 + 25*44**2*265*R(3,2)*hi + 4*44**3*265*2*hi**2 + 18*hi
    assert R(40,3)*(1+R(14,100))**2 < 18
    assert total < 600_000
    alpha = R(1,9)-R(11,2700)
    assert alpha-total*hi > R(9,200)
    assert alpha*R(9,5)+4*R(6138,59049) < 26*R(4,25)**2

    h3 = R(1,3_000_000)
    assert R(1,10**13) < h3**2 and 1-h3**2 > R(99,100)**2
    assert 32 < 6**2 and R(8,3) < R(5,3)**2 and R(4,3)**2*2 < 2**2
    assert 2*2+4*64+R(9,2)*(6+32) == 431
    assert 10+(320+431)*h3 < 11 and 20+(640+431)*h3 < 21
    total_three = 26*21*431 + 25*11**2*431*R(3,2)*h3 + 4*11**3*431*2*h3**2 + 9*h3
    assert R(40,3)*(R(6,12)+R(32,100))**2 < 9
    assert total_three < 236_000
    assert alpha-total_three*h3 > R(1,40)
    print("Uniform equality-scale remainder and both explicit gauge cutoffs passed.")


def verify_bindings():
    frozen_hashes = {
        "engine/coherent_bridge/verify_critical_three_phase_gram.py":
            "0ee04438cd22543574860f60df24ac12a722e872f0dfbfdd9bd70393d054fd9f",
        "engine/coherent_bridge/verify_critical_witness_remainder.py":
            "66daa6d3a5baa33973d5e4a44273a1e2f9a1fc1027e2a81653e941476ffa3360",
        "engine/coherent_bridge/verify_critical_signed_scalar.py":
            "d611941539f6b4eb94ca85f5d6887df97f10c658c45d65e44db0684bf5010e48",
    }
    for path, digest in frozen_hashes.items():
        frozen = subprocess.check_output(["git","show",f"{SOURCE}:{path}"])
        got = hashlib.sha256(frozen).hexdigest()
        assert got == digest
        print(got, path, "(frozen revision)")
    note = "theory/acquisition/critical-witness-remainder.md"
    frozen = subprocess.check_output(["git","show",f"{SOURCE}:{note}"])
    digest = hashlib.sha256(frozen).hexdigest()
    assert digest == "779b699aa43e9940501b7a03e28bba07ef2f4e176de6216d8a66b86835b6f653"
    print(digest,note,"(frozen revision)")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bindings",action="store_true")
    args = parser.parse_args()
    if args.bindings:
        verify_bindings()
    verify_defect()
    verify_path_constants()
    verify_tail()
    verify_full_tangent()
    verify_tangential_chart()
    verify_equality_remainder_constants()
