"""Separated exact spectral/mass Bernstein controls for critical anchored quadruples."""

import argparse
from itertools import product, pairwise
from math import lcm, prod
from pathlib import Path
from hashlib import sha256
import sympy as sp

from flint import arb, fmpq as Q, fmpq_mat, fmpq_mpoly_ctx, fmpz_mpoly_ctx, ctx

from critical_quartic_completion import add, mul, nodes, scale, star, sub
from verify_critical_core_mass_bernstein import bernstein_transform
from verify_critical_four_saturated_gram import (
    RING, B, C, K, Z, T, KAPPA, coefficient_matrix, check_box,
    physical_forms, polynomial_value, specialize, symmetric_numerator,
)
from verify_four_level_spacing import bounded_coefficients, radial_chart

GEO = fmpq_mpoly_ctx.get(("a", "b"))
A, D = GEO.gens()
ONE, ZERO = GEO.constant(1), GEO.constant(0)
MZERO = RING.constant(0)
INTEGER_PORT = fmpz_mpoly_ctx.get(("b","c","k","z","t","zbar","tbar"))
SOURCES = {
    "engine/coherent_bridge/verify_critical_four_saturated_gram.py":
        "ac76dfd9b04fdd35c3daf8686586604813b0a5897c198986ee1be8b5de71d133",
    "engine/coherent_bridge/verify_critical_core_mass_bernstein.py":
        "971f370a546c8e84b93edf90bb4c35e9ad6526e7e1e2b00bb160d62d78c3846b",
    "engine/coherent_bridge/verify_four_level_spacing.py":
        "4bbfd2f3aab2daf71677055b2c02f8627f49eec0d263cf7275d42d369346d1bb",
}


def divide(a, b):
    q, r = divmod(a, b)
    assert not r
    return q


def multiply_all(factors):
    out = (ONE, ZERO)
    for factor in factors:
        out = mul(out, factor)
    return out


def conjugate(poly):
    params = poly.context().gens()
    return poly.compose(*params[:-4], *params[-2:], *params[-4:-2])


def spectra(pivot, filtered):
    labels = (pivot, *[i for i in range(4) if i != pivot])
    if pivot == 3:
        labels = (3, 1, 2, 0)
    y = tuple((-ONE, A, D, ONE)[i] for i in labels)
    q = [9-4*x*x+4*x**4 for x in y]
    Csep = q[0]*q[1]*q[2]*q[3]
    den = ONE
    for i in range(4):
        for j in range(i):
            den *= 1+2*(y[i]-y[j])**2
    kn = [[scale((ONE,y[j]-y[i]),divide(den,1+2*(y[i]-y[j])**2))
           for j in range(4)] for i in range(4)]
    if filtered:
        def tail(x):
            d,n=ONE,ONE
            value=(ONE,ZERO)
            for node in nodes:
                diff=x-node
                sq=2*diff*diff
                d*=1+sq
                n*=sq
                value=mul(value,(sq,diff))
            return d,n,value

        ta,tb=tail(A),tail(D)
        common=ta[0]*tb[0]
        tails=(None,ta,tb,None)
        for i, left in enumerate(labels):
            for j, right in enumerate(labels):
                ti,tj=tails[left],tails[right]
                value=(common,ZERO)
                if ti is not None and tj is not None:
                    correction = ((ti[1]*(ta[0] if left==2 else tb[0]),ZERO)
                                  if i==j else mul(ti[2],(tj[2][0],-tj[2][1])))
                    value=sub(value,correction)
                kn[i][j]=mul(kn[i][j],value)
        den*=common
    cn = [(6*ONE,-x*(1+2*x*x)) for x in y]
    ccn = []
    for i in range(4):
        row = []
        for j in range(4):
            if i==j:
                row.append(((4+2*y[i]*y[i])*divide(Csep,q[i]),ZERO))
            else:
                row.append(scale(mul((cn[i][0],-cn[i][1]),cn[j]),divide(Csep,q[i]*q[j])))
        ccn.append(row)
    return labels, y, q, den, Csep, kn, ccn


