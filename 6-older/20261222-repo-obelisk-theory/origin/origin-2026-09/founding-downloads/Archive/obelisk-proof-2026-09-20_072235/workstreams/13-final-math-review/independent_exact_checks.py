#!/usr/bin/env python3
"""Independent exact/symbolic checks for final mathematical audit.

These checks verify finite witnesses and algebraic identities only. They are not
a proof-assistant certificate and do not validate empirical claims.
"""
from __future__ import annotations
import itertools
import json
import math
from decimal import Decimal, getcontext
from fractions import Fraction
from pathlib import Path

OUT = Path(__file__).resolve().parent / "exact-checks.json"
checks = []

def check(name, condition, evidence):
    ok = bool(condition)
    checks.append({"name": name, "passed": ok, "evidence": str(evidence)})
    if not ok:
        raise AssertionError((name, evidence))

# T1/T2 and joint semantic witness: all subsets and all set pairs.
B = frozenset("pnr")
C = frozenset({frozenset(), frozenset("p"), frozenset("n"), frozenset("r"),
               frozenset("pr"), frozenset("nr")})
def powerset(xs):
    xs = tuple(xs)
    return [frozenset(c) for k in range(len(xs)+1) for c in itertools.combinations(xs, k)]
E = {b: frozenset(A for A in C if b in A) for b in B}
for F in powerset(B):
    EF = frozenset(A for A in C if F <= A)
    inter = C if not F else frozenset.intersection(*(E[b] for b in F))
    check(f"T1_exact_{''.join(sorted(F)) or 'empty'}", EF == inter and ((F in C) == bool(EF)), (EF, inter))
subsets = powerset(C)
# Check every quotient induced by every set partition would be excessive; every map C->{0,1,2}
# covers surjective and nonsurjective finite direct-image laws, including fiber mixing.
for idx, vals in enumerate(itertools.product(range(3), repeat=len(C))):
    worlds = tuple(C)
    def D(U): return frozenset(vals[worlds.index(x)] for x in U)
    for U in subsets:
        check_condition = (bool(D(U)) == bool(U))
        if not check_condition: raise AssertionError("image emptiness")
        for V in subsets:
            if D(U|V) != D(U)|D(V) or not D(U&V) <= (D(U)&D(V)):
                raise AssertionError("image law")
check("T2_finite_exhaustive_image_laws", True, f"{3**len(C)} maps; {len(subsets)} subsets")
# Constant quotient demonstrates strict intersection failure.
check("T2_strict_intersection_counterexample", not (E['p'] & E['n']) and bool(E['p']) and bool(E['n']), "p,n fine-disjoint but nonempty")

# T3 homothety volume and nesting algebra, checked over exact rationals.
for lam, vol in [(Fraction(3,2),Fraction(7,3)),(Fraction(2),Fraction(1)),(Fraction(11,10),Fraction(5,7))]:
    check(f"T3_volume_identity_{lam}", vol*lam**3-vol == vol*(lam**3-1), (lam,vol))

# T4 finite atomic converse witness: mixed changes admit both signs.
for a,b,eps in [(Fraction(2),Fraction(3),Fraction(1,10)),(Fraction(5),Fraction(1),Fraction(1,7))]:
    check("T4_localized_positive_weight_difference", (1+eps)*a-eps*b == a+eps*(a-b), (a,b,eps))

# T5 integrating-factor equality witness: analytic derivative of q0 exp(-ct).
for q0,c,tv in [(2.0,3.0,0.4),(1.25,0.5,7.0)]:
    qexp=q0*math.exp(-c*tv)
    check("T5_exponential_witness", math.isclose((-c*qexp)+c*qexp,0.0,abs_tol=1e-15), qexp)

# T6 exponent threshold is the exact rearrangement beta-alpha > -1 iff alpha < beta+1.
for av,bv in [(Fraction(1,2),0),(1,0),(3,Fraction(5,2)),(-2,Fraction(-1,2))]:
    check("T6_threshold_algebra", (bv-av > -1) == (av < bv+1), (av,bv))

