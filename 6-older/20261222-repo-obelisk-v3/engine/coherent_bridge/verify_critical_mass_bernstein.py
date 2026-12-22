"""Exact mass Bernstein controls for the anchored-subtracted spectral Gram."""

import argparse
import hashlib
from itertools import groupby
from math import comb
from pathlib import Path

from flint import ctx, fmpq as Q, fmpq_mpoly_ctx, fmpz_mat

from verify_critical_schur_domain import positive_pivots
from verify_critical_spectral_bernstein import coefficient_matrix, spectral_polynomial


DEGREE = 16
INTEGER_FACTOR = 1944000
LOWER = Q(1,10)
UPPER = Q(2,3)
ENTRIES = tuple((j,i,t) for j in range(5) for i in range(j+1) for t in range(1+(i!=j)))


def bernstein_transform(lo,hi):
    """Integer controls after clearing the common positive mass denominator."""
    from math import lcm

    d = lcm(int(lo.denominator),int(hi.denominator))
    x,y = int(lo*d),int(hi*d)
    return fmpz_mat([
        [d**(DEGREE-k)*sum(comb(k,t)*comb(DEGREE-k,j-t)*x**(k-t)*y**t
                            for t in range(max(0,j-DEGREE+k),min(k,j)+1))
         for k in range(DEGREE+1)] for j in range(DEGREE+1)
    ])


def grouped(poly):
    """Stream spectral monomials in descending lexicographic order."""
    for key,terms in groupby(poly.terms(),key=lambda item:item[0][:3]):
        if key[0]+key[2] == 0:
            continue
        data = {powers[3:]:value for powers,value in terms}
        yield key,data


def inward_matrices(real,imag,*,reciprocal=False):
    r,i = iter(grouped(real)),iter(grouped(imag))
    rp,ip = next(r,None),next(i,None)
    while rp is not None or ip is not None:
        key = max(part[0] for part in (rp,ip) if part is not None)
        rows = [[0 for _ in ENTRIES] for _ in range(DEGREE+1)]
        for t,part in enumerate((rp,ip)):
            if part is None or part[0] != key:
                continue
            data = part[1]
            for (j,h,k),value in data.items():
                assert 0 <= j <= 4 and 0 <= h <= 4 and 0 <= k <= DEGREE
                assert data.get((h,j,k),0) == (-value if t else value)
            for col,(j,h,kind) in enumerate(ENTRIES):
                if kind != t:
                    continue
                for k in range(DEGREE+1):
                    value = data.get((h,j,k),0)*INTEGER_FACTOR
                    assert int(value) == value
                    if value:
                        degree = 8+j+h-k if reciprocal else k
                        assert 0 <= degree <= DEGREE
                        rows[degree][col] = int(value)
        yield key,fmpz_mat(rows)
        if rp is not None and rp[0] == key:
            rp = next(r,None)
        if ip is not None and ip[0] == key:
            ip = next(i,None)


def check_interval(power,lo,hi,transform):
    controls = transform(lo,hi)*power
    for row in range(DEGREE+1):
        data = {entry:controls[row,col] for col,entry in enumerate(ENTRIES)}
        if positive_pivots(coefficient_matrix(data)) is None:
            return row
    return None


def certify(polys,max_depth,lo0=LOWER,hi0=UPPER,*,reciprocal=False):
    from functools import lru_cache

    transform = lru_cache(maxsize=None)(bernstein_transform)
    count = 0
    extra = 0
    deepest = 0
    for key,power in inward_matrices(*polys,reciprocal=reciprocal):
        tasks = [(lo0,hi0,0)]
        while tasks:
            lo,hi,depth = tasks.pop()
            row = check_interval(power,lo,hi,transform)
            if row is None:
                extra += 1
                deepest = max(depth,deepest)
                continue
            if depth == max_depth:
                raise AssertionError(f'Unresolved inward monomial {key} at {lo}, {hi}, control {row}')
            middle = (lo+hi)/2
            tasks.extend([(middle,hi,depth+1),(lo,middle,depth+1)])
        count += 1
        if count%2000 == 0:
            print('Checked inward monomials',count,'intervals',extra,'depth',deepest,flush=True)
    assert count == 20776
    print('Complete mass interval:',lo0,hi0,'reciprocal',reciprocal,
          count,'monomials,',extra,'intervals, maximum depth',deepest,flush=True)


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-depth',type=int,default=8)
    parser.add_argument('--full-ray',action='store_true')
    args = parser.parse_args()
    bindings = {
        'verify_critical_spectral_bernstein.py': '664f349ad4718403cb45a5f7298a734d89e5002d9244a4ceb8487208e1d3b5cf',
        'verify_critical_schur_domain.py': 'e4a9d9480d3b4ed56fdded870a2f0bd0c3873ace548c0664d6b05890b6fe6def',
    }
    for filename,digest in bindings.items():
        assert hashlib.sha256(Path(__file__).with_name(filename).read_bytes()).hexdigest() == digest
    ctx.prec = 112
    ring = fmpq_mpoly_ctx.get(('a','r','c','z','zbar','b'))
    print('Building the exact joint spectral-mass polynomial...',flush=True)
    polys,_ = spectral_polynomial(ring.gens()[-1],Q(1),ring=ring)
    assert max(poly.degrees()[-1] for poly in polys) == DEGREE
    print('Polynomial term counts:',*(len(poly) for poly in polys),flush=True)
    if args.full_ray:
        certify(polys,args.max_depth,Q(0),Q(1))
        certify(polys,args.max_depth,Q(0),Q(1),reciprocal=True)
    else:
        certify(polys,args.max_depth)


if __name__ == '__main__':
    main()
