"""Independent finite negative control for Radial.Bracket. Matrices on arbitrary jets,
without assuming a simultaneous solution. Exact signed integers with scale 10."""
from itertools import product, combinations
from collections import defaultdict
from math import comb
def jets(d,n):
    if not d: yield ()
    else:
        for i in range(n+1):
            for rest in jets(d-1,n-i): yield (i,)+rest
def generate(bits,n,fault=0,grade=0,ends=(0,0)):
    d=len(bits)
    b=(ends[0],*bits,ends[1])
    T=tuple(jets(d,n))
    assert len(T)==comb(d+n,d)
    ids={m:i for i,m in enumerate(T)}
    N=d+1
    A=[[{} for m in T] for i in range(N)]
    K={(i,j):[{} for m in T] for i,j in combinations(range(N),2)}
    for col,m in enumerate(T):
        M=(grade,*m,0)
        for i in range(N):
            v=M[i+1]-M[i]
            e=b[i+1]+1-b[i]
            A[i][col][col]=5*(v*(5*v+2*e-3)-2*M[i])
        for (i,j),Kij in K.items():
            for p in range(1,(n-sum(m))//(j-i)+1):
                r=ids[m[:i]+tuple(x+p for x in m[i:j])+m[j:]]
                Kij[r][col]=-20*p
                di=b[i+1]+1-b[i]+5*(M[i+1]-M[i])
                dj=b[j+1]+1-b[j]+5*(M[j+1]-M[j])
                A[i][r][col]=2*(dj+p-1)+fault
                A[j][r][col]=2*(p+1-di)
    return A,K
def check(bits,n,fault=0,grade=0,ends=(0,0),correct=False):
    A,K=generate(bits,n,fault,grade,ends)
    b=(ends[0],*bits,ends[1])
    for (i,j),Kij in K.items():
        # (Aᵢ+K)Aⱼ = (Aⱼ+K)Aᵢ
        for k in range(len(Kij)):
            diff=defaultdict(int)
            for l,r,sign in [(i,j,1),(j,i,-1)]:
                for D in [A[l][k],Kij[k]]:
                    for s,z in D.items():
                        for m,y in A[r][s].items():
                            diff[m]+=sign*z*y
            if correct:
                for m,y in Kij[k].items():
                    diff[m]+=2*(b[i]*b[i+1]-b[j]*b[j+1])*y
            if any(diff.values()):return (i,j,k,next((m,v) for m,v in diff.items() if v))
    return None
if __name__=='__main__':
    words=list(product(range(2),repeat=6))
    ok=[w for w in words if not any(x and y for x,y in zip(w,w[1:]))]
    for w in ok:assert check(w,5) is None,w
    print(len(ok),'legal chambers x 21 site pairs x',comb(11,5),'rows at total degree <=5 passed, all columns')
    bad=[w for w in words if w not in ok]
    holes=[w for w in bad if check(w,4) is None]
    assert not holes
    print(len(bad)-len(holes),'illegal paths rejected, exceptions:',holes)
    assert check(ok[0],3,1) is not None
    print('perturbed forward coefficient first discrepancy:',check(ok[0],3,1))

    for b in product(range(2),repeat=6):
        e=[x*y for x,y in zip(b,b[1:])]
        for l in (0,2,3):
            args=(b[1:-1],3,0,l,(b[0],b[-1]))
            assert (check(*args) is None)==(len(set(e))==1)
            assert check(*args,correct=True) is None
    print('Corrected bracket and constant-edge criterion passed for all 64 padded four-bit paths at three shifts.')