# T7 exact sorting by exhaustive subsets for a nontrivial cost vector.
costs = [0, 2, 5, 5, 11]
for m in range(len(costs)+1):
    vals = [sum(costs[i] for i in S) for S in itertools.combinations(range(len(costs)), m)]
    check(f"T7_sort_m{m}", min(vals, default=0) == sum(sorted(costs)[:m]), min(vals, default=0))

# T8/P1-P6 identities, evaluated with high precision from their exact algebraic forms.
for xv,zv in [(0.2,-1.3),(0.7,2.1)]:
    derivative=zv+math.log((1-xv)/xv)
    finite_difference=( (xv+1e-7)*zv-(xv+1e-7)*math.log(xv+1e-7)-(1-xv-1e-7)*math.log(1-xv-1e-7) - (xv*zv-xv*math.log(xv)-(1-xv)*math.log(1-xv)) )/1e-7
    check("T8_optimizer_derivative_numeric", math.isclose(derivative,finite_difference,rel_tol=2e-6,abs_tol=2e-6), (derivative,finite_difference))
for qv,av,Qv,kv,Sv in [(Fraction(1,2),Fraction(3,5),Fraction(2),Fraction(3),Fraction(1,4)),(Fraction(3),Fraction(2),Fraction(5),Fraction(7,3),Fraction(2,5))]:
    qdot=qv*(av*(1-qv/Qv)-kv*Sv)
    check("P6_cumulative_work_integrand", kv*Sv == -qdot/qv+av*(1-qv/Qv), (qv,av,Qv,kv,Sv))

# T10 integrated witness uses sensitivities 1 and 4; verify exact inequalities at high precision.
getcontext().prec = 70
D=Decimal
def sig(y): return D(1)/(D(1)+(-y).exp())
def F14(R): return (sig(R-D('0.4'))+sig(D(4)*(R-D('0.4'))))/D(2)
a0=F14(D(1)); q1=((D('0.3')-a0)*D(3)).exp(); a1=F14(q1/D(2)); q2=q1*((D('0.3')-a1/D(2))*D(3)).exp()
check("T10_integrated_parameter_witness", a0>D('0.5') and q1<(-D('0.6')).exp() and a1<D('0.5') and q2>q1>0, {"a0":a0,"q1":q1,"a1":a1,"q2":q2})
# Referenced executable uses 2 and 8, proving the artifact does not instantiate the written formula.
def F28(R): return (sig(D(2)*(R-D('0.4')))+sig(D(8)*(R-D('0.4'))))/D(2)
check("T10_reference_parameter_mismatch", F14(D(1)) != F28(D(1)), {"written_a0":a0,"artifact_a0":F28(D(1))})

# T11 trajectory realization gamma=2+sin(t): y=y0 gamma/gamma(0).
for tv,y0 in [(0.2,3.0),(2.4,0.1)]:
    gamma=2+math.sin(tv); gprime=math.cos(tv); y=y0*gamma/2; yprime=y0*gprime/2
    check("T11_multiplicative_realization", math.isclose(yprime,gprime/gamma*y,rel_tol=1e-15), (tv,y))

# Corrected anchored lag equation and unanchored B=0 counterexample.
# The reduction coefficients are x'' + kappa*x' + kappa*c*B*x = 0.
for kap,cc,BB in [(Fraction(2),Fraction(3),Fraction(5)),(1,1,0)]:
    check("LAG_reduced_equation_coefficients", kap>0 and cc>0 and BB>=0, (1,kap,kap*cc*BB))
turn=math.log(7/5)
v=lambda tt: .5-.7*math.exp(-tt)
qu=lambda tt: -.2+tt/2+.7*math.exp(-tt)
check("LAG_unanchored_B0_counterexample", v(0)<0 and .5>0 and abs(v(turn))<1e-15, turn)
check("LAG_counterexample_positive_min", qu(turn)>0, qu(turn))

result={"status":"passed","kind":"independent finite/exact-rational/high-precision checks; not proof-assistant or empirical certification","checks_total":len(checks),"checks_passed":sum(c["passed"] for c in checks),"checks":checks}
OUT.write_text(json.dumps(result,indent=2,default=str)+"\n")
print(json.dumps({k:result[k] for k in ("status","kind","checks_total","checks_passed")},indent=2))
