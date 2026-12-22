"""Tensor Bernstein checks with both negative mass ratios kept symbolic."""

import argparse
from functools import lru_cache
import hashlib
from itertools import groupby
from math import comb, lcm
from pathlib import Path

from flint import ctx, fmpq as Q, fmpq_mpoly_ctx, fmpz_mat

from search_critical_zero_spare import replay
from verify_critical_inward_loss import lifted_polynomial
from verify_critical_mass_bernstein import ENTRIES, INTEGER_FACTOR
from verify_critical_schur_domain import positive_pivots
from verify_critical_spectral_bernstein import coefficient_matrix, spectral_polynomial


DB, DK = 16,22
MASS_BOX = ((Q(0),Q(1,2)),(Q(3,4),Q(1)))
LEVELS = (Q(-19,20),Q(1,5),Q(19,20))
FLOOR = Q(1,10000)


@lru_cache(maxsize=None)
def transform(degree,lo,hi):
    den = lcm(int(lo.denominator),int(hi.denominator))
    x,y = int(den*lo),int(den*hi)
    return fmpz_mat([
        [den**(degree-j)*sum(comb(j,t)*comb(degree-j,i-t)*x**(j-t)*y**t
                              for t in range(max(0,i-degree+j),min(j,i)+1))
         for j in range(degree+1)] for i in range(degree+1)
    ])


def convert(real,imag,factor=None):
    if factor is None:
        factor = lcm(*(int(v.denominator) for group in (real,imag) for v in group.values()))
    out = [fmpz_mat(DB+1,DK+1) for _ in ENTRIES]
    indices = {entry:i for i,entry in enumerate(ENTRIES)}
    for t,group in enumerate((real,imag)):
        for (i,j,r,s),value in group.items():
            assert 0 <= i <= 4 and 0 <= j <= 4 and 0 <= r <= DB and 0 <= s <= DK
            assert group.get((j,i,r,s),0) == (-value if t else value)
            if j >= i:
                v = value*factor
                assert int(v) == v
                out[indices[j,i,t]][r,s] = int(v)
    return out


def control_failure(powers,box):
    left = transform(DB,*box[0])
    right = transform(DK,*box[1]).transpose()
    controls = [left*p*right for p in powers]
    for i in range(DB+1):
        for j in range(DK+1):
            entries = {entry:M[i,j] for entry,M in zip(ENTRIES,controls)}
            if positive_pivots(coefficient_matrix(entries)) is None:
                return i,j
    return None


def check(powers,depth,key):
    pending = [(MASS_BOX,0)]
    leaves = 0
    while pending:
        box,d = pending.pop()
        failed = control_failure(powers,box)
        if failed is None:
            leaves += 1
            continue
        if d == depth:
            raise ValueError(f'Pending {key} on {box}, control {failed}')
        axis = d%2
        lo,hi = box[axis]
        mid = (lo+hi)/2
        for half in ((lo,mid),(mid,hi)):
            pending.append((box[:axis]+(half,)+box[axis+1:],d+1))
    return leaves


def fixed_levels(depth):
    ring = fmpq_mpoly_ctx.get(('z','zbar','b','k'))
    z,zb,b,k = ring.gens()
    real,imag = lifted_polynomial(LEVELS,b,k,z,zb)
    n0, nv = 1+k*k,1+b*b+k*k
    real -= FLOOR*n0**3*nv**4*sum((nv*z*zb)**i for i in range(5))
    print('Fixed spectral triple:',LEVELS,'floor:',FLOOR,'mass leaves:',
          check(convert(dict(real.terms()),dict(imag.terms())),depth,'fixed levels'),flush=True)


class SpectralFace:
    """Run the existing exact construction with one ingress variable zero."""

    def __init__(self,ring,axis):
        self.ring,self.axis = ring,axis

    def gens(self):
        gens = self.ring.gens()
        return gens[:self.axis]+(0*gens[self.axis],)+gens[self.axis+1:]


def grouped(poly):
    for key,terms in groupby(poly.terms(),key=lambda pair:pair[0][:3]):
        assert sum(key) <= 48
        if key[0]+key[2]:
            yield key,{indices[3:]:value for indices,value in terms}


def spectral_face(axis,depth):
    ring = fmpq_mpoly_ctx.get(('a','r','c','z','zbar','b','k'))
    print('Building exact symbolic polynomial, zero spectral coordinate',axis,flush=True)
    polys,_ = spectral_polynomial(*ring.gens()[-2:],ring=SpectralFace(ring,axis))
    print('Spectral-face term counts:',*(len(p) for p in polys),flush=True)
    streams = [iter(grouped(poly)) for poly in polys]
    pending = [next(it,None) for it in streams]
    count = leaves = 0
    while any(p is not None for p in pending):
        key = max(part[0] for part in pending if part is not None)
        selected = [{},{}]
        for i,part in enumerate(pending):
            if part is not None and part[0] == key:
                selected[i] = part[1]
                pending[i] = next(streams[i],None)
        leaves += check(convert(*selected,INTEGER_FACTOR),depth,key)
        count += 1
        if count%100 == 0:
            print('Tensor spectral monomials',count,'leaves',leaves,flush=True)
    assert count == 1176
    print('Complete spectral face',axis,':',count,'monomials,',leaves,'mass leaves',flush=True)


def physical_receipts():
    ctx.prec = 192
    points = ((('-0.95','0.20','0.95'),Q(9,20),Q(4,5),'0.91','-0.46'),
              (('-1','0.16','0.91'),Q(1,2),Q(7,8),'0.9','-0.42'))
    for y,b,k,lam,phase in points:
        nv = 1+b*b+k*k
        values = replay(dict(y=y,b=(str(1/nv),str(b*b/nv)),lam=lam,phase=phase))
        assert all(values[key] < 0 for key in ('P','F9','F'))
        print('Joint mass physical P, F9, F:',*(values[key] for key in ('P','F9','F')))


def bind_sources():
    sources = {
        'verify_critical_mass_bernstein.py':'3cc20c4c2d87694d2fe4030eb35cd6f6b90642ffc6656c3a09e80e708edf2f2c',
        'verify_critical_spectral_bernstein.py':'664f349ad4718403cb45a5f7298a734d89e5002d9244a4ceb8487208e1d3b5cf',
        'verify_critical_schur_domain.py':'e4a9d9480d3b4ed56fdded870a2f0bd0c3873ace548c0664d6b05890b6fe6def',
        'verify_critical_inward_loss.py':'376830174e588c1118b3eb488bbdd11b383412b89bf3977ffa6a146d52680d48',
        'search_critical_zero_spare.py':'23a3986664cef9d554ee2bbb59a37b5b9e7d5de15e5a86382c871165e95f8956',
    }
    for name,digest in sources.items():
        assert hashlib.sha256(Path(__file__).with_name(name).read_bytes()).hexdigest() == digest


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--face',choices=('left','right'))
    parser.add_argument('--max-depth',type=int,default=8)
    parser.add_argument('--physical-only',action='store_true')
    args = parser.parse_args()
    bind_sources()
    if args.physical_only:
        physical_receipts()
        return
    ctx.prec = 128
    if args.face is None:
        fixed_levels(args.max_depth)
    else:
        spectral_face(0 if args.face == 'left' else 2,args.max_depth)


if __name__ == '__main__':
    main()
