"""Hyperplane cuts of a 7-input function: choose an invertible linear map M (a basis change, the last new coordinate being
the cut); then f(M y) = f0(y') XOR y7 * D(y'), with y' the first six new coordinates.  MC(f) <= 1 + MC(f0, D jointly).
Lists, for every cut (last row of M^-1 up to the choice of complement, sampled), the degrees of f0 and D."""
import itertools, random, sys, json
N = 7
def tt_to_list(tt): return [(tt >> r) & 1 for r in range(1 << N)]
def anf_deg(vals, n):
    a = list(vals)
    for i in range(n):
        for r in range(1 << n):
            if r >> i & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count('1') for r in range(1 << n) if a[r]), default=-1)
def mv(M, y): return sum(((bin(M[i] & y).count('1') & 1) << i) for i in range(N))
def cuts(tt, samples, rng):
    f = tt_to_list(tt); out = []
    for _ in range(samples):
        while True:
            M = [rng.randrange(1, 1 << N) for _ in range(N)]          # columns? rows: x_i = parity(M[i] & y)
            if len({mv(M, y) for y in range(1 << N)}) == 1 << N: break
        g = [f[mv(M, y)] for y in range(1 << N)]
        f0 = g[:64]; f1 = g[64:]; D = [a ^ b for a, b in zip(f0, f1)]
        out.append((anf_deg(f0, 6), anf_deg(D, 6), M, sum(b << r for r, b in enumerate(f0)), sum(b << r for r, b in enumerate(D))))
    return out
if __name__ == '__main__':
    tt = int(sys.argv[1]); rng = random.Random(1)
    C = cuts(tt, int(sys.argv[2]), rng)
    import collections
    print('degree of f:', anf_deg(tt_to_list(tt), 7), '; (deg f0, deg D) over', len(C), 'random cuts:', dict(sorted(collections.Counter((a, b) for a, b, *_ in C).items())))
    best = sorted(C, key=lambda c: (c[0] + c[1], c[1]))[:20]
    json.dump([{'d0': a, 'dD': b, 'M': M, 'f0': str(f0), 'D': str(D)} for a, b, M, f0, D in best], open(sys.argv[3], 'w'))