def defect_terms(labels, mode, margin, tail_factor, tail_caps):
    ring = fmpq_mpoly_ctx.get(("a","d","b","c","k","z","t","zbar","tbar"))
    a,d,b,c,k,z,t,zb,tb = ring.gens()
    one,zero = ring.constant(1),ring.constant(0)
    y = tuple((-one,a,d,one)[i] for i in labels)
    v,u = (one,b,c,k),(-b*z-c*t-k,z,t,one)
    ub = tuple(map(conjugate,u))
    nv,nu = sum(x*x for x in v),sum(x*xbar for x,xbar in zip(u,ub))
    M = nv*nu
    q = [9-4*x*x+4*x**4 for x in y]
    Csep = q[0]*q[1]*q[2]*q[3]
    wh = [divide(Csep,x) for x in q]
    L = [4*w*(1-x*x)*(3-2*x*x)/9 for w,x in zip(wh,y)]
    s = sum(x*x*(4+2*t*t)*w for x,t,w in zip(v,y,wh))
    diag = sum(l*x*xb for l,x,xb in zip(L,u,ub))
    if mode=="core":
        ad = sum(x*x*2*w*(1-t**4) for x,w,t in zip(v,wh,y))
        charge = (8*s/3+27*ad/5)*nv**3*nu**3+3*Csep*nv**4*nu**3/20-diag*nv**4*nu**2
        result = -KAPPA*charge-margin*Csep*nv**4*nu**3, zero
    else:
        m = -sum(t*x*y for t,x,y in zip(y,v,ub))
        mb = conjugate(m)
        g2 = m*mb
        sigma = [scale((32*t**3,-24*one),(1-t*t)*w/9) for t,w in zip(y,wh)]
        cross = (zero,zero)
        for sig,x,u0 in zip(sigma,v,ub):
            cross = add(cross,scale(sig,x*u0*mb))
        re,im = scale(add(cross,(conjugate(cross[0]),-conjugate(cross[1]))),Q(1,2))
        A0 = re-8*Csep*g2/9,im
        capped = add(((4*s*nu/3-nv*diag)*M*M+Csep*(M-g2)**3/20,zero),
                     scale(A0,(15*M*M-10*M*g2+3*g2*g2)/8))
        su = sum(x*xb for x,xb,i in zip(u,ub,labels) if i in (1,2))
        sv = sum(x*x for x,i in zip(v,labels) if i in (1,2))
        factor = 1 if mode in ("saturated-filtered","saturated-tail") else 1+tail_factor
        result = add(scale(capped,-factor*KAPPA*nv),
                     (-margin*Csep*nv*M*M*(nv*su+nu*sv),zero))
        if mode=="saturated-tail":
            mass = sum(tail_caps[i-1]*(nv*x*xb+nu*w*w)
                       for i,x,xb,w in zip(labels,u,ub,v) if i in (1,2))
            result = sub(result,(Q(22,9)*Csep*nv*M*M*mass,zero))
    separated = {}
    for part,p in enumerate(result):
        for key,value in p.terms():
            separated.setdefault(key[:2],[{},{}])[part][key[2:]]=value
    return {key:tuple(RING.from_dict(p) for p in value) for key,value in separated.items()}


def port_paths(mode):
    v = (RING.constant(1),B,C,K)
    u = (-B*Z-C*T-K,Z,T,RING.constant(1))
    ub = tuple(map(conjugate,u))
    nv,nu = sum(x*x for x in v),sum(x*y for x,y in zip(u,ub))
    M = nv*nu
    if mode.startswith("saturated"):
        X = [[nv*u[i]*ub[j]-nu*v[i]*v[j] for j in range(4)] for i in range(4)]
        return {p:-v[p[0]]*v[p[-1]]*product_poly(X[i][j] for i,j in pairwise(p))
                   *(M/3 if length==3 else 1)
                for length in (3,4) for p in product(range(4),repeat=length)}
    terms = {
        "BBB":Q(2), "BB":Q(-2,3), "UBB":Q(-1), "BBU":Q(-1),
        "UB":Q(1,3), "BU":Q(1,3), "BUB":Q(-1), "UUU":Q(3,4),
    }
    factors = {"U":Q(3,4),"B":Q(-1),"":Q(5,12)}
    for (l,lw),(r,rw) in product(factors.items(),repeat=2):
        key=l+"U"+r
        terms[key]=terms.get(key,Q(0))-4*lw*rw
    out = {}
    for word,a in terms.items():
        if not a:
            continue
        weight = a*nv**(3-word.count("B"))*nu**(3-word.count("U"))
        for path in product(range(4),repeat=len(word)+1):
            value = weight*v[path[0]]*v[path[-1]]
            for tag,(i,j) in zip(word,pairwise(path)):
                value *= u[i]*ub[j] if tag=="U" else v[i]*v[j]
            out[path] = out.get(path,MZERO)+value
    return out


