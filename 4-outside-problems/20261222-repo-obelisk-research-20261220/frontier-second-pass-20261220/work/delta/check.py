"""Independent arithmetic and small transition checks for selected leads."""
from fractions import Fraction as Q
import math

# Exact excess above the relaxed odd fourth-moment cost.
for s, v in [(Q(1, 15), Q(4, 5)), (Q(1, 25), Q(7, 10))]:
    eigenvalues = [1 + 3*s + v, 1 + 3*s - v] + [1 - s] * 6
    fourth_moment = sum(value**4 for value in eigenvalues) / 8
    weight = 1 + 27*s*s + Q(3,4)*v*v
    print("relaxed Cl8", s, v, fourth_moment, weight**2, fourth_moment-weight**2)

# A GF(4) label uses two bits for a polynomial modulo t^2+t+1.
def mul(u, v):
    product = (u if v & 1 else 0) ^ (u << 1 if v & 2 else 0)
    return product ^ (7 if product & 4 else 0)

def child(u, v):
    product = mul(u, v)
    return mul(product, product)

def schedule(w):
    ranks = {}
    for depth in range(1, w+1):
        h = 2**(depth-1)
        for rank in range(max(h//2+1,h-(w-depth)),h+1):
            ranks[rank] = depth
    parents = {}
    for rank in ranks:
        a = 1 << (rank-1).bit_length()-1 if rank > 1 else 0
        b = rank - 1 - a
        assert a == b == 0 or not a & b
        assert max(ranks.get(a,0),ranks.get(b,0)) < ranks[rank]
        assert (a in ranks or a == 0) and (b in ranks or b == 0)
        parents[rank] = (a,b)
    return ranks,parents

for w in range(1,129):
    depths, parents = schedule(w)
    count = sum(min(((1<<k)+1)//2,w-k) for k in range(w))
    assert len(parents) == count

for w in range(1,9):
    depths, parents = schedule(w)
    high = 1 << (w-1)
    for initial_shift in range(4):
        state = {i:(i + initial_shift) % 4 for i in parents}
        state[0] = 2
        initial = state.copy()
        seen = set()
        for t in range(1 << w):
            code = tuple(state[1 << k] for k in range(w))
            assert code not in seen
            seen.add(code)
            state = {i: state[i] ^ child(state[a],state[b]) for i,(a,b) in parents.items()}
            state[0] = 2
            if t+1 == high:
                assert state != initial
        assert state == initial
    print("temporal",w,len(parents),1<<w)

# Binary pure-state side experiment.
g = Q(31,36)
contrast = Q(4,5)
bias_squared = (contrast*contrast-(1-g*g))/(g*g)
z = math.sqrt(bias_squared)
p = (1+z)/2
rate = 1 + p*math.log2(p) + (1-p)*math.log2(1-p)
print("side information",bias_squared,rate)
