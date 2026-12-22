"""Separated exact coefficient calculation for joint mass and spectral ingress."""

import argparse
from fractions import Fraction
from itertools import groupby, product
import math

from flint import ctx, fmpq as Q, fmpq_mpoly_ctx, fmpz_mat
import numpy as np

from critical_quartic_completion import mul, scale
from verify_critical_inward_loss import lifted_gram
from verify_critical_joint_mass import DB, DK, MASS_BOX, bind_sources, transform
from verify_critical_mass_bernstein import ENTRIES, INTEGER_FACTOR
from verify_critical_schur_domain import positive_pivots
from verify_critical_spectral_bernstein import coefficient_matrix, divide


SIZE = (DB+1)*(DK+1)


def separated_terms():
    spectral = fmpq_mpoly_ctx.get(('a','r','c'))
    a,r,c = spectral.gens()
    h = 1+a+r+c
    y = (-h+2*a,-h+2*(a+r),h-2*c)
    zs = 0*a
    overlap_factors = [9*h**4-4*x*x*h*h+4*x**4 for x in y]
    overlap_den = math.prod(overlap_factors)
    kernel_den = math.prod(h*h+2*(y[i]-y[j])**2 for i in range(3) for j in range(i))
    den = overlap_den**2*kernel_den**3*h**6
    ws = [scale(mul((2*h,x),(3*h*h-2*x*x,-2*h*x)),h*divide(overlap_den,f))
          for x,f in zip(y,overlap_factors)]
    ks = [[(kernel_den,zs) if i==j else scale((h,t-x),h*divide(kernel_den,h*h+2*(x-t)**2))
           for j,t in enumerate(y)] for i,x in enumerate(y)]

    formal = fmpq_mpoly_ctx.get(('h','y1','y2','y3','z','zbar','b','k'))
    H,*tail = formal.gens()
    Y = tail[:3]
    z,zb,b,k = tail[3:]
    mass = fmpq_mpoly_ctx.get(('z','zbar','b','k'))
    nv = 1+b*b+k*k
    nu = (1+k*k)*(1+nv*z*zb)
    lift = 1+nv*z*zb
    M = nu*nv
    v = (1+0*b,b,k)
    u = (k-b*z,(1+k*k)*z,-1-b*k*z)

    def star(p):
        return p.compose(H,*Y,zb,z,b,k)

    ub = tuple(map(star,u))
    port = [[u[i]*ub[j]*nv-v[i]*v[j]*nu for j in range(3)] for i in range(3)]

    def emit(factors,p):
        """Expand only the small formal level monomials of this path."""
        for key,terms in groupby(p.terms(),key=lambda term:term[0][:4]):
            s = math.prod(x**n for x,n in zip((h,*y),key))
            m = mass.from_dict({powers[4:]:v for powers,v in terms})
            for part,coefficient in enumerate(factors):
                if coefficient:
                    yield coefficient*s,m,part

    for i,j,l,o in product(range(3),repeat=4):
        wstar = (ws[i][0],-ws[i][1])
        s = mul(mul(mul(mul(wstar,ks[i][j]),ks[j][l]),ks[l][o]),ws[o])
        yield from emit(scale(s,-h**6),lift*v[i]*v[o]*port[i][j]*port[j][l]*port[l][o])
    for i,j,o in product(range(3),repeat=3):
        wstar = (ws[i][0],-ws[i][1])
        s = mul(mul(mul(wstar,ks[i][j]),ks[j][o]),ws[o])
        yield from emit(scale(s,-h**6*kernel_den),lift*M*v[i]*v[o]*port[i][j]*port[j][o]/3)

    common = overlap_den*kernel_den**3
    weight = -Q(22,2700)*nv*lift
    moment = -sum(x*p*q for x,p,q in zip(Y,v,ub))
    mb = star(moment)
    mm = moment*mb
    W = (15*M*M*H**4-10*M*mm*H**2+3*mm**2)/8
    for i,x in enumerate(y):
        a = divide(overlap_den,overlap_factors[i])
        ls = 4*(h*h-x*x)*(3*h*h-2*x*x)*a
        cs = (4*h*h+2*x*x)*h*h*a
        sig = scale((32*x**3,-24*h**3),(h*h-x*x)*a)
        yield from emit((common*cs,zs),weight*H**6*M*M*4*v[i]**2*nu/3)
        yield from emit((common*ls,zs),-weight*H**6*M*M*nv*u[i]*ub[i]/9)
        cross = v[i]*ub[i]*mb
        yield from emit((common*sig[0],zs),weight*W*(cross+star(cross))/18)
        yield from emit((zs,common*sig[1]),weight*W*(cross-star(cross))/18)
    yield from emit((common*overlap_den,zs),-weight*W*mm*Q(8,9))
    yield from emit((common*overlap_den,zs),weight*(M*H*H-mm)**3/20)
    return den


