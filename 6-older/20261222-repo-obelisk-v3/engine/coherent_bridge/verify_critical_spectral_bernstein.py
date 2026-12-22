"""Exact spectral coefficient certificate for the critical lifted Gram."""

from collections import defaultdict
import hashlib
from pathlib import Path

from flint import acb, acb_mat, arb, ctx, fmpq as Q, fmpq_mpoly_ctx

from critical_quartic_completion import add, mul, scale, sub
from verify_critical_inward_loss import lifted_gram
from verify_critical_schur_domain import positive_pivots


RING = fmpq_mpoly_ctx.get(('a','b','c','z','zbar'))
A,B,C,Z,ZBAR = RING.gens()
ZERO = 0*A
ONE = ZERO+1


def divide(numerator,denominator):
    quotient,remainder = divmod(numerator,denominator)
    assert not remainder
    return quotient


def star(pair):
    real,imag = pair
    a,b,c,z,zbar,*other = real.context().gens()
    return real.compose(a,b,c,zbar,z,*other),-imag.compose(a,b,c,zbar,z,*other)


def total(terms):
    terms = iter(terms)
    out = next(terms)
    for term in terms:
        out = add(out,term)
    return out


def spectral_polynomial(b,k,ring=RING):
    """Return cleared Gram on the ordered gap chart (a,b,1,c)/sum."""
    A,B,C,Z,ZBAR,*other = ring.gens()
    ZERO,ONE = 0*A,0*A+1
    h = 1+A+B+C
    y = (-h+2*A,-h+2*(A+B),h-2*C)
    v = [ONE,b*ONE,k*ONE]
    u = [k-b*Z,(1+k*k)*Z,-1-b*k*Z]
    ub = [p.compose(A,B,C,ZBAR,Z,*other) for p in u]
    nv = 1+b*b+k*k
    nu = (1+k*k)*(1+nv*Z*ZBAR)
    M = nu*nv

    overlap_factors = [9*h**4-4*x*x*h*h+4*x**4 for x in y]
    overlap_den = overlap_factors[0]*overlap_factors[1]*overlap_factors[2]
    kernel_factors = [h*h+2*(y[i]-y[j])**2 for i in range(3) for j in range(i)]
    kernel_den = kernel_factors[0]*kernel_factors[1]*kernel_factors[2]
    denominator = overlap_den**2*kernel_den**3*h**6
    w = [scale(mul((2*h,x),(3*h*h-2*x*x,-2*h*x)),p*h*divide(overlap_den,factor))
         for x,p,factor in zip(y,v,overlap_factors)]
    X = []
    for i,x in enumerate(y):
        row = []
        for j,t in enumerate(y):
            port = u[i]*ub[j]*nv-v[i]*v[j]*nu
            if i == j:
                row.append((port*kernel_den,ZERO))
            else:
                row.append(scale((h,t-x),port*h*divide(kernel_den,h*h+2*(x-t)**2)))
        X.append(row)
    p = [total(mul(a,b) for a,b in zip(row,w)) for row in X]
    F = total(mul(star(x),add(total(mul(a,b) for a,b in zip(row,p)),scale(x,M*kernel_den/3)))
              for row,x in zip(X,p))

    moment = -sum(x*p*q for x,p,q in zip(y,v,ub))
    mb = moment.compose(A,B,C,ZBAR,Z,*other)
    mm = moment*mb
    L = [4*(h*h-x*x)*(3*h*h-2*x*x)*divide(overlap_den,factor)/9
         for x,factor in zip(y,overlap_factors)]
    sigma = [scale((32*x**3,-24*h**3),(h*h-x*x)*divide(overlap_den,factor)/9)
             for x,factor in zip(y,overlap_factors)]
    g = total(scale(t,p*q*mb) for t,p,q in zip(sigma,v,ub))
    s = sum(p*p*(4*h*h+2*x*x)*h*h*divide(overlap_den,factor)
            for x,p,factor in zip(y,v,overlap_factors))
    diagonal = 4*s*nu/3-nv*sum(p*q*t for p,q,t in zip(u,ub,L))
    signed = sub(scale(add(g,star(g)),Q(1,2)),(Q(8,9)*mm*overlap_den,ZERO))
    cap = total(((diagonal*M*M*h**6,ZERO),
                 scale(signed,(15*M*M*h**4-10*M*mm*h*h+3*mm*mm)/8),
                 ((M*h*h-mm)**3*overlap_den/20,ZERO)))
    out = scale(sub(scale(F,-h**6),scale(cap,Q(22,2700)*nv*overlap_den*kernel_den**3)),1+nv*Z*ZBAR)
    return out,denominator


