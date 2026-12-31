"""Queries get a scalar port, never the specimen coefficients."""
from functools import cache,reduce
from itertools import combinations
from operator import xor

@cache
def axes(n):return tuple(1<<i for i in range(n))
@cache
def coords(n):return tuple(combinations(axes(n),2))
def add(v):return reduce(xor,v,0)
def dot(a,b):return (a&b).bit_count()&1
@cache
def wedge(n,x,y):
    return sum(1<<j for j,(a,b) in enumerate(coords(n))
               if (bool(a&x) and bool(b&y)) != (bool(a&y) and bool(b&x)))
def form(n,h):return lambda x,y:dot(h,wedge(n,x,y))
def standard(n):return sum(1<<i for i,(a,b) in enumerate(coords(n)) if 2*a==b and a.bit_length()%2)
def span_rank(vec):
    piv={}
    for v in vec:
        while v:
            j=v.bit_length()
            if j not in piv:piv[j]=v;break
            v^=piv[j]
    return len(piv)
@cache
def laws(n):
    r=[[wedge(n,x,y) for x in axes(n)] for y in axes(n)]
    return tuple(h for h in range(1<<len(coords(n))) if
                 span_rank(sum(1<<i for i,q in enumerate(s) if h&q) for s in r)==n)
def image(frame,x):return add(u for j,u in enumerate(frame) if x>>j&1)
def original(frame):
    n=len(frame)
    V={image(frame,x):x for x in range(1<<n)}
    assert len(V)==1<<n
    B=form(n,standard(n))
    return sum(B(V[u],V[v])<<i for i,(u,v) in enumerate(coords(n)))
def pairs(n):
    out=[]
    for i in range(0,n-3,4):
        out.extend((x<<i,y<<i) for x,y in ((2,3),(6,7),(9,11),(11,12)))
        for x,y in ((2,3),(3,2),(6,7),(9,11)):
            out.extend((x<<i,(y<<i)^u) for u in axes(n)[i+4:])
    return out

def acquire(n,port):
    rows=[];piv=[];frame=[]
    def ask(u,v):
        assert 0<u<1<<n and 0<v<1<<n and u!=v
        b=int(port(u,v))
        rows.append((u,v,b))
        return b
    V=list(axes(n))
    while len(V)>=2:
        a=V[0];last=V[-1]
        if len(V)>2:
            zero=set()
            shift=frame[-1]^frame[-2] if len(frame)%4 else 0
            for w in V[1:-1]:
                if ask(a^shift,w):
                    last=w;piv.append(len(rows)-1);break
                zero.add(w)
            U=[]
            for w in V[1:]:
                if w==last:continue
                b=0 if w in zero else ask(a,w)
                c=ask(last,w)
                U.append(w^(last*b)^(a*c))
            V=U
        # Odd pivot maps 2,3 to a,last. Even maps 8,12 to a,last.
        frame += [a^last,a]
        if len(frame)==n:break
    frontier=len(rows)
    tagged={(rows[i][0],rows[i][1]):i for i in piv}
    cert=[]
    for x,y in pairs(n):
        u,v=image(frame,x),image(frame,y)
        if (u,v) in tagged:cert.append(tagged.pop((u,v)))
        else:
            cert.append(len(rows))
            if not ask(u,v):raise ValueError("receipt missing")
    assert not tagged
    return rows,cert,frontier,frame

def signed(n,port):
    if n==2:return [],1
    R=[]
    def query(x,y):
        b=port(x,y);R.append((x,y,b));return b
    F={p:query(*p) for p in coords(n-1)}
    def b(x,y):return F[tuple(sorted((x,y)))] if x!=y else 0
    z,=[u for u in range(1,1<<(n-1)) if all(not add(b(x,y) for x in axes(n-1) if u&x) for y in axes(n-1))]
    skip=z&-z;l=axes(n)[-1]
    for x in axes(n-1):
        if x!=skip:F[x,l]=query(x,l)
    F[skip,l]=1^add(F[x,l] for x in axes(n-1) if x!=skip and x&z)
    return R,sum(F[p]<<i for i,p in enumerate(coords(n)))