def mass_row(poly,part):
    cols = {entry:fmpz_mat(DB+1,DK+1) for entry in ENTRIES if entry[2] == part}
    for (i,j,r,s),v in poly.terms():
        assert i <= 4 and j <= 4 and r <= DB and s <= DK
        if (j,i,part) in cols:
            value = v*INTEGER_FACTOR
            assert int(value) == value
            cols[j,i,part][r,s] = int(value)
    L,R = transform(DB,*MASS_BOX[0]),transform(DK,*MASS_BOX[1]).transpose()
    controls = {entry:(L*m*R).entries() for entry,m in cols.items()}
    return [controls[entry][i] if entry in controls else 0 for i in range(SIZE) for entry in ENTRIES]


def tables():
    keys = [(a,r,c) for a in range(1,48) for r in range(48-a) for c in range(1,49-a-r)]
    assert len(keys) == 18424 and max(map(sum,keys)) == 48
    indices = {key:i for i,key in enumerate(keys)}
    columns,rows = [],[]
    plugs = ((Q(1,7),Q(2,5),Q(3,4),Q(2,5),Q(4,5)),
             (Q(1,4),Q(0),Q(1,11),Q(1,3),Q(7,8)))
    phase = fmpq_mpoly_ctx.get(('z','zbar'))
    z,zb = phase.gens()
    values = [[0*z,0*z] for _ in plugs]
    iterator = separated_terms()
    while True:
        try:
            spectral,mass,part = next(iterator)
        except StopIteration as end:
            denominator = end.value
            break
        for i,(a,r,c,b,k) in enumerate(plugs):
            value = {}
            for (m,n,s,t),v in mass.terms():
                value[m,n] = value.get((m,n),0)+v*b**s*k**t
            values[i][part] += spectral(a,r,c)*phase.from_dict(value)
        col = [0]*len(keys)
        nonzero = False
        for key,v in spectral.terms():
            assert sum(key) <= 48 and int(v) == v
            if key in indices:
                col[indices[key]] = int(v)
                nonzero = True
        if nonzero:
            row = mass_row(mass,part)
            if any(row):
                columns.append(col)
                rows.append(row)
    for (a,r,c,b,k),p in zip(plugs,values):
        h = 1+a+r+c
        gram = lifted_gram((-1+2*a/h,-1+2*(a+r)/h,1-2*c/h),b,k)
        factor = denominator(a,r,c)
        for i in range(5):
            for j in range(5):
                assert (p[0][j,i],p[1][j,i]) == tuple(factor*v for v in gram[i][j])
    print('Exact separated spectral binding passed. Terms:',len(rows),flush=True)
    return keys,fmpz_mat(columns).transpose(),fmpz_mat(rows)


def outward(x,direction):
    return np.nextafter(x, direction)


def interval_add(a,b):
    return outward(a[0]+b[0],-np.inf),outward(a[1]+b[1],np.inf)


