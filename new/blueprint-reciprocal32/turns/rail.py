"""Universal reversible commands over four original roots, and closed carrier synthesis."""
from itertools import product
from functools import lru_cache
from collections import deque
from live import GRAM,path,pair,turn,gate

@lru_cache(None)
def toffoli(chain):
    """Uniform bidirectional search. Stage columns are the eight input cases."""
    roots=tuple(1<<i for i in sorted(path()))
    domain=list(product((1,2),repeat=3))
    x,y,z=map(bytes,zip(*domain))
    target=bytes(c^3 if a==b==2 else c for a,b,c in domain)
    if chain:
        steps=tuple((x,t) for t in (1,2) for x in (t-1,-1,-2,-3,-6))
    else:
        steps=tuple((x,2) for x in (0,1,-1,-2,-3,-6))
    assert roots==(1,2,4,32)
    T=tuple(bytes(turn(i,j) for j in range(256)) for i in range(64))
    @lru_cache(None)
    def hit(a,b):
        return bytes(T[i][j] for i,j in zip(a,b))
    def apply(s,act,t):
        v=s[t-1]
        z=v.translate(T[1<<(-1-act)]) if act<0 else hit(x if act==0 else s[0],v)
        return (z,s[1]) if t==1 else (s[0],z)
    src=(y,z);dst=(y,target)
    q,r=[src],[dst];f,h={src:b''},{dst:b''}
    levels=[]
    for k in range(16):
        nxt=[]
        for s in q:
            for i,(a,b) in enumerate(steps):
                v=apply(s,a,b)
                if v in f:continue
                f[v]=f[s]+bytes([i]);nxt.append(v)
                if v in h:
                    indices=f[v]+h[v][::-1]
                    if k%2:indices=indices[::-1]
                    cmd=tuple(steps[j] for j in indices)
                    w=src
                    for act,t in cmd:w=apply(w,act,t)
                    assert w==dst
                    return cmd,tuple(levels)
        levels.append(len(nxt));q,r,f,h=r,nxt,h,f
    raise ValueError('target unavailable')
def predicate(x,y,z,chain=False):
    assert len(set((x,y,z)))==3 and min(x,y,z)>=0
    V=(x,y,z)
    return [(a if a<0 else V[a],V[t]) for a,t in toffoli(chain)[0]]
def move(vertices):
    """Remote CNOT along a simple directed path."""
    v=vertices;d=len(v)-1
    assert d>=1 and len(set(v))==len(v)
    seq=[0] if d==1 else [*range(d),*reversed(range(d-1)),*range(1,d),*reversed(range(1,d-1))]
    return [q for i in seq for q in gate('CNOT',v[i+1],v[i])]
def circuit(graph,x,y,z):
    """Toffoli on an arbitrary strongly connected directed graph of bit roles."""
    @lru_cache(None)
    def route(i,j):
        seen={i};todo=deque([(i,)])
        while todo:
            p=todo.popleft()
            if p[-1]==j:return move(p)
            for v in graph[p[-1]]:
                if v not in seen:seen.add(v);todo.append((*p,v))
        raise ValueError('disconnected')
    place=next((i,j,k) for i in range(len(graph)) for j in graph[i] for k in graph[j] if len({i,j,k})==3)
    # Map logical requests onto the selected directed path.
    swaps=[];positions=list(range(len(graph)))
    for key,dst in zip((x,y,z),place):
        src=positions.index(key)
        if src==dst:continue
        swaps+=route(src,dst)+route(dst,src)+route(src,dst)
        positions[src],positions[dst]=positions[dst],positions[src]
    return swaps+predicate(*place,chain=True)+swaps[::-1]

def complement(z):return gate('NOT',z)
def add(x,z):return gate('CNOT',z,x)
def many(C,t,p):
    """Toggle t on a product of controls using dirty p. All roles are restored except t."""
    assert len({*C,t,p})==len(C)+2
    if not C:return complement(t)
    if len(C)==1:return add(C[0],t)
    if len(C)==2:return predicate(*C,t)
    j=(len(C)+1)//2
    a=many(C[:j],p,t)
    b=many([p]+C[j:],t,C[0])
    return (a+b)*2
def doubled(n,x,y,u):
    """Swap x with y and u with its parallel partner, fixing all other words."""
    d=x^y;v=u^d
    assert len({x,y,u,v})==4 and min(x,y,u,v)>=0 and max(x,y,u,v)<1<<n
    w=[]
    for j in range(n):
        if u>>j&1:w+=complement(j)
    h=x^u
    i=(d&-d).bit_length()-1
    for j in range(n):
        if i!=j and d>>j&1:
            w+=add(i,j);h^=((h>>i)&1)<<j
    # The second direction only needs to be independent modulo e_i.
    h&=~(1<<i)
    p=(h&-h).bit_length()-1
    C=[j for j in range(n) if j!=i and j!=p]
    for j in C:
        if h>>j&1:w+=add(p,j)
        w+=complement(j)
    return w+many(C,i,p)+w[::-1]

def cycles(P):
    assert sorted(P)==list(range(len(P)))
    seen=set()
    for j in range(len(P)):
        if j in seen:continue
        i=j
        while i not in seen:
            seen.add(i)
            if i!=j:yield j,i
            i=P[i]
def generic(P):
    """Arbitrary permutation with two nonzero limbs; reservations are not logical states."""
    n=2
    while ((1<<(n//2))-1)*((1<<(n-n//2))-1)<len(P):n+=1
    a=(1<<(n//2))-1
    slots=[k for k in range(1<<n) if k&a and k&~a][:len(P)]
    return n,slots,[m for i,j in cycles(P) for m in doubled(n,slots[i],slots[j],(slots[i]^slots[j])&a)]
def layout(P):
    """11-bit layout preserving the low 3 request bits on 231 keys."""
    D=set(range(16))|set(range(16,160,16))
    keys=[k for k in range(256) if k not in D]
    H={a^b for a in D for b in D}
    edges=[set() for k in keys]
    for x,y in enumerate(P):
        if x!=y:
            edges[x>>3].add(y>>3);edges[y>>3].add(x>>3)
    def bad(i):
        return sum((keys[i]^keys[j]) not in H for j in edges[i])
    def improve():
        for i in range(len(keys)):
            if not bad(i):continue
            for k in range(len(keys)):
                v=bad(i)+bad(k)
                keys[i],keys[k]=keys[k],keys[i]
                if bad(i)+bad(k)<v:return True
                keys[i],keys[k]=keys[k],keys[i]
        return False
    repairs=0
    first=sum(map(bad,range(len(keys))))//2
    while improve():repairs+=1
    last=sum(map(bad,range(len(keys))))//2
    return [8*k+r for k in keys for r in range(8)],D,(first,repairs,last)
def compact(P):
    slots,D,ledger=layout(P)
    assert len(P)==len(slots)==1848
    def partner(x,y):
        return next((8*u for u in sorted(D) if (u^((x^y)>>3)) in D),None)
    w=[];hits=0
    for a,b in cycles(P):
        x=slots[a];y=slots[b]
        u=partner(x,y)
        if u is None:
            z=next(t for t in slots[::8] if partner(x,t)!=None and partner(y,t)!=None)
            s=doubled(11,x,z,partner(x,z));r=doubled(11,y,z,partner(y,z))
            w+=s+r+s;hits+=3
        else:w+=doubled(11,x,y,u);hits+=1
    return slots,w,hits
