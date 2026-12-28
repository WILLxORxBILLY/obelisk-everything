"""Adaptive no-win partial cover. A survivor is NOT evidence of a physical winner.

Produces a canonical binary tree: + means certified; ? means unresolved; at each
split traverse left then right, axes cyclic. Re-run to reproduce exact boxes.
"""
from ordered_gap_slabs import poly
from sympy.polys.rings import ring
from sympy import QQ
from fractions import Fraction as F
from math import comb,lcm
from itertools import product
from collections import Counter
from hashlib import sha256


def bern(P):
    n=P.ring.ngens; deg=tuple(max(m[j] for m in P) for j in range(n)); net={}
    # Monomial t^m = sum_i C(i,m)/C(D,m) B_i^D(t).
    for i in product(*(range(d+1) for d in deg)):
        v=F(0)
        for m,a in P.items():
            if any(x>y for x,y in zip(m,i)):continue
            t=F(int(a.numerator),int(a.denominator))
            for x,y,d in zip(m,i,deg):t*=F(comb(y,x),comb(d,x))
            v+=t
        net[i]=v
    den=lcm(*(v.denominator for v in net.values()))
    return deg,{k:int(den*v) for k,v in net.items()}


def split(net,axis):
    deg,vals=net; d=deg[axis]; a={};b={}
    for i in vals:
        if i[axis]:continue
        inds=[i[:axis]+(j,)+i[axis+1:] for j in range(d+1)];row=[vals[k] for k in inds]
        for j in range(d+1):
            a[inds[j]]=row[0]<<(d-j);b[inds[d-j]]=row[-1]<<(d-j)
            row=[x+y for x,y in zip(row,row[1:])]
    return (deg,a),(deg,b)


def cover(face,maxdepth):
    if face:
        _,X,Y=ring('X,Y',QQ); coords=(X,X,Y);dim=2
        reg=('.002','.0065','.002','.0065','1.480','1.5')
    else:
        _,X,Z,Y=ring('X,Z,Y',QQ);coords=(X,Z,Y);dim=3
        reg=('.0005','.0065','.002','.014','1.480','1.5')
    nets=[bern(P) for sign in (-1,1) for P in poly(coords,sign,reg)]
    counts=Counter()
    def rec(nets,depth):
        if all(min(v.values())>0 for _,v in nets):tag='+'
        elif depth==maxdepth or any(max(v.values())<=0 for _,v in nets):tag='?'
        else:
            children=zip(*(split(n,depth%dim) for n in nets))
            return '('+''.join(rec(c,depth+1) for c in children)+')'
        counts[tag]+=1;counts['volume'+tag]+=F(1,2**depth);return tag
    tree=rec(nets,0);assert counts['volume+']+counts['volume?']==1
    print('face' if face else 'bulk',maxdepth,counts,sha256(tree.encode()).hexdigest(),flush=True)
    return tree


if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--trees',help='optional output file');a=p.parse_args()
    trees=[cover(False,15),cover(True,16)]
    if a.trees:open(a.trees,'w').write('\n'.join(trees)+'\n')
