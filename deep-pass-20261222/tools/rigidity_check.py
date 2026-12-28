"""Independent exhaustive check of the A1 rigidity theorem (1-obl-language/.../obl-a1-a2-derivation/Boundary.lean,
'rigidity', Lean, axioms: propext). An actor a either leaves a target x alone or adds a to it, by ANY selector f
(any function of x: anchored, nonlinear, anything). Require the one map x -> x + f(x) a, applied to every target, to
preserve every comparison B(x, y). Claim: f is zero or f = B(a, -). Own code, plain Python 3; all 2^N selectors."""
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
ok = True
for k in (1, 2):
    P, B = space(k); N = len(P)
    for a in ([1, 2, 3] if N == 4 else [1, 6]):
        good = []
        for f in range(2 ** N):
            m = [x ^ (a if (f >> x) & 1 else 0) for x in P]
            if all(B(m[x], m[y]) == B(x, y) for x in P for y in P if x < y):
                good.append(f)
        bset = sum(B(a, x) << x for x in P)
        res = sorted(good) == sorted({0, bset})
        ok &= res
        print(('PASS' if res else 'FAIL') + ' N = %d, actor %d: of %d selectors, %d preserve every comparison, and they are "none" and "every positive partner"'
              % (N, a, 2 ** N, len(good)))
print('ALL PASS' if ok else 'SOME FAIL')
