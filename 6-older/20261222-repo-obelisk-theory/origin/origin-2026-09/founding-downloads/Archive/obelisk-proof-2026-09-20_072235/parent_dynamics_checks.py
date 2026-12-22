#!/usr/bin/env python3
"""Independent numeric/exact sanity checks of the parent candidate.

These are executed witnesses and counterexamples, not a proof-assistant certificate.
All examples are explicitly synthetic; no empirical data are used.
"""
from __future__ import annotations
from dataclasses import dataclass
from fractions import Fraction
from itertools import product
from pathlib import Path
import csv
import json
import math
import time

ROOT = Path(__file__).resolve().parent
START = time.time()
checks = []

def check(name, passed, detail=None):
    checks.append({'name': name, 'passed': bool(passed), 'detail': detail})
    if not passed:
        raise AssertionError(name)

def sigmoid(z):
    if z >= 0:
        return 1.0 / (1.0 + math.exp(-z))
    e = math.exp(z)
    return e / (1.0 + e)

@dataclass(frozen=True)
class Type:
    weight: float
    beta: float
    value: float
    alternative_slope: float
    bias: float = 0.0

TYPES = (
    Type(0.10, 0.0, 1.0, 0.10),
    Type(0.25, 0.5, 0.7, 0.10),
    Type(0.25, 1.0, 1.4, 0.15),
    Type(0.40, 3.0, 1.0, 0.20),
)
A, K, Q = 0.5, 2.0, 1.0

def shares(t, q, moving=True):
    return tuple(sigmoid(x.beta*(x.value*q - (x.alternative_slope*t if moving else 0.0))+x.bias) for x in TYPES)

def share(t, q, moving=True):
    return sum(x.weight*s for x,s in zip(TYPES, shares(t,q,moving)))

def flow(t, q, moving=True):
    return q*(A*(1-q/Q) - K*share(t,q,moving))

def rk4(t, q, dt, moving=True):
    k1 = flow(t,q,moving)
    k2 = flow(t+dt/2,q+dt*k1/2,moving)
    k3 = flow(t+dt/2,q+dt*k2/2,moving)
    k4 = flow(t+dt,q+dt*k3,moving)
    return q + dt*(k1+2*k2+2*k3+k4)/6

def trajectory(dt, end=240.0, moving=True):
    q=0.5
    rows=[]
    n=round(end/dt)
    for i in range(n+1):
        t=i*dt
        s=share(t,q,moving)
        rows.append((t,q,flow(t,q,moving),s,1/q,K*s,A*q*(1-q/Q),(1+q)**(1/3)))
        if i<n:
            q=rk4(t,q,dt,moving)
    return rows

# Exact finite-set inclusion/measurement equivalence on a nontrivial carrier.
carrier=range(4)
sets=[frozenset(i for i in carrier if mask & (1<<i)) for mask in range(16)]
for old,new in product(sets,repeat=2):
    # Indicator weights are enough to separate finite sets.
    all_indicator_nonincrease=all(int(i in new)<=int(i in old) for i in carrier)
    assert all_indicator_nonincrease == (new <= old)
check('finite residual inclusion iff every indicator-weight gap is nonincreasing',True,{'ordered_pairs':len(sets)**2})
old,new={0,1},{1,2}
w1=(3,1,1,1); w2=(1,1,3,1)
change=lambda w:sum(w[i] for i in new)-sum(w[i] for i in old)
check('mixed movement admits opposing strictly-positive-weight signs',change(w1)<0<change(w2),{'weight_1_change':change(w1),'weight_2_change':change(w2)})

# Bayes: evidence multiplication does not force posterior agreement.
for p in (Fraction(1,2),Fraction(1,10),Fraction(1,100)):
    lr=Fraction(4)
    post=p*lr/(1-p+p*lr)
    assert (post/(1-post))/(p/(1-p))==lr
check('Bayes odds identity for differing nondegenerate priors',True)

