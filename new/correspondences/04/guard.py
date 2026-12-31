"""Rational proof checker for the stored binary64 weights. No floating point arithmetic."""
from fractions import Fraction as Q
from itertools import chain
def mm(A,B):return [[sum(x*y for x,y in zip(a,b)) for b in zip(*B)] for a in A]
def norm2(A):return sum(x*x for x in chain(*A))
def check(params):
    A,B,W,b=[[[Q(x) for x in row] for row in mat] for mat in params['data']]
    assert [len(A),len(B),len(W),len(b)]==[6]*4
    assert all(len(r)==6 for r in A+B) and all(len(r)==12 for r in W) and all(len(r)==1 for r in b)
    a=[x[0] for x in A];B=[x[1:] for x in B]
    star=params['name']=='panel'
    assert params['name'] in ('panel','cycle')
    edges=([(0,i) for i in range(1,6)]+[(1,2)]) if star else [(i,(i-1)%6) for i in range(6)]
    D=[[a[i]*y-a[j]*x for x,y in zip(B[i],B[j])] for i,j in edges]
    C=[[a[i]*x for x in B[i if star else j]] for i,j in ([(i,i) for i in range(6)] if star else edges)]
    H=mm([r[:6] for r in W],D)
    gram=mm(H,list(zip(*H)))
    err=norm2([[x-Q(6*(i==j)-1,5) for i,x in enumerate(row)] for j,row in enumerate(gram)])
    res=4*norm2([r[6:] for r in W])*norm2(C)
    # Gram error <= 1/10, residual Lipschitz <= 1/10
    return err<=Q(1,100) and res<=Q(1,100)
