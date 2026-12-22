"""Validated boxes for the actual critical zero-spare block and Schur numerator."""

import argparse
from collections import Counter, deque
from fractions import Fraction as Q
import hashlib
from pathlib import Path

from flint import acb, acb_mat, arb, ctx

from critical_quartic_completion import nodes
from search_critical_zero_spare import replay
from verify_critical_inward_schur import ball, matrix_jet


def interval(box):
    return tuple(ball(a,b) for a,b in box)


def prune(box, levels, masses):
    """Remove only boxes covered by a proved phase-independent condition."""
    left,middle,right = box[:3]
    if left[0] >= middle[1] or middle[0] >= right[1]:
        return 'no strict order'
    if min(middle[1]-left[0],right[1]-middle[0]) <= Q(1,10**9):
        return 'collision Gram'
    if left == (-1,-1) and right == (1,1):
        return 'anchor Gram'

    y,b = levels,masses
    squares = [abs(x)**2 for x in y]
    rational = [9-4*q+4*q*q for q in squares]
    s = sum(a*(4+2*q)/d for a,q,d in zip(b,squares,rational))
    V = sum(b[i]*b[j]*abs(y[i]-y[j])**2 for i in range(3) for j in range(i))
    if s < ball(Q(1,2)) or s > ball(Q(2,3)):
        return 'overlap'
    if V <= ball(Q(107,1000)):
        return 'variance'

    J = acb(0,arb(2).sqrt())
    w = [p*(2+J*x)/(3-2*q+2*J*x) for p,q,x in zip(b,squares,y)]
    tail = []
    for x in y:
        value = acb(1)
        for n in nodes:
            v = J*(x-arb(str(n)))
            value *= v/(1+v)
        tail.append(value)
    mu = sum(abs(v)**2*(1-abs(t)**2) for t,v in zip(tail,w))
    mu += 2*sum((w[i].conjugate()*w[j]*(1-tail[i]*tail[j].conjugate())
                 /(1+J*(y[i]-y[j]))).real for i in range(3) for j in range(i))
    if mu >= ball(Q(15,32)):
        return 'filtered second moment'
    ad = sum(p*(1-q)*(2+2*q)/((1+2*q)*d) for p,q,d in zip(b,squares,rational))
    projection = (2*mu-5*s/3+ball(Q(2,9))).nonnegative_part()
    scalar = (2*projection**2-4*(ball(Q(2,3))-s)/27
              -ball(Q(11,2700))*(4*s/3-8*ball(Q(37,200))/9+ball(Q(9,10))*ad.nonnegative_part().sqrt()))
    if scalar >= 0:
        return 'signed scalar'
    return None


def positive_pivots(matrix):
    """Positive pivots of the actual Hermitian block via outward elimination."""
    matrix = [row[:] for row in matrix]
    pivots = []
    for i in range(len(matrix)):
        pivot = matrix[i][i].real
        if not pivot > 0:
            return None
        pivots.append(pivot)
        for j in range(i+1,len(matrix)):
            factor = matrix[j][i]/pivot
            for k in range(j,len(matrix)):
                matrix[j][k] -= factor*matrix[i][k]
                matrix[k][j] = matrix[j][k].conjugate()
    return pivots


def determinant_certificate(G):
    """Return validated leading B pivots and the actual cleared numerator."""
    # Ordering the constant mode last uses the same elimination for B and det G.
    order = (1,2,3,4,0)
    permuted = [[G[i][j] for j in order] for i in order]
    pivots = positive_pivots(permuted)
    if pivots is not None:
        numerator = arb(1)
        for pivot in pivots:
            numerator = (numerator*pivot.lower()).lower()
        return pivots[:-1],numerator
    B = [row[:-1] for row in permuted[:-1]]
    pivots = positive_pivots(B)
    if pivots is None:
        return None
    # Independent outward determinant enclosure avoids forming two unrelated bounds.
    numerator = acb_mat(G).det().real
    if numerator > 0:
        return pivots,numerator
    return None


def certify_box(box, chart, *, prune_first=True):
    y1,y2,y3,b,k = interval(box)
    y = (y1,y2,y3)
    p = [arb(1),abs(b)**2,abs(k)**2]
    total = sum(p)
    p = [x/total for x in p]
    if chart == 'middle':
        p[0],p[1] = p[1],p[0]
    if prune_first:
        reason = prune(box,y,p)
        if reason is not None:
            return reason,None
    x,t,z = y if chart == 'left' else (y2,y1,y3)
    matrix = matrix_jet(t,b,k,1-x,1-z)[0]
    outcome = determinant_certificate(matrix)
    if outcome is None:
        return None,None
    return 'strict Schur',outcome


