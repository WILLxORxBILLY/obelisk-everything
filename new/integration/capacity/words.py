"""Twelve-coordinate coherent output. Exact entries at the accumulation point."""
from itertools import product
from sympy import Matrix, sqrt, Rational as Q, zeros, simplify, eye

def moment(w):
    if len(w)%2: return 0
    # Cancel S_0 in the even word after removing the common sign.
    v=[i for i in w if i]
    assert len(v)<=3
    if not v: return 1
    if len(v)==1: return sqrt(5)/5
    if len(v)==2: return int(v[0]==v[1])
    return sqrt(5)/5 if len(set(v))<3 else -2*sqrt(5)/15

words=[(),(0,)]+[(i,) for i in range(1,6)]+[(0,i) for i in range(1,6)]
weights=[5]+[1]*11
def gram(middle):
    return Matrix([[Q(weights[i]*weights[j],36)*moment(x+middle+y[::-1])
                    for j,y in enumerate(words)] for i,x in enumerate(words)])

def positive(m):
    # Exact diagonal pivoting and Schur complements
    assert m==m.T
    while m.rows:
        pivot=m[0,0].simplify()
        if pivot==0: assert m[0,:]==zeros(1,m.rows)
        else:
            assert pivot.is_positive
            m=m-m[:,0]*m[0,:]/pivot
        m=m[1:,1:].applyfunc(simplify)

if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    B=gram(())
    D=[gram((i,)) for i in range(6)]
    for a,s in product(range(6),[-1,1]):
        M=B+s*D[a]
        positive(M)
        assert M.trace()==1
    print("12 exact output densities, PSD and normalized")
    edges=[((),a,(a,)) for a in range(6)]
    for i in range(1,6):
        edges.extend([((0,),i,(0,i)),((i,),0,(0,i))])
    for x,a,y in edges:
        j,k=words.index(x),words.index(y)
        assert D[a][j,k]==Q(weights[j]*weights[k],36)
    print(len(edges),"saturated products")
    assert sum(D[1:],zeros(12))==sqrt(5)*D[0]
    assert (B*D[0]-D[0]*B)[0,1]==Q(5,54)
    print("sum rule on all entries, commutator 5/54")
    print("mean rank",B.rank(),"signal ranks",[(B+z).rank() for z in D])
