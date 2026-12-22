"""Exact supplementary checks. Requires SymPy, no floating-point comparisons."""
from itertools import combinations, product
import sympy as s
from sympy.algebras.quaternion import Quaternion as Q


def rank_tests():
    a, b, c = Q(0,1,0,0), Q(0,0,1,0), Q(0,0,0,1)
    coords = s.symbols("t:12", real=True)
    u, v, w = (Q(*coords[i:i+4]) for i in (0,4,8))
    tests = (u*b + a*v - w, v*c + b*w - u, w*a + c*u - v)
    rows = s.Matrix([e for q in tests for e in (q.a,q.b,q.c,q.d)]).jacobian(coords)
    for m in (1,2,3):
        ranks = {rows[[4*i+j for i in inds for j in range(4)], :].rank()
                 for inds in combinations(range(3), m)}
        print("Cyclic products", m, "possible ranks", sorted(ranks))
        assert ranks == { (4,7,9)[m-1] }
    assert rows.rank() == 9
    p, q, r = s.symbols("p q r", real=True)
    gen = Q(0,p,q,r)
    velocities = [gen*x - x*gen for x in (a,b,c)]
    model = s.Matrix([e for z in velocities for e in (z.a,z.b,z.c,z.d)]).jacobian((p,q,r))
    assert model.rank() == 3 and rows * model == s.zeros(12,3)
    print("The kernel equals the three-dimensional commutator image.")


def roots():
    F = s.ImmutableMatrix([[1,0,0],[0,0,-1],[0,1,0]])
    G = s.ImmutableMatrix([[0,-1,0],[1,0,0],[0,0,1]])
    group = {s.ImmutableMatrix(s.eye(3))}
    frontier = list(group)
    while frontier:
        k = frontier.pop()
        for g in F,G:
            if k*g not in group:
                group.add(k*g)
                frontier.append(k*g)
    assert len(group) == 24 and all(k*k != F for k in group)
    print("Whole exchanges:", len(group), "maps, no square root of F.")
    for e, sgn in product((1,-1),repeat=2):
        c = sgn * s.sqrt(2)/2
        R = s.Matrix([[e,0,0],[0,c,-c],[0,c,c]])
        assert R*R == F and R.T*R == s.eye(3) and R.det() == e
        S = G * R * G.T
        W = R**3 * S
        assert W == R*F*S and W.T*W == s.eye(3) and W.det() == 1
        assert W.trace() == -s.Rational(1,2)
        h = e*c
        assert W == s.Matrix([[h,0,h],[s.Rational(1,2),-h,-s.Rational(1,2)],
                               [s.Rational(1,2),h,-s.Rational(1,2)]])
        axis, = (W-s.eye(3)).nullspace()
        assert s.Matrix.hstack(*(g*axis for g in group)).rank() == 3
        print("axis sign",e,"transverse sign",sgn,"word trace",W.trace(),
              "axis orbit rank 3, same-answer probability", s.simplify((1+c)/2))


def clocks():
    # Angular frequency on the three real responses, twice the lift frequency.
    n = s.symbols("n", integer=True)
    a, b = s.pi/2, 5*s.pi/2
    assert s.simplify(s.exp(s.I*(b-a)*n)) == 1
    assert s.simplify(s.exp(s.I*(b-a)/2)) == -1
    yes = [s.simplify((1+s.cos(w/2))/2) for w in (a,b)]
    assert s.simplify(yes[0]-yes[1]) == s.sqrt(2)/2
    print("Integer observations agree for all n. Half-step yes rates:", yes)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions.")
    print("SymPy", s.__version__)
    rank_tests()
    roots()
    clocks()
