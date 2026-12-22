# Independent final mathematical audit

## Verdict

**The conditional mathematical core is sound, but the integrated package is not cleanly PASS as written.** The numbered results have valid proofs after small domain clarifications, the repaired nonautonomous reversal and anchored lag theorems are correct, and the joint construction is mathematically coherent. I found no counterexample to Theorems 1–3, 5–6, or 8–11 under their intended hypotheses.

There are four integration defects:

1. **Theorem 4 is undefined under its literal quantifier** because it quantifies over every bounded strictly positive `w` without requiring measurability. Its intended measurable-weight theorem is correct.
2. **Theorem 7 omits the domain of `m`**; `C(m)` and `c_(m+1)` are not defined for arbitrary `m`. Its intended finite sorting theorem is correct for `0<=m<=N`, with the next marginal only for `m<N`.
3. **Theorem 10's written witness is not the witness in its linked executable artifact.** `PROOF.md` uses allocation sensitivities `1,4`, while `workstreams/08-composition/witness.py` and its report use `2,8`. Both parameterizations independently satisfy the displayed contraction/expansion inequalities, but the existing execution does not verify the integrated formulas or their reported endpoints.
4. **The geometry is mathematically valid but semantically mistyped in places.** The source contract calls the ideal an unoccupied boundary/core. `PROOF.md` and `PARENT_ALLOCATION_THEOREM.md` sometimes call the solid `K` the ideal, while also putting semantic display regions inside `K`. The minimal source-faithful repair is to call `K` the enclosed reference/semantic carrier and `I=boundary K` the target ideal surface. This does not alter any homothety or ODE proof.

No assumption used to prove the principal reversal is vacuous: the hypotheses admit the recorded four-type example. The anchored lag family is also nonempty (subject to `B q_star<=d/c`, which follows from the anchor plus `A0>=0`). Reopening, allocation response, density, likelihood channels, and the adoption-to-density bridge remain constitutive assumptions, not derived social laws.

## Numbered theorems in `PROOF.md`

| Result | Verdict | Audit and minimal repair |
|---|---|---|
| **Theorem 1 — exact finite joint nonrejection** | **PASS** | Downward closure gives both directions, including `F=empty`. It handles higher-order incompatibility. No valuation or completeness is smuggled in. Independent exhaustive check passed all eight packages of the `{p,n,r}` witness. |
| **Theorem 2 — survival under quotient loss** | **PASS** | Direct image preserves emptiness (for any function), unions, and inclusion; only the stated direction for intersections is general. Boolean operations are recovered on saturated sets. The propagated joint region `D(E_F)`, not intersection of unary coarse images, preserves the compatibility query. Independent checks covered all `3^6=729` maps on the six-world witness and all set pairs. |
| **Theorem 3 — homothetic scaffold** | **PASS mathematically; semantic repair required** | Convexity and an interior center imply `K` is strictly inside every dilation; determinant scaling gives the volume and nesting claims. Add `R,H>0` where the cone is first defined. Rename the solid carrier/reference body and define the authorial target as `I=boundary K`; do not call occupied/displayed interior regions the unoccupied ideal. |
| **Theorem 4 — all-positive-weight converse** | **FAIL as literally stated; PASS after minimal repair** | `integral_A w dmu` is not defined for arbitrary bounded positive nonmeasurable `w`. Replace the quantified class by bounded **measurable** `w>0` (pointwise or a.e.) on the finite-measure relevant region `A union B`. Then the proof is correct: `w=1_(B\A)+epsilon` detects any positive added set, strict nested removal is strict for every positive weight, and localizing on either changed part gives opposite signs for mixed change. No sigma-finiteness is needed because `A,B` already have finite measure. |
| **Theorem 5 — finite-time positivity barrier** | **PASS** | For an absolutely continuous `q` and locally integrable nonnegative `k`, the integrating factor is absolutely continuous and yields the bound. This is an invariance consequence, not an existence/uniqueness theorem; the text correctly says so. State the time interval as `[0,T)` for complete quantification. |
| **Theorem 6 — last-mile classification** | **PASS under the stated two-sided asymptotics** | Multiplying the two comparisons gives integrand comparable to `s^(beta-alpha)`; the threshold is exactly `alpha<beta+1`. Two-sided positive power bounds transfer the same integral test to elapsed time. A finite upper bound is sufficient (not necessary) to rule out finite arrival when work is infinite; local integrability of power through a claimed finite endpoint is the sharp condition. Finite work does not force arrival without power persistence. The theorem correctly separates work, arrival, and density. |
| **Theorem 7 — least-cost selection** | **FAIL as literally quantified; PASS after minimal repair** | Add: finite `N`; integer `m` with `0<=m<=N`; and discuss `c_(m+1)` only for `m<N`. The exchange proof is then exact. For “new conversions,” restrict to initially unadopted cases as the text already does. In the atomless extension add `x in [0,1]` and allow the endpoint integral to be extended-real. “Independent” is unused once fixed additive costs/no spillovers are assumed, but is harmless rather than circular. |
| **Theorem 8 — positive invariance, limit, unique turn** | **PASS with domain clarification** | Take finitely many types, `A_j:[0,infinity)->R` of class `C1`, and finite real biases. Then the vector field extends locally Lipschitzly in `q`; `q'>=-kq` inside the strip and the inward field at `Q` prove global positive invariance. Uniform disappearance of positive-sensitivity shares gives the stated `r<=0` and `r>0` limits. The turn proof is valid: at every zero of `q'`, `q''=qF_t=-kqS_t>0`; the standing positive-weight/positive-sensitivity type makes this strict. The limit `q_star>q0` forces a finite first zero, and two negative-to-positive zeros would require an intervening forbidden positive-to-negative zero. |
| **Theorem 9 — autonomous scalar obstruction** | **PASS** | A derivative sign change reaches `f(q_e)=0`; local uniqueness at that state forces the equilibrium solution and prevents crossing. The statement is correctly limited to autonomous locally Lipschitz scalar ODEs. |
| **Theorem 10 — full witness** | **PASS as a written existence theorem; FAIL as an executable-verification claim** | For the written `F(R)=[sigma(R-2/5)+sigma(4(R-2/5))]/2`, `a0>1/2`, `q1<exp(-3/5)<4/5`, `q1/2<2/5`, `a1<1/2`, and the second log rate exceeds `1/20`; positivity and reallocation follow. My high-precision independent evaluation also passed. But the linked executable defines `F` with sensitivities `2,8`, not `1,4`, and reports different endpoint values. Minimal repair: either change the integrated witness to `2,8`, or add an executable/output for the actual `1,4` formulas and link that artifact. Do not claim the present workstream-08 run verifies the integrated parameters. |
| **Theorem 11 — unrestricted-law nonidentification** | **PASS** | For positive `C1 gamma:[0,infinity)->(0,infinity)`, `gamma'/gamma` is continuous and locally bounded, and every positive initial state follows `q(t)=q(0)gamma(t)/gamma(0)`. This is a valid nonidentification construction, not empirical confirmation. |