def interval_sub(a,b):
    return outward(a[0]-b[1],-np.inf),outward(a[1]-b[0],np.inf)


def interval_mul(a,b):
    p,q,r,s = a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
    return outward(np.minimum(np.minimum(p,q),np.minimum(r,s)),-np.inf),outward(np.maximum(np.maximum(p,q),np.maximum(r,s)),np.inf)


def interval_div_positive(a,b):
    return interval_mul(a,(outward(1/b[1],-np.inf),outward(1/b[0],np.inf)))


def vector_pivots(lo,hi):
    """Outward interval LDL, in independent real and imaginary coordinates."""
    count = lo.shape[0]
    zero = (np.zeros(count),np.zeros(count))
    re,im = [[zero]*5 for _ in range(5)],[[zero]*5 for _ in range(5)]
    root_two = (np.nextafter(np.sqrt(2.),-np.inf),np.nextafter(np.sqrt(2.),np.inf))
    assert Fraction(float(root_two[0]))**2 < 2 < Fraction(float(root_two[1]))**2
    for n,(i,j,part) in enumerate(ENTRIES):
        if part:
            im[i][j] = interval_mul((lo[:,n],hi[:,n]),root_two)
        else:
            re[i][j] = lo[:,n],hi[:,n]
    valid = np.ones(count,dtype=bool)
    for p in range(5):
        a = re[p][p]
        valid &= (a[0] > 0)&np.isfinite(a[1])
        pivot = tuple(np.where(valid,v,1.) for v in a)
        for j in range(p+1,5):
            u = interval_div_positive(re[j][p],pivot)
            v = interval_div_positive(im[j][p],pivot)
            for i in range(j,5):
                x,y = re[i][p],im[i][p]
                re[i][j] = interval_sub(re[i][j],interval_add(interval_mul(x,u),interval_mul(y,v)))
                if i != j:
                    im[i][j] = interval_sub(im[i][j],interval_sub(interval_mul(y,u),interval_mul(x,v)))
    return valid


def enclose(matrix):
    lo,hi = [],[]
    for v in matrix.entries():
        v = int(v)
        shift = max(0,abs(v).bit_length()-51)
        assert shift < 500
        head = v >> shift
        lo.append(math.ldexp(float(head),shift-256))
        hi.append(math.ldexp(float(head+bool(shift)),shift-256))
    return np.asarray(lo).reshape(-1,len(ENTRIES)),np.asarray(hi).reshape(-1,len(ENTRIES))


def check(limit,offset,batch):
    keys,S,M = tables()
    end = min(len(keys),limit+offset)
    assert 0 <= offset < end
    for i in range(offset,end,batch):
        top = min(end,i+batch)
        block = fmpz_mat([[S[j,k] for k in range(S.ncols())] for j in range(i,top)])*M
        with np.errstate(over='ignore',invalid='ignore',divide='ignore',under='ignore'):
            ok = vector_pivots(*enclose(block))
        for fail in np.flatnonzero(~ok):
            key = keys[i+fail//SIZE]
            control = divmod(int(fail % SIZE),DK+1)
            entries = {e:block[fail//SIZE,((fail%SIZE)*len(ENTRIES))+j] for j,e in enumerate(ENTRIES)}
            if positive_pivots(coefficient_matrix(entries)) is None:
                raise ValueError(f'Mixed monomial {key}, unresolved tensor control {control}')
        if top==end or top//1000 != i//1000:
            print('Certified mixed spectral monomials through',top,flush=True)
    print('Mixed certificate completed on the index interval',offset,end,'out of',len(keys),flush=True)


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--limit',type=int,default=18424)
    parser.add_argument('--offset',type=int,default=0)
    parser.add_argument('--batch',type=int,default=24)
    args = parser.parse_args()
    bind_sources()
    ctx.prec = 160
    check(args.limit,args.offset,args.batch)


if __name__ == '__main__':
    main()
