"""Direct marker counts, stopping prices and adversarial overlap paths."""
from math import isqrt,comb
from functools import cache
import json
from late import bill

@cache
def opening(n):
    width=next(t for t in range(2*isqrt(n-1),2*isqrt(n-1)+4) if (t//2)*((t+1)//2)>=n-1)
    length=len(range(0,n-width-3,2))
    count=n+1+n+3+4
    for i in range(1,length):
        v=n-2*i+1
        masks=comb(n+1,2)*sum(comb(v,t) for t in range(4))
        count+=5+(masks>1<<(v-4))
    return length,count

@cache
def tail(n):
    if n<10:return 1+sum(2*t+5 for t in range(1,n+1))
    length,cost=opening(n)
    return cost+tail(n-length)

def parameters(n,s):
    h=(64*n*n).bit_length()
    r=isqrt(min(n,2*s)-1)+1
    return h,3*r+h+5,5*r+h+12

def direct(n):
    price=tail(n)
    if n<10:return price
    l,spent=opening(n)
    s=n-l
    while True:
        h,c,d=parameters(n,s)
        j=len(range(d,s+1,2))
        if not j:break
        cap=s+j+h-(min(h,n-2*l) if s==n-l else 0)
        assert cap<=min(2*s,n-j)
        spent+=cap+5*j+3
        s-=j
        price=min(price,spent+tail(s))
    return price

def lower(n,s):
    h,C,D=parameters(n,s)
    m=w=s
    c=max(h,2*s-n)
    if w<D:return 0
    j=0
    while w>=D:
        if c>=C:c-=2
        else:
            assert h<=c<C
            m+=1
        w-=2
        j+=1
        assert max(0,m+w-n)<=c<=min(m,w)
        assert m+max(0,s-n//2)>=s+j+max(0,s-j-n//2)
    return j

if __name__=='__main__':
    sizes=list(range(1,2501))+[5000,10**4,10**5,10**6]
    for n in sizes:assert direct(n)==bill(n)['observations']
    checks=sum(lower(n,s) for n in [300,500,750,1000,1250,2500] for s in range(1,n))
    print(json.dumps(dict(direct=len(sizes),prefixes=checks)))