def cover(start,chart,limit,*,prune_first=True,breadth_first=False):
    """Exact dyadic subdivision. Any pending boxes remain explicitly uncovered."""
    todo = deque([start])
    counts = Counter()
    minimum = None
    for iteration in range(limit):
        if not todo:
            break
        box = todo.popleft() if breadth_first else todo.pop()
        reason,outcome = certify_box(box,chart,prune_first=prune_first)
        if reason is not None:
            counts[reason] += 1
            if outcome is not None:
                value = outcome[1].lower()
                minimum = value if minimum is None else min(value,minimum)
            continue
        i = max(range(len(box)),key=lambda j: box[j][1]-box[j][0])
        a,b = box[i]
        if a == b:
            todo.append(box)
            break
        midpoint = (a+b)/2
        todo.append((*box[:i],(midpoint,b),*box[i+1:]))
        todo.append((*box[:i],(a,midpoint),*box[i+1:]))
    return counts,minimum,todo


def physical_receipts():
    points = (
        (('-0.9999999999275955','-0.012561049385959921','0.9799999997968081'),
         ('0.49768556222845745','0.005614453902100851'),'0.9985329201369022','-1.58025076183761'),
        (('-0.9499997162325153','0.017659140290799735','0.9999999980605394'),
         ('0.30856365344351333','0.36867558498638586'),'0.2388245948800377','1.7623497986566006'),
        (('-0.8999999980698871','0.05894836162421535','0.9999999993039823'),
         ('0.4951882139155893','0.008132913441211066'),'0.9977061476027043','-1.5459605408530954'),
        (('-0.9999999997923663','0.16489466652284812','0.8499999998551797'),
         ('0.4194927205584921','0.25009087212080505'),'0.8811354469326451','-0.4138021301658257'),
        (('-0.999999999963478','-0.19810187143865465','0.7999999999086542'),
         ('0.49779868782314174','3.147001236133163e-10'),'0.999999999947433','-1.9816434880430558'),
        (('-0.9999999997925445','0.09425369153846941','0.6999999989174388'),
         ('0.4329267939464336','0.2059582083662942'),'0.9007177660394245','-0.5233500063782881'),
    )
    for y,b,lam,phase in points:
        values = replay(dict(y=y,b=b,lam=lam,phase=phase))
        assert max(values['P'],values['F9'],values['F']) < 0
        assert 1-values['g']**2 > ball(Q(1,10**6))
        assert values['g'] > ball(Q(37,200)) and values['V'] > ball(Q(107,1000))
        assert values['mu'] < ball(Q(15,32)) and values['scalar'] < 0
        assert values['g'] < ball(Q(3,4)) or values['mu'] < ball(Q(23,50))
        print('Search P, F9, F:',*(values[k] for k in ('P','F9','F')))
    b,k = Q(7,10),Q(19,20)
    nv = 1+b*b+k*k
    center = replay(dict(y=('-0.91','0.21','0.94'),b=(str(1/nv),str(b*b/nv)),lam='0.88',phase='-0.45'))
    assert max(center['P'],center['F9'],center['F']) < 0
    print('Direct box center P, F9, F:',*(center[k] for k in ('P','F9','F')))


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--chart',choices=('left','middle'),default='left')
    parser.add_argument('--limit',type=int,default=20000)
    parser.add_argument('--box',nargs=10)
    parser.add_argument('--direct',action='store_true')
    parser.add_argument('--receipts',action='store_true')
    parser.add_argument('--breadth-first',action='store_true')
    args = parser.parse_args()
    path = Path(__file__).with_name('verify_critical_inward_schur.py')
    assert hashlib.sha256(path.read_bytes()).hexdigest() == '731c5162dc3fd3582f620a6b8a03154297cf67531e5f3df52f6329e3789a586c'
    if args.receipts:
        ctx.prec = 192
        physical_receipts()
        return
    ctx.prec = 128
    numbers = args.box or ['-1','1']*3+['0','1']*2
    box = tuple(zip(map(Q,numbers[::2]),map(Q,numbers[1::2])))
    assert all(a <= b for a,b in box)
    assert all(-1 <= a <= b <= 1 for a,b in box[:3])
    assert all(0 <= a <= b <= 1 for a,b in box[3:])
    counts,minimum,pending = cover(box,args.chart,args.limit,prune_first=not args.direct,
                                   breadth_first=args.breadth_first)
    print('Leaf counts:',dict(counts),'least certified numerator:',minimum,flush=True)
    if pending:
        print('Pending:',len(pending),'first pending:',pending[-1],flush=True)
        raise SystemExit(2)
    print('Complete box coverage.',flush=True)


if __name__ == '__main__':
    main()
