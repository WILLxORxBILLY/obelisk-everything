"""Weights check for the one-premise chain. Own code, exact fractions. The finite-law study
(3-studies/memory-and-records/continuation-readout/finite-law/README.md) proves: if comparing disjoint pairs of a
return law (drop AA and BB, send AB to A and BA to B) gives back the same law in every window, the law has finite
predictive dimension and full support, then F(w) = 2^-|w|. Here: (1) the fair law is a fixed point of that
self-comparison; (2) biased and correlated laws are not; (3) the window test is exact, windows of up to 5 pairs."""
from fractions import Fraction as Fr
from itertools import product

def law_iid(p):
    return lambda w: _prod(p if c == 1 else 1 - p for c in w)
def law_markov(p0, stay):
    def F(w):
        if not w: return Fr(1)
        r = p0 if w[0] == 1 else 1 - p0
        for a, b in zip(w, w[1:]):
            r *= stay if a == b else 1 - stay
        return r
    return F
def _prod(it):
    r = Fr(1)
    for x in it: r *= x
    return r
def reproduces(F, nmax=5):
    for n in range(1, nmax + 1):
        by_k = {}
        for w in product((0, 1), repeat=2 * n):
            out = tuple(w[2 * i] for i in range(n) if w[2 * i] != w[2 * i + 1])   # AB -> A(0), BA -> B(1)
            by_k.setdefault(len(out), {}).setdefault(out, Fr(0))
            by_k[len(out)][out] += F(w)
        for k, d in by_k.items():
            tot = sum(d.values())
            if tot == 0: continue
            for e in product((0, 1), repeat=k):
                if d.get(e, Fr(0)) / tot != F(e):
                    return False
    return True
cases = [('fair', law_iid(Fr(1, 2)), True), ('biased p=1/3', law_iid(Fr(1, 3)), False),
         ('biased p=3/5', law_iid(Fr(3, 5)), False), ('sticky Markov, stay 2/3', law_markov(Fr(1, 2), Fr(2, 3)), False),
         ('switching Markov, stay 1/4', law_markov(Fr(1, 2), Fr(1, 4)), False),
         ('biased start then fair', law_markov(Fr(1, 3), Fr(1, 2)), False)]
ok = True
for name, F, want in cases:
    r = reproduces(F)
    ok &= (r == want)
    print(('PASS' if r == want else 'FAIL') + ' %-28s reproduces itself under its own pair comparison: %s' % (name, r))
print('all pass' if ok else 'SOME FAIL')
