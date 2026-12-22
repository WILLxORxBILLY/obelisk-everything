"""Exact critical quartic violation problem. Requires z3-solver. Run with --help."""
import argparse
import json
from fractions import Fraction as Q
from pathlib import Path

import z3

# Pairs represent a+b*i*sqrt(2); hence all real coefficients are rational.
def add(p, q):
    return (p[0]+q[0], p[1]+q[1])

def mul(p, q):
    a,b=p
    c,d=q
    return (a*c-2*b*d, a*d+b*c)

def conj(p):
    return (p[0], -p[1])

def total(values):
    a,b=0,0
    for c,d in values:
        a,b=a+c,b+d
    return a,b

def product(p,q):
    return [total(mul(p[i],q[k-i]) for i in range(max(0,k-len(q)+1),min(k+1,len(p))))
            for k in range(len(p)+len(q)-1)]

def gram(p,q):
    return product(list(map(conj,p)),q)

def setup(restrict_cross=False, fiber=None, residual=False):
    solver=z3.SolverFor("QF_NRA")
    def name(key,p):
        pair=tuple(z3.Real(f"{key}_{i}") for i in range(2))
        solver.add(*(x==y for x,y in zip(pair,p)))
        return pair
    moments=[]
    for k in range(20):
        a,b,c,d=z3.Reals(f"a{k} b{k} c{k} d{k}")
        moments.append([[(a,0),(b,c)],[(b,-c),(d,0)]])
    def ev(poly,i,j):
        return total(mul(c,moments[k][i][j]) for k,c in enumerate(poly))
    for sign in (-1,1):
        # Lower triangular Gram factor. Real diagonals suffice even on singular faces.
        l=[[(z3.Real(f"l{sign}_{i}_{j}"),0 if i==j else z3.Real(f"m{sign}_{i}_{j}"))
            for j in range(i+1)] for i in range(20)]
        for i in range(20):
            for j in range(i+1):
                k=i//2+j//2
                p=moments[k][i%2][j%2]
                q=moments[k+1][i%2][j%2]
                term=total(mul(l[i][a],conj(l[j][a])) for a in range(j+1))
                solver.add(*(v+sign*w==t for v,w,t in zip(p,q,term)))
    nodes=[-1,0,1]+[s*Q(t,6) for t in (1,3,5) for s in (-1,1)]
    def poly(skip, previous=False):
        result=[(1,0)]
        for j,node in enumerate(nodes):
            if j not in skip:
                result=product(result,[(int(not previous or j>min(skip)),-node),(0,1)])
        return result
    P=poly(set())
    den=gram(P,P)
    filters=[poly({i},True) for i in range(9)]
    w=product([(2,0),(0,1)],poly({0,2}))
    for i in range(2):
        for j in range(i,2):
            a,b=ev(den,i,j)
            solver.add(a==int(i==j),b==0)
    first=[(0,0)]+den
    solver.add(ev(first,0,1)[1]==0,ev(first,0,0)[0]<=ev(first,1,1)[0])
    s=total(ev(gram(w,w),i,j) for i in range(2) for j in range(2))[0]/2
    solver.add(s>=Q(1,2),s<=Q(2,3))
    eplus,eminus=poly({2}),poly({0})
    # The constant cross term in W integrates to zero by normalization.
    D=(ev(gram(eplus,eplus),0,0)[0]+ev(gram(eminus,eminus),1,1)[0]-Q(2,9)
       +2*mul((Q(1,3),Q(2,3)),ev(gram(eplus,eminus),0,1))[0])
    b=[name(f"bvec{i}",total(ev(gram(filters[i//2],w),i%2,j) for j in range(2))) for i in range(18)]
    def inner(v,w):
        return total(mul(conj(x),y) for x,y in zip(v,w))[0]
    h=[[name(f"H{i}_{j}",ev(gram(filters[i//2],filters[j//2]),i%2,j%2))
        for j in range(i+1)] for i in range(18)]
    def entry(i,j):
        return h[i][j] if j<=i else conj(h[j][i])
    def block(i,j,left,right):
        return mul((Q(1,2),0),total(
            mul((left**a*right**b,0),entry(2*i+a,2*j+b))
            for a in range(2) for b in range(2)))
    if restrict_cross:
        cross=[block(i,j,-1,1) for i in range(9) for j in range(9)]
        solver.add(sum(a*a+2*b*b for a,b in cross)>Q(1,676))
        tr_re,tr_im=total(cross[10*i] for i in range(9))
        solver.add(1200**2*(tr_re*tr_re+2*tr_im*tr_im)<=D*D)
        solver.add(2-sum(h[i][i][0] for i in range(18))<=D/600)
    if fiber is not None:
        def vector(key):
            raw=fiber[key]
            if len(raw)!=9 or any(len(p)!=2 for p in raw):
                raise ValueError("Each fiber vector needs nine coefficient pairs.")
            return [(Q(str(a)),Q(str(d))) for a,d in raw]
        l,m,k=(vector(key) for key in ("l","m","k"))
        for i in range(9):
            for direction,target in ((-1,l),(1,m)):
                value=mul((Q(1,2),0),add(b[2*i],mul((direction,0),b[2*i+1])))
                solver.add(*(x==y for x,y in zip(value,target[i])))
        def apply(left,right,vec):
            return [total(mul(block(i,j,left,right),vec[j]) for j in range(9))
                    for i in range(9)]
        def sub(left,right):
            return [add(a,mul((-1,0),b)) for a,b in zip(left,right)]
        pos=sub(apply(-1,-1,l),apply(-1,1,m))
        neg=sub(apply(1,-1,l),apply(1,1,m))
        linear=(inner(l,pos)-inner(m,neg))/3
        solver.add(2*inner(k,pos)-inner(k,k)+linear+Q(11,2700)*D>inner(neg,neg))
        return solver
    # These variables only name polynomial expressions in the SAME moments.
    def channels(sign, label):
        return [name(f"{label}{i}",mul((Q(1,2),0),
                     add(b[2*i],mul((sign,0),b[2*i+1])))) for i in range(9)]
    l,m=channels(-1,"ell"),channels(1,"emm")
    def action(sign,label):
        result=[]
        for i in range(9):
            positive=total(mul(block(i,j,sign,-1),l[j]) for j in range(9))
            negative=total(mul(block(i,j,sign,1),m[j]) for j in range(9))
            result.append(name(f"{label}{i}",add(positive,mul((-1,0),negative))))
        return result
    pos,neg=action(-1,"pos"),action(1,"neg")
    if restrict_cross:
        solver.add(inner(l,l)>Q(1,1000000))
    if residual:
        # Z=(U,V), zeta=(X9+2I/3)w. Keep both coupled nonnegative terms.
        def shifted(a,b):
            return [add(x,mul((Q(2,3),0),y)) for x,y in zip(a,b)]
        u_part,v_part=shifted(pos,l),shifted(neg,m)
        d=inner(l,l)-inner(m,m)
        zeta_sq=inner(l,pos)-inner(m,neg)+Q(4,3)*d+Q(4,9)*s
        complement=zeta_sq-inner(u_part,u_part)-inner(v_part,v_part)
        negative_sq=inner(v_part,v_part)-Q(4,9)*(d+Q(2,3)*s)+Q(4,81)
        solver.add(complement>=0,negative_sq>=0)
        solver.add(2*negative_sq+complement<Q(4,27)*(Q(2,3)-s)+Q(11,2700)*D)
    else:
        F9=inner(pos,pos)-inner(neg,neg)+(inner(l,pos)-inner(m,neg))/3
        solver.add(F9+Q(11,2700)*D>0)
    return solver

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--export",type=Path)
    parser.add_argument("--seconds",type=int,default=10)
    parser.add_argument("--restrict-cross",action="store_true",help="Apply proved necessary Gram and directional bounds for violations.")
    parser.add_argument("--export-only",action="store_true",help="Write the exact joint problem without starting a solver.")
    parser.add_argument("--fiber",type=Path,help="Reproduce the prior fixed-vector problem from a JSON file.")
    parser.add_argument("--residual",action="store_true",help="Use the equivalent joint Gram residual inequality.")
    args=parser.parse_args()
    if args.residual and args.fiber:
        parser.error("--residual uses the joint domain; omit --fiber")
    solver=setup(args.restrict_cross,json.loads(args.fiber.read_text()) if args.fiber else None,args.residual)
    if args.export:
        args.export.write_text(solver.to_smt2())
    if args.export_only:
        if not args.export:
            parser.error("--export-only requires --export")
        raise SystemExit(0)
    solver.set(timeout=1000*args.seconds)
    result=solver.check()
    print(result)
    if result==z3.sat:
        print(solver.model())
    if result==z3.unknown:
        print(solver.reason_unknown())
