"""Exact 3 x 3 robustness check. Synthetic matrices only. Standard Python."""
from fractions import Fraction as Q
from itertools import product,combinations
if not __debug__: raise RuntimeError('Run with checks enabled')

def contrast(F,i,k,j,l):
    return F[i][j]-F[i][l]-F[k][j]+F[k][l]

def determinant(F):
    p,q,r,s=[contrast(F,i,0,j,0) for i in (1,2) for j in (1,2)]
    return p*s-q*r

def radius(F):
    p,q,r,s=[contrast(F,i,0,j,0) for i in (1,2) for j in (1,2)]
    D=p*s-q*r
    pairs=list(combinations(range(3),2))
    M=max(abs(contrast(F,i,k,j,l)) for (i,k),(j,l) in product(pairs,repeat=2))
    if not D:return Q(0),F
    candidates=[]
    for a,b in [(1,0),(0,1),(1,1)]:
        u=s*a-q*b
        v=p*b-r*a
        candidates.append((-u-v,u,v))
    x=max(candidates,key=lambda z:sum(map(abs,z)))
    norm=sum(map(abs,x))
    assert norm==2*M
    y=[sum(a*b for a,b in zip(row,x)) for row in F]
    mid=Q(max(y)+min(y),2)
    eps=Q(max(y)-min(y),2*norm)
    assert eps==Q(abs(D),4*M)
    G=[[v+(mid-y[i])*((x[j]>0)-(x[j]<0))/norm for j,v in enumerate(row)]
       for i,row in enumerate(F)]
    assert determinant(G)==0
    assert max(abs(F[i][j]-G[i][j]) for i,j in product(range(3),repeat=2))==eps
    return eps,G

def corners(F,e,anchored=False):
    # Determinant is affine in any one raw cell. Its extrema over the box
    # occur at vertices. Work in scaled integers to avoid rounding.
    loc=list(product(range(int(anchored),3),repeat=2))
    sign=1 if determinant(F)>0 else -1
    for signs in product([-1,1],repeat=len(loc)):
        G=[[x*e.denominator for x in row] for row in F]
        for (i,j),v in zip(loc,signs):G[i][j]+=e.numerator*v
        yield sign*determinant(G)

def run():
    n=0
    for p,q,r,s in product(range(-2,3),repeat=4):
        F=[[4,7,8],[6,9+p,10+q],[9,12+r,13+s]]
        e,G=radius(F)
        if e:
            assert min(corners(F,e))==0
            n+=1
    F=[[4,7,8],[6,10,10],[9,12,14]]
    e,G=radius(F)
    assert e==Q(1,8) and min(corners(F,Q(1,2),True))==0
    print('PASS 625 synthetic tables, including',n,'nonzero determinants and',512*n,'raw corners')
    print('Worked example: all cells adjustable',e,'anchors fixed',Q(1,2))
    for row in G:print(' '.join(map(str,row)))
if __name__=='__main__':run()
