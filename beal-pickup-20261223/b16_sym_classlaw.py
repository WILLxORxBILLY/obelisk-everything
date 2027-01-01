"""Symmetric pairs at p = 7 ruled out by the class laws alone.  A symmetric short list is c + 7*{0, +-a1, +-a2, +-a3}.
The class laws (cube root at 3: b16_local3c.splits; parity at 2: m*a_even = 7*b_even mod 64 with 1 <= a_even <= 6; fifth
root at 5: 7 F_B(z) = m F_A(z) mod (1 - z)^7) are necessary for any integer partner, depend only on A's residues mod
2, 3, 5 (so on a_i mod 30), and are unchanged by translation (which permutes the classes of A and B together).  So the
residue multisets (a1, a2, a3) mod 30 cover every symmetric short list.  Usage: b16_sym_classlaw.py m [m ...]"""
import sys, itertools, json, collections
from b16_local3c import splits as split3
from b16_open_local import digits5
def laws(m):
    S3 = {aa for aa, bb in split3(m, 7)}
    def comps(n, k):
        if k == 1: yield (n,); return
        for i in range(n + 1):
            for rest in comps(n - i, k - 1): yield (i,) + rest
    B5 = set(digits5([7 * x for x in b]) for b in comps(m, 5))
    def cls(A, p): return tuple(sum(1 for x in A if x % p == r) for r in range(p))
    def check(A):
        a2 = cls(A, 2)[0]
        ok2 = (1 <= a2 <= 6) and any((m * a2 - 7 * be) % 64 == 0 for be in range(m + 1))
        ok3 = cls(A, 3) in S3; ok5 = digits5([m * x for x in cls(A, 5)]) in B5
        return ok2, ok3, ok5
    return check
if __name__ == '__main__':
    res = {}
    for m in map(int, sys.argv[1:]):
        check = laws(m); fail = collections.Counter(); passing = []
        for a in itertools.combinations_with_replacement(range(30), 3):
            A = [0] + [7 * x for x in a] + [-7 * x for x in a]
            ok = check(A)
            if all(ok): passing.append(a)
            else: fail[("2" if not ok[0] else "") + ("3" if not ok[1] else "") + ("5" if not ok[2] else "")] += 1
        res[m] = {"residue multisets mod 30": 4960, "passing all three laws": len(passing), "examples passing": passing[:5],
                  "failing, by which laws fail": dict(fail)}
        print(m, res[m], flush=True)
    json.dump({str(k): v for k, v in res.items()}, open("b16_sym_classlaw.json", "w"), indent=1)
