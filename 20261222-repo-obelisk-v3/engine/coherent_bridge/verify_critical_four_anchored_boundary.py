"""Vanishing tail envelopes and exact PSD fallback for anchored critical Grams."""

import argparse
from functools import lru_cache
from itertools import product
from math import prod
from pathlib import Path
from hashlib import sha256

import numpy as np
import sympy as sp
from flint import fmpq as Q

from critical_quartic_completion import mul, scale, star, sub, nodes
from verify_critical_core_mass_bernstein import bernstein_transform
from verify_critical_four_anchored_bernstein import (
    A, D, ZERO, RING, B, C, K, Z, T, MZERO, bundle, spectra, conjugate,
    controls, coefficient_matrix, radial_chart, bounded_coefficients,
    verify_mass_tail, combine, polynomial_value, physical_forms,
)
from verify_four_level_spacing import halve_radius, positive

SOURCES={
    "engine/coherent_bridge/critical_quartic_completion.py":
        "98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486",
    "engine/coherent_bridge/verify_critical_four_anchored_bernstein.py":
        "20d5671628957680ecb3be5f60f50a9f5cff55c6cb09e6c5e93a699d373470d0",
}


def envelope_terms(name):
    if name=="center":
        return (Q(0),Q(0),Q(1,10000))
    if name=="edge":
        return (Q(1,600),Q(0),Q(-1,300),Q(0),Q(1,600))
    return (Q(name),)


def verify_envelope(name, interval):
    if name not in ("center","edge"):
        verify_mass_tail((interval,interval),(Q(name),Q(name)))
        return
    y=sp.Symbol("y")
    terms=[2*(y-sp.Rational(str(t)))**2 for t in nodes]
    den=prod(1+t for t in terms)
    num=prod(terms)
    if name=="center":
        zero=y*y
        upper=sp.Rational(1,10000)
    else:
        zero=(1-y*y)**2
        upper=sp.Rational(1,600)
    quotient,remainder=divmod(sp.Poly(num,y),sp.Poly(zero,y))
    assert not remainder
    test=sp.Poly(upper*den,y)-quotient
    # All factors, including the discarded zero, are sign-controlled.
    assert test.eval(0)>0 and test.eval(1)>0 and test.count_roots(0,1)==0
    assert test.as_expr().subs(y,-y).expand()==test.as_expr()


def envelope_records(pivot, margin, envelopes):
    records=bundle(pivot,"saturated-tail",margin,tail_caps=(Q(0),Q(0)))
    labels,_,_,den,Csep,_,_=spectra(pivot,False)
    v=(RING.constant(1),B,C,K)
    u=(-B*Z-C*T-K,Z,T,RING.constant(1))
    ub=tuple(map(conjugate,u))
    nv,nu=sum(x*x for x in v),sum(x*y for x,y in zip(u,ub))
    M=nv*nu
    for label,x,name in zip((1,2),(A,D),envelopes):
        i=labels.index(label)
        cap=sum(c*x**k for k,c in enumerate(envelope_terms(name)))
        weight=-Q(22,9)*nv*M*M*(nv*u[i]*ub[i]+nu*v[i]*v[i])
        records.append(((cap*Csep*den**3,ZERO),(weight,MZERO)))
    return records


def phase_norm():
    u=(-B*Z-C*T-K,Z,T,RING.constant(1))
    return sum(x*conjugate(x) for x in u)


def exact_psd(matrix):
    """Exact semidefinite Schur test, with the full zero-pivot condition."""
    upper = [list(row) for row in matrix]
    for i,row in enumerate(upper):
        pivot,im = row[i]
        assert not im
        if pivot < 0:
            return False
        if not pivot:
            if any(a or b for a,b in row[i+1:]):
                return False
            continue
        for j in range(i+1,len(upper)):
            scale_by=scale(star(row[j]),1/pivot)
            for k in range(j,len(upper)):
                upper[j][k]=sub(upper[j][k],mul(scale_by,row[k]))
    return True


@lru_cache(maxsize=160)
def row_transform(d,a,b):
    return bernstein_transform(d,a,b)


def exact_mass_control(polys, shape, intervals, index):
    weights = [row_transform(n-1,*end) for n,end in zip(shape,intervals)]

    def evaluate(poly):
        return sum((Q(c)*prod(w[j,d] for w,j,d in zip(weights,index,exps))
                    for exps,c in poly.terms()),Q(0))

    matrix=[[(Q(0),Q(0)) for _ in polys] for _ in polys]
    for i,row in enumerate(polys):
        for j in range(i,len(row)):
            matrix[i][j]=tuple(evaluate(p) for p in row[j])
    return matrix


def strict(values, radius):
    try:
        return positive(values,radius)
    except AssertionError:
        return False


def exact_fallback(polys, values, radius, intervals):
    """The integer fast path omits only entries independently checked here."""
    shape=values.shape[:3]
    rows=values.reshape((-1,*values.shape[3:]))
    tasks=[(0,len(rows))]
    exact=0
    while tasks:
        a,b=tasks.pop()
        if strict(rows[a:b],radius):
            continue
        if b-a>1:
            m=(a+b)//2
            tasks.extend(((m,b),(a,m)))
            continue
        ix=np.unravel_index(a,shape)
        if not exact_psd(exact_mass_control(polys,shape,intervals,ix)):
            return False,exact,tuple(map(int,ix))
        exact+=1
    return True,exact,None


