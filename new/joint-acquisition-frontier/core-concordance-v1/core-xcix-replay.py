import numpy as np
from fractions import Fraction as F
# irreducible binary polys of degrees 4,5,6,7,8; check multiplication table
polys={4:0x13,5:0x25,6:0x43,7:0x83,8:0x11b}
def table(m):
    Q=1<<m; poly=polys[m]
    T=np.zeros((Q,Q),dtype=np.int32)
    for a in range(Q):
        for b in range(Q):
            x=a;y=b;z=0
            for _ in range(m):
                if y&1:z^=x
                y>>=1;x<<=1
                if x&Q:x^=poly
            T[a,b]=z
    assert all(len(set(row))==Q for row in T[1:])
    return T
cases=0
for m in polys:
    T=table(m); Q=len(T)
    for w in range(1,m+1):
        # hash is first w low bits after multiplying by b
        scores=np.count_nonzero((T & ((1<<w)-1))==0,axis=0)
        assert scores[0]==Q and all(scores[1:]==Q//(1<<w))
        cases+=Q-1
# Explicit adversarial decoy-biased transcripts; all possible projected y checked.
for n,m,w in [(3,5,5),(5,7,6),(8,8,8),(11,8,8)]:
    T=table(m); Q=len(T); mask=(1<<w)-1
    assert 1<<w>2*n*n
    # Encode coordinate basis columns in field polynomial coefficients.
    # In this fixture all parts hit the fixed all-ones primal filter.
    samples=[0,1,2,3,Q//2,Q-1]
    for a in samples:
        values=[(1<<i) if i<m else T[a,1<<(i-m)] for i in range(n)]
        true=set(values)
        hash_all=T&mask
        for decoy in [0,3,17,Q-1]:
            matches=hash_all[:,values]==hash_all[:,decoy,None]
            pick=np.argmax(matches,axis=1)
            obs=hash_all[np.arange(Q),np.array(values)[pick]]
            count=np.count_nonzero(hash_all==obs[:,None],axis=0)
            accepted={y for y,c in enumerate(count) if 2*n*c>=Q}
            assert accepted and accepted<=true,(n,a,decoy,accepted,true)
            for y in range(Q):
                if y not in true:assert count[y]<=n*Q//(1<<w)
            cases+=Q
for n in range(12,81):
    # At width floor(2 log2 n)-1, the averaging collision bound exceeds 1/n.
    w=(n*n).bit_length()-2
    q=1<<w
    assert F(n,q+n-1)-F(n,1<<(n-1))>F(1,n)
print('exact finite hash/score checks:',cases,'; averaging bound checked n=12..80')
