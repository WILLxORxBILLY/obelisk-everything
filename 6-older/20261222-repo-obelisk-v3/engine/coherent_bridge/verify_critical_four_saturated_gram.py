"""Exact phase Gram and matrix Bernstein test for four occupied negative levels."""

import argparse
from math import lcm, prod
from hashlib import sha256
from pathlib import Path

from flint import arb, fmpq as Q, fmpq_mat, fmpq_mpoly_ctx, ctx
import numpy as np
import sympy as sp

from critical_quartic_completion import add, mul, nodes, norm, overlap, scale, star as field_star, sub
from verify_critical_three_budget import kernel
from verify_critical_core_mass_bernstein import bernstein_transform
from verify_four_level_spacing import MASS, bounded_coefficients, halve_radius, positive, radial_chart


RING = fmpq_mpoly_ctx.get(("b","c","k","z","t","zbar","tbar"))
B,C,K,Z,T,ZBAR,TBAR = RING.gens()
ZERO = 0*B
ONE = ZERO+1
KAPPA = Q(11,2700)
SOURCES = {
    "theory/acquisition/critical-three-budget-closure.md":
        "965cc208ebbe664b307842090ff788837a80e02be88d2a4faa83ee2d010f0296",
    "engine/coherent_bridge/verify_critical_core_mass_bernstein.py":
        "971f370a546c8e84b93edf90bb4c35e9ad6526e7e1e2b00bb160d62d78c3846b",
}


def star(pair):
    *parameters,z,t,zb,tb = pair[0].context().gens()
    return (pair[0].compose(*parameters,zb,tb,z,t),
            -pair[1].compose(*parameters,zb,tb,z,t))


def total(values):
    values = iter(values)
    current = next(values)
    for value in values:
        current = add(current,value)
    return current


def action(matrix, vector):
    return [total(mul(a,b) for a,b in zip(row,vector)) for row in matrix]


def inner(left,right):
    return total(mul(star(a),b) for a,b in zip(left,right))


def numerator(levels, *, filtered=True, margin=Q(0), elevate=False):
    """Return scaled -F_9-kappa*Dhat3-margin*(the two ports' interior mass)."""
    v = (ONE,B,C,K)
    u = (-B*Z-C*T-K,Z,T,ONE)
    ub = [star((x,ZERO))[0] for x in u]
    a = sum(x*x for x in v)
    p = sum(x*y for x,y in zip(u,ub))
    M = a*p
    K0 = kernel(levels,filtered)
    X = [[scale(k,a*u[i]*ub[j]-p*v[i]*v[j])
          for j,k in enumerate(row)] for i,row in enumerate(K0)]
    w = [scale(overlap(y),x) for x,y in zip(v,levels)]
    phi = action(X,w)
    F = inner(phi,[add(x,scale(h,M/3)) for x,h in zip(action(X,phi),phi)])
    assert F == star(F)
    s0 = sum(x*x*norm(overlap(y)) for x,y in zip(v,levels))
    Qs = [9-4*y*y+4*y**4 for y in levels]
    L = [4*(1-y*y)*(3-2*y*y)/(9*q) for y,q in zip(levels,Qs)]
    sig = [((1-y*y)*32*y**3/(9*q),-(1-y*y)*24/(9*q))
           for y,q in zip(levels,Qs)]
    m0 = -sum(y*x*h for y,x,h in zip(levels,v,ub))
    mbar = star((m0,ZERO))[0]
    g2 = m0*mbar
    moment = total(scale(s,x*h) for s,x,h in zip(sig,v,ub))
    cross = scale(moment,mbar)
    A = sub(scale(add(cross,star(cross)),Q(1,2)),(8*g2/9,ZERO))
    Dd = 4*s0*p/3-a*sum(Li*x*y for Li,x,y in zip(L,u,ub))
    Dhat = total(((Dd*M*M+(M-g2)**3/20,ZERO),
                  scale(A,(15*M*M-10*M*g2+3*g2*g2)/8)))
    su = sum(x*y for x,y,t in zip(u,ub,levels) if abs(t)<1)
    sv = sum(x*x for x,t in zip(v,levels) if abs(t)<1)
    out = sub(scale(F,-1),add(scale(Dhat,KAPPA*a),
                               (margin*M**2*a*(a*su+p*sv),ZERO)))
    # The common positive scale is a*M^3, and the mass sum is (a*su+p*sv)/M.
    if elevate:
        out = scale(out,p)
    assert out==star(out)
    return out


