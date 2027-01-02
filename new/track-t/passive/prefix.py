"""Polynomial certificate for the maximal rational prefix on odd sizes."""
from math import gcd
from functools import lru_cache
from repair import raw,np,smith

@lru_cache(None)
def path(i):
    a,b=1,3
    for _ in range(i):a,b=b,(b<<1)^a
    return a

def divide(a,b):
    assert b
    c=0
    while a.bit_length()>=b.bit_length():
        t=a.bit_length()-b.bit_length()
        a^=b<<t
        c^=1<<t
    return c,a

def multiply(a,b):
    c=0
    while b:
        c^=a<<((b&-b).bit_length()-1)
        b&=b-1
    return c

def inverse(a,b):
    x,y=1,0
    while b:
        q,t=divide(a,b)
        a,b=b,t
        x,y=y,x^multiply(q,y)
    assert a==1
    return x

def count(n,t):
    return sum(sum(gcd(k,j)==1 for k in range(1,j))//2
               for j in range(3,2*t+2,2) if n%j)

@lru_cache(None)
def upper(n,t):
    assert n%2 and n>=3 and 0<=t<=n//2
    m=n//2
    s=[gcd(2*i+1,n)//2 for i in range(n)]
    dim=sum(max(0,h-t) for h in s[:m])
    if not dim or not t:return dim
    if count(n,t)>=m and all(min(s[i],s[i+1])<=t for i in range(0,n-1,2)):return 0
    Q=path(m)
    basis=[]
    for i in range(m):
        if s[i]<=t:continue
        g=path(s[i])
        B,r=divide(path(i),g)
        assert r==0
        v=divide(multiply(B,path(n-1-i)),Q)[1]
        for _ in range(s[i]-t):
            basis.append(v)
            v=divide(v<<1,Q)[1]
    assert len(basis)==dim
    piv={}
    for i,h in enumerate(s):
        if h>=t:continue
        b,r=divide(path(i),path(h))
        assert not r
        u=inverse(divide(b,Q)[1],Q)
        w=[divide(multiply(u,v),Q)[1] for v in basis]
        for j in range(t-h):
            z=sum((v>>(m-1))<<k for k,v in enumerate(w))
            while z and z.bit_length() in piv:z^=piv[z.bit_length()]
            if z:piv[z.bit_length()]=z
            if len(piv)==dim:return 0
            w=[divide(v<<1,Q)[1] for v in w]
    return dim-len(piv)

def prefix(n):
    return n+1-next(t for t in range(n//2+1) if upper(n,t)==0)

def verify():
    # Compare with the complete fast lattice, using host columns modulo 8.
    for n in [9,15,21,25,27]:
        C,Y,P,mod=raw(n)
        rows=[]
        for j in range(n):
            rows.append(Y@P%8)
            P=C@P%8
        for t in range(3):
            A=np.vstack(rows[:n-t])
            deficit=(n-1)*(n-t)-len(smith(A,8))
            assert 0<=deficit<=upper(n,t)
        print(n,prefix(n),[upper(n,t) for t in range(3)],flush=True)
    for n in range(3,130,2):
        m=n//2
        q=1
        for t in range(1,m+1):
            v=path(t)
            a,b=q,v
            while b:a,b=b,divide(a,b)[1]
            q=multiply(q,divide(v,a)[0])
            a,b=q,path(m)
            while b:a,b=b,divide(a,b)[1]
            assert q.bit_length()-a.bit_length()==count(n,t)
    print('Reciprocal tests, root counts and independent host bounds passed')
if __name__=='__main__':verify()
