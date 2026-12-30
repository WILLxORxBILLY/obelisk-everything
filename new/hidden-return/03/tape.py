"""A closed permutation bank for a whole released pulse transcript."""
from math import comb,ceil
from itertools import product
from recovery import F,write
def bound(n,q,e):
    count=0;mass=F(0)
    for j in range(n+1):
        p=(1-q)**(n-j)*q**j
        if mass+comb(n,j)*p>=1-e:
            return count+ceil((1-e-mass)/p)
        count+=comb(n,j);mass+=comb(n,j)*p
    raise ValueError
def shift(b):return b[1:]+b[:1]
def bank(n,q,e):
    words=sorted(product(range(2),repeat=n),key=lambda b:(sum(b),b))
    B=set();mass=F(0)
    for b in words:
        if mass>=1-e:break
        if b in B:continue
        while b not in B:
            B.add(b);mass+=q**sum(b)*(1-q)**(n-sum(b));b=shift(b)
    return B,mass
def step(s,a):
    u,v,k,b=s
    return v,u^v,k^(a*u)^b[0],shift(b)
def test(B,n):
    states=set(product(range(2),range(2),range(2),B))
    for a in range(2):
        assert {step(s,a) for s in states}==states
    # Feedback example, pulse exactly on a recorded 1. Causal decoding
    # must recover the complete tape on each point, after n transitions.
    for s in states:
        x=s
        reads=[s[2]]
        for _ in range(n):
            x=step(x,reads[-1]);reads.append(x[2])
        u,v=s[:2]
        for i in range(n):
            assert s[-1][i]==reads[i+1]^reads[i]^(u*reads[i])
            u,v=v,u^v
        assert x[-1]==s[-1]
def run():
    rows=[]
    for q,e,n in product(map(F,['0','1/588','1/8','1/4','1/3','1/2']),map(F,['0','1/10','1/4']),[*range(13),24,60,120,240]):
        M=bound(n,q,e)
        lo=2*M+int(not e and n>0 and 0<q<F(1,2))
        hi=8*min(2**n,M+max(0,n-1))
        count=mass=''
        if n<=12:
            B,mass=bank(n,q,e)
            count=len(B)
            assert M<=count<=M+max(0,n-1) and 1-e<=mass<=1
            assert set(map(shift,B))==B
            if n and n<=7:test(B,n)
            hi=8*count
        if not n:hi=lo=2
        if not e and q==F(1,2):hi=lo=2**(n+1)
        if not e and q==0:hi=lo=min(8,2**(n+1))
        rows.append(dict(q=q,epsilon=e,n=n,M=M,bank=count,mass=mass,lower=lo,upper=hi))
    write('tapes',rows)
    print('306 exact transcript bounds, rotation banks to n=12, both permutations and causal feedback to n=7')
if __name__=='__main__':run()
