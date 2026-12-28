"""Certify all positive-port completions of rational negative masses and coherences.
Input JSON rows [normalized location, negative mass, Re(z), Im(z)/sqrt(2)].
Use strings for fractions. z is the level inner product u_i^*v_i.
"""
import argparse
import json
from fractions import Fraction
from pathlib import Path
from math import comb

from flint import fmpq as R, fmpq_poly as Poly
from sympy import Poly as SymPoly, Rational, symbols

def add(z,w):
    return z[0]+w[0],z[1]+w[1]

def sub(z,w):
    return z[0]-w[0],z[1]-w[1]

def mul(z,w):
    return z[0]*w[0]-2*z[1]*w[1],z[0]*w[1]+z[1]*w[0]

def star(z):
    return z[0],-z[1]

def scale(z,r):
    return z[0]*r,z[1]*r

def norm(z):
    return z[0]**2+2*z[1]**2

def inv(z):
    return scale(star(z),1/norm(z))

def inner(v,w):
    return (sum(a*c+2*b*d for (a,b),(c,d) in zip(v,w)),
            sum(a*d-b*c for (a,b),(c,d) in zip(v,w)))

nodes=[-1,0,1]+[R(s*t,6) for t in (1,3,5) for s in (-1,1)]
def feature(y):
    tail=(R(1),R(0))
    out=[]
    for x in nodes:
        k=inv((1,y-x))
        out.append(star(mul(tail,k)))
        tail=mul(tail,mul((0,y-x),k))
    return out

def overlap(y):
    return mul((2,y),inv((3-2*y*y,2*y)))

def weighted_sum(columns,weights):
    result=[(0,0)]*9
    for col,z in zip(columns,weights):
        result=[add(a,mul(b,z)) for a,b in zip(result,col)]
    return result

def defect(y,b,a,z):
    e=2-2*y*y
    cross=scale(inv((1-e,R(2))),e/3)
    left=1/(1+2*(y-1)**2)-R(1,9)
    right=1/(1+2*(y+1)**2)-R(1,9)
    return ((a+b)*(left+right)/2+z[0]*(left-right)
            +mul(cross,(b-a,2*z[1]))[0])

def completion(rows):
    x,b,re,im=zip(*rows)
    z=list(zip(re,im))
    if len(set(x))!=len(x) or max(map(abs,x))>1 or min(b)<=0 or sum(b)!=1:
        raise ValueError("Expected distinct normalized nodes and positive unit masses.")
    if sum(re) or sum(im) or sum(t*i for t,i in zip(x,im)) or sum(t*r for t,r in zip(x,re))>0:
        raise ValueError("Port orthogonality or gauge failed.")
    s=sum(m*norm(overlap(y)) for y,m in zip(x,b))
    a=[norm(v)/m for v,m in zip(z,b)]
    slack=1-sum(a)
    if not R(1,2)<=s<=R(2,3) or slack<0:
        raise ValueError("Overlap interval or port normalization failed.")
    cols=list(map(feature,x))
    def filtered(weights):
        return weighted_sum(cols,[mul(t,overlap(y)) for t,y in zip(weights,x)])
    l=filtered(z)
    m=filtered([(v,0) for v in b])
    def action(weights,v):
        return weighted_sum(cols,[mul(t,inner(c,v)) for t,c in zip(weights,cols)])
    p=list(map(sub,action([(u,0) for u in a],l),action(z,m)))
    n=list(map(sub,action(list(map(star,z)),l),action([(v,0) for v in b],m)))
    d0=sum(defect(y,v,u,t) for y,v,u,t in zip(x,b,a,z))
    base=inner(p,p)[0]-inner(n,n)[0]+(inner(l,p)[0]-inner(m,n)[0])/3+R(11,2700)*d0
    # The numerator has degree <=36. Compute it directly with polynomial arithmetic.
    Y=Poly([0,1])
    factors=[(1+0*Y,Y-y) for y in nodes]
    denom=(1+0*Y,0*Y)
    for f in factors:
        denom=mul(denom,f)
    den=norm(denom)
    polys=[]
    for j in range(9):
        prod=(1+0*Y,0*Y)
        for k,f in enumerate(factors):
            if k!=j:
                prod=mul(prod,(0*Y if k<j else f[0],f[1]))
        polys.append(star(prod))
    t=inner(polys,l)
    delta=[mul(v,t) for v in polys]  # den times the new rank-one Gram action
    corr=list(map(add,p,[scale(v,R(1,6)) for v in l]))
    # Recover den*d_u from endpoint features. The -1/3 term in W12 is included.
    endpoint=[]
    for node in (-1,1):
        num=divmod(den,1+2*(Y-node)**2)
        assert not num[1]
        endpoint.append(num[0])
    e=2-2*Y**2
    quotient,rem=divmod(den,(1-e)**2+8)
    assert not rem
    du=(sum(endpoint)-R(2,9)*den)/2-e*(1-e)*quotient/3
    top=-(base*den**2+2*slack*inner(corr,delta)[0]*den+
          slack**2*inner(delta,delta)[0]+R(11,2700)*slack*du*den)
    assert top.degree()<=36
    return top

