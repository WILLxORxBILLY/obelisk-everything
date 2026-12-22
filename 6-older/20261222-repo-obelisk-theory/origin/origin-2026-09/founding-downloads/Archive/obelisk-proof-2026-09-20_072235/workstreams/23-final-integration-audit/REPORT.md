# Final adversarial integration audit

## Verdict

**One blocking presentation/interface defect remains; the mathematics passes after the narrow correction below.** The defect is in the claimed `L2 -> frontier` input signature in workstream 22 §6, not in U1/U2, Theorem 10's scalar calculation, the positive-work identity, or the cone certificate.

The displayed package law `P_e` is the marginal of a richer typed state. `P_e` plus an unpaired multiset of threshold costs does **not**, by itself, identify an adoption-reviewed frontier. The executed controller actually retains more: exposure `e`, gain/threshold by type, target-token assignment, fixed-`r` assignment, and each type's adoption state. The report must either expose that richer state or truthfully say that the frontier is driven only by the exogenous exposure and threshold schedule while `P_e` is a simultaneously realized but causally unused output.

Subject to that correction, the accepted scope is: one editor-proposed finite conditional realization couples a typed Bayesian threshold schedule to a declared `kappa`, the Theorem 10 review/hold allocation law, and an exact anisotropic residual-volume lift. It is not a universal social law, empirical calibration, author-ratified metric, potency operator, or interpretation of `T3`.

## Blocking finding B1 — the displayed marginal is not the controller state

Workstream 22 lines 225–233 displays

```text
(P_2,P_4,{c_j}) -> reviewed frontier -> (kappa_0,kappa_1)
```

but lines 195–219 define `P_e` only as a probability law on packages. This pushforward has discarded type identity and its association with `c_j`, target token, fixed `r`, and adoption status. The checker does not operate on only that display: `gains`, `targets`, `r_fixed`, and the numerical exposure are retained in lines 154–202.

Exposure is indispensable even for the weaker threshold-only calculation. With the same four costs `{1,2,4,8}`, the package marginal is unchanged for every exposure in `[2,4)`, but

```text
Delta(2)=min{c-2:c>2}=2,
Delta(3)=min{c-3:c>3}=1.
```

`audit_check.py` executes this exact counterexample. Thus an unlabeled package law and cost multiset cannot recover the increment. The subscript in `P_2` or `P_4` can retain exposure as notation, but then exposure—not the values of the marginal—is doing the work.

### Minimal truthful correction

Choose one of these two corrections; do not keep the current causal arrow.

**Preferred if the intended claim is genuinely L2/adoption-reviewed:** introduce the typed review law

```text
nu_e = sum_j w_j delta_(j,c_j,b_j,rFixed_j,A_j(e)),
P_e = (package projection)_# nu_e,
Delta(e,nu_e) = min{c_j-e : c_j>e},
kappa(e_1)/kappa(e_0) = Delta(e_1,nu_e1)/Delta(e_0,nu_e0).
```

State explicitly that the controller retains `e` and the type/cost/adoption association; `P_e` is only its package marginal. For this deterministic threshold witness, `c_j>e` is equivalent to “target not yet adopted,” but that equivalence is a model assumption, not recoverable from the marginal alone. Then replace the arrow by

```text
(nu_2,e=2; nu_4,e=4) -> reviewed typed frontier
-> (kappa_0,kappa_1)=(1,2) -> rho(u)=kappa/u
-> allocation/gap law -> d=G^{-1}(q).
```

**Smaller textual correction if no adoption-derived controller is intended:** replace the first arrow by

```text
(e=2,4,{c_j}) -> threshold frontier -> (kappa_0,kappa_1).
```

Then say that `P_2,P_4` are jointly realized and checked but are not inputs to this frontier rule. This preserves all executed numbers but weakens the advertised `L2 -> frontier` coupling to the truth the code currently establishes.

No universal metric, semantic potency operator, or `T3` identity is needed for either fix.

## U1/U2 audit — pass

### U1 polynomial and enclosure

For `f(theta)=1+eta sin^2(2theta)`, the moments

```text
I1 = pi(2+eta),
I2 = pi(2+2eta+3eta^2/4)
```

are correct. Splitting the body into lower buffer, middle shell, and upper buffer yields exactly

```text
G(d) = (RH I1/2 + pi R^2)d
     + (H I2/2 + R I1)d^2
     + I2 d^3.
```

The two buffer cubic halves sum to `I2 d^3`; no cap term is missing. For the executed `R=2,H=3,eta=3/5`, the coefficients divided by `pi` are exactly `11.8`, `10.405`, and `3.47`, all positive.

`K subset int(W_d)` is valid: lateral points have uniform positive radial clearance, base points have a lower vertical buffer, and the apex has both upper vertical and radial clearance. If `d_1<d_2`, the old vertical endpoints lie strictly inside the new interval and every common-slice radius increases by `(d_2-d_1)f(theta)>0`; hence `W_d1 subset int(W_d2)`. Removing the fixed `K` preserves residual inclusion, and `G(d_2)-G(d_1)>0` proves a positive-volume difference.

### Hausdorff approach

The middle-shell excess is at most `d(1+eta)`. A buffer point is within at most

```text
d sqrt(1+(1+eta)^2)
```

of the base disk or apex. Since `K subset W_d`, this one-sided bound is the Hausdorff bound and tends to zero. This proves approach, not finite-time boundary occupation.

### U2 inverse regularity