def symmetric_numerator(pivot, margin, elevate, *, filtered=False, core=False):
    """Cleared gauge majorant on (-1,-t,t,1) with a margin."""
    ring = fmpq_mpoly_ctx.get(("r","b","c","k","z","t","zbar","tbar"))
    r,b,c,k,z,t,zb,tb = ring.gens()
    one,zero = 1+0*r,0*r
    base = (-one,-r,r,one)
    order = (pivot,*[i for i in range(4) if i!=pivot])
    levels = tuple(base[i] for i in order)
    v = (one,b,c,k)
    u = (-b*z-c*t-k,z,t,one)
    ub = [star((x,zero))[0] for x in u]
    a = sum(x*x for x in v)
    p = sum(x*y for x,y in zip(u,ub))
    M = a*p

    def quotient(a,b):
        q,e=divmod(a,b)
        assert not e
        return q

    L = 9*(1+8*r*r)*(1+2*(1+r)**2)*(1+2*(1-r)**2)
    kernels = [[scale((one,y-x),quotient(L,1+2*(x-y)**2))
                for y in levels] for x in levels]
    if filtered:
        den = one
        pos = (one,zero)
        for node in nodes:
            d=r-node
            den *= 1+2*d*d
            pos = mul(pos,(2*d*d,d))
        tails = [(zero,zero),(pos[0],-pos[1]),pos,(zero,zero)]
        tails = [tails[i] for i in order]
        kernels = [[mul(k,sub((den**2,zero),mul(tails[i],star(tails[j]))))
                    for j,k in enumerate(row)] for i,row in enumerate(kernels)]
        L *= den**2
    X = [[scale(k,a*u[i]*ub[j]-p*v[i]*v[j]) for j,k in enumerate(row)]
         for i,row in enumerate(kernels)]
    Qs = [9-4*y*y+4*y**4 for y in levels]
    D = 9*(9-4*r*r+4*r**4)
    w = [scale((6*one,-y*(1+2*y*y)),x*quotient(D,q)) for x,y,q in zip(v,levels,Qs)]
    s0 = sum(x*x*(4+2*y*y)*quotient(D,q) for x,y,q in zip(v,levels,Qs))
    Ls = [4*(1-y*y)*(3-2*y*y)*quotient(D,q)/9 for y,q in zip(levels,Qs)]
    if core:
        assert not filtered and not elevate
        B0 = [[scale(k,v[i]*v[j]) for j,k in enumerate(row)] for i,row in enumerate(kernels)]
        U0 = [[scale(k,u[i]*ub[j]) for j,k in enumerate(row)] for i,row in enumerate(kernels)]
        bw,jw = action(B0,w),action(U0,w)
        ell = [sub(x,scale(b,a*L/3)) for x,b in zip(action(B0,bw),bw)]
        delta = [total((scale(j,3*a/4),scale(b,-p),scale(wi,5*M*L/12)))
                 for j,b,wi in zip(jw,bw,w)]
        E = total((scale(inner(bw,ell),2*p**3),
                   scale(add(inner(jw,ell),inner(ell,jw)),-a*p**2),
                   scale(inner(bw,action(U0,bw)),-a*p**2),
                   scale(inner(jw,action(U0,jw)),3*a**3/4),
                   scale(inner(delta,action(U0,delta)),-4*a)))
        ad = sum(x*x*2*(1-y**4)*quotient(D,q) for x,y,q in zip(v,levels,Qs))
        diagonal = sum(t*x*c for t,x,c in zip(Ls,u,ub))
        charge = ((8*s0/3+27*ad/5)*a**3*p**3
                  +3*D*a**4*p**3/20-diagonal*a**4*p**2)
        out = sub(E,(D*L**3*(KAPPA*charge+margin*D*a**4*p**3),zero))
        assert out==star(out)
        return out
    phi = action(X,w)
    F = inner(phi,[add(x,scale(h,M*L/3)) for x,h in zip(action(X,phi),phi)])
    assert F == star(F)
    sig = [scale((32*y**3,-24*one),(1-y*y)*quotient(D,q)/9) for y,q in zip(levels,Qs)]
    m0 = -sum(y*x*h for y,x,h in zip(levels,v,ub))
    mbar = star((m0,zero))[0]
    g2 = m0*mbar
    moment = total(scale(s,x*h) for s,x,h in zip(sig,v,ub))
    cross = scale(moment,mbar)
    A = sub(scale(add(cross,star(cross)),Q(1,2)),(8*D*g2/9,zero))
    Dd = 4*s0*p/3-a*sum(Li*x*y for Li,x,y in zip(Ls,u,ub))
    Dhat = total(((Dd*M*M+D*(M-g2)**3/20,zero),
                  scale(A,(15*M*M-10*M*g2+3*g2*g2)/8)))
    su = sum(x*y for x,y,j in zip(u,ub,order) if j in (1,2))
    sv = sum(x*x for x,j in zip(v,order) if j in (1,2))
    out = sub(scale(F,-1),add(scale(Dhat,(1 if filtered else 2)*KAPPA*a*D*L**3),
                               (margin*D**2*L**3*M**2*a*(a*su+p*sv),zero)))
    if elevate:
        out = scale(out,p)
    assert out==star(out)
    return out


