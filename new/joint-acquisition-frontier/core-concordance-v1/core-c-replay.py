import numpy as np
from itertools import permutations
from random import Random
from fractions import Fraction as F
rng=Random(20270102)
def independent(vs):
    piv={}
    for x in vs:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
        else:return False
    return True
def add(vs):
    x=0
    for v in vs:x^=v
    return x
exact=0
for n in range(2,5):
    for B in permutations(range(1,1<<n),n):
        if not independent(B):continue
        for m in range(1,1<<n):
            hit=[B[i] for i in range(n) if m>>i&1]; x=add(hit)
            assert (x in B)==(len(hit)==1)
            if len(hit)==1:assert hit==[x]
            else:assert x not in hit
            exact+=1

def table(m,poly):
    Q=1<<m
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

checks=0
for n,m,poly in [(8,7,0x83),(12,7,0x83),(16,8,0x11b)]:
    Q=1<<m;w=(4*n).bit_length();mask=(1<<w)-1;d=(n-1)//m
    assert Q>4*n*max(d,1) and 2**w>4*n and w<=m
    T=table(m,poly)
    for _ in range(30):
        B=[]
        while len(B)<n:
            v=rng.randrange(1,1<<n)
            if independent(B+[v]):B.append(v)
        for _ in range(5):
            S=rng.sample(B,rng.randrange(2,n+1));x=add(S)
            def pe(v):
                y=np.zeros(Q,dtype=np.int32)
                for j in reversed(range(d+1)):
                    y=T[y,np.arange(Q)] ^ ((v>>(m*j))&(Q-1))
                return y
            any_coll=np.zeros((Q,Q),dtype=bool)
            for v in S:
                p=pe(x^v)
                coll=(T[p,:]&mask)==0
                assert np.count_nonzero(coll)<=d*Q+(Q*Q)//(2**w)
                any_coll|=coll
            assert np.count_nonzero(any_coll)<Q*Q
            checks+=1
for n in range(4,81):
    for w in range(1,n-1):
        L=n-w-1
        # exact lower bound for conditional kernel hit, before every selected prefix.
        for k in range(L):
            assert F((1<<(n-w))-(1<<(k+1)),1<<n)>=F(1,1<<(w+1))
print('basis-support cases',exact,'hashed false candidates',checks,'prefix bound all n=4..80')
