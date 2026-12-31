"""Against one integer budget T across the entire attempt. All queries are scalar."""
from math import isqrt,ceil,prod
from random import Random
from source.codes import axis,batch
from split import *
def distance(d):
    c=axis(d)
    return c.k*min(v.bit_count() for v in c.words[1:])
def zig(v,b):
    # Direct sum of fixed-point-free automorphisms of 2- and 3-bit blocks.
    if b==1:return v
    y=0
    if b%2:
        a,c,d=v&1,v>>1&1,v>>2&1
        y=d|((a^d)<<1)|(c<<2)
    for i in range(3*(b%2),b,2):
        a,c=v>>i&1,v>>(i+1)&1
        y|=(c|((a^c)<<1))<<i
    return y
def side(r):return 1<<((r-1).bit_length()+1>>1)
def grids(F):
    d=side(len(F));b=d.bit_length()-1
    for mode in range(1+(d>=4)):
        X=[0]*d;Y=X.copy()
        for k,v in enumerate(F):
            a,c=divmod(k,d)
            if mode:a,c=a^c,a^zig(c,b)
            X[a]^=v;Y[c]^=v
        yield X,Y
def enc(U):return [embed(U,w) for w in axis(len(U)).rows]
def grid_price(r,T):
    n=side(r)
    return ceildiv(2*T+1,distance(n)**2*distance(r))
def check_frame(F,T,ask):
    r=len(F);Z=enc(F);rep=grid_price(r,T)
    mismatches=0
    for X,Y in grids(F):
        questions=[];expected=[]
        for x in enc(X):
            for y in enc(Y):
                a=coord(F,x)&coord(F,y)
                for z in Z:
                    questions.extend([(x,y,z)]*rep)
                    expected.extend([dot(z,embed(F,a))]*rep)
        mismatches+=sum(x^y for x,y in zip(ask('guard',questions),expected,strict=True))
    return mismatches<=T
def ceildiv(x,y):return (x+y-1)//y
def scale(r,T):return 1+T//(8*r*r)
def allowance(r,T):
    q=scale(r,T)
    loss=[ceildiv(2*T,(2*q-1)*distance(r))]
    for k,s,_ in schedule(r):
        if k=='split':loss.append(ceildiv(T*s,q*axis(s).stop*axis(r).stop))
    return r+max(loss)
def schedule(r):
    t=max(3,1+isqrt(r-1));s=r;out=[]
    while s>t:
        k=7*s//8
        out.append(('split',s,k))
        s=k
    while s<r:
        out.append(('hold',s,t));s=min(r,2*s)
    out.append(('finish',r,t))
    return out
def confirm(r,s,T,W,ask,rng):
    # Validate a whole partition in 16s products, one encoded reader axis.
    Z=enc(axes(r));d=distance(r);rep=2*scale(r,T)-1
    if s==r:rep=max(rep,ceildiv(2*T+1,r*d))
    R=[];expected=[]
    for _ in range(16*s):
        A=[v for B in W if rng.getrandbits(1) for v in B]
        x=total(A);y=rng.getrandbits(r);p=embed(A,coord(A,y))
        for z in Z:
            R.extend([(x,y,z)]*rep);expected.extend([dot(p,z)]*rep)
    wrong=sum(a^b for a,b in zip(ask('prefix',R),expected,strict=True))
    return 2*wrong<s*d*rep
def getbox(r,s,T,L,ask,kind):
    # Last axis is the reader. Product caching therefore needs only O(s) signals.
    N=prod(axis(len(U)).N for U in L)
    h=prod(axis(len(U)).stop for U in L)
    rep=2*(ceildiv(T+1,h) if kind=="finish" else scale(r,T))-1
    class Bus:
        def many(self,trips):
            if len(L)==2:trips=[(self.selector,y,z) for y,z in trips]
            return ask(kind,trips)
    bus=Bus()
    if kind=='split':
        bus.selector=L.pop(0)[0]
    return batch(L,bus,lambda a,_:a,N*rep)
def refine(U,P):
    n=len(U)
    check(len(P)==n)
    check(all(dot(x,y)==dot(P[j],U[i]) for i,x in enumerate(P) for j,y in enumerate(U)))
    A=orth(P);B=orth([v^p for v,p in zip(U,P)])
    check(len(A)+len(B)==n and all(not dot(a,b) for a in A for b in B))
    check(all(embed(A,coord(A,y))==p for p,y in zip(P,U)))
    return [a for a in (A,B) if a]
def body(r,s,T,W,kind,k,ask,rng):
    E=sum(W,[]);t=s if kind=='split' else k
    Y=[total(U[j] for U in W if j<len(U)) for j in range(t)]
    X=([total(embed(U,rng.randrange(1,(1<<len(U))-1)) for U in W if len(U)>1)]
       if kind=='split' else Y)
    data=getbox(r,s,T,[X,Y,E],ask,kind)
    P=[];start=0
    for U in W:
        pieces=[U]
        for i,x in enumerate(X):
            V=[]
            for j in range(len(U)):
                p=(i*t+j)*r+start
                V.append(embed(U,pack(data[p:p+len(U)])))
            check(total(V)==embed(U,coord(U,x)))
            pieces=[b for A in pieces for b in refine(A,[embed(V,coord(U,y)) for y in A])]
        P.extend(pieces);start+=len(U)
    if kind=='finish':check(all(len(A)==1 for A in P))
    return P
def acquire(r,T,ask,rng,trace):
    """ask(kind, triples) returns only the requested bits. Failure = no installation."""
    if r<=3:return axes(r)
    stages=schedule(r);budget=80*allowance(r,T)
    stack=[[axes(r)]];clock=0
    while True:
        depth=len(stack)-1;W=stack[-1];kind,s,k=stages[depth]
        if clock+s>budget:return None
        clock+=s
        log=dict(i=depth,weight=s,kind=kind,cells=list(map(len,W)),clock=clock)
        trace.append(log)
        if depth and not confirm(r,s,T,W,ask,rng):
            stack.pop();log['move']='pop';continue
        if kind=='hold':
            stack.append(W);log['move']='hold';continue
        try:
            V=body(r,s,T,W,kind,k,ask,rng)
        except ValueError:
            log['move']='inconsistent'
            if kind=='finish':return None
            continue
        if kind=='finish':
            F=sorted(sum(V,[]))
            ok=check_frame(F,T,ask)
            log['move']='verified' if ok else 'guard failed'
            return F if ok else None
        if max(map(len,V))>k:
            log['move']='unbalanced';continue
        stack.append(V);log['move']='advance'