def product_poly(values):
    values=iter(values)
    out=next(values)
    for v in values:
        out*=v
    return out


def bundle(pivot, mode, margin, tail_factor=Q(1), tail_caps=None):
    labels,_,_,den,_,kn,ccn = spectra(pivot,mode=="saturated-filtered")
    records = []
    for path,weight in port_paths(mode).items():
        if weight:
            S = multiply_all([ccn[path[0]][path[-1]],*(kn[i][j] for i,j in pairwise(path))])
            S = scale(S,den**(4-len(path)))
            records.append((S,(weight,MZERO)))
    for (a,b),V in defect_terms(labels,mode,margin,tail_factor,tail_caps).items():
        records.append(((A**a*D**b*den**3,ZERO),V))
    return records


def combine(records, weights):
    real,imag=MZERO,MZERO
    for (_,V),(x,y) in zip(records,weights):
        if x:
            real+=x*V[0]
            imag+=x*V[1]
        if y:
            real-=2*y*V[1]
            imag+=y*V[0]
    return real,imag


def integral_port_terms(records):
    scale_by=lcm(*(int(c.denominator) for _,V in records for p in V for c in p.coeffs()))
    terms=[tuple(INTEGER_PORT.from_dict({k:int(v*scale_by) for k,v in p.terms()}) for p in V)
           for _,V in records]
    return terms,scale_by


def combine_integral(terms, weights):
    scale_by=lcm(*(int(c.denominator) for c in weights))
    real=INTEGER_PORT.constant(0)
    imag=INTEGER_PORT.constant(0)
    for k,(p,q) in enumerate(terms):
        x,y=int(weights[2*k]*scale_by),int(weights[2*k+1]*scale_by)
        if x:
            real+=x*p
            imag+=x*q
        if y:
            real-=2*y*q
            imag+=y*p
    return (real,imag),scale_by