def coefficient_matrix(polys,order):
    powers = [(i,n-i) for n in range(order+1) for i in range(n+1)]
    lookup = {p:i for i,p in enumerate(powers)}
    scale_by = lcm(*(int(c.denominator) for poly in polys for c in poly.coeffs()))
    parts = {}
    for side,poly in enumerate(polys):
        for (b,c,k,z,t,zb,tb),v in poly.terms():
            i,j = lookup[(z,t)],lookup[(zb,tb)]
            if i==j:
                assert side==0
            if i<=j:
                coefficient = v*scale_by
                assert coefficient.denominator==1
                parts.setdefault((i,j,side),{})[b,c,k]=int(coefficient)
    n = len(powers)
    upper = {(i,j):tuple(MASS.from_dict(parts.get((i,j,t),{})) for t in (0,1))
             for i in range(n) for j in range(i,n)}
    return [[upper[i,j] if i<=j else (upper[j,i][0],-upper[j,i][1])
             for j in range(n)] for i in range(n)]


def check_box(data,error,max_depth):
    stack = [(data,error,0)]
    accepted, misses = 0,0
    while stack:
        values,radius,depth = stack.pop()
        # A guarded integer Schur step can reject large intermediates before division.
        # Subdivision is valid for that conservative rejection as for a wide pivot.
        try:
            certified = positive(values,radius)
        except AssertionError:
            certified = False
        if certified:
            accepted += 1
        elif depth==max_depth:
            misses += 1
        else:
            axis = depth%3
            rotated = np.moveaxis(values,axis,0)
            stack.extend((np.moveaxis(child,0,axis),radius+len(rotated)-1,depth+1)
                         for child in halve_radius(rotated))
    return accepted,misses


def verify_grid(levels,pivots,max_depth,margin,elevate):
    symmetry = levels[0]==-levels[3] and levels[1]==-levels[2]
    total = rejected = 0
    for pivot in pivots:
        if symmetry and pivot>=2:
            continue
        order = ([3,1,2,0] if pivot==3 else [pivot]+[j for j in range(4) if j!=pivot])
        y = tuple(levels[i] for i in order)
        G = coefficient_matrix(numerator(y,margin=margin,elevate=elevate),4 if elevate else 3)
        sectors = range(3) if pivot in (0,3) else (None,)
        for sector in sectors:
            chart = G if sector is None else radial_chart(G,sector)
            data,error = bounded_coefficients(chart)
            passed,failed = check_box(data,error,max_depth)
            print("pivot",pivot,"sector",sector,"shape",data.shape[:3],
                  "passed",passed,"unresolved",failed,flush=True)
            total += passed
            rejected += failed
    print("certified boxes",total,"unresolved",rejected,flush=True)
    return rejected


