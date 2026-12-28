"""Certify -F >= interior port mass / 100000 at a specified four-level spacing.

Run with NumPy and python-flint. The default normalized levels are
(-1, -1/3, 1/2, 1). Two rational interior levels may be given on the command
line. A failed positivity check is inconclusive for that spacing.
"""

from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import comb, lcm
import sys

import numpy as np
from flint import fmpz_mpoly_ctx

from verify_four_level_witness import multiply as mul, scale


FULL = fmpz_mpoly_ctx.get(("b", "c", "k", "z", "y", "Z", "Y", "e", "p"))
B, C, K, Z, Y, ZBAR, YBAR, E, P = FULL.gens()
SHAPE = fmpz_mpoly_ctx.get(("b", "c", "k", "p"))
MASS = fmpz_mpoly_ctx.get(("b", "c", "k"))
ONE = 1+0*P
ZERO = 0*P


def add(left, right):
    return left[0]+right[0], left[1]+right[1]


def conjugate_variables(poly):
    return poly.compose(B, C, K, ZBAR, YBAR, Z, Y, E, P)


def weighted_product(row, column):
    real = imag = ZERO
    for a, b, weight in zip(row, column, (ONE, ONE, ONE, ONE, E)):
        x, y = mul(a, b)
        real += weight*x
        imag += weight*y
    return real, imag


