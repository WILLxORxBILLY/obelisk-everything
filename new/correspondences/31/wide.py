"""Exact, dependency-free finite controls for the logarithmic width theorem.
The optimized byte implementation supports fields up to 256 elements."""
from collections import Counter
from random import Random

def dot(a,b):return (a&b).bit_count()%2
def field(m):
    q=1<<m
    mod={6:67,7:131,8:283}[m]
    def mul(a,b):
        v=0
        while b:
            if b&1:v^=a
            b>>=1;a<<=1
            if a>=q:a^=mod
        return v
    M=[bytes([mul(x,y)for y in range(q)]+[0]*(256-q))for x in range(q)]
    assert all(len(set(row[:q]))==q for row in M[1:])
    inv=[0]+[r.index(1)for r in M[1:]]
    return M,inv
def horner(M,c,x):
    y=0
    for v in reversed(c):y=M[y][x]^v
    return y
def terms(q,n,d):
    return [(i,j) for w in range((q-1)//n+1)for j in range(w//d+1)for i in [w-j*d]]
def interpolate(M,inv,n,d,data):
    q=len(data);mon=terms(q,n,d)[:q+1]
    assert len(mon)==q+1
    # Each evaluation equation is a row over the field. The pivot is the
    # first nonzero entry. Byte translation scales a whole row by a scalar.
    piv={}
    for x,y in enumerate(data):
        xp=[1];yp=[1]
        for _ in range((q-1)//n):
            xp.append(M[xp[-1]][x]);yp.append(M[yp[-1]][y])
        r=bytes(M[xp[i]][yp[j]]for i,j in mon)
        while True:
            t=r.lstrip(b'\0')
            if not t:break
            i=len(r)-len(t)
            if i not in piv:
                piv[i]=r.translate(M[inv[t[0]]]);break
            r=(int.from_bytes(r,'little')^int.from_bytes(piv[i].translate(M[t[0]]),'little')).to_bytes(len(r),'little')
    f=next(i for i in range(q+1)if i not in piv)
    v=[0]*(q+1);v[f]=1
    for i in range(f-1,-1,-1):
        a=0
        for j in range(i+1,f+1):a^=M[v[j]][piv[i][j]]
        v[i]=a
    return {k:c for k,c in zip(mon,v)if c}
def candidates(M,q,d,Q):
    def rec(A,c):
        if len(c)==d+1:
            yield c;return
        low=min(i for i,j in A)
        binpoly=[0]*(max(j for i,j in A)+1)
        for (i,j),v in A.items():
            if i==low:binpoly[j]=v
        assert any(binpoly)
        for a in range(q):
            if horner(M,binpoly,a):continue
            # A(X,a+XY) / X^low. binomial(j,k) mod 2 is one for submasks k.
            pw=[1]
            for _ in binpoly:pw.append(M[pw[-1]][a])
            C=Counter()
            for (i,j),v in A.items():
                k=j
                while True:
                    C[i-low+k,k]^=M[v][pw[j-k]]
                    if k==0:break
                    k=(k-1)&j
            yield from rec({k:v for k,v in C.items()if v},c+[a])
    yield from rec(Q,[])
def rankbits(xs):
    p={}
    for x in xs:
        while x:
            k=x.bit_length()
            if k not in p:p[k]=x;break
            x^=p[k]
    return len(p)
def test(n,m,block,seed):
    rng=Random(seed);q=1<<m;N=1<<n
    d=(n-1)//block
    assert block<=m and q>n*n*d and len(terms(q,n,d))>q
    M,inv=field(m)
    def coeff(x):return [(x>>(block*i))% (1<<block) for i in range(d+1)]
    masks=[[sum(((horner(M,coeff(1<<i),t)>>j)&1)<<i for i in range(n))for j in range(m)]for t in range(q)]
    # Prepare a dense unknown primal basis and dual by elementary transformations.
    X=[1<<i for i in range(n)];F=X[:]
    for _ in range(10*n):
        i,j=rng.sample(range(n),2)
        X[i]^=X[j];F[j]^=F[i]
    assert all(dot(X[i],F[j])==(i==j)for i in range(n)for j in range(n))
    resident=[x|(f<<n)for x,f in zip(X,F)]
    def B(x,y):return dot((x>>n)^((x%N)<<n),y)
    calls=0;used=[]
    def sensor(r,t):
        nonlocal calls
        # Simulated selector deliberately delays the first positive contact.
        # All reported coordinates are computed from that single returned probe.
        a=r<<n
        for p in sorted(rng.sample(resident,n),key=lambda p:B(a,p)):
            calls+=1
            z=a^(p if B(a,p) else 0)
            if B(a,z):
                used.append(p)
                return sum(B(b<<n,z^a)<<i for i,b in enumerate(masks[t]))
        raise AssertionError
    W=[];stages=0;mix=[];width=[]
    while len(W)<n:
        # Choose a nonzero annihilator by XOR elimination on the known vectors.
        A=W[:];pivot=[];k=0
        for i in range(n):
            h=next((j for j in range(k,len(A))if A[j]>>i&1),None)
            if h is None:continue
            A[k],A[h]=A[h],A[k]
            for j in range(len(A)):
                if k!=j and A[j]>>i&1:A[j]^=A[k]
            pivot.append(i);k+=1
        r=1<<next(i for i in range(n)if i not in pivot)
        r|=sum(dot(row,r)<<i for i,row in zip(pivot,A))
        assert all(not dot(x,r)for x in W)
        used.clear();data=[sensor(r,t)for t in range(q)]
        mix.append(len(set(used)))
        Q=interpolate(M,inv,n,d,data)
        cand=list(candidates(M,q,d,Q))
        width.append(len(cand))
        assert len(cand)<=max(j for i,j in Q)
        found=[]
        for c in cand:
            x=sum(a<<(i*block)for i,a in enumerate(c))
            if x>=N or coeff(x)!=c:continue
            if sum(horner(M,c,t)==y for t,y in enumerate(data))*n>=q:
                assert dot(x,r);found.append(x)
        assert found
        # Exactly one certified vector is needed. No hidden input is passed to the decoder.
        W.append(min(found));stages+=1
        assert rankbits(W)==len(W)
    assert sorted(W)==sorted(X)
    print('n',n,'field',q,'degree',d,'bits/visit',m+1,'positive visits',stages*q,
          'total visits',calls,'peak mixture',max(mix),'peak candidates',max(width),'PASS')
if __name__=='__main__':
    test(5,7,2,31)
    test(8,8,4,311)
    test(11,8,8,310)
    test(11,8,8,3111)
