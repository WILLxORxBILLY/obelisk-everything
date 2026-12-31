"""Paired scalar experiments. Minus the known chart bit, each request reads s^t B t."""
import itertools,json
from pathlib import Path
from hierarchy import *
from finite import cube

def fromB(B):
    d=len(B);E=axes(2*d+2);F=E[:]
    for j,b in enumerate(B):
        for i in bits(b):
            if i<=j:continue
            h=i
            for p in (0,1):
                F[2*j+p]^=3<<(2*h)
                F[2*h+p]^=3<<(2*j)
    for j,b in enumerate(B):
        if b.bit_count()%2:
            for p in (0,1):
                F[2*j+p]^=3<<(2*d)
                F[2*d+p]^=3<<(2*j)
    return F
def symmetric(d,v):
    a=[0]*d
    for k,(i,j) in enumerate(itertools.combinations_with_replacement(range(d),2)):
        if v>>k&1:a[i]|=1<<j;a[j]|=1<<i
    return a
def request(d,s,t):
    def even(w):return sum(1<<(2*i) for i in bits(w))
    return even((2<<d)-1),3*even(s),even(t)
def bit(d,s,t,ask):
    x,y,z=request(d,s,t)
    return ask(x,y,z)^dot(x&y,z)
def recover(d,T,ask):
    if T==0:return clean(d,ask)
    a=axis(d);p=a.N*a.N*(2*ceil(T+1,a.stop**2)-1)
    b=batch([axes(d),axes(d)],lambda s,t:bit(d,s,t,ask),lambda w,_:w,p)
    return fromB([pack(b[j*d:j*d+d]) for j in range(d)])
def clean(d,ask):
    B=[]
    for i in range(d):B.append(pack(bit(d,1<<i,1<<j,ask) if i<=j else B[j]>>i&1 for j in range(d)))
    return fromB(B)
def test():
    out=[]
    for d in range(2,6):
        n=2**d;k=d*(d+1)//2
        D=3*n*n//2;length=(n-1)*(5*n-4)
        lo=length
        for v in range(1,1<<k):
            B=symmetric(d,v)
            h=len(extend(B));b=int(any((w>>i)&1 for i,w in enumerate(B)))
            q=4*(n-(n>>h))*(n//2)+n*b*(n//2)
            lo=min(lo,q)
            if d<=3 or v<=16:
                F=fromB(B)
                ask=lambda *p:cube(F,*p)
                assert clean(d,ask)==F
                assert q==sum((n+4 if s==t else 4)*bit(d,s,t,ask) for s in range(1,n) for t in range(1,n))
        assert lo==D
        T=3;calls=[]
        F=fromB(symmetric(d,(1<<k)-3))
        def hit(*q):
            calls.append(q)
            return cube(F,*q)^(len(calls) in (1,3,4))
        assert recover(d,T,hit)==F
        out.append([d,k,length,D,len(calls)])
    Path('data/paired.json').write_text(json.dumps(out)+'\n')
    print('paired d,k,n,D,coded',out)
if __name__=='__main__':test()
