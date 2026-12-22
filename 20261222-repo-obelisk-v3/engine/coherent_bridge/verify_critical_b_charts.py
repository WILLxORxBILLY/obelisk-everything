"""Complete the direct and reciprocal middle-amplitude charts at k in [3/4,1]."""

import argparse
from functools import lru_cache
import hashlib
import itertools
from pathlib import Path

from flint import acb_mat, ctx, fmpq as Q, fmpq_mat, fmpq_mpoly_ctx, fmpz_mat
import numpy as np

from search_critical_zero_spare import replay
from verify_critical_joint_mass import DB, DK, SpectralFace, bind_sources, grouped, transform
from verify_critical_joint_mixed import SIZE, enclose, separated_terms, vector_pivots
from verify_critical_mass_bernstein import ENTRIES, INTEGER_FACTOR
from verify_critical_schur_domain import positive_pivots
from verify_critical_spectral_bernstein import coefficient_matrix, spectral_polynomial


BOXES = {
    'direct': ((Q(1,2),Q(1)),(Q(3,4),Q(1))),
    'reciprocal': ((Q(0),Q(1)),(Q(3,4),Q(1))),
}


def b_power(i,j,degree,reciprocal):
    power = 8+i+j-degree if reciprocal else degree
    assert 0 <= power <= DB
    return power


def power_matrices(parts,reciprocal,*,hermitian):
    indices = {entry:i for i,entry in enumerate(ENTRIES)}
    matrices = [fmpz_mat(DB+1,DK+1) for _ in ENTRIES]
    for part,terms in parts:
        for (i,j,r,s),value in terms.items():
            assert 0 <= i <= 4 and 0 <= j <= 4 and 0 <= r <= DB and 0 <= s <= DK
            if hermitian:
                assert terms.get((j,i,r,s),0) == (-value if part else value)
            entry = (j,i,part)
            if entry in indices and value:
                value *= INTEGER_FACTOR
                assert int(value) == value
                matrices[indices[entry]][b_power(i,j,r,reciprocal),s] = int(value)
    return matrices


def controls(powers,box):
    left = transform(DB,*box[0])
    right = transform(DK,*box[1]).transpose()
    return [left*power*right for power in powers]


def check_monomial(powers,box,key,max_depth):
    """Subdivide an inconclusive tensor box, preserving exact powers."""
    pending = [(box,0)]
    leaves = 0
    while pending:
        cell,depth = pending.pop()
        matrices = controls(powers,cell)
        failed = None
        for i,j in itertools.product(range(DB+1),range(DK+1)):
            entries = {e:m[i,j] for e,m in zip(ENTRIES,matrices)}
            if positive_pivots(coefficient_matrix(entries)) is None:
                failed = i,j
                break
        if failed is None:
            leaves += 1
            continue
        if depth == max_depth:
            raise ValueError(f'Unresolved monomial {key} on {cell}, tensor control {failed}')
        axis = depth%2
        a,b = cell[axis]
        mid = (a+b)/2
        for half in ((a,mid),(mid,b)):
            pending.append((cell[:axis]+(half,)+cell[axis+1:],depth+1))
    return leaves


def face(chart,axis,max_depth):
    ring = fmpq_mpoly_ctx.get(('a','r','c','z','zbar','b','k'))
    print('Building face polynomial:',chart,axis,flush=True)
    polys,_ = spectral_polynomial(*ring.gens()[-2:],ring=SpectralFace(ring,axis))
    streams = [iter(grouped(poly)) for poly in polys]
    current = [next(stream,None) for stream in streams]
    count = leaves = 0
    while any(p is not None for p in current):
        key = max(part[0] for part in current if part is not None)
        parts = []
        for i,part in enumerate(current):
            if part is not None and part[0] == key:
                parts.append((i,part[1]))
                current[i] = next(streams[i],None)
        powers = power_matrices(parts,chart=='reciprocal',hermitian=True)
        leaves += check_monomial(powers,BOXES[chart],key,max_depth)
        count += 1
    assert count == 1176
    print('Complete face:',chart,axis,count,'monomials,',leaves,'mass leaves',flush=True)


def mixed_keys():
    keys = [(a,r,c) for a in range(1,48) for r in range(48-a) for c in range(1,49-a-r)]
    assert len(keys) == 18424
    return keys


