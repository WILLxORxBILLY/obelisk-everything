"""Complete the last reflected zero-spare outer-ratio band, 0 <= k <= 3/4."""

import argparse
import hashlib
from pathlib import Path

from flint import acb_mat, ctx, fmpq as Q, fmpq_mpoly_ctx

from critical_quartic_completion import defect, inv, mul, nodes, overlap, scale
import verify_critical_b_charts as charts
from verify_critical_inward_loss import lifted_gram
from verify_critical_joint_mixed import separated_terms
from verify_critical_spectral_bernstein import coefficient_matrix


LOW_K_BOXES = {
    'direct': ((Q(0),Q(1)),(Q(0),Q(3,4))),
    'reciprocal': ((Q(0),Q(1)),(Q(0),Q(3,4))),
}


def physical():
    ctx.prec = 192
    points = ((('-0.96','0.19','0.93'),Q(3,4),Q(3,5),'0.89','-0.46'),
              (('-0.94','0.11','0.96'),Q(2),Q(1,2),'0.77','0.28'))
    for y,b,k,lam,phase in points:
        nv = 1+b*b+k*k
        values = charts.replay(dict(y=y,b=(str(1/nv),str(b*b/nv)),lam=lam,phase=phase))
        assert all(values[key] < 0 for key in ('P','F9','F'))
        print('Low-k physical P, F9, F:',b,k,*(values[key] for key in ('P','F9','F')),flush=True)
    # The three raw entries merge to a balanced two-level pair at (-1,1,1).
    assert Q(4,5)**2+Q(3,5)**2 == 1
    left,right = overlap(Q(-1)),overlap(Q(1))
    assert scale(mul(inv((Q(1),Q(-2))),right),-1) == scale(left,Q(-1,3))
    assert scale(mul(inv((Q(1),Q(2))),left),-1) == scale(right,Q(-1,3))
    assert -1 in nodes and 1 in nodes
    assert defect(Q(-1),Q(1,2),Q(1,2),(Q(1,2),Q(0))) == 0
    assert defect(Q(1),Q(1,2),Q(1,2),(Q(-1,2),Q(0))) == 0
    gram = lifted_gram((Q(-1),Q(1),Q(1)),Q(4,5),Q(3,5))
    phase = Q(-2,3)
    for row in gram:
        assert all(sum(a[part]*phase**j for j,a in enumerate(row)) == 0 for part in (0,1))
    print('Exact low-k collision, b=4/5 and k=3/5: P=F9=F=0.',flush=True)


def diagnose_coarse_faces():
    """Certify indefiniteness of the two discarded unsplit controls."""
    mass = fmpq_mpoly_ctx.get(('z','zbar','b','k'))
    zero = mass.constant(0)
    keys = ((0,47,1),(1,47,0))
    powers = [[zero,zero] for _ in keys]
    for spectral,poly,part in separated_terms():
        for i,key in enumerate(keys):
            value = spectral[key]
            if value:
                powers[i][part] += value*poly
    for key,pair in zip(keys,powers):
        matrices = charts.controls(charts.power_matrices([(i,dict(p.terms())) for i,p in enumerate(pair)],
                                                          False,hermitian=True),LOW_K_BOXES['direct'])
        entries = {e:m[13,18] for e,m in zip(charts.ENTRIES,matrices)}
        H = coefficient_matrix(entries)
        assert any(H[i][i].real > 0 for i in range(5))
        size = max(abs(H[i][i]).upper() for i in range(5))
        D = acb_mat([[value/size for value in row] for row in H]).det().real
        assert D < 0
        print('Indefinite coarse control:',key,(13,18),'scaled determinant',D,flush=True)


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--chart',choices=LOW_K_BOXES,default='direct')
    parser.add_argument('--part',choices=('left','right','mixed','physical','coarse-faces'),default='mixed')
    parser.add_argument('--max-depth',type=int,default=0)
    parser.add_argument('--limit',type=int,default=18424)
    parser.add_argument('--offset',type=int,default=0)
    parser.add_argument('--batch',type=int,default=24)
    args = parser.parse_args()
    charts.bind_sources()
    sources = {
        'verify_critical_b_charts.py':'825f917ecb044b6888a6d652326f17eb2355ef2ceff9d5ec859a4ac4c39f82f5',
        'verify_critical_joint_mass.py':'05b7bedadd3e5924c90974220205ba1a6883ce7af3e02556a572644ee6624a32',
        'verify_critical_joint_mixed.py':'05d26b721d34e3ee929bf9f415afc9ca9c8d611298e795cf5c3eb4af9175b90c',
    }
    for name,digest in sources.items():
        assert hashlib.sha256(Path(__file__).with_name(name).read_bytes()).hexdigest() == digest
    # Isolate the low-k parameters in this CLI process, leaving the proved
    # high-k checker and its source bindings intact.
    charts.BOXES = LOW_K_BOXES
    ctx.prec = 160
    if args.part == 'physical':
        physical()
    elif args.part == 'coarse-faces':
        diagnose_coarse_faces()
    elif args.part == 'mixed':
        charts.mixed(args.chart,args.limit,args.offset,args.batch,args.max_depth)
    else:
        charts.face(args.chart,0 if args.part=='left' else 2,args.max_depth)


if __name__ == '__main__':
    main()
