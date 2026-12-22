"""Exact replay for the signed planar dual of the equal-half fold. Uses SymPy."""
from itertools import combinations, combinations_with_replacement
from math import prod
from pathlib import Path
import sys

import sympy as sp

from folding_curvature import reduced_rows, verify_host


def check(q, expected=None):
    q = list(map(sp.Rational, q))
    n = len(q)
    vertices = list(combinations_with_replacement(range(n), 2))
    diagonal = [(i, i) for i in range(n)]
    pairs = list(combinations(range(n), 2))
    faces = list(combinations(range(n-1), 2))
    edges = {}
    for i, j in vertices:
        sign = (-1)**(i+j)
        if j+1 < n:
            edges[(i,j), (i,j+1)] = -sign/q[i]
        if i < j:
            edges[(i,j), (i+1,j)] = sign/q[j]

    # Incidence columns point toward increasing indices. Walk each square once.
    incidence = sp.zeros(len(vertices), len(edges))
    cycles = sp.zeros(len(edges), len(faces))
    edge_index = {edge: k for k, edge in enumerate(edges)}
    for k, (a, b) in enumerate(edges):
        incidence[vertices.index(a), k] = -1
        incidence[vertices.index(b), k] = 1
    for k, (i, j) in enumerate(faces):
        corners = [(i,j), (i+1,j), (i+1,j+1), (i,j+1)]
        for a, b in zip(corners, corners[1:]+corners[:1]):
            edge = tuple(sorted((a,b)))
            cycles[edge_index[edge], k] = 1 if edge == (a,b) else -1
    assert (incidence*cycles).is_zero_matrix

    weights = sp.diag(*edges.values())
    lap = incidence*weights*incidence.T
    off = [vertices.index(v) for v in pairs]
    diag = [vertices.index(v) for v in diagonal]
    schur = lap[off,off] - lap[off,diag]*lap[diag,diag].inv()*lap[diag,off]
    reduced = sp.Matrix(list(reduced_rows(q)))
    w = sp.diag(*[(-1)**(i+j)/(q[i]*q[j]) for i,j in pairs])
    assert schur == w*reduced/2

    H = cycles.T*weights.inv()*cycles
    parity = sp.diag(*[(-1)**(i+j) for i,j in faces])
    K = parity*H
    t = [b-a for a,b in zip(q,q[1:])]
    predicted = sp.zeros(len(faces))
    for k, (i,j) in enumerate(faces):
        predicted[k,k] = t[i]-t[j]
        for target, value in [((i-1,j),q[i]), ((i+1,j),-q[i+1]),
                              ((i,j-1),-q[j]), ((i,j+1),q[j+1])]:
            if target in faces:
                predicted[k,faces.index(target)] = value
    assert K == predicted
    face_det = K.det(method='domain-ge')
    native_det = reduced[1:,1:].det(method='domain-ge')
    m = len(pairs)
    row_sign = (-1)**(n + (n-1)*m - 1)
    dual_sign = prod((-1)**(i+j) for i,j in faces)
    assert native_det == row_sign*dual_sign*2**len(faces)*prod(q[2:])*face_det
    reversed_slopes = [-x for x in reversed(t)]
    assert all(reversed_slopes[n-2-j] - reversed_slopes[n-2-i] == t[i]-t[j]
               for i,j in faces)
    tree_det = lap[1:,1:].det(method='domain-ge')
    assert tree_det == prod(edges.values())*H.det(method='domain-ge')
    if expected is not None:
        assert len(faces)-K.to_DM().rank() == len(pairs)-reduced.to_DM().rank()-1 == expected


if __name__ == '__main__':
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'arena'))
    for n in range(3, 11):
        verify_host(n)
        check([sp.Rational(1,2*i+1) for i in range(n)], 0)
        for slope in (-1, 0, 2):
            check([2*n+slope*i for i in range(n)], (n-1)//2)
        for kink in range(1,n-1):
            for sign in (-1,1):
                check([2*n+sign*max(i-kink,0) for i in range(n)], 0)
        check([1+(7*i*i+3*i)%11 for i in range(n)])
        print(f'n={n}: native rows, primal/dual matrices, cofactors and nullities checked', flush=True)