def certify_mass(polys, depth):
    values,radius=bounded_coefficients(polys)
    stack=[(values,radius,((Q(0),Q(1)),)*3,0)]
    passed=exact_count=0
    while stack:
        values,radius,intervals,d=stack.pop()
        status,exact,failed=exact_fallback(polys,values,radius,intervals)
        if status:
            passed+=1
            exact_count+=exact
            continue
        if d==depth:
            return passed,exact_count,(intervals,failed)
        axis=d%3
        lo,hi=intervals[axis]
        mid=(lo+hi)/2
        moved=np.moveaxis(values,axis,0)
        ends=[intervals[:axis]+(x,)+intervals[axis+1:] for x in ((lo,mid),(mid,hi))]
        for child,child_intervals in zip(halve_radius(moved),ends):
            stack.append((np.moveaxis(child,0,axis),radius+len(moved)-1,child_intervals,d+1))
    return passed,exact_count,None


def certify(box,pivot,margin,envelopes,depth,elevate,start,stop):
    for interval,name in zip(box,envelopes):
        verify_envelope(name,interval)
    records=envelope_records(pivot,margin,envelopes)
    if elevate:
        nu=phase_norm()
        records=[(S,scale(P,nu)) for S,P in records]
    count=passed=exact_count=0
    print("pivot",pivot,"envelopes",",".join(envelopes),"terms",len(records),flush=True)
    for ix,poly in controls(records,box,start,stop):
        G=coefficient_matrix(poly,4 if elevate else 3)
        for sector in (range(3) if pivot in (0,3) else (None,)):
            H=radial_chart(G,sector) if sector is not None else G
            m,e,fail=certify_mass(H,depth)
            passed+=m
            exact_count+=e
            if fail is not None:
                print("negative exact Bernstein control",ix,sector,fail,flush=True)
                return False
        count+=1
        if count%100==0:
            print("spectral controls",count,"mass boxes",passed,"exact fallback",exact_count,flush=True)
    print("accepted",count,"spectral controls",passed,"mass boxes",exact_count,"exact fallback",flush=True)
    return True


def verify():
    verify_envelope("center",(Q(-1),Q(1)))
    verify_envelope("edge",(Q(-1),Q(1)))
    zero,one=(Q(0),Q(0)),(Q(1),Q(0))
    assert exact_psd(((zero,zero),(zero,one)))
    assert exact_psd(((one,one),(one,one)))
    assert not exact_psd(((zero,one),(one,one)))
    assert not exact_psd(((one,one),(one,zero)))
    a,b=Q(-7,9),Q(1,20)
    levels=(Q(-1),a,b,Q(1))
    ratios=(Q(2,3),Q(3,4),Q(7,8))
    z,t=(Q(1,9),Q(1,11)),(Q(1,6),Q(-1,8))
    P,F9,F,Dhat,s,nu,nv=physical_forms(levels,ratios,z,t)
    assert Q(1,2)<s<Q(2,3) and P<0 and F9<0 and F<0
    records=envelope_records(0,Q(0),("edge","center"))
    values=combine(records,((r(a,b),s(a,b)) for (r,s),_ in records))
    _,_,_,den,Csep,*_=spectra(0,False)
    n0 = (z[0]**2+2*z[1]**2)/nu+ratios[0]**2/nv
    n1 = (t[0]**2+2*t[1]**2)/nu+ratios[1]**2/nv
    KAPPA=Q(11,2700)
    normal=Csep(a,b)*den(a,b)**3*nu**3*nv**4
    charge=Q(22,9)*((1-a*a)**2*n0/600+b*b*n1/10000)
    assert polynomial_value(values,ratios,z,t)==normal*(-F-KAPPA*Dhat-charge)
    print("Envelope bounds, exact PSD fallback, and independent physical binding passed.",flush=True)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    root=Path(__file__).resolve().parents[2]
    for path,digest in SOURCES.items():
        assert sha256((root/path).read_bytes()).hexdigest()==digest
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--box",default="-1/6,-1/12,1/12,1/6")
    parser.add_argument("--envelopes",default="center,center")
    parser.add_argument("--margin",default="0")
    parser.add_argument("--pivot",type=int,default=0,choices=range(4))
    parser.add_argument("--depth",type=int,default=8)
    parser.add_argument("--start",type=int,default=0)
    parser.add_argument("--stop",type=int)
    parser.add_argument("--elevate",action="store_true")
    parser.add_argument("--identities-only",action="store_true")
    args=parser.parse_args()
    if args.identities_only:
        verify()
        return
    a,b,c,d=map(Q,args.box.split(","))
    assert -1<=a<=b<=1 and -1<=c<=d<=1
    shapes=tuple(args.envelopes.split(","))
    assert len(shapes)==2
    assert certify(((a,b),(c,d)),args.pivot,Q(args.margin),shapes,args.depth,args.elevate,args.start,args.stop)


if __name__=="__main__":
    main()
