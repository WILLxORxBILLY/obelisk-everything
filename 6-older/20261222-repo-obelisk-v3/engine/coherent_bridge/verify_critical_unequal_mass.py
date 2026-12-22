"""Spectral Bernstein certificates on an unequal outer-mass chart."""

import argparse
from collections import Counter
from functools import lru_cache
import hashlib
from itertools import groupby
from math import comb
from pathlib import Path

from flint import ctx, fmpq as Q, fmpq_mpoly_ctx, fmpz_mat
import sympy as sp

from search_critical_zero_spare import replay
from verify_critical_mass_bernstein import DEGREE, ENTRIES, INTEGER_FACTOR, bernstein_transform, check_interval
from verify_critical_spectral_bernstein import spectral_polynomial


K0 = Q(3,4)
FLOOR = Q(1,10000)
MULTIPLIER = INTEGER_FACTOR * 4**22 * 10000
RADIUS = Q(1,10**8)


def grouped(poly):
    for key,terms in groupby(poly.terms(),key=lambda item:item[0][:3]):
        values = {powers[3:]:value for powers,value in terms}
        assert sum(key) <= 48
        yield key,values


def cleared_matrices(polys,denominator):
    """Return actual raw matrices and their shifted spectral floor controls."""
    streams = [iter(grouped(poly)) for poly in (*polys,denominator)]
    pending = [next(it,None) for it in streams]
    n0 = 1+K0*K0
    shift = [[-FLOOR*n0**3*comb(4+i,j)*n0**(4+i-j) for j in range(5+i)]
             for i in range(5)]
    while any(part is not None for part in pending):
        key = max(part[0] for part in pending if part is not None)
        terms = []
        for i,part in enumerate(pending):
            if part is not None and part[0] == key:
                terms.append(part[1])
                pending[i] = next(streams[i],None)
            else:
                terms.append({})
        real,imag,den = terms
        assert not den or set(den) == {(0,0,0)}
        d = den.get((0,0,0),Q(0))
        for part,sign in ((real,1),(imag,-1)):
            for (i,j,m),value in part.items():
                assert 0 <= i <= 4 and 0 <= j <= 4 and 0 <= m <= DEGREE
                assert part.get((j,i,m),0) == sign*value
        rows = [[0]*len(ENTRIES) for _ in range(DEGREE+1)]
        for column,(i,j,t) in enumerate(ENTRIES):
            for m in range(DEGREE+1):
                value = terms[t].get((j,i,m),0)
                if i == j and m%2 == 0 and m//2 < len(shift[i]):
                    value += d*shift[i][m//2]
                value *= MULTIPLIER
                assert int(value) == value
                rows[m][column] = int(value)
        yield key,fmpz_mat(rows)


def certify(polys,denominator,max_depth,upper):
    transform = lru_cache(maxsize=None)(bernstein_transform)
    stats = Counter()
    deepest = 0
    for key,power in cleared_matrices(polys,denominator):
        stack = [(Q(0),upper,0)]
        while stack:
            lo,hi,depth = stack.pop()
            row = check_interval(power,lo,hi,transform)
            if row is None:
                stats['leaves'] += 1
                deepest = max(depth,deepest)
                continue
            if depth == max_depth:
                raise AssertionError(f'Shifted control unresolved at {key}, [{lo},{hi}], control {row}')
            mid = (lo+hi)/2
            stack.extend(((mid,hi,depth+1),(lo,mid,depth+1)))
        stats['monomials'] += 1
        if stats['monomials']%2500 == 0:
            print('Certified shifted spectral monomials',stats['monomials'],flush=True)
    assert stats['monomials'] == 20825
    print('Complete shifted coefficient sector',K0,upper,FLOOR,dict(stats),'maximum depth',deepest,flush=True)


def physical_check():
    assert FLOOR-4800*RADIUS > Q(1,20000)
    b,k = Q(9,20),K0+Q(1,10**9)
    assert 0 < b <= Q(1,2) and 0 < abs(k-K0) <= RADIUS
    mass = 1+b*b+k*k
    values = replay(dict(y=('-0.96','0.17','0.93'),b=(str(1/mass),str(b*b/mass)),
                         lam='0.88',phase='-0.44'))
    assert all(values[key] < 0 for key in ('P','F9','F'))
    print('Unequal-mass physical receipt P, F9, F:',*(values[key] for key in ('P','F9','F')),flush=True)
    # At the right collision, b^2+k^2=1 gives the balanced aggregate pair.
    assert Q(7,16)+K0*K0 == 1
    J = sp.I*sp.sqrt(2)
    c = lambda y: (2+J*y)/(3-2*y*y+2*J*y)
    w = sp.Matrix([c(-1),c(1)])/sp.sqrt(2)
    X = sp.Matrix([[0,-1/(1-2*J)],[-1/(1+2*J),0]])
    assert (X*w+w/3).applyfunc(sp.simplify) == sp.zeros(2,1)
    print('Exact collision obstruction to a strictly positive Gram floor: F=F9=P=0.',flush=True)


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-depth',type=int,default=8)
    parser.add_argument('--upper',default='1/2')
    parser.add_argument('--physical-only',action='store_true')
    args = parser.parse_args()
    bindings = {
        'verify_critical_spectral_bernstein.py': '664f349ad4718403cb45a5f7298a734d89e5002d9244a4ceb8487208e1d3b5cf',
        'verify_critical_schur_domain.py': 'e4a9d9480d3b4ed56fdded870a2f0bd0c3873ace548c0664d6b05890b6fe6def',
        'verify_critical_mass_bernstein.py': '3cc20c4c2d87694d2fe4030eb35cd6f6b90642ffc6656c3a09e80e708edf2f2c',
        'search_critical_zero_spare.py': '23a3986664cef9d554ee2bbb59a37b5b9e7d5de15e5a86382c871165e95f8956',
    }
    for filename,digest in bindings.items():
        assert hashlib.sha256(Path(__file__).with_name(filename).read_bytes()).hexdigest() == digest
    if args.physical_only:
        ctx.prec = 192
        physical_check()
        return
    ctx.prec = 128
    ring = fmpq_mpoly_ctx.get(('a','r','c','z','zbar','b'))
    print('Building unequal-mass polynomial at k=',K0,flush=True)
    polys,denominator = spectral_polynomial(ring.gens()[-1],K0,ring=ring)
    assert max(poly.degrees()[-1] for poly in polys) == DEGREE
    print('Polynomial terms:',*(len(p) for p in polys),flush=True)
    certify(polys,denominator,args.max_depth,Q(args.upper))
    ctx.prec = 192
    physical_check()


if __name__ == '__main__':
    main()