def spectral_controls(polys, lo, hi):
    d = max(p.degrees()[0] for p in polys)
    terms = sorted({(i,*k[1:]) for i,p in enumerate(polys) for k,_ in p.terms()})
    ix = {key:i for i,key in enumerate(terms)}
    power = fmpq_mat(d+1,len(terms))
    for part,p in enumerate(polys):
        for (t,*key),value in p.terms():
            power[t,ix[(part,*key)]]=value
    values = bernstein_transform(d,lo,hi)*power
    for q in range(d+1):
        controls = [{},{}]
        for i,(j,*key) in enumerate(terms):
            a = values[q,i]
            if a:
                controls[j][tuple(key)] = a
        yield tuple(RING.from_dict(p) for p in controls)


def physical_forms(levels, ratios, z, t):
    """Exact rational F_9 and F, with outward arithmetic for the gauge reset in D."""
    b,c,k = ratios
    v = (Q(1),b,c,k)
    first = sub((-k,Q(0)),add(scale(z,b),scale(t,c)))
    u = (first,z,t,(Q(1),Q(0)))
    nv,nu = sum(x*x for x in v),sum(norm(x) for x in u)
    gamma = [scale(field_star(x),y) for x,y in zip(u,v)]

    def dot(a,b):
        result = (Q(0),Q(0))
        for x,y in zip(a,b):
            result=add(result,mul(x,y))
        return result

    def form(filtered):
        X = [[mul(k,sub(scale(mul(u[i],field_star(u[j])),1/nu),
                        (v[i]*v[j]/nv,0)))
              for j,k in enumerate(row)] for i,row in enumerate(kernel(levels,filtered))]
        w = [scale(overlap(y),x) for x,y in zip(v,levels)]
        p = [dot(row,w) for row in X]
        xp = [add(dot(row,p),scale(x,Q(1,3))) for row,x in zip(X,p)]
        real,imag = dot(map(field_star,p),xp)
        assert not imag
        return real/nv

    D = [9-4*y*y+4*y**4 for y in levels]
    sigma = [((1-y*y)*32*y**3/(9*q),-(1-y*y)*24/(9*q)) for y,q in zip(levels,D)]
    s = sum(x*x*norm(overlap(y)) for x,y in zip(v,levels))/nv
    diagonal = 4*s/3-sum(norm(x)*4*(1-y*y)*(3-2*y*y)/(9*q)
                         for x,y,q in zip(u,levels,D))/nu
    g_raw = dot([(-y,Q(0)) for y in levels],gamma)
    g2=norm(g_raw)/(nv*nu)
    A = -8*g2/9+mul(field_star(g_raw),dot(sigma,gamma))[0]/(nv*nu)
    Dhat = diagonal+(15-10*g2+3*g2**2)*A/8+(1-g2)**3/20
    D_actual = arb(diagonal)+arb(A)/arb(g2).sqrt()
    F9,F = form(True),form(False)
    return arb(F9)+arb(KAPPA)*D_actual,F9,F,Dhat,s,nu,nv


def polynomial_value(poly, ratios, z, t):
    coeffs = [p.compose(*(RING.constant(x) for x in ratios),Z,T,ZBAR,TBAR) for p in poly]

    def pow_pair(x,n):
        out = (Q(1),Q(0))
        for _ in range(n):
            out = mul(out,x)
        return out

    result=(Q(0),Q(0))
    for d,p in enumerate(coeffs):
        for (_,_,_,i,j,k,l),value in p.terms():
            out = (value,Q(0)) if d==0 else (Q(0),value)
            for x,n in zip((z,t,field_star(z),field_star(t)),(i,j,k,l)):
                out = mul(out,pow_pair(x,n))
            result=add(result,out)
    assert not result[1]
    return result[0]


def specialize(polys, r):
    out = []
    for poly in polys:
        ring = poly.context()
        values = poly.compose(ring.constant(r),*ring.gens()[1:])
        out.append(RING.from_dict({key[1:]:value for key,value in values.terms()}))
    return tuple(out)


