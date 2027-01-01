"""Independent combinatorial checks for the sign transducer and its fixed probe bounds."""
from gate import B,H,PROBES
from itertools import combinations,product
from collections import Counter
V=range(5)
def bit(x,i):
    return x>>i&1
def parity(x):
    return x.bit_count()&1
def totoggle(r,i):
    return (bit(r,0)^bit(r,PROBES[i])) if i in PROBES and bit(r,i) else 0
def act(r,i):
    return r^(31^(1<<i)) if bit(r,i) else r
def p(r):
    return r^5^(31 if r.bit_count()==4 else 0)
def f(r):
    return int(r in [20,30])
def verify():
    R=[x for x in range(1,32) if not parity(x)]
    assert len(R)==len({p(r) for r in R})==15
    for r,i in product(R,V):
        s=act(r,i)
        assert act(s,i)==r
        assert p(s)==p(r)^(bit(r,i)<<i)
        assert totoggle(r,i)^f(r)^f(s)==(bit(r,i)&parity(p(r)>>(i+1)))
    print('15 active responses, 75 requests, 40 hits, 35 refusals, potential identity on every request')
    # The entire reachable product, checked against an ordinary inversion counter.
    seen={(5,0,0,0)}
    for _ in range(30):
        seen.update({(act(r,i),z^totoggle(r,i),m^(bit(r,i)<<i),a^(bit(r,i)&parity(m>>(i+1))))
                    for r,z,m,a in seen for i in V})
    assert len(seen)==30 and {(r,z) for r,z,m,a in seen}==set(product(R,[0,1]))
    assert all(m==p(r) and a==z^f(r) for r,z,m,a in seen)
    print('Reachable 30/30 signed states. Both lifts above each target. Every start admits both closed signs.')
    assert len({sum(B(x,h)<<i for i,h in enumerate(H)) for x in range(256)})==16
    # Normalize by complementing row constants so each undirected edge contributes one.
    # A fixed linear query is an even mask (complement if odd; r has even weight).
    # Reversal requires the actor coordinate to be zero. Its two choices give
    # complementary labels on the four incidences. Empty or full row needs no query.
    hist=Counter()
    for mask in range(1024):
        t=[0]*5
        for k,(i,j) in enumerate(combinations(V,2)):
            if bit(mask,k):i,j=j,i
            t[i]|=1<<j
        if any(parity(x) for x in t):continue
        choices=[(0,) if x.bit_count()!=2 else (x,x^(31^(1<<i))) for i,x in enumerate(t)]
        for m in product(*choices):
            hist[sum(bool(x) for x in m),len(set(m)-{0}),sum((1+(i<4))*bool(m[i]) for i in V)]+=1
    assert min(x[0] for x in hist)==min(x[1] for x in hist)==3 and min(x[2] for x in hist)==5
    print('Informative actors / distinct fixed probes / extra straight-line reads over nine attempts')
    for k,v in sorted(hist.items()): print(*k,'choices',v)
    print('Minima 3 / 3 / 5 for one-bit reversible actor-local loops with at most one fixed linear probe per letter')
if __name__=='__main__':verify()
