"""Fixed start and any multiplicity, full parity and inversion BFS."""
import json
from collections import Counter
def order(n,h):
    if not h or h.bit_count()%2:return None
    # Forward arrow i -> i+1 has bit f_i. h_i = f_(i-1) xor f_i.
    f=[(h&((1<<(i+1))-1)).bit_count()%2 for i in range(n)]
    edges=[(i,(i+1)%n)[::1 if x else -1] for i,x in enumerate(f)]
    w=[]
    while len(w)<n:
        w.append(next(i for i in range(n) if i not in w and all(a in w for a,b in edges if b==i)))
    return w
def matrix(n):
    return [1<<((i-1)%n)|1<<((i+1)%n) for i in range(n)]
def reach(n,h):
    g=matrix(n)
    Q=[(0,0,0)];seen={(0,0)}
    for p,z,d in Q:
        for i,a in enumerate(g):
            if (h>>i^(a&p).bit_count())&1:
                x=p^(1<<i);s=z^((a&p&((1<<i)-1)).bit_count()%2)
                if not x and s:return d+1
                if (x,s) not in seen:seen.add((x,s));Q.append((x,s,d+1))
    return 0
def check(n,h):
    w=order(n,h);g=matrix(n)
    if w:
        for v in (w,w[::-1]):
            y=h
            for i in v:
                assert y>>i&1
                y^=g[i]
            assert y==h
    assert reach(n,h)==(2*n if w else 0)
    return int(bool(w))
if __name__=='__main__':
    print(json.dumps({n:sum(check(n,h) for h in range(1<<n)) for n in [3,5,7,9]},indent=1))
