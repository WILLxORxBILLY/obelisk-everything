"""Exact matrix Bernstein controls for the raw critical core square Gram."""

import argparse
from functools import lru_cache
from hashlib import sha256
from math import comb, prod
from pathlib import Path

from flint import acb, arb, ctx, fmpq as Q, fmpq_mat, fmpq_mpoly_ctx
import sympy as sp

from critical_quartic_completion import R, add, mul, nodes, norm, overlap, scale, sub
from verify_critical_arbitrary_three_energy import verify_symbol
from verify_critical_core_square_gram import hermitian_psd_strict
from verify_critical_three_budget import kernel as literal_kernel


RING = fmpq_mpoly_ctx.get(("y", "b", "k", "z", "zbar"))
Y, B, K, Z, ZBAR = RING.gens()
ENTRIES = tuple((i, j, part) for i in range(4) for j in range(i, 4)
                for part in range(1+(i != j)))
SOURCES = {
    "theory/acquisition/critical-core-square-gram.md":
        "42d93a69b0937f2660aa9b85c56e001f53dcec84af5b8f372b1c0072f0a5ca5d",
    "engine/coherent_bridge/verify_critical_core_square_gram.py":
        "b0fbb62d4ee56ab96534cee9f3853a44ce04f2eb42f985e643c494edfb8ba4dd",
}


def divide(numerator, denominator):
    numerator = RING.constant(numerator) if isinstance(numerator, (int, Q)) else numerator
    denominator = RING.constant(denominator) if isinstance(denominator, (int, Q)) else denominator
    quotient, remainder = divmod(numerator, denominator)
    assert not remainder
    return quotient


def star(pair):
    real, imag = pair
    *params, phase, conjugate_phase = real.context().gens()
    return (real.compose(*params, conjugate_phase, phase),
            -imag.compose(*params, conjugate_phase, phase))


def total(values):
    values = iter(values)
    result = next(values)
    for value in values:
        result = add(result, value)
    return result


def pair(left, right):
    return total(mul(star(a), b) for a, b in zip(left, right))


def action(matrix, vector):
    return [total(mul(a, b) for a, b in zip(row, vector)) for row in matrix]


def anchored_kernel(levels):
    """Filter numerator over the single positive denominator den."""
    den = 9*RING.constant(1)
    tail_num = 9*RING.constant(1)
    for node in nodes:
        part = 2*(Y-node)**2
        den *= 1+part
        tail_num *= part
    cells = []
    for y in levels:
        row = []
        for z in levels:
            gap = y-z
            if not gap:
                row.append((den-tail_num if y == Y else den, 0*Y))
            else:
                row.append(scale((RING.constant(1), -gap), divide(den, 1+2*gap**2)))
        cells.append(row)
    return cells, den


def physical_kernel(levels):
    ring = levels[0].context()
    factors = [1+2*(levels[i]-levels[j])**2
               for i in range(3) for j in range(i)]
    den = prod(factors)
    return [[scale((ring.constant(1), z-y), divide(den, 1+2*(y-z)**2))
             for z in levels] for y in levels], den


