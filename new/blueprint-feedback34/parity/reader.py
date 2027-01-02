"""Adaptive one-lie parity interrogation of an ordinary unsigned rank, LSB first."""
from functools import lru_cache

def width(n,full=False):
    assert n >= 1
    k=(n-1).bit_length()
    u=(1<<k) if full else n
    m=k
    while u*(m+1)>1<<m:m+=1
    return m

def previous(i,d,t):
    """t[h] is maximum number of large spent sectors for clean offset h."""
    out=[]
    for h in range(2):
        a,b=(d+h+1)//2,(d+h)//2
        R,S=t[a]-b,t[b]-a
        if min(R,S)<0:z=-1
        elif d:z=max(-1,min(i,R,S,R+S-i))
        else:z=min(i,R+S)
        out.append(z)
    return tuple(out)

def terminal(k,m):
    r=m-k
    return tuple(max(-1,min(k,(1<<r)-(r+1)*h)) for h in range(2))

def fits(n,m):
    assert n>0
    if m<0 or n*(m+1)>1<<m:return False
    k=(n-1).bit_length()
    t=terminal(k,m)
    for i in reversed(range(k)):
        if t[1]>=i+1:return True
        if t[0]<0:return False
        if t[1]<0:return n%(1<<(i+1))==0
        t=previous(i,(n>>i)&1,t)
    return t[0]>=0

def minimum(n):
    m=width(n)
    return m if fits(n,m) else m+1

def capacity(m):
    assert m>=0
    a,b=1,(1<<m)//(m+1)
    while a<b:
        w=(a+b+1)//2
        if fits(w,m):a=w
        else:b=w-1
    return a

@lru_cache(maxsize=128)
def plan(n,m):
    assert n>0
    if m<0 or n*(m+1)>1<<m:return None
    k=(n-1).bit_length()
    t=[None]*(k+1)
    t[k]=terminal(k,m)
    for i in reversed(range(k)):
        t[i]=previous(i,(n>>i)&1,t[i+1])
    return tuple(t) if t[0][0]>=0 else None

def run(n,m,ask):
    """ask(mask,offset) supplies the actual, potentially faulty, response.
    Return rank and 0 for no fault, 1..m for its position. Refuse outside support.
    """
    t=plan(n,m)
    if t is None:raise ValueError('Infeasible affine width')
    k=len(t)-1
    differences=[]
    low=[0]
    def query(mask,I):
        off=0
        for j in I:
            u,v=differences[j]
            mask^=u
            off^=v
        y=ask(mask,off)
        assert y in (0,1)
        return y,(mask,off^y)
    for i in range(k):
        Q=n>>i
        d=Q&1
        rem=n% (1<<i)
        h=int(low[0]<rem)
        alpha,beta=(d+h+1)//2,(d+h)//2
        R,S=t[i+1][alpha]-beta,t[i+1][beta]-alpha
        large=[int(w<rem) for w in low[1:]]
        L=sum(large)
        assert L<=t[i][h]
        odd=[j for j,x in enumerate(large) if x!=d]
        z=min(len(odd),R-d*L)
        assert z>=0 and len(odd)-z+d*L<=S
        flip=set(odd[z:])
        y,form=query(1<<i,flip)
        differences.append(form)
        low=[u+((y^int(j-1 in flip))<<i) for j,u in enumerate(low)]+[low[0]+((1-y)<<i)]
    r=m-k
    clean=low[0]<n
    chosen={}
    nextlabel=0
    for j,x in enumerate(low[1:]):
        if x<n:
            while clean and nextlabel.bit_count()<2:
                nextlabel+=1
            assert nextlabel<1<<r
            chosen[nextlabel]=j+1
            nextlabel+=1
    reply=0
    for i in range(r):
        y,_=query(0,[j-1 for u,j in chosen.items() if (u>>i)&1])
        reply+=y<<i
    if clean and reply.bit_count()<2:
        return low[0],(0 if reply==0 else k+reply.bit_length())
    if reply not in chosen:raise ValueError('Transcript outside support')
    j=chosen[reply]
    return low[j],j

def encode(n,m,x,e):
    assert 0<=x<n and 0<=e<=m
    i,w=0,0
    def ask(u,b):
        nonlocal i,w
        v=((u&x).bit_count()&1)^b^int(e==i+1)
        w+=v<<i
        i+=1
        return v
    assert run(n,m,ask)==(x,e) and i==m
    return w

def decode(n,m,w):
    assert 0<=w<1<<m
    i=0
    def ask(u,b):
        nonlocal i
        i+=1
        return (w>>(i-1))&1
    return run(n,m,ask)
