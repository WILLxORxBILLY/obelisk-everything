"""Exact-rational examples for certified response acquisition.

Uses the existing scalar-entry access model. This is a standalone mathematical
check, not a change to the frozen mechanics benchmark or an empirical claim.
"""
from fractions import Fraction as F
from itertools import combinations
import json
import math
from pathlib import Path
import random


def zeros(n):
    return [[F(0) for _ in range(n)] for _ in range(n)]


def determinant(a):
    a = [row[:] for row in a]
    out = F(1)
    for k in range(len(a)):
        pivot = next((i for i in range(k, len(a)) if a[i][k]), None)
        if pivot is None:
            return F(0)
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            out = -out
        p = a[k][k]
        out *= p
        for i in range(k+1, len(a)):
            c = a[i][k]/p
            for j in range(k+1, len(a)):
                a[i][j] -= c*a[k][j]
    return out


def inverse(a):
    n = len(a)
    rows = [row[:] + [F(i == j) for j in range(n)] for i,row in enumerate(a)]
    for k in range(n):
        p = next(i for i in range(k,n) if rows[i][k])
        rows[k],rows[p] = rows[p],rows[k]
        value = rows[k][k]
        rows[k] = [x/value for x in rows[k]]
        for i in range(n):
            if i != k:
                value = rows[i][k]
                rows[i] = [x-value*y for x,y in zip(rows[i],rows[k])]
    return [row[n:] for row in rows]


def mm(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]


def transpose(a):
    return [list(row) for row in zip(*a)]


def psd(a):
    """Exact PSD certificate by scalar Schur elimination."""
    a = [row[:] for row in a]
    while a:
        if any(a[i][i] < 0 for i in range(len(a))):
            return False
        p = next((i for i in range(len(a)) if a[i][i] > 0), None)
        if p is None:
            return all(v == 0 for row in a for v in row)
        ix = [i for i in range(len(a)) if i != p]
        a = [[a[i][j]-a[i][p]*a[p][j]/a[p][p] for j in ix] for i in ix]
    return True


class EntryOracle:
    def __init__(self, matrix):
        self._matrix = matrix
        self.calls = []

    def __call__(self, i, j):
        key = tuple(sorted((i, j)))
        assert key not in self.calls, 'duplicate paid read'
        self.calls.append(key)
        return self._matrix[i][j]


def acquire(n, probe, budget=None):
    """Only n, a scalar callback and an optional budget enter the learner.

    Residuals and updates are exact Fractions. Floating-point noisy variants
    need separate robust error bounds and numerical certification.
    """
    if budget is not None and budget < n:
        raise ValueError('budget must cover the initial diagonal')
    cache = {}

    def read(i, j):
        key = tuple(sorted((i, j)))
        if key not in cache:
            cache[key] = F(probe(i, j))
        return cache[key]

    diagonal = [read(i, i) for i in range(n)]
    q, selected = zeros(n), []
    snapshots = []
    while True:
        residual = [diagonal[i]-q[i][i] for i in range(n)]
        assert min(residual) >= 0
        snapshots.append(dict(q=[row[:] for row in q], residual=residual,
                              calls=len(cache), pivots=selected[:]))
        if max(residual) == 0:
            return snapshots
        p = max(range(n), key=lambda i: (residual[i], -i))
        cost = sum(tuple(sorted((i, p))) not in cache for i in range(n))
        if budget is not None and len(cache)+cost > budget:
            return snapshots
        v = [read(i, p)-q[i][p] for i in range(n)]
        q = [[q[i][j]+v[i]*v[j]/residual[p] for j in range(n)] for i in range(n)]
        selected.append(p)


def consequence(t, group):
    a = [[F(i == j)-t[i][j] for j in group] for i in group]
    d = determinant(a)
    assert d > 0
    return -0.5*math.log2(float(d))


def fixture(n, rank, diagonal_noise=F(0)):
    rng = random.Random(917+n+rank)
    rows = [[F(i == j) for j in range(rank)] for i in range(rank)]
    rows += [[F(rng.randrange(-3, 4)) for _ in range(rank)] for _ in range(n-rank)]
    g = [[sum(a*b for a, b in zip(rows[i], rows[j])) + diagonal_noise*F(i == j)
          for j in range(n)] for i in range(n)]
    trace = sum(g[i][i] for i in range(n))
    # PSD and trace <= eta imply the required spectral bound.
    return [[v*F(9,10)/trace for v in row] for row in g]


def verify(t, budget=None, all_groups=False):
    n = len(t)
    oracle = EntryOracle(t)
    snapshots = acquire(n, oracle, budget)
    groups = [g for k in range(1, min(4,n)+1) for g in combinations(range(n),k)]
    if not all_groups:
        groups = random.Random(312).sample(groups, min(40,len(groups)))
    max_ratio = 0.
    for snap in snapshots:
        q, r = snap['q'], snap['residual']
        residual_matrix = [[t[i][j]-q[i][j] for j in range(n)] for i in range(n)]
        assert psd(q) and psd(residual_matrix)
        assert snap['calls'] == n+len(snap['pivots'])*n-len(snap['pivots'])*(len(snap['pivots'])+1)//2
        for i in range(n):
            for j in range(n):
                assert residual_matrix[i][j]**2 <= r[i]*r[j]
        for s in groups:
            ht, hq = consequence(t,s), consequence(q,s)
            bound = float(sum(r[i] for i in s))/(2*.1*math.log(2))
            assert -1e-11 <= ht-hq <= bound+1e-11
            jt = ht-sum(consequence(t,(i,)) for i in s)
            jq = hq-sum(consequence(q,(i,)) for i in s)
            assert abs(jt-jq) <= bound+1e-11
            if bound:
                max_ratio = max(max_ratio, (ht-hq)/bound)
    last = snapshots[-1]
    return dict(n=n, pivots=len(last['pivots']), scalar_reads=len(oracle.calls),
                full_table_reads=n*(n+1)//2, exact_reconstruction=last['q']==t,
                residual_trace=float(sum(last['residual'])),
                group_checks=len(groups)*len(snapshots),
                largest_entropy_error_over_bound=max_ratio)