def raw_square_polynomial(levels, kernel, kernel_den, *, margin=Q(0)):
    """Cleared affine z,zbar Gram for arbitrary common kernel denominators."""
    ring = kernel_den.context()
    *levels_symbols, b_ratio, k_ratio, phase, conjugate_phase = ring.gens()
    v = [ring.constant(1), b_ratio, k_ratio]
    u = [k_ratio-b_ratio*phase, (1+k_ratio**2)*phase, -1-b_ratio*k_ratio*phase]
    ubar = [p.compose(*levels_symbols, b_ratio, k_ratio, conjugate_phase, phase) for p in u]
    n = 1+b_ratio**2+k_ratio**2
    m = (1+k_ratio**2)*(1+n*phase*conjugate_phase)
    Ds = [9-4*y**2+4*y**4 for y in levels]
    cs_den = Ds[0]*Ds[1]*Ds[2]
    wd_den = (1+2*levels[0]**2)*(1+2*levels[1]**2)*(1+2*levels[2]**2)
    cs2 = cs_den**2*wd_den
    w = [scale((ring.constant(6), -y*(1+2*y**2)), a*divide(cs_den, d))
         for a, y, d in zip(v, levels, Ds)]
    bg = [[scale(kernel[i][j], v[i]*v[j]) for j in range(3)] for i in range(3)]
    ug = [[scale(kernel[i][j], u[i]*ubar[j]) for j in range(3)] for i in range(3)]
    b = action(bg, w)
    j = action(ug, w)
    ell = [sub(a, scale(bi, n*kernel_den/3)) for a,bi in zip(action(bg, b), b)]
    delta = [total((scale(ji, 3*n/4), scale(bi, -m), scale(wi, 5*n*m*kernel_den/12)))
             for ji,bi,wi in zip(j,b,w)]
    core = total((scale(pair(b,ell), 2*m**3),
                  scale(add(pair(j,ell),pair(ell,j)), -n*m**2),
                  scale(pair(b,action(ug,b)), -n*m**2),
                  scale(pair(j,action(ug,j)), 3*n**3/4),
                  scale(pair(delta,action(ug,delta)), -4*n)))
    s = sum(a*a*(4+2*y**2)*divide(cs2,d) for a,y,d in zip(v,levels,Ds))
    ad = sum(a*a*2*(1-y**4)*divide(cs2,(1+2*y**2)*d) for a,y,d in zip(v,levels,Ds))
    diag = sum(a*c*4*(1-y*y)*(3-2*y*y)*divide(cs2,d)/9
               for a,c,y,d in zip(u,ubar,levels,Ds))
    normal = n**4*m**3
    charge = ((8*s/3+27*ad/5)*n**3*m**3+3*cs2*normal/20-diag*n**4*m**2)
    out = sub(scale(core, wd_den), ((Q(11,2700)*charge+margin*cs2*normal)*kernel_den**3, ring.constant(0)))
    assert out == star(out)
    return out


def compact_physical_polynomial(levels, *, margin):
    """Use one witness denominator per level and a rational upper cap on a_d."""
    kn, kd = physical_kernel(levels)
    ring = kd.context()
    *params, B, K, Z, ZBAR = ring.gens()
    one = ring.constant(1)
    zero = ring.constant(0)
    v = [one,B,K]
    u = [K-B*Z,(1+K*K)*Z,-1-B*K*Z]
    ub = [p.compose(*params,B,K,ZBAR,Z) for p in u]
    n = 1+B*B+K*K
    m = (1+K*K)*(1+n*Z*ZBAR)
    neg = [[scale(kn[i][j],v[i]*v[j]) for j in range(3)] for i in range(3)]
    pos = [[scale(kn[i][j],u[i]*ub[j]) for j in range(3)] for i in range(3)]
    A = [[total((scale(pos[i][j],3*n/4),scale(neg[i][j],-m),
                 (5*n*m*kd/12 if i==j else zero,zero))) for j in range(3)] for i in range(3)]

    def multiply(left,right):
        return [[total(mul(left[i][k],right[k][j]) for k in range(3))
                 for j in range(3)] for i in range(3)]

    neg2 = multiply(neg,neg)
    neg3 = multiply(neg2,neg)
    pos3 = multiply(multiply(pos,pos),pos)
    pn = multiply(pos,neg)
    pn2 = multiply(pn,neg)
    npn = multiply(neg,pn)
    aua = multiply(A,multiply(pos,A))
    ds = [9-4*y*y+4*y**4 for y in levels]
    C = prod(ds)
    c = [(ring.constant(6),-y*(1+2*y*y)) for y in levels]
    cbar = [(re,-im) for re,im in c]
    support = []
    for i in range(3):
        for j in range(i,3):
            term = total((scale(neg3[i][j],2*m**3),
                          scale(neg2[i][j],-2*n*m**3*kd/3),
                          scale(add(pn2[i][j],star(pn2[j][i])),-n*m*m),
                          scale(add(pn[i][j],star(pn[j][i])),n*n*m*m*kd/3),
                          scale(npn[i][j],-n*m*m),
                          scale(pos3[i][j],3*n**3/4),
                          scale(aua[i][j],-4*n)))
            if i == j:
                support.append(scale(term,v[i]**2*(4+2*levels[i]**2)*divide(C,ds[i])))
            else:
                term = scale(mul(term,mul(cbar[i],c[j])),v[i]*v[j]*divide(C,ds[i]*ds[j]))
                support.append(add(term,star(term)))
    s = sum(v[i]**2*(4+2*y*y)*divide(C,ds[i]) for i,y in enumerate(levels))
    ad = sum(v[i]**2*2*(1-y**4)*divide(C,ds[i]) for i,y in enumerate(levels))
    diag = sum(u[i]*ub[i]*4*(1-y*y)*(3-2*y*y)*divide(C,ds[i])/9 for i,y in enumerate(levels))
    normal = n**4*m**3
    charge = ((8*s/3+27*ad/5)*n**3*m**3+3*C*normal/20-diag*n**4*m**2)
    result = sub(total(support),((Q(11,2700)*charge+margin*C*normal)*kd**3,zero))
    assert result == star(result)
    return result

