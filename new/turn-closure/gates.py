"""Constant-free vector circuits. A row is a named XOR or a directed turn."""
import itertools,json,math
from pathlib import Path
from functools import lru_cache,reduce
from operator import xor

@lru_cache(None)
def pairs(n):return list(itertools.combinations(range(n),2))
def bits(x):
    while x:
        a=x&-x;yield a.bit_length()-1;x^=a
def B(M,x,y):
    return (reduce(xor,(M[i] for i in bits(x)),0)&y).bit_count()%2
def T(M,x,y):return y^(x if B(M,x,y) else 0)
@lru_cache(None)
def table(n,m):
    rows=[0]*n
    for i in bits(m):
        a,b=pairs(n)[i];rows[a]|=1<<b;rows[b]|=1<<a
    return tuple(rows)
def mask(M):return sum((M[i]>>j&1)<<s for s,(i,j) in enumerate(pairs(len(M))))
def wedge(n,x,y):
    return sum((((x>>i&1)&(y>>j&1))^((x>>j&1)&(y>>i&1)))<<s for s,(i,j) in enumerate(pairs(n)))
def independent(base,v):
    while v:
        i=v.bit_length()
        if i not in base:base[i]=v;return True
        v^=base[i]
    return False
def rank(v):
    d={};return sum(independent(d,x) for x in v)
def banks():
    return {k:tuple(t["turn"]["start"]) for k,t in json.loads(Path("inputs.json").read_text()).items()}
def save_data(name,o):
    Path('data/'+name+'.json').write_text(json.dumps(o,separators=(',',':'),sort_keys=True)+'\n')

class Circuit:
    def __init__(self,n):
        self.n=n;self.rows=[];self.calls=0
    def add(self,i,j,t=0):
        self.calls+=t
        self.rows.append((t,i,j))
        return self.n+len(self.rows)-1
    def D(self,x,y):return self.add(self.add(x,y,1),y)
    def plus(self,L):
        L=list(L)
        return reduce(self.add,L) if L else self.add(0,0)
    def lin(self,mask):return self.plus(bits(mask))
    def evaluate(self,M,log=None):
        v=[1<<i for i in range(self.n)]
        for t,i,j in self.rows:
            x,y=v[i],v[j]
            if log is not None and t: log.append((x,y,B(M,x,y),wedge(self.n,x,y)))
            v.append(T(M,x,y) if t else x^y)
        return v[self.out]
    def blocks(self,M):
        # Execute over an arbitrary list of tables, for differential checks.
        return [self.evaluate(H) for H in M]

def selector(G,y):
    """Output y(H) as formal coefficients on G only. G symmetric, diagonal zero."""
    n=len(G);assert 0<y<(1<<n)
    C=Circuit(n);D=C.D;add=C.add
    if not any(G):
        # All-silent reduction, first argument is the designated return.
        base={};independent(base,y)
        roles=[C.lin(y)]+[i for i in range(n) if independent(base,1<<i)]
        while len(roles)>1:
            z,b=roles[:-1],roles[-1]
            h=[]
            for j,u in enumerate(z):
                t=add(u,D(add(u,b) if j else u,b))
                h.append(add(t,z[j+1]) if j+1<len(z) else t)
            roles=[C.plus(h)]+h[1:]
        C.out=roles[0];return C
    radical=not any(B(G,y,1<<j) for j in range(n))
    if radical:
        i,j=next((i,j) for i,j in pairs(n) if (G[i]>>j)&1)
        a,b=1<<i,1<<j
    else:
        a=y;b=next(1<<j for j in range(n) if B(G,y,1<<j))
    base={};core=[a,b]+([y] if radical else [])
    for x in core:assert independent(base,x)
    extras=[]
    for i in range(n):
        z=1<<i
        if independent(base,z):
            extras.append(z^(a if B(G,z,b) else 0)^(b if B(G,z,a) else 0))
    if not radical and len(extras)%2:a^=b
    A,Bb=C.lin(a),C.lin(b)
    armed=A if radical else D(A,Bb)
    old=[y] if radical else []
    for z in extras:
        X=add(C.lin(z),Bb)
        v=D(X,armed)
        for u in old:
            w=C.lin(u)
            v=D(v,w if B(G,z,u) else add(w,A))
        A=add(A,Bb)
        armed=D(A,v)
        old.append(z)
    if radical:
        U=D(Bb,armed);V=D(add(Bb,C.lin(y)),armed)
        s=add(U,V)
        C.out=add(s,D(s,add(armed,U)))
    else:C.out=armed
    return C

def truth(n,F):
    """Output F[mask(H)] on H. m-bit table in lexicographic pair order."""
    m=len(pairs(n))
    assert len(F)==1<<m
    C=Circuit(n);D=C.D;add=C.add
    terms=[C.lin(F[0])]
    for t,(a,b) in enumerate(pairs(n)):
        # Signals p A and p B on this active chart. Both zero off it.
        A=D(a,b);Z=D(b,a)
        mul=lambda p,q:D(p,D(Z,q))
        def edge(i,j):
            r=add(A,D(A,i))
            q=D(A,D(Z,j))
            return C.plus([D(A,D(i,j)),D(A,D(add(i,Z),j)),mul(r,q)])
        wires=[edge(i,j) for i,j in pairs(n)]
        first=A
        for w in wires[:t]:first=mul(first,add(A,w))
        def dec(W,one):
            v=[one]
            for w in W:
                hi=[mul(x,w) for x in v]
                v=[add(x,y)for x,y in zip(v,hi)]+hi
            return v
        d=m-t-1
        l=min(d,round((d+math.log2(n))/2))
        L=dec(wires[t+1:t+1+l],first)
        R=dec(wires[t+1+l:],A)
        for j in range(n):
            s=[]
            for r,right in enumerate(R):
                # The wiring encodes F. Charge the exhaustive table scan.
                u=[x for i,x in enumerate(L) if ((F[((r*len(L)+i)*2+1)<<t]^F[0])>>j)&1]
                if u:s.append(mul(C.plus(u),right))
            if s:
                p=C.plus(s)
                w=D(add(j,Z),p)
                terms.extend([D(j,p),w,D(Z,D(A,w))])
    C.out=C.plus(terms)
    return C
