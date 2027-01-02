"""Finite local proof and direct polynomial checks for TRIPLE.md."""
from transfer import path, rem, div, mul, times, inverse, defect
from math import gcd

def jet(f,k):
    # Substitute 1+t into a binary polynomial, modulo t^k.
    r=0
    for j in range(f.bit_length()-1,-1,-1):
        r=((r<<1)^r^((f>>j)&1))&((1<<k)-1)
    return r

def check(p,full=True):
    s=p//2
    g,h=path(s),path(s-1)
    H=(mul(g,g)<<1)^1
    out=[]
    for R in range(1,8):
        # V is computed in X, using (X+1)^3 = X^3+X^2+X+1.
        V=times(h<<1,mul(R,inverse(g,15)),15)
        if V>>2!=R>>2:continue
        numer=mul(h<<1,R)^mul(g,V)
        assert not rem(numer,15)
        u=div(numer,15)
        assert u.bit_length()<=s-1
        if jet(u,1)!=jet(R,1):continue
        tests=[]
        for j in ([1,-2] if p%3==2 else [-1,2]):
            N=mul(u<<1,path(s-j))
            a=2*abs(j)
            test=jet(u,1)^(times(jet(N,a+1),inverse(jet(H,a+2)>>1,1<<(a+1)),1<<(a+1))>>a)
            if full:
                # Independently take the top coefficient in the unreduced test.
                assert test==times(inverse(rem(path(s+j),H),H),u,H)>>(p-1)
            tests.append(test)
        assert any(tests)
        out.append((R,V,*tests))
    return out

def paired(p):
    # Check the paired sum on the whole primitive layer by polynomial operations.
    s=p//2
    n=3*p;K=n-1
    g=path(s);H=(mul(g,g)<<1)^1
    M=path(n//2)
    assert M==mul(g,H)
    W=div(H,3)
    a,b=(s^1),((K-s)^1)
    assert sorted(gcd(2*i+1,n) for i in (a,b))==[1,3]
    assert rem(path(a),g)==rem(path(b),g)==path(s-1)
    assert inverse(rem(path(a),W),W)^inverse(rem(path(b),W),W)==times(g<<2,inverse(5,W),W)
    # Every functional u at the p row. The pole gives R(1)=u(1).
    for j in range(s-1):
        u=1<<j
        z=0
        for i in (a,b):
            k=path(gcd(2*i+1,n)//2)
            # sum_x u(x) / (H'(x) B_i(x) (x+lambda)) at roots lambda of g
            B=div(path(i),k)
            v=times(u,inverse(rem(B,H),H),H)
            z^=times(v,inverse(rem(mul(k,H),g),g),g)
        R=times(z,15,g)
        if s>=3:
            assert R.bit_length()<=3 and jet(R,1)==jet(u,1)

if __name__=='__main__':
    for i in range(2):assert jet(path(i),8)==jet(path(i+24),8)
    for p in range(5,53,2):
        if p%3:
            out=check(p)
            assert out==check(p+48)
            print(p,out)
    for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59):
        paired(p)
    for n in (15,21,33,39,51,57,75,147):
        assert not defect(n,1)
    print('Two neighbor tests, paired identities and longer windows passed')
    for n in (35,55,65,77,85,91,119,143):
        assert not defect(n,1)
    assert not defect(55)
    print('Semiprime windows passed')
