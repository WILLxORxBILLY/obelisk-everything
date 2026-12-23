"""B16 range: the root-of-unity tests (exact, no search).

Lists a (length n) and b (length m) of integers with equal power means 1..K-1.
Then D(X) = n*sum X^(b_i) - m*sum X^(a_i) is divisible by (X-1)^K.
  X = -1 : n*E_b = m*E_a  (mod 2^K),  E = (#even) - (#odd)
  X = i  : D(i) divisible by (1-i)^K in Z[i]        (counts by residue mod 4)
  X = w  : D(w) divisible by (1-w)^K in Z[w], w^3=1  (counts by residue mod 3)
A collision can be shifted and divided by 2 (or 3) while all entries of both lists are in
one class mod 2 (or 3).  So a collision exists only if a test has a solution in which the
entries are NOT all in one class.  If a test has no such solution, there is no collision.
"""
import sys
from itertools import product

def comps(total, parts):
    if parts == 1: yield (total,); return
    for k in range(total + 1):
        for rest in comps(total - k, parts - 1): yield (k,) + rest

def test_minus1(n, m, K):
    M = 2 ** K
    for Ea in range(-n, n + 1, 2):
        for Eb in range(-m, m + 1, 2):
            if (n * Eb - m * Ea) % M == 0:
                if not ((Ea, Eb) in ((n, m), (-n, -m))): return True
    return False

def test_i(n, m, K):
    h = K // 2
    for ca in comps(n, 4):
        xa, ya = ca[0] - ca[2], ca[1] - ca[3]
        for cb in comps(m, 4):
            x = n * (cb[0] - cb[2]) - m * xa; y = n * (cb[1] - cb[3]) - m * ya
            if x % 2**h or y % 2**h: continue
            if K % 2 and ((x >> h) + (y >> h)) % 2: continue
            evens = (ca[0] + ca[2], cb[0] + cb[2])
            if evens in ((n, m), (0, 0)): continue          # all entries of one parity
            return True
    return False

def test_w(n, m, K):
    h = K // 2
    for ca in comps(n, 3):
        for cb in comps(m, 3):
            # z = c0 + c1 w + c2 w^2 = (c0 - c2) + (c1 - c2) w
            x = n * (cb[0] - cb[2]) - m * (ca[0] - ca[2]); y = n * (cb[1] - cb[2]) - m * (ca[1] - ca[2])
            if x % 3**h or y % 3**h: continue
            if K % 2 and (x // 3**h + y // 3**h) % 3: continue
            if any(ca[r] == n and cb[r] == m for r in range(3)): continue
            return True
    return False

if __name__ == "__main__":
    for p in (5, 7, 11, 13):
        tri = p * (p - 1) // 2
        top = int(sys.argv[1]) if len(sys.argv) > 1 else 3 * tri
        ex = {}
        for m in range(1, top + 1):
            if m % p == 0: continue
            why = []
            if not test_minus1(p, m, p): why.append("-1")
            if p <= 7 and m <= 40:
                if not test_i(p, m, p): why.append("i")
                if not test_w(p, m, p): why.append("w")
            elif not test_w(p, m, p): why.append("w")
            if why: ex[m] = why
        past = [m for m in ex if m > tri]
        print(f"p={p} (triangular number {tri}): lengths past it with NO collision by these tests, up to {top}:")
        print("   ", past)
        print(f"    of {sum(1 for m in range(tri + 1, top + 1) if m % p)} allowed lengths in that range, {len(past)} are excluded;"
              f" excluded by X=-1: {sum(1 for m in past if '-1' in ex[m])}; only by another test: {[m for m in past if '-1' not in ex[m]]}")
        below = [m for m in range(1, tri) if m % p and m not in ex]
        print(f"    below the triangular number the tests alone leave open: {below}")