def negative_probe(poly):
    if not poly:
        return None
    y=symbols("y")
    obj=SymPoly.from_list([Rational(str(x)) for x in reversed(poly.coeffs())],y)
    # Between consecutive isolated real roots the sign is constant.
    intervals=obj.intervals(inf=-1,sup=1,eps=Rational(1,10000))
    probes={Rational(-1),Rational(1)}
    for (lo,hi),_ in intervals:
        probes.update((lo,hi))
    probes=sorted(probes)
    probes+= [(a+b)/2 for a,b in zip(probes,probes[1:])]
    for t in probes:
        if obj.eval(t)<0:
            return t
    return None

def scale_coefficients(rows):
    # Exact Newton interpolation in the common coherence amplitude, degree <=6.
    diffs=[completion([(x,b,r*t/6,i*t/6) for x,b,r,i in rows]) for t in range(7)]
    basis=Poly([1])
    power=[Poly([]) for _ in range(7)]
    for j in range(7):
        for k,v in enumerate(basis.coeffs()):
            power[k]+=v*diffs[0]
        diffs=[b-a for a,b in zip(diffs,diffs[1:])]
        basis=basis*Poly([-j,6])/(j+1)
    return [sum(R(comb(i,k),comb(6,k))*power[k] for k in range(i+1)) for i in range(7)]

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("json",type=Path)
    parser.add_argument("--scale-coherences",action="store_true",
                        help="Certify every common coherence amplitude in [0,1] by Bernstein coefficients.")
    parser.add_argument("--all-coherences",action="store_true",
                        help="Use two-column input [level,mass] and test every orthogonal positive port.")
    args=parser.parse_args()
    def rational(v):
        f=Fraction(str(v))
        return R(f.numerator,f.denominator)
    rows=[[rational(v) for v in row] for row in json.loads(args.json.read_text())]
    if args.all_coherences:
        levels,masses=zip(*rows)
        if len(set(levels))!=len(levels) or max(map(abs,levels))>1 or min(masses)<=0 or sum(masses)!=1:
            raise ValueError("Expected distinct normalized levels and positive unit masses.")
        s=sum(b*norm(overlap(y)) for y,b in rows)
        if not R(1,2)<=s<=R(2,3):
            raise ValueError("Overlap outside the critical search interval.")
        cols=[[mul(a,overlap(y)) for a in feature(y)] for y in levels]
        m=weighted_sum(cols,[(b,0) for b in masses])
        g=inner(m,m)[0]
        centered=[list(map(sub,v,m)) for v in cols]
        tr2=sum(a*b*norm(inner(v,w)) for a,v in zip(masses,centered)
                for b,w in zip(masses,centered))
        gap=g-s/2-R(9,8)*R(407,48600)
        for eps in [R(1,10000),R(0)]:
            target=gap-R(21,2)*eps
            if target>0 and target**2>tr2:
                print("Certified for all orthogonal positive ports and arbitrary negative-mass admixture up to",eps)
                return
        print("Inconclusive covariance bound.")
        return
    if args.scale_coherences:
        for coeff in scale_coefficients(rows):
            if negative_probe(coeff) is not None:
                print("Inconclusive Bernstein bound.")
                return
        print("Certified all coherence amplitudes in [0,1] and all positive-port completions.")
        return
    poly=completion(rows)
    probe=negative_probe(poly)
    if probe is None:
        print("Certified nonpositive for all positive-port completions.")
    else:
        print("Positive quartic completion at",probe,"with negated numerator",poly(R(str(probe))))

if __name__=="__main__":
    main()
