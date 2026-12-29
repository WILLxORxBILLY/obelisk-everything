"""All products in the two examples of Hazards.md."""
from itertools import product


def check(S,e,mul,view):
    assert {mul(x,y) for x,y in product(S,repeat=2)} == S
    assert all(mul(x,e)==x==mul(e,x) for x in S)
    assert all(mul(mul(x,y),z)==mul(x,mul(y,z)) for x,y,z in product(S,repeat=3))
    B = {(x,y):view(mul(x,y)) for x in S for y in S}
    assert all(B[x,y]==B[y,x] for x in S for y in S)
    assert all(not B[x,x] for x in S) and any(B.values())
    assert len({tuple(B[x,y] for y in S) for x in S})==len(S)
    U = {x for x in S if any(mul(x,y)==e==mul(y,x) for y in S)}
    half = {x for x in S if 2*sum(mul(y,x)!=y for y in S)==len(S)}
    live = S
    while True:
        keep = {x for x in live if any(mul(x,y) in live-{x} for y in S)}
        if keep==live:
            break
        live = keep
    protected = {x for x in S if all(mul(y,x)!=(0,0) for y in live)}
    print('rows',len(S),'units',len(U),'literal half',len(half),
          'reversible half',len(U&half),'live',len(live),'protected',len(protected))
    return U,half,live,protected


def dual(a,b):
    # 1 and t are the low and high bit.
    return ((a&1)*(b&1)) ^ ((a&2)*(b&1)) ^ ((a&1)*(b&2))


def cycle(a,b):
    paths = ['e','f','ef','fe','efe','fef']
    ans = 0
    for i,x in enumerate(paths):
        for j,y in enumerate(paths):
            if (a>>i)&(b>>j)&1 and x[-1]==y[0] and len(x)+len(y)<=4:
                ans ^= 1 << paths.index(x+y[1:])
    return ans


if __name__=='__main__':
    S = {(0,0),(1,0),(3,0),(1,1),(0,2),(3,3)}
    U,half,_,_ = check(S,(1,1),lambda x,y:(dual(x[0],y[0]),dual(x[1],y[1])),
                       lambda x:(x[0]^x[1])>>1)
    assert (1,0) in half-U
    e,f,u,v,p,q = [1<<i for i in range(6)]
    one,s = e^f,e^f^u
    H = {0,one,s,f,f^u,q,v,v^p,v^q,v^p^q}
    R = {one}
    for _ in range(len(H)):
        R |= {cycle(a,b) for a in R for b in [s,f,v]}
    assert R==H
    S = {(h,1) for h in H} | {(0,2),(0,0)}
    mul = lambda x,y:(cycle(x[0],y[0]),dual(x[1],y[1]))
    U,half,live,protected = check(S,(one,1),mul,
        lambda x:((x[0]>>4)^(x[0]>>5)^(x[1]>>1))&1)
    a,b,w = (f,1),(v,1),(s,1)
    assert w in U&half and mul(w,w)==(one,1)
    assert a in live&protected and mul(a,w)==a
    assert mul(a,b)==b and mul(b,w)!=b