@lru_cache(maxsize=32)
def bernstein_transform(degree, left, right):
    """Power controls on [left,right], using the exact blossom."""
    return fmpq_mat([
        [sum((Q(comb(k,j)*comb(degree-k,i-j), comb(degree,i))
               *left**(k-j)*right**j
               for j in range(max(0,i-degree+k), min(k,i)+1)), Q(0))
         for k in range(degree+1)] for i in range(degree+1)
    ])


def power_columns(polys, degrees):
    shape = tuple(d+1 for d in degrees)
    out = fmpq_mat(prod(shape), len(ENTRIES))
    columns = {entry:i for i,entry in enumerate(ENTRIES)}
    for part,P in enumerate(polys):
        for powers, value in P.terms():
            *parameters, row, col = powers
            assert 0 <= row <= 3 and 0 <= col <= 3
            assert part == 0 or row != col
            key = row,col,part
            if key in columns:
                index = 0
                for x,n in zip(parameters, shape):
                    index = index*n+x
                out[index,columns[key]] = value
    return out


def transform_axis(values, shape, axis, transform):
    """Apply the tensor control transform to one index of the coefficient array."""
    n = shape[axis]
    total_rows = prod(shape)
    count = len(ENTRIES)
    result = []
    width = prod(shape[axis+1:])*count
    stride = n*width
    entries = values.entries()
    for i in range(prod(shape[:axis])):
        wide = fmpq_mat(n,width,entries[i*stride:(i+1)*stride])
        result.extend((transform*wide).entries())
    return fmpq_mat(total_rows,count,result)


def exact_controls(polys, box):
    degrees = tuple(max(p.degrees()[i] for p in polys) for i in range(len(box)))
    shape = tuple(d+1 for d in degrees)
    out = power_columns(polys, degrees)
    for axis,(lo,hi) in enumerate(box):
        out = transform_axis(out, shape, axis, bernstein_transform(degrees[axis], lo, hi))
    return out, shape


def control_matrix(values, row):
    A = [[acb(0) for _ in range(4)] for _ in range(4)]
    root_two = arb(2).sqrt()
    for p,(i,j,part) in enumerate(ENTRIES):
        a = arb(values[row,p])
        A[i][j] += acb(0,a*root_two) if part else acb(a)
    return A


def verify_tail_bound():
    y = sp.Symbol("y")
    t = [2*(y-sp.Rational(str(node)))**2 for node in nodes]
    p = sp.Poly(prod(1+x for x in t)-42000*prod(t),y)
    assert p.eval(0)>0 and p.eval(1)>0 and p.count_roots(0,1)==0
    q = sp.Rational
    cost = (3*(2+2+1+q(3,4))+2*q(4,3)
            +4*(q(7,6)**2+2*q(7,6)*q(7,4)))*q(2,3)
    assert cost/q(42000) < q(1,1500)


def verify_transform():
    for lo,hi in ((Q(-7,8),Q(7,8)),(Q(-1),Q(0)),(Q(0),Q(1))):
        d=5
        matrix=bernstein_transform(d,lo,hi)
        for t in (Q(0),Q(2,5),Q(1)):
            weights=[comb(d,i)*t**i*(1-t)**(d-i) for i in range(d+1)]
            for p in range(d+1):
                assert sum(matrix[i,p]*weights[i] for i in range(d+1)) == (lo+(hi-lo)*t)**p