def controls(records, box, start=0, stop=None):
    sizes = tuple(1+max((p.degrees()[i] for S,_ in records for p in S if p),default=0)
                  for i in range(2))
    m,n = sizes
    end=m*n if stop is None else stop
    assert 0<=start<end<=m*n
    width = 2*len(records)
    table = fmpq_mat(m*n,width)
    for c,(S,_) in enumerate(records):
        for part,p in enumerate(S):
            for (i,j),value in p.terms():
                table[i*n+j,2*c+part]=value
    a,b = [bernstein_transform(size-1,*ends) for size,ends in zip(sizes,box)]
    wide=fmpq_mat(m,n*width,table.entries())
    wide=a*wide
    terms,_=integral_port_terms(records)
    for i in range(start//n,(end-1)//n+1):
        slab=fmpq_mat(n,width,[wide[i,j] for j in range(n*width)])
        slab=b*slab
        for j in range(max(0,start-i*n),min(n,end-i*n)):
            result,_=combine_integral(terms,[slab[j,k] for k in range(width)])
            yield (i,j),result


def verify_local_tail(box, factor):
    x=sp.Symbol("x")
    q=sp.Rational
    trace=2*(3+2*x)/((2*x-1)**2+8)-q(2,9)
    ratio=q(81,8)*(2-2*x)*trace/(1+2*x)
    for node in (q(1,6),q(1,2),q(5,6)):
        diff=4*(x-node**2)**2
        ratio*=diff/(1+4*(x+node**2)+diff)
    numerator,denominator=sp.cancel(q(str(factor))/600-ratio).as_numer_denom()
    assert denominator.subs(x,0)>0 and sp.Poly(denominator,x).count_roots(0,1)==0
    p=sp.Poly(numerator,x)
    for lo,hi in box:
        left,right=sorted((q(str(lo))**2,q(str(hi))**2))
        if lo<=0<=hi:
            left=q(0)
        assert p.eval(left)>0 and p.eval(right)>0
        assert left==right or p.count_roots(left,right)==0


def verify_mass_tail(box, caps):
    assert len(caps)==2
    x=sp.Symbol("x")
    factors=[2*(x-sp.Rational(str(t)))**2 for t in nodes]
    for (lo,hi),cap in zip(box,caps):
        assert cap>0
        p=sp.Poly(sp.Rational(str(cap))*prod(1+t for t in factors)-prod(factors),x)
        lo,hi=sp.Rational(str(lo)),sp.Rational(str(hi))
        assert p.eval(lo)>0 and p.eval(hi)>0
        assert lo==hi or p.count_roots(lo,hi)==0


def certify(box, pivot, mode, margin, depth, start=0, stop=None, tail_factor=Q(1), tail_caps=None):
    if mode=="saturated" and tail_factor != 1:
        assert 0<tail_factor<1
        verify_local_tail(box,tail_factor)
    if mode=="saturated-tail":
        verify_mass_tail(box,tail_caps)
    records=bundle(pivot,mode,margin,tail_factor,tail_caps)
    print("pivot",pivot,"mode",mode,"terms",len(records),flush=True)
    count,passed,bad=start,0,0
    first_failure=None
    for (i,j),polys in controls(records,box,start,stop):
        G=coefficient_matrix(polys,3)
        for sector in (range(3) if mode.startswith("saturated") and pivot in (0,3) else (None,)):
            M=G if sector is None else radial_chart(G,sector)
            done,miss=check_box(*bounded_coefficients(M),depth)
            passed+=done
            bad+=miss
            if miss and first_failure is None:
                first_failure=(i,j,sector)
                print("First unresolved control",first_failure,flush=True)
                return False
        count+=1
        if count%100==0:
            print("certified through control",count,"mass boxes",passed,flush=True)
    print("completed",count-start,"spectral controls","mass boxes",passed,"unresolved",bad,flush=True)
    return not bad


def verify():
    a,b=Q(-1,2),Q(1,2)
    margin=Q(1,100000)
    forward=1+2*(1+b)**2
    back=1+2*(1-b)**2
    # The separated numerator uses all pair denominators, including both
    # occurrences of each symmetric endpoint--interior gap.
    for pivot in (0,1):
        for mode in ("core","saturated"):
            records=bundle(pivot,mode,margin)
            values=combine(records,((r(a,b),s(a,b)) for (r,s),_ in records))
            ref=specialize(symmetric_numerator(pivot,margin,False,core=mode=="core"),b)
            assert values==scale(ref,(forward*back)**3)
    a,b=Q(-4,7),Q(7,15)
    levels=(Q(-1),a,b,Q(1))
    ratios=Q(7,20),Q(2,5),Q(9,10)
    z,t=(Q(1,7),Q(1,11)),(Q(-1,8),Q(1,13))
    P,F9,F,Dhat,s,nu,nv=physical_forms(levels,ratios,z,t)
    assert Q(1,2)<s<Q(2,3) and P<0 and F9<0 and F<0 and F!=F9
    m = ((z[0]**2+2*z[1]**2+t[0]**2+2*t[1]**2)/nu
         +(ratios[0]**2+ratios[1]**2)/nv)
    for mode,form,factor in (("saturated",F,2),("saturated-filtered",F9,1)):
        records=bundle(0,mode,margin)
        weights=[pair for (r,s),_ in records for pair in (r(a,b),s(a,b))]
        values=combine(records,zip(weights[::2],weights[1::2]))
        terms,scale_by=integral_port_terms(records)
        integer,weight_scale=combine_integral(terms,weights)
        assert tuple(p.to_dict() for p in integer)==tuple(
            {k:int(v*scale_by*weight_scale) for k,v in p.terms()} for p in values
        )
        _,_,_,den,Csep,_,_=spectra(0,mode=="saturated-filtered")
        normal=Csep(a,b)*den(a,b)**3*nu**3*nv**4
        assert polynomial_value(values,ratios,z,t)==normal*(-form-factor*KAPPA*Dhat-margin*m)
    print("Exact nonsymmetric binding P, F9, F:",P.str(12),arb(F9).str(12),arb(F).str(12),flush=True)

    a,b=Q(-7,8),Q(1,12)
    coordinates=Q(691,1000),Q(1,100000),Q(79,5000)
    r,t0,t1=coordinates
    ratios=r*t0,r,1-r*t1
    vector=[(Q(x),Q(y)) for x,y in
            ((-167,0),(162,-125),(0,0),(82,15),(0,0),(0,0),(-51,41),(0,0),(0,0),(0,0))]
    caps=Q(3,1000000),Q(1,3000000)
    verify_mass_tail(((a,Q(-5,6)),(b,Q(1,6))),caps)
    for mode in ("saturated","saturated-filtered","saturated-tail"):
        records=bundle(0,mode,margin,tail_caps=caps)
        values=combine(records,((r(a,b),s(a,b)) for (r,s),_ in records))
        G=radial_chart(coefficient_matrix(values,3),1)
        def evaluate(poly):
            return sum((Q(c)*prod(x**d for x,d in zip(coordinates,key))
                        for key,c in poly.terms()),Q(0))
        score=(Q(0),Q(0))
        for i,j in product(range(len(vector)),repeat=2):
            if any(vector[i]) and any(vector[j]):
                entry=tuple(evaluate(p) for p in G[i][j])
                score=add(score,mul(star(vector[i]),mul(entry,vector[j])))
        assert score[1]==0
        if mode=="saturated":
            assert score[0]<0
        else:
            assert score[0]>0
        print("Wide-corner test",mode,"lifted sign",int(score[0]>0)-int(score[0]<0),flush=True)
    P,F9,F,Dhat,s,nu,nv=physical_forms((Q(-1),a,b,Q(1)),ratios,z,t)
    assert Q(1,2)<s<Q(2,3) and P<0 and F9<0 and F<0
    _,_,_,den,Csep,_,_=spectra(0,False)
    masses=tuple((x[0]**2+2*x[1]**2)/nu+r*r/nv for x,r in zip((z,t),ratios))
    normal=Csep(a,b)*den(a,b)**3*nu**3*nv**4
    assert polynomial_value(values,ratios,z,t)==normal*(
        -F-KAPPA*Dhat-Q(22,9)*sum(c*w for c,w in zip(caps,masses))-margin*sum(masses))
    print("Wide-corner symbol P, F9, F:",P.str(12),arb(F9).str(12),arb(F).str(12),flush=True)

    # The raw floating search gave a positive value at roundoff scale here.
    # Reconstruct one finite admissible symbol before deciding the sign.
    levels=tuple(map(Q,("-1","-804312426572873/25000000000000000",
                        "7098930324513397/50000000000000000","1")))
    ratios=tuple(map(Q,("1255328114790899/10000000000000000000000",
                        "354568117921783/12500000000000000000000",
                        "1999999987689963/2000000000000000")))
    z=tuple(map(Q,("1805487006997221/200000000000000000000000",
                   "-14875129916021409/250000000000000000000000")))
    t=tuple(map(Q,("-94276833762431/20000000000000000000000",
                   "-9872360858778523/1000000000000000000000000")))
    ctx.prec=192
    P,F9,F,_,s,_,_=physical_forms(levels,ratios,z,t)
    assert Q(1,2)<s<Q(2,3) and P<0 and F9<0 and F<0
    print("Equality-scale replay P, F9, F:",P.str(12),arb(F9).str(12),arb(F).str(12),flush=True)


def main():
    if not __debug__:
        raise RuntimeError("Run the checker with assertions enabled.")
    root=Path(__file__).resolve().parents[2]
    for path,digest in SOURCES.items():
        assert sha256((root/path).read_bytes()).hexdigest()==digest
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--box",default="-2/3,-1/3,1/3,2/3")
    parser.add_argument("--pivot",type=int,default=0,choices=range(4))
    parser.add_argument("--mode",choices=("saturated","saturated-filtered","saturated-tail","core"),default="saturated")
    parser.add_argument("--margin",default="1/100000")
    parser.add_argument("--depth",type=int,default=6)
    parser.add_argument("--start",type=int,default=0)
    parser.add_argument("--stop",type=int)
    parser.add_argument("--identities-only",action="store_true")
    parser.add_argument("--tail-factor",default="1")
    parser.add_argument("--tail-caps",default="1/42000,1/42000")
    args=parser.parse_args()
    a,b,c,d=map(Q,args.box.split(","))
    ctx.prec=128
    if args.identities_only:
        verify()
        return
    assert -1<=a<=b<=1 and -1<=c<=d<=1
    assert certify(((a,b),(c,d)),args.pivot,args.mode,Q(args.margin),args.depth,
                   args.start,args.stop,Q(args.tail_factor),tuple(map(Q,args.tail_caps.split(","))))


if __name__=="__main__":
    main()