def phase_coefficients(levels, pivot, exterior):
    order = [pivot]+[j for j in range(4) if j != pivot]
    if pivot == 3:
        order = [3, 1, 2, 0]  # Opposite endpoint is the last real mass coordinate.
    x = [levels[j] for j in order+[exterior]]
    v = [ONE, B, C, K, ZERO]
    u = [-B*Z-C*Y-K, Z, Y, ONE, ONE]
    uc = [conjugate_variables(t) for t in u]
    nv = 1+B*B+C*C+K*K
    nu = sum(u[j]*uc[j] for j in range(4))+E

    # h = sqrt(2) p / (2-p^2); the integer levels are in units of h/norm.
    norm = levels[-1]
    t = 2-P*P
    gaps = {abs(a-b) for a in levels for b in levels if a != b}
    factors = {d: (norm*t)**2+2*(P*d)**2 for d in gaps}
    product = ONE
    for factor in factors.values():
        product *= factor
    den = (2+P*P)*product

    def kernel(gap):
        if gap == 0:
            return den, ZERO
        q, rem = divmod(den, factors[abs(gap)])
        assert not rem
        return q*(norm*t)**2, -q*norm*t*P*gap

    matrix = [[scale(nv*u[i]*uc[j]-nu*v[i]*v[j], kernel(a-b))
               for j, b in enumerate(x)] for i, a in enumerate(x)]
    pullback = [scale(vj, add(mul((2, P), kernel(a+norm)),
                               mul((2, -P), kernel(a-norm)))) for a, vj in zip(x, v)]
    phi = [weighted_product(row, pullback) for row in matrix]
    shift = nu*nv*t*product
    shifted = [add(weighted_product(row, phi), scale(shift, z)) for row, z in zip(matrix, phi)]
    real, imag = weighted_product([(conjugate_variables(a), -conjugate_variables(b))
                                   for a, b in phi], shifted)

    # The unnormalized source is 16 D^5 nu^3 nv^4 times the physical form.
    # Certify a strict margin proportional to the total mass on the moved levels.
    inner = [j for j, m in enumerate(x) if abs(m) < norm]
    su = sum((E if j == 4 else ONE)*u[j]*uc[j] for j in inner)
    sv = sum(v[j]*v[j] for j in inner)
    penalty = 16*den**5*nu**2*nv**3*(nv*su+nu*sv)
    groups = []
    for part in (100000*real+penalty, 100000*imag):
        terms = defaultdict(dict)
        for powers, value in part.terms():
            key = tuple(powers[3:8])
            i, j, k, l, e = key
            assert max(i+j, k+l)+e <= 3
            terms[key][tuple(powers[:3])+tuple(powers[8:])] = -value
        groups.append({key: SHAPE.from_dict(data) for key, data in terms.items()})

    # Remove only common factors known to be strictly positive in the gap interval.
    p = SHAPE.gens()[-1]
    for f in [p, 2-p*p, 2+p*p]+[(norm*(2-p*p))**2+2*(p*d)**2 for d in gaps]:
        while all(not divmod(poly, f)[1] for group in groups for poly in group.values()):
            groups = [{key: poly//f for key, poly in group.items()} for group in groups]
    return groups


def gap_coefficients(groups, e):
    indices = [(i, j) for i in range(4-e) for j in range(4-e-i)]
    zero = 0*SHAPE.gens()[0]
    raw = [[tuple(group.get((i,j,k,l,e), zero) for group in groups)
            for i,j in indices] for k,l in indices]
    degree = max(poly.degrees()[3] for row in raw for pair in row for poly in pair if poly)
    matrices = [[[None]*len(indices) for _ in indices] for _ in range(degree+1)]
    b, c, k, p = SHAPE.gens()
    for i, row in enumerate(raw):
        for j, (real, imag) in enumerate(row):
            assert raw[j][i] == (real, -imag)
            if j < i:
                for m in matrices:
                    m[i][j] = (m[j][i][0], -m[j][i][1])
                continue
            parts = []
            for poly in (real, imag):
                # p=(3+4d)/(4+4d). Clear the same denominator for the whole block.
                poly = SHAPE.from_dict({tuple(a): v*4**(degree-a[3]) for a,v in poly.terms()})
                poly = poly.compose(b, c, k, 4-p)
                poly = SHAPE.from_dict({tuple(a[:3])+(degree-a[3],): v for a,v in poly.terms()})
                terms = [{} for _ in matrices]
                for a,v in poly.compose(b,c,k,1+p).terms():
                    terms[a[3]][tuple(a[:3])] = v
                parts.append([MASS.from_dict(data) for data in terms])
            for power, m in enumerate(matrices):
                m[i][j] = (parts[0][power], parts[1][power])
    return matrices


def radial_chart(matrix, largest):
    r, y, z = MASS.gens()
    other = iter((y,z))
    b, c, imbalance = [r if i == largest else r*next(other) for i in range(3)]
    chart = []
    for i, row in enumerate(matrix):
        chart.append([])
        for j, pair in enumerate(row):
            entries = []
            for poly in pair:
                q, rem = divmod(poly.compose(b,c,1-imbalance), r**(int(i==0)+int(j==0)))
                assert not rem
                entries.append(q)
            chart[-1].append(tuple(entries))
    return chart


@lru_cache(None)
def bernstein_transform(d):
    denominator = lcm(*(comb(d,j) for j in range(d+1)))
    numerators = [[denominator*comb(i,j)//comb(d,j) if j<=i else 0
                   for j in range(d+1)] for i in range(d+1)]
    return np.array(numerators, dtype=np.int64), denominator


def bounded_coefficients(matrix):
    """Integer centers and a uniform entrywise error in a common positive scale."""
    polys = [q for row in matrix for pair in row for q in pair if q]
    degrees = [int(max(q.degrees()[i] for q in polys)) for i in range(3)]
    bits = max(abs(int(c)).bit_length() for q in polys for c in q.coeffs())
    shift = max(0,bits-53)
    n = len(matrix)
    data = np.zeros((*[d+1 for d in degrees],2,n,n),dtype=np.int64)
    for i in range(n):
        for j in range(i,n):
            for component, poly in enumerate(matrix[i][j]):
                for powers,value in poly.terms():
                    data[(*powers,component,i,j)] = int(value)>>shift
    error = int(shift>0)
    for axis,d in enumerate(degrees):
        weights,den = bernstein_transform(d)
        # Sum of a row of numerators is at most den*(d+1).
        shift = max(0,int(abs(data).max()).bit_length()+(den*(d+1)).bit_length()-61)
        if shift:
            data >>= shift
            error = (error+(1<<shift)-1)//(1<<shift)+1
        vals = np.moveaxis(data,axis,0)
        out = weights@vals.reshape(d+1,-1)
        data = np.moveaxis((out//den).reshape(vals.shape),0,axis)
        error = error*(d+1)+1
    return data,error


def halve_radius(data):
    left = np.empty_like(data)
    right = np.empty_like(data)
    for i in range(len(left)):
        left[i] = data[0]
        right[-i-1] = data[-1]
        data = (data[1:]+data[:-1])//2
    return left,right


def positive(data,error):
    n = data.shape[-1]
    entries = data.reshape(-1,2,n,n)
    maxima = abs(entries).max(axis=(1,2,3))
    shifts = np.array([max(0,int(v).bit_length()-27) for v in maxima],dtype=np.int64)
    re = entries[:,0]>>shifts[:,None,None]
    im = entries[:,1]>>shifts[:,None,None]
    i,j = np.triu_indices(n,1)
    re[:,j,i] = re[:,i,j]
    im[:,j,i] = -im[:,i,j]
    diag = np.arange(n)
    assert not im[:,diag,diag].any()
    error = ((error+(1<<shifts)-1)>>shifts)+1
    re[:,diag,diag] -= (2*n*error)[:,None]
    # Each step constructs a Hermitian lower bound on the exact Schur complement.
    while re.shape[-1] > 1:
        if (re[:,0,0]<=0).any():
            return False
        assert abs(re).max() <= 2**29 and abs(im).max() <= 2**29
        x,y = re[:,1:,0], im[:,1:,0]
        rr = x[:,:,None]*x[:,None,:]+2*y[:,:,None]*y[:,None,:]
        ii = y[:,:,None]*x[:,None,:]-x[:,:,None]*y[:,None,:]
        pivot = re[:,0,0,None,None]
        re = re[:,1:,1:]-rr//pivot
        im = im[:,1:,1:]-np.sign(ii)*(abs(ii)//pivot)
        size = re.shape[-1]
        diag = np.arange(size)
        re[:,diag,diag] -= 2*size
    return bool((re[:,0,0]>0).all())


def certify(levels):
    if not __debug__:
        raise RuntimeError("Run this certificate without Python optimization (-O).")
    pivots = (0,1) if levels[1] == -levels[2] else range(4)
    boxes = 0
    for pivot in pivots:
        for exterior in range(4):
            groups = phase_coefficients(levels,pivot,exterior)
            # The coefficient of E^0 is independent of the placement.
            for e in range(0 if exterior==0 else 1,4):
                for matrix in gap_coefficients(groups,e):
                    faces = range(3) if pivot in (0,3) and e==0 else (None,)
                    for face in faces:
                        chart = matrix if face is None else radial_chart(matrix,face)
                        data,error = bounded_coefficients(chart)
                        if positive(data,error):
                            boxes += 1
                            continue
                        for half in halve_radius(data):
                            if not positive(half,error+len(data)-1):
                                raise ValueError(f"inconclusive for pivot {pivot}, exterior {exterior}, power {e}, chart {face}")
                            boxes += 1
        print(f"Pivot {pivot} passed",flush=True)
    return boxes


if __name__ == "__main__":
    if len(sys.argv) not in (1,3):
        raise SystemExit("Pass two rational interior locations, or use the default -1/3 1/2")
    left,right = map(Fraction,sys.argv[1:] or ("-1/3","1/2"))
    if not -1 < left < right < 1:
        raise SystemExit("Expected -1 < left < right < 1")
    norm = lcm(left.denominator,right.denominator)
    levels = (-norm,int(norm*left),int(norm*right),norm)
    print(f"{certify(levels)} positive matrix charts for {levels}")