def verify_physical_binding():
    q = sp.Rational
    J = sp.I*sp.sqrt(2)
    ring = RING
    b,k,z = q(2,5),q(7,8),q(1,7)+J*q(2,11)
    y = q(3,11)
    left, right = ring.constant(-1), ring.constant(1)
    points = ((False, (left,Y,right)),
              (False, (-Q(4,5)+Y/11,Y,Q(9,10)-Y/13)),
              (True, (left,Y,right)), (True, (Y,left,right)))
    for filtered, symbolic in points:
        kn,kd = anchored_kernel(symbolic) if filtered else physical_kernel(symbolic)
        margin = q(1,500)
        P = (raw_square_polynomial(symbolic,kn,kd,margin=Q(str(margin))) if filtered
             else compact_physical_polynomial(symbolic,margin=Q(str(margin))))
        variables = (Q(str(y)),Q(str(b)),Q(str(k)))
        spectrum = tuple(q(str(level(*variables,Q(0),Q(0)))) for level in symbolic)
        A = []
        for poly in P:
            coeffs = poly.compose(*(ring.constant(value) for value in variables),Z,ZBAR)
            A.append(sum(q(str(value))*z**m*z.conjugate()**n
                         for (_,_,_,m,n),value in coeffs.terms()))
        numer = sp.expand(A[0]+J*A[1])
        en = [R(str(x)) for x in spectrum]
        N = sp.Matrix([[q(str(re))+J*q(str(im)) for re,im in row]
                       for row in literal_kernel(en,filtered)])
        c = sp.Matrix([q(str(re))+J*q(str(im)) for re,im in map(overlap,en)])
        v = sp.Matrix([1,b,k])
        u = sp.Matrix([k-b*z,(1+k*k)*z,-1-b*k*z])
        nv = (v.T*v)[0]
        nu = sp.expand((u.conjugate().T*u)[0])
        Vn = sp.diag(*v)
        w0 = Vn*c
        Bg, Ug = Vn*N*Vn/nv, sp.diag(*u)*N*sp.diag(*u.conjugate())/nu
        w_pair = lambda a,h:sp.expand((a.conjugate().T*h)[0])/nv
        bw,j = Bg*w0,Ug*w0
        ell = (Bg-sp.eye(3)/3)*bw
        delta = 3*j/4-bw+5*w0/12
        T = (2*w_pair(bw,ell)-2*sp.re(w_pair(j,ell))-w_pair(bw,Ug*bw)
             +3*w_pair(j,Ug*j)/4-4*w_pair(delta,Ug*delta))
        ds = tuple(9-4*q(yi)**2+4*q(yi)**4 for yi in spectrum)
        Ls = [4*(1-q(yi)**2)*(3-2*q(yi)**2)/(9*d) for yi,d in zip(spectrum,ds)]
        ad = sum(v[i]**2*2*(1-q(yi)**4)/(d*((1+2*q(yi)**2) if filtered else 1))
                 for i,(yi,d) in enumerate(zip(spectrum,ds)))/nv
        T -= q(11,2700)*(8*w_pair(w0,w0)/3+q(3,20)+q(27,5)*ad
                          -sum(u[i]*u[i].conjugate()*Ls[i] for i in range(3))/nu)
        C = prod(ds)**2*prod(1+2*q(yi)**2 for yi in spectrum) if filtered else prod(ds)
        d_kernel = q(str(kd(*variables,Q(0),Q(0))))
        assert sp.expand(numer-(T-margin)*nv**4*nu**3*C*d_kernel**3)==0