## Compatibility-to-cone composition and joint witness

### Structural composition

**PASS.** For finite/countable `C`, `X=C` is countable, so nonempty disjoint Borel sectors can index all compatibility worlds. At every nonapical slice `Phi_z` is injective and transports the exact intersection theorem. At the apex, all nonempty direct images collapse and conjunction is intentionally lost. The quotient factorization—not Euclidean height—carries the resolution relation.

The product-typed repair is necessary and correct:

- semantic content: `b -> subset of K_sem`;
- contact marker: `b -> point of Sigma(q)`;
- common datum: only the belief label.

Thus compatibility does not imply contact, and contact does not imply truth, permission, or causal sign. This is an editor-added coherent realization, not an author-ratified unique semantics.

### Integrated finite-horizon witness

**PASS as a written model, with two caveats.** The compatibility complex is downward closed and nontrivial; `p,n` are separately permitted but incompatible, while `r` is compatible with each. Antipodal contact weights sum to one; a zero coefficient realizes noninteraction. The Bayes threshold indices `1,2,4,8` follow from log prior odds `-2`, threshold log odds `0`, and type-specific channels `log L_j(e)=r_j e`. The bridge `rho(u)=kappa/u` is explicitly constitutive. The reviewed allocation plus positive opening term then gives contraction followed by expansion without reversing endorsement.

Caveats:

1. The contact-to-productivity selection is a chosen bridge (the unit-sum contact measurement), not a consequence of compatibility. The proof should keep saying this rather than imply a logical-to-causal derivation.
2. The linked workstream-08 program is a neighboring witness, not this exact one: it uses five belief tokens, five receptivity entries, and allocation sensitivities `2,8`. This is a provenance/verification mismatch, not a counterexample to the written construction.

## `PARENT_ALLOCATION_THEOREM.md`

| Part | Verdict | Audit |
|---|---|---|
| **P0** | **PASS mathematically; precision repair** | The equations define a coherent restricted model and disclose all editor-added laws. Replace malformed `B(q)\\K` by set difference, explicitly set `o in int K`, type `A_j:[0,infinity)->R`, and distinguish reference body `K` from target surface `I=boundary K`. |
| **P1** | **PASS** | Strict concavity, endpoint derivative limits, sigmoid optimizer, and both partial derivatives are correct. `beta=0` means zero sensitivity, not non-maximization; the body is corrected but the P3 heading remains stale. |
| **P2** | **PASS** | The strip `(0,Q)` is forward invariant, the exponential lower bound excludes finite zero, boundary sign excludes `Q`, and compact-strip bounds give global continuation. |
| **P3** | **PASS** | Finite-type uniform convergence is valid. Logistic upper/lower comparisons give `q_star=Qr/a` for `r>0`; the quadratic inequality gives monotone convergence to zero for `r<=0`. `q_star<=Q` follows from `S_inf>=0`. |
| **P4** | **PASS** | The strict curvature identity and uniqueness-of-turn argument are valid. Its explicit `S_t<0` assumption is already implied by P0's finite-type assumptions and the existence of a positive-weight, positive-sensitivity type; redundant, not circular. |
| **P5** | **PASS** | Correct autonomous one-state obstruction with appropriate scope. |
| **P6** | **PASS after the recorded repair** | Gross productive power is `kS`; net displacement is not gross removal. Dividing the ODE by `q` gives exactly `W(T)=log(q0/q(T))+integral a(1-q/Q)dt`. The reopening term is strictly positive on nonzero intervals in the strip. The old logarithm-only trajectory statement was false for dynamics with reopening; the current text no longer makes it. |

