"""Necessary all-point test for arbitrary triangular operand masks.
Bit j in a paid mask means gate j, zero-based. Bit h of a subspace bitmap
represents the ENTIRE paid mask h. Bit w in an orientation bitmap means
the selected corner at gate j is (w >> (2*j)) & 3. At actual operands u,v
this index equals (1 XOR v)+2(1 XOR u) in the uv, u(v+1), (u+1)v, (u+1)(v+1) order.
"""
from itertools import combinations
from functools import lru_cache

def indices(U):
    while U:
        b=U&-U
        yield b.bit_length()-1
        U^=b

@lru_cache(65536)
def adjoin(U,x):
    if (U>>x)&1:return U
    return U|sum(1<<(a^x) for a in indices(U))

def table(G):
    return [[e,e^a,e^b,e^a^b]for i,(a,b)in enumerate(G)for e in [1<<i]]

@lru_cache(None)
def facebits(n):
    N=1<<(2*n)
    return [[sum(1<<w for w in range(N)if (w>>(2*i))&3==j)
         for j in range(4)]for i in range(n)]

def survivors(G,z,q,budget=4):
    n=len(G)
    assert all(0<=a<1<<i and 0<=b<1<<i for i,(a,b) in enumerate(G))
    N=1<<(2*n)
    allrows=(1<<N)-1
    s=adjoin(1,z)
    assert q and q!=z
    prev={s:allrows}
    bad=0
    face=table(G)
    chosen=facebits(n)
    for _ in range(budget):
        now={}
        def reach(v,p):
            nonlocal bad
            if not p or v==u:return
            if v>>q&1:bad|=p
            else:now[v]=now.get(v,0)|p
        for u,r in prev.items():
            r&=~bad
            if r==0:continue
            for C,W in zip(face,chosen):
                # If C[j] is already affine, fixing it to 1 forces all 4.
                for j,c in enumerate(C):
                    if u>>c&1:
                        V=u
                        for a in C:V=adjoin(V,a)
                        reach(V,r&W[j])
                # Fixing two equal affine-difference corners to agree.
                for j,k in combinations(range(4),2):
                    if u>>(C[j]^C[k])&1:
                        reach(adjoin(u,C[j]),r&~(W[j]|W[k]))
        prev=now
    return allrows^bad

def allsurvive(G,z,budget=4):
    n=len(G)
    assert all(0<=a<1<<i and 0<=b<1<<i for i,(a,b) in enumerate(G))
    N=1<<(2*n)
    allrows=(1<<N)-1
    s=adjoin(1,z)
    prev={s:allrows}
    bad=[0]*(1<<n)
    face=table(G)
    chosen=facebits(n)
    for _ in range(budget):
        now={}
        def reach(v,p):
            nonlocal bad
            if not p or v==u:return
            now[v]=now.get(v,0)|p
        for u,r in prev.items():
            if r==0:continue
            for C,W in zip(face,chosen):
                # If C[j] is already affine, fixing it to 1 forces all 4.
                for j,c in enumerate(C):
                    if u>>c&1:
                        V=u
                        for a in C:V=adjoin(V,a)
                        reach(V,r&W[j])
                # Fixing two equal affine-difference corners to agree.
                for j,k in combinations(range(4),2):
                    if u>>(C[j]^C[k])&1:
                        reach(adjoin(u,C[j]),r&~(W[j]|W[k]))
        for mask,P in now.items():
            for gate in indices(mask):bad[gate]|=P
        prev=now
    return [allrows^w for w in bad]