def bind(polys,denominator,b,k):
    for a,r,c in ((Q(1,9),Q(1,3),Q(2,11)),(Q(2,3),Q(7,5),Q(4,9))):
        h = 1+a+r+c
        levels = (-1+2*a/h,-1+2*(a+r)/h,1-2*c/h)
        raw = lifted_gram(levels,b,k)
        evaluated = [p.compose(RING.constant(a),RING.constant(r),RING.constant(c),Z,ZBAR) for p in polys]
        sign = denominator(a,r,c,0,0)
        assert sign > 0
        for i in range(5):
            for j in range(5):
                assert tuple(p[0,0,0,j,i] for p in evaluated) == tuple(sign*x for x in raw[i][j])


def coefficients(polys,denominator):
    entries = defaultdict(dict)
    for part,poly in enumerate(polys):
        for (a,b,c,i,j),value in poly.terms():
            assert i <= 4 and j <= 4
            assert poly[a,b,c,j,i] == (-value if part else value)
            if j >= i:
                entries[a,b,c][j,i,part] = value
    for powers,coefficient in denominator.terms():
        assert powers[3:] == (0,0)
        entries[powers[:3]][5,0,0] = coefficient
    return entries


def coefficient_matrix(entry,loss=Q(0),b=Q(0),k=Q(0)):
    nv = 1+b*b+k*k
    scale_factor = (1+k*k)**3*nv**4
    den = entry.get((5,0,0),0)
    matrix = [[acb(0) for _ in range(5)] for _ in range(5)]
    root_two = arb(2).sqrt()
    for i in range(5):
        matrix[i][i] = acb(entry.get((i,i,0),0)-loss*scale_factor*den*nv**i)
        for j in range(i):
            matrix[i][j] = acb(arb(entry.get((i,j,0),0)),root_two*arb(entry.get((i,j,1),0)))
            matrix[j][i] = matrix[i][j].conjugate()
    return matrix


def certificate(b,k,loss):
    polynomials,denominator = spectral_polynomial(b,k)
    bind(polynomials,denominator,b,k)
    terms = coefficients(polynomials,denominator)
    for powers,entry in terms.items():
        assert positive_pivots(coefficient_matrix(entry,loss,b,k)) is not None, (b,k,powers)
    print('Certified spectral coefficient matrices:',b,k,loss,len(terms),flush=True)


def coefficient_obstruction():
    b,k = Q(1,10),Q(1)
    polys,denominator = spectral_polynomial(b,k)
    bind(polys,denominator,b,k)
    key = (0,24,0)
    entry = {(j,i,part): p[key+(i,j)] for part,p in enumerate(polys)
             for i in range(5) for j in range(i,5)}
    M = coefficient_matrix(entry)
    size = max(abs(M[i][i]).upper() for i in range(5))
    scaled = acb_mat([[v/size for v in row] for row in M])
    assert scaled.det().real < 0
    print('Indefinite raw coefficient at b=1/10, k=1:',key,scaled.det().real,flush=True)
    # The obstruction sits in the exact anchored part. Reuse the full anchor
    # and check the entire inward polynomial remainder on this mass profile.
    count = 0
    for (a,r,c),values in coefficients(polys,denominator).items():
        if a+c:
            assert positive_pivots(coefficient_matrix(values)) is not None, (a,r,c)
            count += 1
    print('Positive inward coefficient matrices after removing the exact anchor:',count,flush=True)


def mass_lipschitz_constants():
    # The coefficient norm changes are all multiplied by |delta b|+|delta k|.
    physical = 2*6*22*(6+Q(2,3))+36*16
    cap = 4*18+Q(188*38+880*8,8)+3*36*20*Q(1,20)
    assert 2*(physical+Q(22,2700)*cap) < 4800
    assert Q(1,2500)-4800*Q(2,50_000_000) > 0


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    path = Path(__file__).with_name('verify_critical_inward_loss.py')
    assert hashlib.sha256(path.read_bytes()).hexdigest() == '376830174e588c1118b3eb488bbdd11b383412b89bf3977ffa6a146d52680d48'
    ctx.prec = 128
    certificate(Q(2,3),Q(1),Q(1,2500))
    mass_lipschitz_constants()
    coefficient_obstruction()


if __name__ == '__main__':
    main()
