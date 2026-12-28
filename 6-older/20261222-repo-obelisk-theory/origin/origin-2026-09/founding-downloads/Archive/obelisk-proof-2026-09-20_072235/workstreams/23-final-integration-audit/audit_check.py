#!/usr/bin/env python3
"""Independent final-audit checks; synthetic witness only."""
from decimal import Decimal as D, getcontext
import json
from pathlib import Path

getcontext().prec = 80
ROOT = Path(__file__).resolve().parent

# U1 coefficients and endpoint/inverse facts for executed R,H,eta.
R, H, eta = D(2), D(3), D(3) / 5
# pi cancels from sign checks; record coefficients divided by pi exactly.
i1_pi = 2 + eta
i2_pi = 2 + 2 * eta + D(3) * eta * eta / 4
A_pi = R * H * i1_pi / 2 + R * R
B_pi = H * i2_pi / 2 + R * i1_pi
C_pi = i2_pi
assert min(A_pi, B_pi, C_pi) > 0

# Same displayed adoption law can persist over an interval of exposures.
gains = (D(2), D(1), D('0.5'), D('0.25'))
costs = tuple(D(2) / g for g in gains)
targets = ('p', 'n', 'p', 'n')
r_fixed = (True, False, True, False)

def typed_packages(e):
    rows = []
    for j, c in enumerate(costs):
        package = set()
        if e >= c:
            package.add(targets[j])
        if r_fixed[j]:
            package.add('r')
        rows.append((j, c, tuple(sorted(package))))
    return rows

def marginal(e):
    out = {}
    for _, _, package in typed_packages(e):
        out[package] = out.get(package, D(0)) + D(1) / 4
    return out

def frontier_increment(e):
    return min(c - e for c in costs if c > e)

assert costs == (D(1), D(2), D(4), D(8))
assert marginal(D(2)) == marginal(D(3))
assert frontier_increment(D(2)) == D(2)
assert frontier_increment(D(3)) == D(1)
# Therefore marginal plus the unpaired cost multiset does not determine the
# increment unless exposure is retained. The typed rows retain association.

# Theorem 10 exact parameter and work-identity rerun.
def sigmoid(x):
    return D(1) / (D(1) + (-x).exp())
def allocation(ret):
    return (sigmoid(ret - D(2)/5) + sigmoid(4*(ret-D(2)/5))) / 2
q0, k0, k1, tau, delta = D(1), D(1), D(2), D(3), D(3)/10
a0 = allocation(q0/k0)
q1 = q0 * (tau*(delta-a0/k0)).exp()
a1 = allocation(q1/k1)
q2 = q1 * (tau*(delta-a1/k1)).exp()
work_errors = []
for start, end, a, k in ((q0,q1,a0,k0),(q1,q2,a1,k1)):
    err = a*tau - k*(start/end).ln() - k*delta*tau
    assert a*tau > 0
    assert abs(err) < D('1e-70')
    work_errors.append(str(err))
assert q1 < q0 and q2 > q1 > 0

result = {
    'status': 'passed',
    'u1_coefficients_divided_by_pi': {'linear': str(A_pi), 'quadratic': str(B_pi), 'cubic': str(C_pi)},
    'threshold_costs': [str(x) for x in costs],
    'same_marginal_counterexample': {
        'exposures': ['2', '3'],
        'frontier_increments': [str(frontier_increment(D(2))), str(frontier_increment(D(3)))],
        'explanation': 'P_e is unchanged on [2,4), so exposure is required to recover the exact frontier increment.'
    },
    'typed_state_example_at_2': [(j, str(c), list(pkg)) for j,c,pkg in typed_packages(D(2))],
    'theorem10': {'q0': str(q0), 'q1': str(q1), 'q2': str(q2), 'a0': str(a0), 'a1': str(a1)},
    'work_identity_errors': work_errors
}
(ROOT/'AUDIT_CHECK_OUTPUT.json').write_text(json.dumps(result, indent=2, sort_keys=True)+'\n')
print(json.dumps({'status': result['status'], 'same_marginal_counterexample': result['same_marginal_counterexample'], 'work_identity_errors': work_errors}, indent=2))