def verify_positive_spare_replay():
    y = (R(-23,25),R(7,31),R(19,20))
    b = (R(11,25),R(2,25),R(12,25))
    mean = sum(yi*bi for yi,bi in zip(y,b))
    cyclic_gaps = (y[2]-y[1],y[0]-y[2],y[1]-y[0])
    gamma = [(-R(91,100)*bi*(yi-mean)+d/80,d/30)
             for yi,bi,d in zip(y,b,cyclic_gaps)]
    chi = sum(norm(z)/bi for z,bi in zip(gamma,b))
    assert R(77,100) < chi < R(79,100)
    P,F9,F = verify_symbol(y,b,gamma,R(-8,23))
    assert F < F9 < P < -R(13,1000)
    assert P < -(1-chi)/750
    print("Off-node P, F9, F:",
          *(arb(Q(str(value))).str(12) for value in (P,F9,F)),flush=True)


def count_controls(ctr, shape):
    accepted = 0
    first = None
    for row in range(ctr.nrows()):
        if hermitian_psd_strict(control_matrix(ctr,row)):
            accepted += 1
        elif first is None:
            first = []
            ix = row
            for width in reversed(shape):
                ix, i = divmod(ix,width)
                first.insert(0,i)
    return accepted,first


def slab_controls(polys, box, start, stop):
    degrees = tuple(max(p.degrees()[i] for p in polys) for i in range(len(box)))
    shape = tuple(d+1 for d in degrees)
    first_size,*rest = shape
    end = first_size if stop is None else stop
    assert 0 <= start < end <= first_size
    columns = prod(rest)*len(ENTRIES)
    wide = fmpq_mat(first_size, columns, power_columns(polys,degrees).entries())
    print("full tensor shape",shape,flush=True)
    transforms = [bernstein_transform(d,*interval) for d,interval in zip(degrees,box)]
    for slab in range(start,end):
        weights = fmpq_mat(1,first_size,[transforms[0][slab,k] for k in range(first_size)])
        result = fmpq_mat(prod(rest),len(ENTRIES),(weights*wide).entries())
        for axis,transform in enumerate(transforms[1:]):
            result = transform_axis(result,rest,axis,transform)
        accepted,first = count_controls(result,rest)
        print("slab",slab,"PSD",accepted,"total",result.nrows(),"first unresolved",first,flush=True)
        assert accepted == result.nrows() and first is None
    print("Certified controls:",(end-start)*prod(rest),flush=True)


def check() -> None:
    ctx.prec = 128
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--chart", choices=("outer","middle"), default="outer")
    parser.add_argument("--margin", default="1/1000")
    parser.add_argument("--octant", choices=("nnn","nnp","npp"))
    parser.add_argument("--start", type=int, default=0)
    parser.add_argument("--stop", type=int)
    parser.add_argument("--identities-only",action="store_true")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[2]
    for source,digest in SOURCES.items():
        assert sha256((root/source).read_bytes()).hexdigest()==digest, source
    if args.identities_only:
        verify_tail_bound()
        verify_transform()
        verify_physical_binding()
        verify_positive_spare_replay()
        print("Exact tail, Bernstein transform and independent physical binding passed.",flush=True)
        return
    left, right = RING.constant(-1), RING.constant(1)
    if args.octant is not None:
        ring = fmpq_mpoly_ctx.get(("y1","y2","y3","b","k","z","zbar"))
        levels = ring.gens()[:3]
        poly = compact_physical_polynomial(levels,margin=Q(args.margin))
        print("polynomial terms",*(len(p) for p in poly),"degrees",*(p.degrees() for p in poly),flush=True)
        box = tuple((Q(-1),Q(0)) if sign=="n" else (Q(0),Q(1)) for sign in args.octant)
        slab_controls(poly,box+((Q(0),Q(1)),)*2,args.start,args.stop)
        return
    levels = (left,Y,right) if args.chart == "outer" else (Y,left,right)
    kn,kd = anchored_kernel(levels)
    box = ((Q(-7,8),Q(7,8)),(Q(0),Q(1)),(Q(0),Q(1)))
    poly = raw_square_polynomial(levels,kn,kd,margin=Q(args.margin))
    print("polynomial terms",*(len(p) for p in poly),"degrees",*(p.degrees() for p in poly),flush=True)
    ctr, shape = exact_controls(poly, box)
    accepted,first = count_controls(ctr,shape)
    print("shape",shape,"PSD",accepted,"total",ctr.nrows(),"first unresolved",first,flush=True)
    assert accepted == ctr.nrows() and first is None


if __name__ == "__main__":
    check()
