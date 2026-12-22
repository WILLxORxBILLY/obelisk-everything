"""From four names through order profiles to a compact associative code.

The search fixes no phase table, no phase direction and no output capacity.
It asks for a square-one representative of the combined order profile.
"""
from itertools import permutations, product
from collections import Counter
from compiler import compile_codes, mul
from input.directions import Otherness
from selection import select

M = Otherness((14,13,11,7))          # ordinary inequality on four letters
F = tuple(t for t in range(16) if M.B(15,t))
indices = {t:i for i,t in enumerate(F)}
S = tuple(range(len(F)))


def discover(left, right, data):
    d, slots = M.anchored(left,right)
    a,b = slots[data]
    x = tuple(indices[t ^ a] for t in F)
    z = tuple(indices[t ^ (d*M.B(t,b))] for t in F)
    r = mul(x,z)
    j = mul(r,r)
    assert j == tuple(indices[t ^ d] for t in F)
    W,lattice,matches = select(x,z,permutations(S))
    (group,ys), = matches.items()
    assert (len(W),len(lattice),len(group),len(ys)) == (32,5,16,2)
    for y in ys:
        assert all(M.B(F[y[i]],F[y[k]]) == M.B(F[i],F[k]) for i,k in product(S,repeat=2))
    code, = compile_codes(group)
    assert set(code.A) == {S,j,*(mul(y,r) for y in ys)}
    for turn in code.A:
        if mul(turn,turn) == j:
            assert all(code.encode((turn[i],k)) == code.encode((i,turn[k]))
                       for i,k in product(S,repeat=2))
    return group,code


def main():
    assignments = Counter()
    for L,R,C in permutations(range(4),3):
        G,code = discover(L,R,C)
        assignments[G] += 1
        for n in [1,2,3]:
            assert len({code.encode(w) for w in product(S,repeat=n)}) == 4*2**n
    assert len(assignments)==6 and set(assignments.values())=={4}
    print('All 24 ordered anchor/data choices: 6 distinct local menus, 4 choices per menu')
    print('No initial phase table supplied. Each chosen pair selects one 16-gate menu.')
    print('PASS raw inequality -> signed profiles -> compact code on 8, 16, 32 records')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    main()