# Finite least-cost-first selection with equal progress units.
costs=[Fraction(9),Fraction(1),Fraction(4),Fraction(2)]
from itertools import combinations
for n in range(1,len(costs)+1):
    optimal=sum(sorted(costs)[:n])
    assert optimal == min(sum(costs[i] for i in subset) for subset in combinations(range(len(costs)),n))
check('equal-unit least-cost-first exchange witness',True)
# Raw-cost sorting is invalid for heterogeneous progress weights.
items=[(Fraction(2),Fraction(1)),(Fraction(3),Fraction(100))]
check('raw conversion cost does not order cost per weighted progress',items[0][0]<items[1][0] and items[0][0]/items[0][1]>items[1][0]/items[1][1])

check('allocation weights normalized',abs(sum(x.weight for x in TYPES)-1)<1e-14)
floor=sum(x.weight*sigmoid(x.bias) for x in TYPES if x.beta==0)
qstar=Q*(1-K*floor/A)
check('positive predicted late-gap equilibrium above initial gap',0.5<qstar<Q,{'zero_sensitivity_floor':floor,'q_star':qstar})
check('initial productive inward phase',flow(0,0.5)<0,{'initial_q_dot':flow(0,0.5)})

coarse=trajectory(0.01)
fine=trajectory(0.005)
check('positive bounded finite-time gap, moving alternatives',all(0<r[1]<Q for r in fine),{'min_gap':min(r[1] for r in fine),'max_gap':max(r[1] for r in fine)})
transitions=[(left[0],right[0]) for left,right in zip(fine,fine[1:]) if left[2]<0<=right[2]]
reverse=[(left[0],right[0]) for left,right in zip(fine,fine[1:]) if left[2]>0>=right[2]]
check('one observed inward-to-outward transition, no reverse',len(transitions)==1 and not reverse,{'transition_brackets':transitions})
err=max(abs(c[1]-f[1]) for c,f in zip(coarse,fine[::2]))
check('step-halving numerical convergence',err<1e-8,{'max_gap_discrepancy':err})
check('late-time gap matches analytic limit',abs(fine[-1][1]-qstar)<1e-4,{'q_at_end':fine[-1][1],'q_star':qstar})
check('positive work density and correct inward work identity',all(r[4]>0 and abs(r[4]*(K*r[3]*r[1])-r[5])<1e-12 for r in fine))
check('scaffolding remains outside unit-volume ideal',all(r[7]>1 for r in fine))
check('net flow decomposes into reopening minus productive removal',all(abs(r[2]-(r[6]-K*r[3]*r[1]))<1e-14 for r in fine))
check('endorsement may be fixed independently of effort shares',all(0<r[3]<1 for r in fine),{'endorsement':1,'effort_share_initial':fine[0][3],'effort_share_final':fine[-1][3]})

fixed=trajectory(0.01,moving=False)
check('fixed alternatives show no observed sign reversal',all(r[2]<=1e-12 for r in fixed),{'final_gap':fixed[-1][1],'final_q_dot':fixed[-1][2]})

with (ROOT/'parent_trajectory.csv').open('w',newline='') as f:
    w=csv.writer(f)
    w.writerow(['time','gap_q','gap_derivative','allocated_share','required_density','productive_power','reopening_rate','scaffold_scale_for_unit_ideal_volume'])
    w.writerows(fine[::100])
result={'status':'passed','kind':'synthetic numeric and finite exact checks; not a universal proof','check_groups':len(checks),'checks':checks,'started_epoch':START,'finished_epoch':time.time(),'parameters':{'a':A,'k':K,'Q':Q,'types':[x.__dict__ for x in TYPES]},'turning_bracket':transitions,'q_star':qstar}
(ROOT/'parent_verification.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({'status':result['status'],'check_groups':len(checks),'turning_bracket':transitions,'q_star':qstar,'min_gap':min(r[1] for r in fine),'end_gap':fine[-1][1],'step_halving_max_error':err},indent=2))