All coefficients are positive, so `G'(d)>=G'(0)>0` on `[0,infinity)`. Therefore `G:(0,infinity)->(0,infinity)` is strictly increasing and onto; its inverse extends continuously to zero, is `C^1` on the positive axis, and is globally Lipschitz with constant at most `1/G'(0)`. Composition with an absolutely continuous positive `q` is absolutely continuous, and the a.e. chain rule gives

```text
d' = q'/G'(d).
```

The exact volume identity and sign/order transfer follow. The checker numerically confirmed all 121 sampled inversions, but the theorem itself rests on the written argument.

## Joint witness and Theorem 10 — pass after B1

The executed parameters match Theorem 10 exactly:

- three tokens: `p,n,r`;
- four gains: `2,1,1/2,1/4`;
- threshold costs: `1,2,4,8` from log prior odds `-2` and posterior-odds threshold `1`;
- allocation sensitivities: `1,4`;
- alternative return `2/5`, review interval `3`, opening coefficient `3/10`;
- `kappa_0=1`, `kappa_1=2`.

The copied unified executable passed **425** checks. The copied exact Theorem 10 executable passed **338** checks. Both give

```text
a0 = 0.7812418048659365...
q1 = 0.2360467466378090...
a1 = 0.3372584505148209...
q2 = 0.3500731695922273...
```

so the first epoch contracts and the second expands while the gap remains positive.

The held-epoch productive-work identity is correct:

```text
a tau = kappa log(q_start/q_end) + kappa delta tau.
```

The independent 80-digit rerun gave zero decimal residual in both phases. Phase 1's displacement term is negative because net volume expands; productive input `a tau` remains positive and is outweighed by opening. Exposure remains an external evidence input and is not charged to productive work; any shared-budget claim would require an additional law.

## Cone certificate — pass with strict scope boundary

The Lean carrier is literally

```text
solidCone3 1 1 = {p : R^3 | 0<=z<=1 and ||(x,y)||<=1-z},
```

with Euclidean horizontal norm, so its cross-sections are disks. It is not the unit ball. The ball appearing in the proof is only the contained open ball `ball unitConeCenter (1/8)`, used to prove an interior point and positive cone volume.

The copied certificate compiled under pinned Lean 4.34.0/Mathlib with exit `0`; the source scan found no `sorry`, `admit`, `sorryAx`, custom `axiom`, or `native_decide`.

Scope must remain exactly:

1. **Machine-proved for the unit cone (`R=H=1`):** compactness, convexity, explicit interior point, positive 3D volume, and the specialized homothetic enclosure/nesting/cubic residual consequences.
2. **Machine-proved generically conditional on hypotheses:** homothety results for arbitrary compact convex bodies with an interior center and, where needed, positive volume.
3. **Written only for general positive `R,H`:** the cone-specific compactness, convexity, interior-ball, and positive-volume argument.
4. **Not claimed:** a machine proof of the general `pi R^2 H/3` cone-volume formula or a Lean proof of U1's anisotropic body.

## Distributional sufficiency, axes, and `T3` — pass

- D1 correctly requires at least two distinguishable finite discrete patterns for a non-point-mass law; nonempty compatibility alone is not enough.
- D2 is explicitly functional sufficiency for a selected law, not statistical sufficiency for an unknown parameter.
- D3's affine criterion is correct on finite `Z`; the binary one-belief exception is preserved. Unary marginals still do not determine multi-belief dependence or network placement.
- D4 correctly proves non-entailment by opposite constitutive signs and limits monotonicity claims to instantaneous matched-state comparisons.
- Axis placement, Euclidean metric, horizontal path class, anisotropic profile, and pole alignment are all labeled implementation choices. U3/A1 does not claim unrestricted 3D shortest paths, truth, or potency.
- `T3` is preserved literally and remains unmapped. The alternatives `T3=q`, `T3=q'`, isolated zero, zero plateau, asymptotic zero, and zero window average are correctly separated. No rename to `L3` occurs.

I found no additional blocking overclaim in `EXTENSIONS.md`.

## Accepted theorem scope and unresolved author-level meanings

After B1, the package proves conditional mathematical coherence and exact consequences for the displayed constructions. It does not prove empirical applicability or a framework-wide causal law.

Still unresolved at author level:

1. what `T3` denotes and what “not measurable by time” means;
2. any mapping between `T3` and `L3`, `q`, `q'`, an apex, or an averaging operation;
3. an author-ratified placement map or numerical scale for arbitrary semantic content;
4. an author-ratified metric/path class for the qualitative shortest-path claim;
5. a truth valuation or semantic-potency order and any relation of either to distance;
6. empirical adoption instruments, likelihood channels, exposure process/cost, population weights, frontier normalization, density bridge, allocation response, opening process, and school-boundary rule.

These are genuine interpretation/calibration boundaries, not proof gaps to close by invention.

## Verification artifacts

- `audit_check.py` / `AUDIT_CHECK_OUTPUT.json` — exact coefficient signs, exposure insufficiency witness, exact Theorem 10 and work-identity rerun.
- `check_unified_copy.py` / `CHECK_OUTPUT.json` / `unified_stdout.txt` — isolated rerun of workstream 22; 425 checks passed.
- `integrated_witness_copy.py` / `integrated_witness.json` / `integrated_stdout.txt` — isolated exact rerun of Theorem 10; 338 checks passed.
- `ConeCertificate.copy.lean` / `cone_verifier.log` — isolated source copy and successful Lean compile.

Shared source files were not edited.
