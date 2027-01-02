"""Brute-force certificates against binary comparison spaces."""
from random import Random
from scalar import solve, Turn, Obstruction


def check(rows, d, moves, controls):
    V = range(1 << len(rows))
    def B(a, b):
        return sum(bin(row & b).count("1") for i, row in enumerate(rows)
                   if a & (1 << i)) % 2
    def span(gens):
        s = {0}
        for g in gens:
            s |= {g ^ x for x in s}
        return s
    p = solve(rows, d, moves, controls)
    D = {x for x in V if all(not B(x, z) for z in (d,) + controls)}
    A = span((d,) + moves)
    if isinstance(p, Turn):
        assert p.u in D - A and B(p.u, p.v) and all(not B(a, p.v) for a in A)
        f = p.apply
        for t in V:
            if B(t, d):
                assert B(f(t), d) and f(f(t)) == t ^ d
                assert all(f(t ^ a) == f(t) ^ a for a in moves)
                for b in controls:
                    assert f(t ^ (B(t,b) * d)) == f(t) ^ (B(f(t),b) * d)
    else:
        assert isinstance(p, Obstruction) and D <= A
        assert span(u for u, _ in p.expansions) == D
        assert 2 ** len(p.expansions) == len(D)
        for u, mask in p.expansions:
            value = 0
            for i, a in enumerate((d,) + moves):
                if mask & (1 << i):
                    value ^= a
            assert u == value


def main():
    rng = Random(305)
    cases = 0
    # Includes two equivalent rank-four models in different coordinates.
    for rows in [(2,1), (2,1,8,4), (14,13,11,7), (2,1,8,4,32,16)]:
        for d in range(1, 1 << len(rows)):
            gate_dirs = [x for x in range(1 << len(rows))
                         if sum(bin(row & x).count('1') for i,row in enumerate(rows)
                                if d & (1 << i)) % 2 == 0]
            for _ in range(8):
                check(rows, d, tuple(rng.choices(gate_dirs, k=rng.randrange(7))),
                      tuple(rng.choices(gate_dirs, k=rng.randrange(7))))
                cases += 1
    for args in [((2,1),0), ((0,0),1), ((2,0),1), ((3,1),1), ((2,1),1,(2,)),
                 ((2,1),1,(),(-1,)), ((2,1),4)]:
        try:
            solve(*args)
        except ValueError:
            continue
        raise AssertionError(args)
    for r in [6, 64, 256]:
        rows = tuple(1 << (i ^ 1) for i in range(r))
        gates = tuple(1 << i for i in range(r-2))
        controls = tuple(1 << (i ^ 1) for i in range(r-2))
        d = 1 << (r-1)
        assert isinstance(solve(rows, d, gates[:-1], controls[:-1]), Turn)
        assert isinstance(solve(rows, d, gates, controls), Obstruction)
    print(f'PASS {cases} certificate checks, 7 malformed inputs, rank 6/64/256 limits')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O to enable assertions.')
    main()
