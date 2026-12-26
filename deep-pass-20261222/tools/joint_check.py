"""Joint readings under the process's own weights (uniform on a family, MEASURE-FROM-THE-PROCESS.md). For two distinct
probes p, q in a family, read w uniform in the family; compare the correlation of their +1/-1 readings when p, q
compare positively and when silently. Own code, Python 3, exact fractions. Families as in families_check.py."""
from fractions import Fraction as Fr
src = open(__file__.replace('joint_check.py', 'families_check.py')).read().split('for name, S, B in family_list():')[0]
exec(src)
def cov(S, B, p, q, W=None):
    W = W if W is not None else S
    n = len(W)
    sp = Fr(sum(1 - 2 * B(p, w) for w in W), n); sq = Fr(sum(1 - 2 * B(q, w) for w in W), n)
    return Fr(sum((1 - 2 * B(p, w)) * (1 - 2 * B(q, w)) for w in W), n) - sp * sq
for name, S, B in family_list():
    by = {}
    for p in S:
        for q in S:
            if p != q: by.setdefault(B(p, q), set()).add(cov(S, B, p, q))
    pos, sil = by.get(1, set()), by.get(0, set())
    d = int(name.split()[1].rstrip(','))
    if len(S) == 2 ** d - 1:   # the full nonzero space (at rank 4 the edges on 6 marks are this family)
        N = len(S) + 1
        check(' %-36s same correlation for positive and silent probe pairs: %s = -N/(N-1)^2: the readings do not show how the probes compare'
              % (name, '/'.join(map(str, pos | sil))), pos == sil == {Fr(-N, (N - 1) ** 2)})
        W = ([0] + S) if name.endswith('full nonzero') else None
        if W is None: continue
        check(' %-36s over the whole space, zero included, every two distinct probes read uncorrelated (characters are orthogonal)' % name,
              all(cov(S, B, p, q, W) == 0 for p in S for q in S if p != q))
    else:
        check(' %-36s positive pairs %s, silent pairs %s: the readings show how the probes compare'
              % (name, '/'.join(map(str, pos)), '/'.join(map(str, sil))), len(pos) == 1 and len(sil) == 1 and pos != sil)
print('ALL PASS' if ok else 'SOME FAIL')