def verify_identities():
    q=sp.Rational
    f=sp.sqrt(2)
    assert f*(1+q(1,42000))+9*f/sp.sqrt(42000)<q(3,2)
    assert 18*f/sp.sqrt(42000)<q(3,2)
    assert (2*47+96+47)/q(72)<4
    assert q(22,9)*q(3,2)*f+q(16,3)*sp.sqrt(q(2,3))<10
    assert q(8,9)+4+1+q(21,100)*2/q(37,200)<9
    assert q(10)+9*q(11,2700)<11
    assert f+sp.sqrt(q(32,15))<3
    assert q(22,9)*3*f+q(8,3)*sp.sqrt(q(2,3))*f<14
    assert q(8,3)*sp.sqrt(q(2,3))*f+q(8,9)*3+q(21,100)*(3+6/q(37,200))+q(1,2)<15
    assert 14+15*q(11,2700)<15
    assert 8*(4+9)+q(4,3)*(4+6)+28*q(11,2700)<118
    assert q(16,3)+1+q(15,8)*3+q(5,4)*q(11,10)+q(3,20)<14

    levels=(Q(-1),Q(-1,2),Q(1,2),Q(1))
    ratios=(Q(7,20),Q(2,5),Q(9,10))
    z,t=(Q(1,7),Q(1,11)),(Q(-1,8),Q(1,13))
    P,F9,F,Dhat,s,nu,nv=physical_forms(levels,ratios,z,t)
    assert Q(1,2)<s<Q(2,3)
    assert P<0 and F9<0 and F<0
    m=(norm(z)+norm(t))/nu+(ratios[0]**2+ratios[1]**2)/nv
    margin=Q(1,100000)
    assert polynomial_value(numerator(levels,margin=margin),ratios,z,t)==(-F9-KAPPA*Dhat-margin*m)*nu**3*nv**4
    y=Q(1,2)
    spec=specialize(symmetric_numerator(0,margin,False),y)
    L=9*(1+8*y*y)*(1+2*(1+y)**2)*(1+2*(1-y)**2)
    D=9*(9-4*y*y+4*y**4)
    assert polynomial_value(spec,ratios,z,t)==(-F-2*KAPPA*Dhat-margin*m)*nu**3*nv**4*L**3*D**2
    print("Exact sample P, F9, F:",P.str(12),arb(F9).str(12),arb(F).str(12),flush=True)

    y=Q(2,5)
    levels=(Q(-1),-y,y,Q(1))
    P,F9,F,Dhat,s,nu,nv=physical_forms(levels,ratios,z,t)
    assert P<0 and F9<0 and F<0 and F9!=F
    L=9*(1+8*y*y)*(1+2*(1+y)**2)*(1+2*(1-y)**2)
    D=9*(9-4*y*y+4*y**4)
    L *= prod(1+2*(y-node)**2 for node in nodes)**2
    spec=specialize(symmetric_numerator(0,margin,False,filtered=True),y)
    assert polynomial_value(spec,ratios,z,t)==(-F9-KAPPA*Dhat-margin*m)*nu**3*nv**4*L**3*D**2
    print("Off-node sample P, F9, F:",P.str(12),arb(F9).str(12),arb(F).str(12),flush=True)

    J=sp.I*f
    pair_value = lambda v:q(str(v[0]))+J*q(str(v[1]))
    b,c,k=map(lambda v:q(str(v)),ratios)
    Zp,Tp=map(pair_value,(z,t))
    v=sp.Matrix([1,b,c,k])
    u=sp.Matrix([-b*Zp-c*Tp-k,Zp,Tp,1])
    K0=sp.Matrix([[pair_value(z) for z in row] for row in kernel(levels,False)])
    W=sp.diag(*v)*sp.Matrix([pair_value(overlap(yi)) for yi in levels])
    U=sp.diag(*u)*K0*sp.diag(*u.conjugate())/q(str(nu))
    B=sp.diag(*v)*K0*sp.diag(*v)/q(str(nv))
    term=2*B**3-2*B**2/3-U*B**2-B**2*U+(U*B+B*U)/3-B*U*B+3*U**3/4
    H=3*U/4-B+5*sp.eye(4)/12
    v0=(Q(1),*ratios)
    ad=sum(vi**2*2*(1-yi**4)/(9-4*yi**2+4*yi**4) for vi,yi in zip(v0,levels))/nv
    l=[4*(1-yi*yi)*(3-2*yi*yi)/(9*(9-4*yi*yi+4*yi**4)) for yi in levels]
    diagonal=sum(ui*ui.conjugate()*q(str(li)) for ui,li in zip(u,l))/q(str(nu))
    charge=8*q(str(s))/3+q(3,20)+q(27,5)*q(str(ad))-diagonal
    exact=(W.conjugate().T*(term-4*H*U*H)*W)[0]/q(str(nv))-q(11,2700)*charge
    L=9*(1+8*y*y)*(1+2*(1+y)**2)*(1+2*(1-y)**2)
    spec=specialize(symmetric_numerator(0,Q(1,500),False,core=True),y)
    assert sp.expand((exact-q(1,500))*q(str(nu**3*nv**4*L**3*D**2))
                     -q(str(polynomial_value(spec,ratios,z,t))))==0


