"""Exact variable-level collision Gram and controlled splitting certificate."""

import argparse
from collections import defaultdict
import hashlib
from math import comb, prod
from pathlib import Path

from flint import acb, acb_mat, arb, ctx, fmpq as Q, fmpq_mpoly_ctx
import sympy as sp

from critical_quartic_completion import add, mul, scale, sub
from search_critical_zero_spare import replay
from verify_critical_inward_loss import lifted_gram, lifted_polynomial


RING = fmpq_mpoly_ctx.get(('a','b','k','z','zbar'))
A,B,K,Z,ZBAR = RING.gens()
ZERO = 0*A
ONE = 1+ZERO
MASS = fmpq_mpoly_ctx.get(('a','b','x'))


def exact_divide(poly,denominator):
    quotient,remainder = divmod(poly,denominator)
    assert not remainder
    return quotient


def total(terms):
    result = (ZERO,ZERO)
    for term in terms:
        result = add(result,term)
    return result


def star(pair):
    a,b = pair
    return a.compose(A,B,K,ZBAR,Z),-b.compose(A,B,K,ZBAR,Z)


def diagonal_polynomials():
    """Return numerator coefficients in a,b,k^2 after one positive clearing."""
    levels = (A,A,B)
    v = (ONE,ZERO,K)
    u = (K,(1+K*K)*Z,-ONE)
    ub = tuple(a.compose(A,B,K,ZBAR,Z) for a in u)
    nv = 1+K*K
    nu = sum(p*q for p,q in zip(u,ub))
    common = nv*nu
    overlap_denoms = [9-4*y*y+4*y**4 for y in levels]
    kernel_denom = 1+2*(B-A)**2
    c_denom = overlap_denoms[0]*overlap_denoms[2]
    den = kernel_denom**3*c_denom**2
    w = [scale(mul((2*ONE,y),(3-2*y*y,-2*y)),x*exact_divide(c_denom,d))
         for x,y,d in zip(v,levels,overlap_denoms)]
    X = [[scale((ONE,y-x),(u[i]*ub[j]*nv-v[i]*v[j]*nu)
                *exact_divide(kernel_denom,1+2*(x-y)**2))
          for j,y in enumerate(levels)] for i,x in enumerate(levels)]
    phi = [total(mul(p,h) for p,h in zip(row,w)) for row in X]
    shifted = [add(total(mul(p,h) for p,h in zip(row,phi)),scale(p,common*kernel_denom/3))
               for p,row in zip(phi,X)]
    F = total(mul(star(p),h) for p,h in zip(phi,shifted))

    moment = -sum(y*x*h for y,x,h in zip(levels,v,ub))
    moment_conj = moment.compose(A,B,K,ZBAR,Z)
    mm = moment*moment_conj
    L = [4*(1-y*y)*(3-2*y*y)*exact_divide(c_denom,d)/9
         for y,d in zip(levels,overlap_denoms)]
    sigma = [scale((32*y**3,-24*ONE),(1-y*y)*exact_divide(c_denom,d)/9)
             for y,d in zip(levels,overlap_denoms)]
    cross = total(scale(pair,x*h*moment_conj) for pair,x,h in zip(sigma,v,ub))
    signed = sub(scale(add(cross,star(cross)),Q(1,2)),(Q(8,9)*mm*c_denom,ZERO))
    s = exact_divide(sum(p*p+2*q*q for p,q in w),c_denom)
    diagonal = 4*s*nu/3-nv*sum(p*q*l for p,q,l in zip(u,ub,L))
    cap = total(((diagonal*common**2,ZERO),
                 scale(signed,(15*common**2-10*common*mm+3*mm**2)/8),
                 ((common-mm)**3*c_denom/20,ZERO)))
    real,imag = scale(sub(scale(F,-1),scale(cap,Q(22,2700)*nv*exact_divide(den,c_denom))),
                      1+nv*Z*ZBAR)
    assert not imag
    data = [{} for _ in range(5)]
    for (a,b,k,i,j),value in real.terms():
        assert i == j and not k%2
        data[i][a,b,k//2] = value
    return [MASS.from_dict(terms) for terms in data]


def replay_binding(polys):
    z,zb = fmpq_mpoly_ctx.get(('z','zbar')).gens()
    points = ((Q(-7,8),Q(2,3),Q(4,3)),(Q(-1),Q(1),Q(1)),(Q(1,4),Q(1,4),Q(3,4)))
    for a,b,k in points:
        real,imag = lifted_polynomial((a,a,b),Q(0),k,z,zb)
        assert not imag
        q = lambda x: 9-4*x*x+4*x**4
        den = (1+2*(b-a)**2)**3*(q(a)*q(b))**2
        assert all(p(a,b,k*k) == den*real[i,i] for i,p in enumerate(polys))


def collision_certificate(polys):
    a,b,x = MASS.gens()
    kd,qa,qb = 1+2*(a-b)**2,9-4*a*a+4*a**4,9-4*b*b+4*b**4

    def homogenize(poly,degree):
        groups = defaultdict(dict)
        for powers,value in poly.terms():
            groups[sum(powers[:2])][powers] = value
        assert max(groups) <= degree
        return sum((1+a+b)**(degree-d)*MASS.from_dict(group).compose(-1+a-b,1+a-b,x)
                   for d,group in groups.items())

    counts = []
    for i,poly in enumerate(polys):
        denominator = kd**3*(qa*qb)**2
        mass_factors = 0
        for j,factor in enumerate((1+x,kd,qa,qb)):
            while True:
                quotient,remainder = divmod(poly,factor)
                if remainder:
                    break
                poly = quotient
                if j:
                    denominator = exact_divide(denominator,factor)
                else:
                    mass_factors += 1
        # a=(-1+r-t)/(1+r+t), b=(1+r-t)/(1+r+t).
        degree = max(p+q for (p,q,_),_ in poly.terms())
        chart = homogenize(poly,degree)
        n = chart.degrees()[2]
        assert n == 7+i-mass_factors
        reciprocal = MASS.from_dict({(p,q,n-j):v for (p,q,j),v in chart.terms()})
        pair = (chart.compose(a,b,1+x),reciprocal.compose(a,b,1+x))
        assert all(all(v > 0 for v in part.coeffs()) for part in pair)
        unit = homogenize(denominator,degree)*(2+x)**n
        benchmark = unit/100
        if i == 0:
            # Normalize in the orthonormal chart and retain ingress and imbalance.
            benchmark = (2*(a+b)*homogenize(denominator,degree-1)*(2+x)**n
                         +x*x*homogenize(denominator,degree)*(2+x)**(n-2))/125
        for part in pair:
            assert all(v >= 0 for v in (part-benchmark).coeffs())
            if i:
                assert part[0,0,0] > 0
            else:
                assert part[0,0,0] == 0
                assert min(part[1,0,0],part[0,1,0],part[0,0,2]) > 0
        counts.append(tuple(len(part) for part in pair))
    assert counts == [(1328,1328),(1330,1330),(765,765),(600,600),(455,455)]
    print('Exact complete collision charts:',counts)


def endpoint_constants(polys):
    """Bounds in the orthonormal port frame, including p=0 and p=1 by limits."""
    p = sp.Symbol('p',real=True)
    denom = 9**7
    endpoint = (MASS.constant(-1),MASS.constant(1),MASS.gen(2))
    for i,poly in enumerate(polys):
        raw = poly.compose(*endpoint)
        coeff = raw.terms()
        diagonal = sp.Poly(sum(sp.Rational(str(v))*p**(7+i-h)*(1-p)**h
                               for (_,_,h),v in coeff)/denom,p)
        if i:
            check_positive(diagonal-sp.Rational(1,100),p)
        else:
            check_positive(diagonal.exquo(sp.Poly((2*p-1)**2,p)),p)

    zero = polys[0]
    for axis,sign in ((0,1),(1,-1)):
        derivative = zero.derivative(axis).compose(*endpoint)
        terms = derivative+Q(40,9)*sign*zero.compose(*endpoint)
        slope = sp.Poly(sum(sp.Rational(str(sign*v))*p**(7-h)*(1-p)**h
                            for (_,_,h),v in terms.terms())/denom,p)
        assert slope.eval(sp.Rational(1,2)) == sp.Rational(556,54675)
        check_positive(slope-sp.Rational(1,2000),p)
    print('Endpoint collision: lower block > 1/100, both constant-mode slopes > 1/2000.')


def check_positive(poly,variable):
    poly = sp.Poly(poly,variable)
    assert poly.eval(0) > 0 and poly.count_roots(0,1) == 0


def splitting_constants():
    # Full coefficient variation and weighted scalar second derivative.
    cap_change = 4*27+(188*44+352*8)*Q(1,8)+3*36*8*Q(1,20)
    assert cap_change < 1600
    assert 2*(4*(216*4+24*3)+Q(22,2700)*1600) < 8000
    cap_second = 74+(28*136+2*32*11*2+112*2)*Q(1,8)+3
    assert cap_second < 800
    assert 100*(8*4+Q(4,3)*3)+Q(22,2700)*800 < 4000
    # Distinct marked slots give the three powers of the coherence-weighted gap.
    assert 4*7+188*8*Q(1,8)+6**3*Q(1,20) < 230
    assert Q(22,2700)*230 < 2
    bounds = [30*4**i+2*8**i for i in (1,2,3)]
    assert bounds == [136,608,2944]
    gap = Q(1,10**9)
    assert sum(x*x*(gap/2)**(2*i) for i,x in enumerate(bounds)) < 137**2
    assert Q(1,100)-8000*gap > Q(1,200)
    assert Q(1,125)-(4000+200*137**2)*gap > Q(1,250)


def tangent_obstruction():
    """At the midpoint, the Gram Schur complement can vanish quadratically in h."""
    ring = fmpq_mpoly_ctx.get(('z','zbar','b'))
    z,zb,b = ring.gens()
    real,imag = lifted_polynomial((Q(-1),Q(0),Q(1)),b,Q(1),z,zb)

    def entry(poly,row,col):
        return ring.from_dict({(0,0,k):v for (i,j,k),v in poly.terms() if (i,j) == (col,row)})

    matrix = [[(entry(real,i,j),entry(imag,i,j)) for j in range(5)] for i in range(5)]
    previous = 0*b+1
    for i in range(4):
        pivot = matrix[i][i]
        assert pivot[0] and not pivot[1]
        for j in range(i+1,5):
            for k in range(i+1,5):
                value = sub(mul(pivot,matrix[j][k]),mul(matrix[j][i],matrix[i][k]))
                matrix[j][k] = tuple(exact_divide(t,previous) for t in value)
        previous = pivot[0]
    determinant,unused = matrix[4][4]
    assert not unused and min(k for (_,_,k),_ in determinant.terms()) == 4
    tail = [real[i,i,0] for i in range(1,5)]
    for i in range(5):
        for j in range(5):
            if i != j:
                assert not real[i,j,0] and not imag[i,j,0]
    assert min(tail) > 0
    # The raw-to-orthonormal change at b=0 leaves S scaled by 8 n_v^4=128.
    ratio = determinant[0,0,4]/(128*prod(tail))
    assert ratio == Q(4281961,328268700)
    print('Exact S/h^2 midpoint limit:',ratio)


def anchored_tangent():
    """Extract the first Schur term for arbitrary fixed middle energy."""
    import verify_critical_anchored_gauge as anchor

    matrix = anchor.degree_lift(anchor.phase_majorant(2,second_order=True))
    y = sp.Symbol('y',real=True)
    variables = (anchor.ONE,anchor.B,anchor.S,anchor.ONE,anchor.Z,anchor.ZBAR,anchor.ZERO)

    def coefficient(poly,degree):
        return sum(sp.Integer(str(c))*y**powers[2] for powers,c in poly.compose(*variables).terms()
                   if powers[1] == degree)

    for i,row in enumerate(matrix):
        for j,entry in enumerate(row):
            if i != j:
                assert all(coefficient(part,0) == 0 for part in entry)
            if j == 4 and i < 3:
                assert all(coefficient(part,1) == 0 for part in entry)
        if i < 4:
            p = sp.Poly(coefficient(row[i][0],0),y)
            assert p.eval(0) > 0 and p.count_roots(-1,1) == 0
    assert coefficient(matrix[4][4][0],0) == coefficient(matrix[4][4][0],1) == 0
    constant = coefficient(matrix[4][4][0],2)
    real,imag = [coefficient(part,1) for part in matrix[3][4]]
    pivot = coefficient(matrix[3][3][0],0)
    scaling = 540000*(9*(9-4*y*y+4*y**4))**2*128
    slope = (constant-(real*real+2*imag*imag)/pivot)/scaling
    expected = 278*y*y*(1-y*y)/(6075*(2*y**4+y*y+6))
    assert sp.cancel(slope-expected) == 0
    print('Exact anchored Schur coefficient at small middle mass:',expected)


def search_receipt():
    # The two distinct interior minima from the raw- and relative-margin searches.
    points = (
        (('-0.9999991698131984','0.009436093057250676','0.9999999275956835'),
         ('0.4998520947205039','0.00015485107454188258'),'0.9999614828335699','-1.5457499908357308'),
        (('-0.9999994877056665','0.0004180860528373298','0.9999995748650823'),
         ('0.3139867557790285','0.3718749427172303'),'0.23342595009434586','1.5706502795064736'),
    )
    for y,b,lam,phase in points:
        values = replay(dict(y=y,b=b,lam=lam,phase=phase))
        assert max(values['P'],values['F9'],values['F']) < 0
        assert values['g'] > arb(37)/200
        assert 1-values['g']**2 > arb(1)/10**6
        assert values['mu'] < arb(15)/32 and values['V'] > arb(107)/1000
        assert values['g'] < arb(3)/4 or values['mu'] < arb(23)/50
        assert values['scalar'] < 0
        print('Exact-input search point P, F9, F:',*(values[k] for k in ('P','F9','F')))


def normalized_cluster_gram(y,b,k):
    """Outward-rounded version in the orthonormal left-cluster chart."""
    nv = arb(str(1+b*b+k*k))
    bb,kk = arb(str(b)),arb(str(k))
    old0 = [kk,arb(0),arb(-1)]
    old1 = [-bb,1+kk*kk,-bb*kk]
    cluster_norm = (1+bb*bb).sqrt()
    # e0 is orthogonal to v along the cluster and the remaining axis.
    e0 = [kk/(cluster_norm*nv.sqrt()),kk*bb/(cluster_norm*nv.sqrt()),-cluster_norm/nv.sqrt()]
    e1 = [-bb/cluster_norm,1/cluster_norm,arb(0)]
    n0 = (1+kk*kk).sqrt()
    left = [sum(a*c for a,c in zip(old0,e))/n0 for e in (e0,e1)]
    right = [sum(a*c for a,c in zip(old1,e))/(n0*nv.sqrt()) for e in (e0,e1)]
    projective = acb_mat(5,5)
    for i in range(5):
        for j in range(5-i):
            l = comb(4-i,j)*left[0]**(4-i-j)*left[1]**j
            for h in range(i+1):
                r = comb(i,h)*right[0]**(i-h)*right[1]**h
                projective[i,j+h] += l*r
    raw = lifted_gram(y,b,k)
    J = acb(0,arb(2).sqrt())
    original = acb_mat([[(arb(str(a))+J*arb(str(c)))/(n0**6*nv**4*nv.sqrt()**(i+j))
                         for j,(a,c) in enumerate(row)] for i,row in enumerate(raw)])
    return projective.transpose()*original*projective


def block_obstruction():
    y = (Q(-999,1000),Q(-1,100),Q(999,1000))
    b,k = Q(2,3),Q(21,20)
    G = normalized_cluster_gram(y,b,k)
    assert all(acb_mat([[G[i,j] for j in range(m)] for i in range(m)]).det().real > 0
               for m in range(1,6))
    shifted = acb_mat([[G[i,j]-(arb(1)/100 if i==j else 0) for j in range(1,5)]
                       for i in range(1,5)])
    assert shifted.det().real < 0
    nv = 1+b*b+k*k
    values = replay(dict(y=tuple(map(str,y)),b=(str(1/nv),str(b*b/nv)),lam='3/4',phase='-1/2'))
    assert max(values[key] for key in ('P','F9','F')) < 0
    print('Tail 1/100 bound fails, positive full Gram; P, F9, F:',
          *(values[key] for key in ('P','F9','F')))


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full-anchor',action='store_true',help='replay also the full anchored Gram')
    args = parser.parse_args()
    bindings = {
        'verify_critical_inward_loss.py': '376830174e588c1118b3eb488bbdd11b383412b89bf3977ffa6a146d52680d48',
        'verify_critical_anchored_gauge.py': 'cd20c5c37fa9d19a0d0f5ebbaef6be68388bc3bcfe260ce4f0a7e19a11b0bb0e',
    }
    for filename,digest in bindings.items():
        assert hashlib.sha256(Path(__file__).with_name(filename).read_bytes()).hexdigest() == digest
    polys = diagonal_polynomials()
    replay_binding(polys)
    collision_certificate(polys)
    endpoint_constants(polys)
    splitting_constants()
    print('Exact splitting constants passed.')
    tangent_obstruction()
    anchored_tangent()
    ctx.prec = 192
    search_receipt()
    block_obstruction()
    if args.full_anchor:
        import verify_critical_anchored_gauge as anchor

        anchor.binding()
        matrix = anchor.degree_lift(anchor.phase_majorant(2,second_order=True))
        counts = []
        for i,minor in enumerate(anchor.leading_minors(matrix),1):
            count = anchor.check_chart(anchor.positive_factor_reduction(minor),0,1,1)
            print('Full [-1,1] anchor minor',i,'exact charts',count,flush=True)
            counts.append(count)
        assert counts == [2,2,2,2,6]


if __name__ == '__main__':
    main()