The executed four-type trajectory is numerical implementation evidence only. It is not needed for the analytic existence, invariance, limit, or uniqueness proofs and is not an empirical fit.

## `CORRECTED_LAG_THEOREM.md`

**PASS.** With the anchor `A0+Bq_star=d/c`, setting `x=q-q_star` gives

`x''+kappa x'+kappa cB x=0`, `x(0)=0`, `x'(0)=-ch`.

- For `B=0`, `x'=-ch exp(-kappa t)` never reverses, and `h<kappa q_star/c` keeps the gap positive.
- For `B>0`, the overdamped, critical, and underdamped formulas all have a finite first negative-to-positive crossing. The theorem correctly does not claim uniqueness in the underdamped case.
- The Lyapunov identity `L'=-kappa x'^2` gives the global bounds on `x` and `x'`; the displayed strict `h` bound gives `q>0`. The added capacity bound correctly covers both actual effort and desired effort.
- The unanchored `B=0` counterexample is exact: its turn is `log(7/5)` and its positive minimum is `3/10+(1/2)log(7/5)`.

Minor domain clarification: because the anchor and `A0>=0` imply `Bq_star<=d/c`, say explicitly that parameters must satisfy this compatibility condition (or define `A0=d/c-Bq_star>=0`). It does not make the family vacuous.

## Audit-ledger resolution

| Finding | Status in integrated proof |
|---|---|
| **F01 vacuous original Lean activity** | **Resolved in scope.** The original interface remains invalid for active dynamics; the separate repaired rational certificate is the only positive kernel evidence. I did not assume the separately developing real-analysis certificate. |
| **F02 unanchored lag iff** | **Resolved.** The anchored theorem and exact counterexample are correct. |
| **F03 already-adopted cases** | **Resolved in prose.** Add the missing `m` range to fully close Theorem 7. |
| **F04 content/marker type collision** | **Resolved mathematically** by the two-map product construction; retain editor-added status. |
| **F05 remaining work as gap** | **Resolved.** Integrability/staticity and the `1/s` counterexample are stated. |
| **F06 coordinate marginal vs volume density** | **Resolved.** The Jacobian/denominator distinction is explicit. |
| **F07 stronger trajectory universality** | **Resolved** by the multiplicative positive-state law in Theorem 11. |
| **F08 Nat strict measure vs real volume** | **Resolved in claim boundary.** The rational/finite Lean witness is not a certificate of Lebesgue-volume theorems. |
| **F09 Bayesian channel/evidence typing** | **Resolved in `PROOF.md`, stale in linked workstream-08 labels/artifact.** The integrated text uses valid type-specific channels and separates observation index from work, but the old executable/report still says “tempered” and is not an exact instance of Theorem 10. |
| **F10 gross work vs net displacement** | **Resolved.** The cumulative identity includes reopening. |

## Independent execution

`independent_exact_checks.py` produced `exact-checks.json` with **39/39 checks passing**. It covered:

- every package in the six-world compatibility witness;
- direct-image laws across all `729` maps from the six worlds to three labels and all set pairs;
- exact rational homothety, weight-localization, exponent-threshold, sorting, and reopening-work identities;
- high-precision evaluation of the integrated `1,4` Theorem 10 witness;
- detection of the `1,4` versus `2,8` artifact mismatch;
- the positive-trajectory law and anchored-lag counterexample.

Copies of the upstream semantic-composition and composition-witness programs were run only inside this workstream. They returned **25/25** checks and all witness assertions, respectively. The latter success applies to its own `2,8` parameterization.

These are finite/exact-rational/high-precision checks, not a proof-assistant certificate. The accepted Lean artifact separately certifies its rational signed-update model only. No execution here establishes empirical applicability.

## Minimal repair list

1. In Theorem 4, write “bounded measurable `w>0` (a.e.) on `A union B`.”
2. In Theorem 7, add `N<infinity`, integer `0<=m<=N`, and restrict the next marginal to `m<N`; add `x in [0,1]` for the atomless statement.
3. Type `R,H>0`, `A_j:[0,infinity)->R`, and all finite real parameters explicitly.
4. Rename the solid `K` as the enclosed reference/semantic carrier and the authorial target as `I=boundary K` wherever occupation matters.
5. Make Theorem 10 and its executable use the same sensitivities and the same finite witness, then regenerate endpoint output.
6. Update stale “tempered likelihood” wording in workstream-08 references or state plainly that it is historical and superseded by type-specific likelihood channels.

With those repairs, the written parametric formalization merits a mathematical PASS at its expressly conditional scope. It still does not prove a universal social law, empirical calibration, canonical semantic geometry, or the author's complete framework independently of application-supplied dynamics.