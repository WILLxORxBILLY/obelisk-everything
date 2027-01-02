"""Boolean interpolation on a promised finite domain with dual parity checks."""
from itertools import combinations
def minimum(x,y,width):
    # columns stored as truth-table integers
    def column(S):return sum(int(all((t>>j)&1 for j in S))<<i for i,t in enumerate(x))
    target=sum(t<<i for i,t in enumerate(y))
    piv={};mon=[];witness=[]
    for d in range(width+1):
        for S in combinations(range(width),d):
            a=column(S);b=1<<len(mon);mon.append(S)
            while a:
                j=a.bit_length()-1
                if j not in piv:
                    piv[j]=a,b;break
                a^=piv[j][0];b^=piv[j][1]
        v=target;m=0
        for j in sorted(piv,reverse=True):
            if (v>>j)&1:v^=piv[j][0];m^=piv[j][1]
        if v==0:
            terms=[S for j,S in enumerate(mon) if m>>j&1]
            assert all(sum(all((t>>j)&1 for j in S)for S in terms)%2==y[i] for i,t in enumerate(x))
            return dict(degree=d,terms=terms,parity=witness)
        # pull back a separating bit through triangular elimination
        h=1<<(v.bit_length()-1)
        for j in sorted(piv):
            if (h&piv[j][0]).bit_count()&1:h^=1<<j
        assert (h&target).bit_count()%2 and all((h&column(S)).bit_count()%2==0 for S in mon)
        witness=[i for i in range(len(x))if h>>i&1]
def gates(x,y,width,find_three=True):
    # Quotient truth vectors by the affine span. Save a decoding mask for each pivot.
    cols=[sum((t>>j&1)<<i for i,t in enumerate(x))for j in range(width)]+[(1<<len(x))-1]
    def add(bits):
        value=0
        for j,c in enumerate(cols):
            if bits>>j&1:value^=c
        return value
    H={}
    def reduce(t):
        mask=0
        for j in sorted(H,reverse=True):
            if t>>j&1:t^=H[j][0];mask^=H[j][1]
        return t,mask
    for j,c in enumerate(cols):
        r,l=reduce(c)
        if r:H[r.bit_length()-1]=r,l^(1<<j)
    target=sum(t<<i for i,t in enumerate(y));k=reduce(target)[0]
    u=[add(i)for i in range(1<<width)]
    L=[];A={}
    for i in range(1,len(u)):
        for j in range(1,i):
            if (i^j)<i:continue
            t=u[i]&u[j];z=reduce(t)[0]
            L.append((i,j,t,z));A[z]=(i,j,t)
    assert k and k not in A
    print('products',len(L),len(A))
    for i,j,t,z in L:
        if k^z in A:
            a,b,h=A[k^z]
            return [(i,j),(a,b)],reduce(target^t^h)
    print('no parallel pair')
    # A two-gate dependent output modulo affine is (t XOR l) AND m.
    # Absorb the output coefficient of t into a constant in m.
    # Test both values by vector reduction modulo the span of affine and l AND m.
    import numpy as np
    row=np.array([t for i,j,t,z in L],dtype=np.uint64)
    base=H.copy()
    for m in range(1,len(u)):
        H=base.copy()
        for c in cols:
            g,_=reduce(c&u[m])
            if g:H[g.bit_length()-1]=g,0
        for f in (0,1):
            yv=(row&(u[m]^(cols[-1]*f)))^target
            for bit in sorted(H,reverse=True):
                yv^=((yv>>bit)&1)*H[bit][0]
            assert yv.all(),(m,f,'dependent pair exists')
    H=base
    print('no pair of gates')
    # Meet in the middle for three independent products
    if not find_three:return None
    lookup=np.array(sorted(A),dtype=np.uint64)
    idx=np.array([z for i,j,t,z in L],dtype=np.uint64)
    for off in range(0,len(L),64):
        rem=(idx[off:off+64,None]^idx[None,:])^k
        pos=np.minimum(np.searchsorted(lookup,rem),len(lookup)-1)
        where=np.argwhere(lookup[pos]==rem)
        if len(where):
            l0,l1=map(int,where[0])
            i,j,t,z=L[off+l0];a,b,r,g=L[l1];c,d,h=A[k^z^g]
            return [(i,j),(a,b),(c,d)],reduce(target^t^r^h)
