"""Finite exact checks. Standard library, Python 3.9+, no random draws."""
from fractions import Fraction as Q
from itertools import combinations

def B(x, y):
    return bin(((x >> 1) & y ^ (y >> 1) & x) & 0x5555555555555555).count("1") % 2

def turn(x, q):
    return x ^ q if B(x, q) else x

for n in range(1, 5):
    N = 4**n
    V = range(N)
    W = range(1, N)
    rows = [[B(x,y) for y in V] for x in V]
    assert len({tuple(r) for r in rows}) == N
    assert all(sum(rows[x]) == N//2 for x in W)
    p = Q(N, 2*(N-1))
    assert 1/(2*p-1) == N-1
    for x in W:
        assert not rows[x][x]
        for y in W:
            if rows[x][y]:
                assert turn(x,x^y) == y
            else:
                assert any(a and b for a,b in zip(rows[x],rows[y]))
    # Test the character inversion and neighbor estimate with nonuniform weights.
    w = [i*i for i in V]
    total = sum(w)
    counts = [sum(a*b for a,b in zip(r,w)) for r in rows]
    for t in V:
        assert sum((1-2*rows[t][x])*(total-2*counts[x]) for x in V) == N*w[t]
        if t:
            assert 2*max(counts[y] for y in V if rows[t][y]) >= total+w[t]
    print(n, "planes,", N-1, "axes, uniform hit", p, "PASS")

E = list(combinations(range(6),2))
assert len(E) == 15
for e in E:
    assert sum(len(set(e)&set(f)) == 1 for f in E) == 8
# Each nonzero even set modulo complement has one representative of size two.
def canon(v):
    return min(v,63^v)
pairs = {canon((1<<i)|(1<<j)) for i,j in E}
assert pairs == {canon(v) for v in range(1,63) if bin(v).count("1")%2 == 0}
print("Six endpoints, complementary representatives and overlaps PASS")

for m in (1,2,3,4,6):
    L = 2*m
    c = Q(4**m,2*(4**m-1))
    def exposure(v):
        return c*sum(Q(1,2**(i+1)) for i in range(5) if v>> (L*i) & ((1<<L)-1))
    x = 1 << (4*L)
    y = (x<<1) | sum(1 << (i*L) for i in range(4))
    assert turn(x,x^y)==y
    assert exposure(y)-exposure(x)==c*Q(15,16)
    # Verify the exposure formula on a finite two-block fragment using all probes.
    for v in [0, 1, 3, 1<<L, 2<<L, (1<<L)+1, (1<<(2*L))-1]:
        direct = sum(Q(sum(B(v,t<<(L*i)) for t in range(1,4**m)),(4**m-1)*2**(i+1)) for i in range(2))
        assert exposure(v)==direct
    print("Block size",m,"coefficient",c,"witness swing",exposure(y)-exposure(x),"PASS")
