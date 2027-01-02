"""Polynomial center map on a prime-power tower. See LAYERS.md."""
from math import gcd
from transfer import path, div, rem, mul, times, inverse, solve, square

def apply(cols,v):
    z=0
    while v:
        z^=cols[(v&-v).bit_length()-1]
        v&=v-1
    return z

def center(n):
    m=n//2
    M=path(m)
    cols=[0]*m
    for i in range(m):
        s=gcd(2*i+1,n)//2
        if not s:continue
        g=path(s)
        B=div(path(i),g)
        D=mul(path(i-1),path(i+1))
        W=mul(path(i),path(i))
        E=times(B<<1,inverse(D,M),M)^div(M,g)
        assert not rem(E,g)
        F=[times(E,rem(path(s-1)<<(j+1),g),M) for j in range(s)]
        # Compare at shared nodes too. Generate the full paired transfer term
        # directly, with the actual two matched neighbors.
        for j in range(s):
            z=0
            for a in (i,n-1-i):
                for b,v in ((a,1<<j),(a^1,rem(2<<j,g))):
                    H=div(path(b),g) if a==b else path(b)
                    z^=times(div(mul(H,v),g),inverse(rem(H,M),M),M)
            assert z==F[j]
        for j in range(m):
            cols[j]^=apply(F,rem(div(W<<j,M),g))
    return cols

def compare_square(p):
    # Reverse the order of the two maps in LAYERS (1). Work modulo the
    # original M of degree (p*p-1)/2 without taking the fiber trace.
    s=p//2
    M=path(p*p//2)
    g=path(s)
    idx=range(s,p*p//2,p)
    W=[mul(path(i),path(i)) for i in idx]
    cols=[]
    for i in idx:
        B=div(path(i),g)
        D=mul(path(i-1),path(i+1))
        E=times(B<<1,inverse(D,M),M)^div(M,g)
        for j in range(s):
            F=times(E,rem(path(s-1)<<(j+1),g),M)
            cols.append(sum(rem(div(mul(F,v),M),g)<<(s*k)
                            for k,v in enumerate(W)))
    assert cols==square(p,columns=True)

def test(p,a):
    C=[0]*(p//2)
    M=path(p//2)
    prev=0
    for i in range(2,a+1):
        n=p**i
        D=center(n)
        # All inputs, including those vanishing at every lower node.
        assert all(rem(v,M)==apply(C,rem(1<<k,M)) for k,v in enumerate(D))
        full=[v^(1<<j) for j,v in enumerate(D)]
        block=[]
        for j in range(len(D)-len(C)):
            z=apply(full,M<<j)
            assert not rem(z,M)
            block.append(div(z,M))
        local=len(solve(block))
        eta=len(solve(full))
        assert max(local,prev)<=eta<=local+prev
        if i==2:assert eta==square(p)
        print(p,i,n,'layer',local,'total',eta,flush=True)
        C,M,prev=D,path(n//2),eta

if __name__=='__main__':
    for p in (3,5,7,11,13,17,19,23,29,31,37):compare_square(p)
    print('Every prime-square column agrees through 37²')
    for p,a in [(3,5),(5,3),(7,3),(11,2),(13,2)]:test(p,a)
