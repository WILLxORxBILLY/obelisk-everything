"""Unique, restartable parity key over full terminal queries. Rows/columns as bit sets."""
from stream import Stream

def first(x):
    return (x&-x).bit_length()-1

def rref(rows):
    p={}
    for v in rows:
        for i in sorted(p):
            if v>>i&1:v^=p[i]
        if not v:continue
        j=first(v)
        for i in p:
            if p[i]>>j&1:p[i]^=v
        p[j]=v
    return [p[i] for i in sorted(p)]

def kernel(n,rows):
    r=rref(rows)
    free=set(range(n))-{first(v) for v in r}
    return tuple(rref((1<<j)|sum(1<<first(v) for v in r if v>>j&1) for j in free))

def compress(n,B):
    if B is None:return None
    assert all(not x>>n for x in B[n:]) and len(rref(B[n:]))==len(B)-n
    C=kernel(n,B[n:])
    def row(u):
        x=0
        while u:
            x^=B[first(u)];u&=u-1
        return sum(((x&v).bit_count()&1)<<i for i,v in enumerate(C))
    return C,tuple(row(u) for u in C)

def expand(n,key):
    if key is None:return None
    C,A=key
    H=kernel(n,C)
    B=[sum((v>>i&1)<<(n+j) for j,v in enumerate(H)) for i in range(n)]+list(H)
    piv=[first(v) for v in C]
    for i,r in zip(piv,A):
        B[i]|=sum(1<<j for h,j in enumerate(piv) if r>>h&1)
    return B

def test(n):
    def get(k):
        s=Stream(n);s.clauses=None
        s.B=expand(n,k)
        assert compress(n,s.B)==k
        return s
    edges=[('D',i) for i in range(n-1)]+[('T',i,b) for i in range(n) for b in (0,1)]
    start=compress(n,Stream(n).B)
    seen={1:start};todo=[1]
    for v in todo:
        for e in edges:
            _,i,*b=e
            t=get(seen[v])
            t.step(e)
            k=compress(n,t.B)
            u=get(k)
            w=0
            for x in range(1<<n):
                if b:z=(v>>x&1) if x>>i&1==b[0] else 0
                else:z=(v>>x^v>>(x^(1<<i))^v>>(x^(3<<i)))&1
                assert z==t.odd(x)==u.odd(x)
                w|=z<<x
            if w in seen:assert k==seen[w]
            else:seen[w]=k;todo.append(w)
    assert len(seen)==len(set(seen.values()))
    print(n,'sites, all',len(todo),'reachable parity functions,',len(todo)*len(edges),'restarts and transitions')
if __name__=='__main__':
    for n in range(1,5):test(n)