def self_stress_fixture(n, stress_rank):
    """A=[I;B], N=[-B^T;I], A^T N=0; select first n constraints.

    An algebraic spring-constraint fixture, not a particle packing. Its
    response is full rank; only its complement has low rank.
    """
    rng = random.Random(821+stress_rank)
    b = [[F(i == j) if j < stress_rank else F(rng.randrange(-3,4),4)
          for j in range(n)] for i in range(stress_rank)]
    identity = [[F(i == j) for j in range(n)] for i in range(n)]
    a = identity + b
    null = [[-b[j][i] for j in range(stress_rank)] for i in range(n)]
    null += [[F(i == j) for j in range(stress_rank)] for i in range(stress_rank)]
    assert mm(transpose(a),null) == [[F(0)]*stress_rank for _ in range(n)]
    small_inverse = inverse(mm(transpose(null),null))
    projector = mm(mm(null,small_inverse),transpose(null))
    assert mm(projector,projector)==projector
    assert sum(projector[i][i] for i in range(len(projector)))==stress_rank
    k = mm(transpose(a),a)
    k_inverse = [[identity[i][j]-projector[i][j] for j in range(n)] for i in range(n)]
    assert mm(k,k_inverse)==identity
    t = [[F(9,10)*x for x in row] for row in k_inverse]
    assert determinant(t)>0
    return t


def verify_complement(t, budget=None, all_groups=False):
    n,eta = len(t),F(9,10)
    oracle = EntryOracle(t)
    def defect_probe(i,j):
        return eta*F(i == j)-oracle(i,j)
    snapshots = acquire(n,defect_probe,budget)
    groups = [g for k in range(1,min(4,n)+1) for g in combinations(range(n),k)]
    if not all_groups:
        groups=random.Random(125).sample(groups,min(40,len(groups)))
    for snap in snapshots:
        that = [[eta*F(i == j)-snap['q'][i][j] for j in range(n)] for i in range(n)]
        residual = [[that[i][j]-t[i][j] for j in range(n)] for i in range(n)]
        assert psd(that) and psd(residual)
        for s in groups:
            upper,truth = consequence(that,s),consequence(t,s)
            bound = float(sum(snap['residual'][i] for i in s))/(2*.1*math.log(2))
            assert -1e-11<=upper-truth<=bound+1e-11
            jupper = upper-sum(consequence(that,(i,)) for i in s)
            jtruth = truth-sum(consequence(t,(i,)) for i in s)
            assert abs(jupper-jtruth)<=bound+1e-11
    last = snapshots[-1]
    exact = all(x==0 for x in last['residual'])
    if exact:
        assert all(eta*F(i == j)-last['q'][i][j]==t[i][j] for i in range(n) for j in range(n))
    return dict(n=n,response_full_rank=determinant(t)>0,acquired_complement_dimensions=len(last['pivots']),
                scalar_reads=len(oracle.calls),full_table_reads=n*(n+1)//2,
                exact_reconstruction=exact,group_checks=len(groups)*len(snapshots),
                residual_trace=float(sum(last['residual'])))


def main():
    results = {}
    for rank in (1,2,4):
        t = fixture(24,rank)
        result = verify(t)
        assert result['exact_reconstruction'] and result['pivots']==rank
        results[f'rank_{rank}'] = result
    results['budget_96_rank4'] = verify(fixture(24,4),budget=96)
    assert results['budget_96_rank4']['scalar_reads']==90
    results['full_rank'] = verify(fixture(8,2,F(1,20)),all_groups=True)
    assert results['full_rank']['exact_reconstruction'] and results['full_rank']['pivots']==8
    assert results['full_rank']['scalar_reads']==36
    for s in (1,2,4):
        result=verify_complement(self_stress_fixture(24,s))
        assert result['exact_reconstruction'] and result['acquired_complement_dimensions']==s
        results[f'self_stress_rank_{s}']=result
    results['self_stress_exhaustive']=verify_complement(self_stress_fixture(8,2),all_groups=True)
    results['self_stress_budget96']=verify_complement(self_stress_fixture(24,4),budget=96)
    # Matching transcript, different consequence: no unrestricted completion guarantee.
    t0 = [[F(9,20)*F(i==j) for j in range(4)] for i in range(4)]
    t1 = [row[:] for row in t0]
    t1[0][1] = t1[1][0] = F(2,5)
    assert psd(t0) and psd(t1)
    assert psd([[F(9,10)*F(i==j)-t1[i][j] for j in range(4)] for i in range(4)])
    assert all(t0[i][j]==t1[i][j] for i in range(4) for j in range(i,4) if (i,j)!=(0,1))
    h0,h1 = consequence(t0,(0,1)),consequence(t1,(0,1))
    results['indistinguishable_pair'] = dict(h0_bits=h0,h1_bits=h1,
                                           minimum_worst_case_absolute_error=(h1-h0)/2)
    target = Path(__file__).with_name('certified-boundary-acquisition-checks.json')
    target.write_text(json.dumps(results,indent=2)+'\n')
    print(json.dumps(results,indent=2))


if __name__ == '__main__':
    main()
