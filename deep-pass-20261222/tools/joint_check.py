"""Joint readings under the process's own weights (uniform on a family, MEASURE-FROM-THE-PROCESS.md). For two distinct
probes p, q in a family, read w uniform in the family; compare the covariance of their +1/-1 readings when p, q
compare positively and when silently. Own code, Python 3, exact fractions. Families as in families_check.py.
(Corrected Dec 28, audit L2-19: the output used to call the covariances "correlation". They are covariances. For the full
family the correlation, covariance divided by the variance of a reading (the same for every probe), is now computed too.)
The weights are the session-built round process's (PREMISE-LEDGER.md S0 to S5), uniform from one item per member."""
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
        check(' %-36s same covariance for positive and silent probe pairs: %s = -N/(N-1)^2: the readings do not show how the probes compare'
              % (name, '/'.join(map(str, pos | sil))), pos == sil == {Fr(-N, (N - 1) ** 2)})
        var = {cov(S, B, p, p) for p in S}
        corr = {c / v for c in pos | sil for v in var}
        check(' %-36s correlation (covariance / variance %s): %s = -1/(N-2)'
              % (name, '/'.join(map(str, var)), '/'.join(map(str, corr))), len(var) == 1 and corr == {Fr(-1, N - 2)})
        W = ([0] + S) if name.endswith('full nonzero') else None
        if W is None: continue
        check(' %-36s over the whole space, zero included, every two distinct probes have covariance 0 (characters are orthogonal)' % name,
              all(cov(S, B, p, q, W) == 0 for p in S for q in S if p != q))
    else:
        check(' %-36s positive pairs %s, silent pairs %s (covariances): the readings show how the probes compare'
              % (name, '/'.join(map(str, pos)), '/'.join(map(str, sil))), len(pos) == 1 and len(sil) == 1 and pos != sil)
print('ALL PASS' if ok else 'SOME FAIL')