def verify_symmetric_interval(lo, hi, depth, spectral_depth, margin, elevate, filtered, core):
    size = 4 if elevate else 3
    accepted_spectrum = accepted_mass = 0
    for pivot in (0,1):
        polys = symmetric_numerator(pivot,margin,elevate,filtered=filtered,core=core)
        print("built symmetric pivot",pivot,"spectral degree",max(p.degrees()[0] for p in polys),flush=True)
        stack = [(lo,hi,0)]
        while stack:
            a,b,d = stack.pop()
            failure = None
            local_count = 0
            for index,coeff in enumerate(spectral_controls(polys,a,b)):
                G = coefficient_matrix(coeff,size)
                for sector in (range(3) if pivot==0 and not core else (None,)):
                    matrix = G if sector is None else radial_chart(G,sector)
                    N = bounded_coefficients(matrix)
                    done,miss = check_box(*N,depth)
                    local_count += done
                    if miss:
                        failure = (index,sector)
                        break
                if failure is not None:
                    break
            if failure is None:
                accepted_mass += local_count
                accepted_spectrum += 1
                print("symmetric pivot",pivot,"interval",a,b,"mass boxes",local_count,flush=True)
            else:
                if d==spectral_depth:
                    raise AssertionError(f"Unresolved at pivot={pivot}, interval=({a},{b}), control={failure}")
                m = (a+b)/2
                stack.extend(((m,b,d+1),(a,m,d+1)))
    print("Certified symmetric intervals",accepted_spectrum,"mass boxes",accepted_mass,flush=True)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run certificate with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--inner", default="-1/2,1/2",help="Two comma-separated rational levels.")
    parser.add_argument("--pivots", nargs="+", type=int, default=range(4))
    parser.add_argument("--depth", type=int, default=4)
    parser.add_argument("--margin", default="1/100000")
    parser.add_argument("--elevate", action="store_true")
    parser.add_argument("--symmetric",help="Two comma-separated rational half-spacing bounds.")
    parser.add_argument("--spectral-depth",type=int,default=3)
    parser.add_argument("--symmetric-filtered",action="store_true")
    parser.add_argument("--core",action="store_true",help="Certify the half-budget core test.")
    parser.add_argument("--identities-only",action="store_true")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[2]
    for source,digest in SOURCES.items():
        assert sha256((root/source).read_bytes()).hexdigest()==digest, source
    ctx.prec = 128
    if args.identities_only:
        verify_identities()
        raise SystemExit(0)
    if args.symmetric:
        lo,hi = map(Q,args.symmetric.split(","))
        assert 0<lo<hi<1
        verify_symmetric_interval(lo,hi,args.depth,args.spectral_depth,Q(args.margin),
                                  args.elevate,args.symmetric_filtered,args.core)
        raise SystemExit(0)
    levels = (Q(-1),*map(Q,args.inner.split(",")),Q(1))
    assert levels[0]<levels[1]<levels[2]<levels[3]
    assert all(0<=i<4 for i in args.pivots)
    assert not verify_grid(levels,args.pivots,args.depth,Q(args.margin),args.elevate)