def tables(chart):
    keys = mixed_keys()
    indices = {key:i for i,key in enumerate(keys)}
    columns,rows = [],[]
    nz = len(ENTRIES)
    for spectral,mass,part in separated_terms():
        col = [0]*len(keys)
        hit = False
        for key,value in spectral.terms():
            assert sum(key) <= 48 and int(value) == value
            if key in indices:
                col[indices[key]] = int(value)
                hit = True
        if not hit:
            continue
        powers = power_matrices([(part,dict(mass.terms()))],chart=='reciprocal',hermitian=False)
        entries = [m.entries() for m in controls(powers,BOXES[chart])]
        row = [entries[j][i] for i in range(SIZE) for j in range(nz)]
        if any(row):
            columns.append(col)
            rows.append(row)
    print('Exact separated spectral terms:',chart,len(rows),flush=True)
    return keys,fmpz_mat(columns).transpose(),fmpz_mat(rows)


@lru_cache(maxsize=None)
def inverse_transforms(box):
    return fmpq_mat(transform(DB,*box[0])).inv(), fmpq_mat(transform(DK,*box[1])).inv().transpose()


def recover_powers(block,row,box):
    left,right = inverse_transforms(box)
    out = []
    for column in range(len(ENTRIES)):
        coeff = fmpq_mat([[block[row,(i*(DK+1)+j)*len(ENTRIES)+column] for j in range(DK+1)]
                           for i in range(DB+1)])
        power = left*coeff*right
        assert all(int(value) == value for value in power.entries())
        out.append(fmpz_mat([[int(power[i,j]) for j in range(DK+1)] for i in range(DB+1)]))
    return out


def mixed(chart,limit,offset,batch,max_depth):
    keys,S,M = tables(chart)
    end = min(len(keys),limit+offset)
    assert 0 <= offset < end
    recovered = 0
    for i in range(offset,end,batch):
        top = min(end,i+batch)
        block = fmpz_mat([[S[j,k] for k in range(S.ncols())] for j in range(i,top)])*M
        with np.errstate(over='ignore',invalid='ignore',divide='ignore',under='ignore'):
            ok = vector_pivots(*enclose(block))
        checked = set()
        for fail in np.flatnonzero(~ok):
            row,control = divmod(int(fail),SIZE)
            if row in checked:
                continue
            entries = {e:block[row,control*len(ENTRIES)+j] for j,e in enumerate(ENTRIES)}
            if positive_pivots(coefficient_matrix(entries)) is None:
                leaves = check_monomial(recover_powers(block,row,BOXES[chart]),BOXES[chart],keys[i+row],max_depth)
                checked.add(row)
                recovered += 1
                print('Recovered by exact tensor subdivision:',chart,keys[i+row],leaves,flush=True)
        if top==end or top//1000 != i//1000:
            print('Certified mixed monomials:',chart,top,flush=True)
    print('Mixed certificate completed:',chart,offset,end,'out of',len(keys),'subdivided',recovered,flush=True)


def physical():
    ctx.prec = 192
    points = ((('-0.95','0.20','0.95'),Q(3,4),Q(4,5),'0.91','-0.46'),
              (('-0.94','0.11','0.96'),Q(2),Q(7,8),'0.77','0.28'))
    for y,b,k,lam,phase in points:
        nv = 1+b*b+k*k
        values = replay(dict(y=y,b=(str(1/nv),str(b*b/nv)),lam=lam,phase=phase))
        assert all(values[key] < 0 for key in ('P','F9','F'))
        print('Physical P, F9, F:',b,k,*(values[key] for key in ('P','F9','F')),flush=True)


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--chart',choices=BOXES,default='direct')
    parser.add_argument('--part',choices=('left','right','mixed','physical'),default='mixed')
    parser.add_argument('--max-depth',type=int,default=8)
    parser.add_argument('--limit',type=int,default=18424)
    parser.add_argument('--offset',type=int,default=0)
    parser.add_argument('--batch',type=int,default=24)
    args = parser.parse_args()
    bind_sources()
    sources = {
        'verify_critical_joint_mass.py':'05b7bedadd3e5924c90974220205ba1a6883ce7af3e02556a572644ee6624a32',
        'verify_critical_joint_mixed.py':'05d26b721d34e3ee929bf9f415afc9ca9c8d611298e795cf5c3eb4af9175b90c',
    }
    for name,digest in sources.items():
        assert hashlib.sha256(Path(__file__).with_name(name).read_bytes()).hexdigest() == digest
    ctx.prec = 160
    if args.part == 'physical':
        physical()
    elif args.part == 'mixed':
        mixed(args.chart,args.limit,args.offset,args.batch,args.max_depth)
    else:
        face(args.chart,0 if args.part=='left' else 2,args.max_depth)


if __name__ == '__main__':
    main()
