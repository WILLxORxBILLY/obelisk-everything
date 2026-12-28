# T4: balanced laws, loops and descent (theorist check)

**Tracker #163.** Agent-written 2026-11-11 by alpha-trion (theorist), worker session on branch `claude/activation-l2-answer-0de6a4`. Nothing here is adopted, approved or theory text. No law of change is chosen. Nothing is read as activation. A Lean proof here checks only the stated proofs under the stated assumptions.

**What was read.** The records and Lean are on branch `claude/session-e13cf057-20261111`, commit `c2a9ea2e92ae182f13f659b474896ab0d7a53133`. The main checkout's built library is at the same commit. Records read: C-046, C-050 and C-051, plus `DriftDiffusion.lean`, `DriftDiffusionConvergence.lean`, `BalancedOrDriven.lean` and `RecordSharpenings.lean`. Also read: `records/runs/20261111-structure-methods/FINDINGS.md` (sections 2 and 6), `review-A.md` (findings 2, 4, 11, 15), `review-B.md` (finding 12), the C1 part of `sweep-6`, the B4, P1 and P6 parts of `sweep-3`, and section 2 of `records/runs/20261111-placement-methods/FINDINGS.md`. The lead's mid-task message pointed to C-051. C-051 already proves two things: rates read at the two ends that are balanced against nothing (item 8), and balance as symmetry of the one-step table (item 9). This report cites those results and does not re-prove them.

**Files.**
- Lean: `lean/T4_BalancedLoops.lean`. It has 68 theorems and imports `Obelisk.RecordSharpenings`, which brings in `BalancedOrDriven`, `DriftDiffusionConvergence` and `DriftDiffusion`.
- Exact checks: `t4_checks.py` (49 PASS).
- Axiom log: `t4_axioms.log`.

## A picture first

Take three places in a triangle and look only at the rates.

- **Balanced.** Going round one way, multiply the three rates you pass, then do the same going the other way. The two products are equal. Every such law can then be given a positive pattern against which each link carries as much one way as the other.
- **Driven.** The two products differ. Then no pattern will balance the law, whatever units the amounts are measured in. Changing the unit at each place changes the individual rates, but it never changes that comparison round the loop.

So the shape that survives a change of units is the loop products, not any single rate. Section 1 proves that this comparison is exactly the test, on any connected finite set of places.

## Candidate 1. Curvature is "not balanced" (Kolmogorov's criterion), and the change of units

**1. Exact statement.**
- *Setting.* A finite set of places, rates `k i j ≥ 0`, and the places `Connected` in the record's sense (every place reaches every other along links taken in the direction of flow).
- *Kolmogorov's criterion.* There is a positive `π` with `k i j π i = k j i π j` for all `i, j` if and only if, round every closed walk `p 0, …, p L = p 0`, the product of `k(p t, p t+1)` equals the product of `k(p t+1, p t)`.
- *Uniqueness.* Such a `π` is unique up to a positive factor.
- *Two-way rates.* The brief and review B assume every link carries a rate both ways. That is **not needed as a hypothesis**: balance against a positive pattern forces it (`balanced_two_way`). When the support is one-way somewhere, the loop condition fails on a loop through that link, because one product is positive and the other is zero.

**2. Verdict: TRUE, with one change.** The two-way hypothesis can be dropped: it follows from balance, and it is implied by the loop condition together with connectivity.

**3. Proof.**

*On paper, the classical way.* Fix a base place 0. For each place `j`, choose a path along links from 0 to `j` and set `π j` to the product of `k a b / k b a` along it. Two paths to `j`, the first followed by the reverse of the second, form a closed walk. The loop condition says the forward and backward products of that walk agree, so the ratio products of the two paths agree, and `π` is well defined. For a link `a → b`, extend a path to `a` by the step to `b`: this gives `π b = π a · k a b / k b a`, which is balance. Needing `k b a > 0` on every link used is exactly the two-way support. Two-way support follows because a one-way link `a → b` together with a path back from `b` to `a` gives a loop whose two products differ.

*In Lean (`kolmogorov_converse`), a route with no paths.*
- With a small enough step, `flowRun_tendsto_any` (C-050) gives a positive settled pattern `v`.
- If the law is not balanced against `v`, `settled_not_balanced_loop` gives a closed walk with positive net current on every link: `k(p t+1, p t) v(p t+1) < k(p t, p t+1) v(p t)` for each `t`.
- Multiply these strict inequalities. The backward terms are non-negative, and where one is zero the inequality holds anyway. Use `prod_shift_closed` to cancel the product of `v` round the walk.
- This gives backward product < forward product, which contradicts the loop condition.
- `kolmogorov_iff` adds C-050's `balanced_loop_product` for the other direction. `balanced_pattern_unique` uses `settled_iff_smul`.

*Change of units (the brief's sketch corrected).* Measure the amount at place `i` in a unit `c i > 0`, so that `u i = c i ũ i`.
- From `netFlow` one gets `netFlow k (c ũ) i = netFlow k̂ ũ i` with **`k̂ i j = c i · k i j`** (`netFlow_unit`). This is the re-expression that keeps what passes along each link: `k̂ i j ũ i = k i j u i`.
- The law for `ũ` is `c i · dũ i/dt = netFlow k̂ ũ i`. Because of the factor `c i` it is not a law of the record's form unless all `c i` are equal.
- Under this re-expression the ratio `k̂ i j / k̂ j i` changes by `c i / c j`, not by `(c i / c j)²`.
- Balance moves with the units: `Balanced k π ↔ Balanced k̂ (π / c)` (`balanced_unit`).
- Round a closed walk, both products are multiplied by the same positive number `∏ c(p t)`. So their equality and their ratio are unchanged (`loop_unit`, `loop_unit_iff`).
- The brief's form `k̃ i j = k i j c i / c j` is the off-diagonal part of the similarity transform `C⁻¹ M C` of the generator. Under it the ratio changes by `(c i / c j)²`, and each loop product is unchanged outright (`loop_sim`). It is not a conservative law: its diagonal is not minus its row sums.
- Either way, the loop products are the quantity that survives a change of units.

**4. Numbers.** `t4_checks.py` builds `π` by the path construction on 20 random reversible laws (3 to 7 places, exact rationals) and checks balance. It also checks that loop ratios are unchanged under both re-expressions and checks the identity `netFlow k (c w) = netFlow k̂ w`.

**5. What it gives the record.** C-050's "Not proved: the converse of item 3 on a general connected set" can be closed by `kolmogorov_iff`. C-046's "Known law" could then cite a Lean theorem rather than the 1936 paper. Proposed wording for C-050 item 3: "On a connected set with non-negative rates, the law is balanced against a positive pattern exactly when, round every closed walk, the product of the rates one way equals the product the other way; that every link then carries a rate both ways follows." The rescaling sentence in FINDINGS should read: "unchanged if each place's unit of amount is changed and the rates are re-expressed, `k̂ i j = c i k i j`, so that what passes along each link is the same." Review B's caution stands: this "curvature" is a property of rates on links and is unrelated to the curved surface of the cone.

## Candidate 2. A field can make curvature

**1. Exact statement.**
- *The family (ADDED, an example family only).* `fieldRate c h Φ i j = c i j · exp(h(Φ i, Φ j)/2)`, with `c` symmetric and non-negative and `h` antisymmetric.
- **(a)** If `h x y = g y − g x`, the law is balanced against `exp(g ∘ Φ)` (`field_gradient_balanced`). The collecting law `driftRate` is the case `h x y = β (y − x)`; this holds by `rfl` (`driftRate_eq_fieldRate`) and gives `collectProfile`, i.e. `driftRate_balanced`. In the brief's sign, `h = g(x) − g(y)`, the pattern is `exp(−g ∘ Φ)`.
- **Exact condition (new).** For positive `π`, the law is balanced against `π` exactly when `h(Φ i, Φ j) = log π j − log π i` on every link (`fieldRate_balanced_iff`). On a triangle with positive link strengths, it is balanced against some positive pattern exactly when the three values of `h` round the loop sum to zero (`triangle_field_iff`). The function `log π` belongs to the places. It is a function of the field value only where distinct places have distinct field values.
- **(b) The cubic** `h x y = x²y − xy²`:
  - The loop sum round a triangle is `−(a − b)(b − c)(c − a)` (`cubicH_loop`), and equals `−2` at `(0, 1, 2)` (`cubicH_loop_012`).
  - With unit link strengths the law is balanced against no positive pattern (`cubic_not_balanced`). Its loop products are `e⁻¹` and `e` (`cubic_loop_products`).
  - On any positive symmetric triangle it is balanced exactly when two field values coincide (`cubic_triangle_iff`).
- **The lead's correction, made exact.** Take rates through the difference alone, `G(Φ j − Φ i)` with `G > 0`, on a triangle with field values `0, a, a + b`. The law is balanced exactly when `G a · G b · G(−(a+b)) = G(−a) · G(−b) · G(a+b)` (`triangle_diff_iff`). Written with `R d = G d / G(−d)`, the condition is `R a · R b = R(a + b)`.
  - *Sufficiency.* The ratio condition `G d = G(−d) e^{βd}` gives `R d = e^{βd}` and so meets the condition for all `a`, `b`. In general it balances against `e^{βΦ}` (C-051's `diffRate_balanced`, cited).
  - *The counterexample.* For `G d = 1 + max(d, 0)` at `a = b = 1` the two sides are `4 ≠ 3` (`lead_counterexample_triangle`; also C-051's `diffRate1_balanced_eq_zero`).
  - *Necessity, on paper only.* Suppose a difference-form law is balanced on every triangle of field values. Then `R` is multiplicative on the reals, and `log R` is additive. If `log R` is also measurable or bounded on an interval, then `R d = e^{βd}`, which is the ratio condition. On a single finite set of places the condition holds only on the differences that actually occur.
- **(c)** The candidate bears on C-046's assumption line: "change is by flows along links at rates that may depend on a field read at the two ends". The record's Lean hypotheses allow such rates in the results that do not assume balance: `total_flowRun`, `flowRun_nonneg` and C-050's `flowRun_tendsto_any`. Item 4 (`drift_settled_log_gradient`) is stated for `driftRate` only, and items 5 and 6 (`settled_unique`) assume `Balanced`. C-046's limits paragraph already says, through C-051 item 8, that the assumption line does not impose the ratio. The cubic shows the same failure inside the exponential form that `driftRate` itself has.

**2. Verdict: TRUE WITH CORRECTION.**
- (a) is true but true by construction. Its *reason* is the ratio being a difference of one function, not "acting through the difference" (C-051 correction 1; the lead's counterexample, checked above).
- (b) is true as stated.
- The FINDINGS sentence "The collecting law uses the difference of the field between the two ends, so its loops cancel" is false as a reason.

**3. Proof.** All in Lean, including the exact condition. Paper: balance on a link with `c i j ≠ 0` reads `e^{h/2} π i = e^{−h/2} π j`, that is `e^{h} = π j / π i`. Taking logs gives the condition.

**4. Numbers.** The cubic loop sums are `−2`, `−48` and `105/2` at `(0,1,2)`, `(1,3,7)` and `(1/2,−2,4)`, matching review B. The lead's rate gives products `4` and `3`.

**5. What it gives the record.** C-051 says "Item 8 does not prove the ratio condition necessary." Within the exponential family, `fieldRate_balanced_iff` proves the condition is necessary as well as sufficient. For difference-form rates on a triangle, `triangle_diff_iff` proves the exact condition `R a R b = R(a+b)`. The full necessity of `G d = G(−d) e^{βd}` needs the paper step (Cauchy's equation plus a regularity assumption). Proposed added sentence for C-046's limits: "For rates `c · exp(h(Φᵢ, Φⱼ)/2)` the law is balanced exactly when `h` is, on links, a difference of one function on the places."

## Candidate 3. Balance and the weighted propagator

**1. Exact statement.**
- *Convention.* C-051's `stepTable τ k i j` is what one step puts at `i` from one unit at `j`. Amounts move by `u' = P u`, and the columns of `P` sum to one. Its transpose is `stepWeight` (`stepTable_eq_stepWeight`), whose rows sum to one and which acts on ratios to a pattern.
- *Balance as symmetry.* For `τ ≠ 0`: balanced against `π` ⇔ `P i j π j` is symmetric (C-051's `balanced_iff_table_symm`) ⇔ `π i W i j` is symmetric, with `W = stepWeight` (`balanced_iff_weight_symm`).
- **The brief's "(π_i · P_ij) symmetric" is right only in the row convention.** With `P = stepTable`, the balanced two-place law (rates 1 and 2, `π = (2/3, 1/3)`) gives `π 0 P 0 1 = 4τ/3` and `π 1 P 1 0 = τ/3`. These are unequal for every `τ ≠ 0` (`two_wrong_side`). This is review A finding 2(a) in discrete form.
- *Later lags.* Write `lagTable τ k n i j = flowRun τ k δ_j n i`.
  - At the boundary step `τ = 1`, the one-way loop of three has three-step table equal to the identity (`oneway_boundary_three`; the reviewer's example).
  - **Strictly inside the step condition** (τ = 1/2, where `τ Σ k = 1/2`), three steps give `(2I + 3S + 3S²)/8`. This table is symmetric, while the law is balanced against no positive pattern and its one-step table is not symmetric (`oneway_half_three`, `lag_symm_not_balanced`). So symmetry at one later lag fails to show balance even well inside the step condition, not only at the boundary.
- *Positive semi-definiteness.*
  - **General sufficient condition** (`weight_psd`): under balance against a positive `π` with non-negative rates, if each place keeps at least half of what it holds (`τ Σ_j k i j ≤ 1/2`), the quadratic form `Σ x_i π_i W_ij x_j` is never negative.
  - The exact identity behind it (`weight_quad_identity`): the form equals `Σ π_i (1 − 2τ s_i) x_i² + (τ/2) Σ π_i k_ij (x_i + x_j)²`, where `s_i = Σ_j k_ij`.
  - **Ring of four, all rates 1:** the form is positive semi-definite **exactly when `τ ≤ 1/4`** (`ring_psd_iff`). At the alternating pattern the form equals `4(1 − 4τ)` (`ring_quad_alt`), and the eigenvalues are `1, 1 − 2τ, 1 − 2τ, 1 − 4τ`. At `τ = 0.49`, inside C-046's step condition, the form at the alternating pattern is `−96/25 < 0` (`ring_not_psd_049`). The factor `−0.96 = 1 − 4·0.49` is C-050's `−24/25`.
  - Because the ring is bipartite, the sufficient condition is sharp there.

**2. Verdict: TRUE WITH CORRECTION.** The two corrections are the index convention, and that "positive definite only for small enough steps" means semi-definite under "each place keeps at least half". That condition is sufficient in general and exact for the ring of four. The rest is true as review A corrected it. The continuous-time half ("symmetric at every lag ⇔ balanced") was not checked here; nothing in continuous time is in the record's Lean. The joining to C-047's kernel is not checked (see "Not checked").

**3. Proof.** All in Lean as named. For positive semi-definiteness on paper: `2|x_i x_j| ≤ x_i² + x_j²`, together with balance making `Σ_ij π_i k_ij x_j² = Σ_ij π_i k_ij x_i²`.

**4. Numbers.**
- The `τ = 1/2` three-step table is exactly `[[2,3,3],[3,2,3],[3,3,2]]/8`, and the one-step table is not symmetric.
- The exact positive semi-definiteness test on the ring passes at `τ = 1/5` and `1/4`, and fails at `0.26` and `0.49`.
- The form at the alternating pattern at `0.49` is `−96/25`.
- The two-place convention check gives `4τ/3` against `τ/3`.

**5. What it gives the record.** Proposed for the FINDINGS sentence: "for C-046's discrete step, balanced exactly when `π_i W_ij` (row convention) or `P_ij π_j` (column convention) is symmetric, for any one step τ ≠ 0 (C-051 item 9). Symmetry at a single later lag is not enough, even inside the step condition (one-way loop of three at τ = 1/2, three steps). Under balance the weighted one-step table is positive semi-definite when each place keeps at least half of what it holds; on the ring of four this is exact (τ ≤ 1/4), and it fails at C-050's τ = 0.49." This also supports placement-methods FINDINGS, which says that with each place keeping at least half, a disturbance fades by real non-negative factors.

## Candidate 4. A decreasing quantity

**1. Exact statement.** The relative entropy here is `relEnt v u = Σ u_i (log u_i − log v_i)`. It is an ADDED tool from information theory and is not an energy. It is non-negative only when the totals of `u` and `v` agree; it is non-increasing whatever the totals.

- **(a) Continuous time.** Suppose rates are non-negative, `v` is a positive settled pattern, and `u(t)` is a positive solution of `du/dt = netFlow k u` for `t ≥ 0`. Such a solution is assumed, not constructed.
  - `t ↦ relEnt v (u t)` is non-increasing on `[0, ∞)` for **any** law, balanced or driven (`relEnt_antitoneOn`, from `hasDerivAt_relEnt` and `netFlow_log_nonpos`).
  - Under balance against `π` its derivative is exactly `−½ Σ_ij k_ij π_i (x_i − x_j)(log x_i − log x_j)` with `x = u/π` (`relEnt_deriv_balanced`). Each term is at least zero (`sub_mul_log_sub_nonneg`, `balanced_dissipation_nonneg`).
  - The algebraic identity holds with any function `ℓ` in place of the log (`netFlow_pair_balanced`).
- **(b) One step, any law.**
  - *General form (data processing).* For any non-negative `P` that sends out everything from each place, with `u, v > 0` and `Pv > 0`: `relEnt (Pv) (Pu) ≤ relEnt v u` (`relEnt_stoch_le`).
  - *For the record's step.* With non-negative rates and `τ Σ_j k i j ≤ 1` (boundary allowed), positive amounts and a positive settled `v`: `relEnt v (flowStep τ k u) ≤ relEnt v u` (`relEnt_flowStep_le`), and it falls along every run (`relEnt_flowRun_antitone`). **No balance is used.**
- **What balance adds.**
  - (i) In continuous time, the dissipation becomes a symmetric sum over links of terms that are each non-negative. That is the closed form above.
  - (ii) The steepest-descent structure. **NOT CHECKABLE HERE.** The cited statement is Maas (2011), Theorem 1.2, read in part by sweep 3: for a finite irreducible Markov chain in continuous time that is reversible against `π`, the evolution of laws is the gradient flow of the relative entropy against `π` in a transport metric built from the rates and the logarithmic mean. Using it for C-046 would need three things: normalising amounts to probabilities, the continuous-time limit (an explicit step is not a gradient flow), and Maas's metric. None of these is in the record. The form is not unique.
- **(c) Weighted square distance under balance.** Exactly, `Σ(u−π)²/π − Σ(u'−π)²/π = Σ_i π_i Σ_j W_ij (u_j/π_j − u'_i/π_i)²` for any step (`weightedSq_dist_fall`). This is never negative under the step condition (`weightedSq_dist_le`). It rests on C-046's `weightedSq_sub_flowStep`, applied to `u − π` by `flowStep_sub_settled`.

**2. Verdict.**
- (a) TRUE. Stronger than stated: the decrease needs no balance; balance gives the closed form.
- (b) TRUE AS STATED. The brief's "column- or row-stochastic" should read: the step sends out everything from each place, which for `flowStep` means `stepWeight` rows sum to one.
- The gradient-flow form is NOT CHECKABLE HERE.
- (c) TRUE.
- FINDINGS' "steepest descent" sentence (as corrected by review A finding 4) is consistent with all of this.

**3. Proof.**
- (b) on paper, the log-sum inequality from `a(log a − log c) ≥ a − c` (`mul_log_sub_ge`). Set `ρ_i = (Pu)_i/(Pv)_i`. Multiply `u_j(log u_j − log v_j) ≥ u_j log ρ_i + u_j − ρ_i v_j` by `P_ji`, sum over `j`, then over `i`, and use row sums of one.
- (a) for any law: `Σ_i netFlow_i log x_i = Σ_ij k_ji u_j (log x_i − log x_j) ≤ Σ_ij k_ji u_j (x_i/x_j − 1)`. The right side is zero by the settled condition.
- Both are in Lean.

**4. Numbers.** C-050's driven triangle (rates 3/2 and 1) at `τ = 0.3`: the relative entropy to the even pattern falls over 30 steps. This uses floats, because logs are involved. The exact fall identity for (c) is checked in rationals on the two-place law.

**5. What it gives the record.** A decreasing quantity exists for every law of C-046's kind: the relative entropy to its settled pattern. Because it needs no balance, "it decreases" tests only "a first-order flow law with this settled pattern". This agrees with sweep 3's P1 caution. Proposed: replace "a balanced law is the steepest descent of a known quantity" by "every law of this kind, balanced or driven, decreases the relative entropy to its settled pattern at each step and in continuous time (proved); under balance, in continuous time, its rate is a symmetric sum over links, and its continuous limit is a gradient flow of that entropy in a transport metric (Maas, cited, not checked)".

## Candidate 5. Upkeep

**1. Exact statement (an ADDED encoding from stochastic thermodynamics).** Set `σ(k, v) = ½ Σ_ij (k_ij v_i − k_ji v_j)(log(k_ij v_i) − log(k_ji v_j))` (`entProd`). Assume non-negative rates, a rate both ways wherever there is one (`k_ij > 0 → k_ji > 0`), and `v > 0`. Then:
- `σ ≥ 0` (`entProd_nonneg`);
- `σ = 0` ⇔ `Balanced k v` ⇔ the net current vanishes on every pair (`entProd_eq_zero_iff`, `entProd_eq_zero_iff_current`, via C-050's `balanced_iff_current_zero`).
- C-050's driven triangle at its settled even pattern has `σ > 0` (`tri_entProd_pos`). Numerically `σ = (3/2) log(3/2)`.
- So, at a settled state, a lasting loop current (C-050 item 2) is exactly `σ > 0`.
- With one-way links the field's quantity is infinite. That is why the hypothesis is needed; C-050's one-way examples are outside this encoding.

**2. Verdict: TRUE WITH CORRECTION.** Review A finding 11 asked for "rates positive both ways", and that must be stated. Calling `σ` a cost, an upkeep or a work is that field's reading. It gives no meaning to any held item of the theory, and the theory has no unit in which it would be a cost.

**3. Proof.** In Lean. The term-by-term fact is `(a − b)(log a − log b) ≥ 0`, with equality only at `a = b`.

**4. Numbers.** The triangle's `σ` matches `(3/2) log(3/2)` (floats).

**5. What it gives the record.** Proposed for FINDINGS (E5 and section 2): "with rates positive both ways on every link, the entropy production rate of stochastic thermodynamics at a settled state is positive exactly when a net current runs round some loop, and zero exactly at balance (proved). Reading it as upkeep is that field's accounting."

## Candidate 6. Traffic and transport distance

**1. Exact statement.** Let `J ≥ 0` be non-zero only on links `E`, and let `u'_i = u_i + Σ_j (J_ji − J_ij)`. For every `φ` with `|φ_i − φ_j| ≤ 1` on every link, `Σ_i φ_i (u'_i − u_i) ≤ Σ_ij J_ij` (`traffic_dual`).
- For the record's step, `J_ij = τ k_ij u_i` (`flowStep_traffic`).
- Over a run, the bound is the sum of each step's traffic (`flowRun_traffic`; needs the step condition for non-negative amounts).
- The traffic counts each link crossing once per unit of amount, which matches sweep 3's "counted with the number of links crossed".

**2. Verdict: TRUE.** The dual form is proved. Equality with the transport distance is **not proved**. It needs two steps: Kantorovich–Rubinstein duality (the supremum over such `φ` equals the order-1 transport distance for the graph metric, when totals agree), and the fact that a cheapest flow realises it (min-cost flow).

**3. Proof.** `Σ_i φ_i Σ_j (J_ji − J_ij) = Σ_ij J_ij (φ_j − φ_i)`, and each term is at most `J_ij`. In Lean.

**4. Numbers.** Fifty random rational flows round a ring of six, each with a 1-Lipschitz `φ`, satisfy the bound.

**5. What it gives the record.** The section 6 row "traffic along links is at least the transport distance" holds in its dual form, which is enough to *reject*. If some `φ` changing by at most one per link gives `Σ φ (u' − u)` larger than the recorded traffic, then amount was created, lost or jumped between unlinked places. Stating the row with the dual form makes it checkable without solving a transport problem.

## Candidate 7. C-046's corrected test sentences against placement-methods judgments 3 and 4

**Judgment 3, its claims and status.**
- *"For the discrete step whenever each place sends out less than it holds … every finite, connected law … converges to one settled pattern, balanced or driven."* Proved: C-050 item 5 (`flowRun_tendsto_any`). "Connected" must mean reachable in the direction of flow (`Connected`). A one-way chain does not qualify, and C-050 says so.
- *"In continuous time …"* Not proved anywhere in the records. It is classical, but C-050 lists "anything in continuous time" as not proved. This differs from what is proved.
- *"With a larger step a run can diverge."* Proved (`swap3_unbounded`).
- *"At the boundary step a law can cycle for ever: with period two if balanced, and with any period, for example a rotation round a loop, if driven."*
  - Period dividing two for balanced laws: proved (`balanced_periodic_two`).
  - "Any period" for driven laws: C-050 proves only period three and lists other periods as not proved. **This check proves every period `n ≥ 3`.** The one-way ring of `n` places at step 1 returns after exactly `n` steps and not before (`onewayRing_period`, `onewayRing_not_before`). It is driven for `n ≥ 3` (`onewayRing_not_balanced`) and has the even pattern settled (`onewayRing_settled_even`). The exact check covers `n = 3…8`.
  - "Any period" now holds in the sense that every period occurs. A single law can have several periods for different starts; that was not examined.

**Judgment 4, its claims and status.**
- *"What singles out a driven law exactly is a lasting net current round a loop at the settled state."* Proved (`settled_balanced_iff_no_loop`). On a connected set, balance against some positive pattern is the same as balance against the settled one (`settled_iff_smul`).
- *"Damped rotation proves driven; its absence does not show balance (rates each way between the first and second and between the second and third, one way from the third to the first)."* Proved: `rotation_not_balanced_step` and `real_run` / `real_balanced_eq_zero`. The example matches C-050's `realRate`.

**C-046's "Why it matters for tests" paragraph, as it stands on the branch, agrees with what is proved, with three small points.**
- **Assumption-line tension.** C-046's assumption line says "symmetric links", yet the corrected test sentences speak of driven laws such as one-way loops, whose links are not symmetric. The sentences are true under C-050's assumptions (non-negative rates, connected in the direction of flow), not under C-046's line. Proposal: cite C-050's assumptions in that paragraph.
- **The phrase "every law of this first-order kind … settles"** needs the places connected in the direction of flow. C-050's "Why it matters" states this; C-046's paragraph does not.
- **"Periods other than three for driven laws"** can move out of C-050's not-proved list (`onewayRing_*`).

## Summary table

| Candidate | Verdict | On paper | In Lean (theorem) | Not proved |
|---|---|---|---|---|
| 1 Kolmogorov, general | TRUE (two-way support follows, need not be assumed) | yes (paths; settled pattern) | `kolmogorov_converse`, `kolmogorov_iff`, `balanced_pattern_unique`, `balanced_two_way` | — |
| 1 change of units | TRUE WITH CORRECTION (`k̂ = c_i k_ij`, ratio changes by `c_i/c_j`; the sketch's form is the similarity transform) | yes | `netFlow_unit`, `flowStep_unit`, `balanced_unit`, `loop_unit`, `loop_unit_iff`, `loop_sim` | — |
| 2(a) gradient field balances | TRUE (by construction; reason is the ratio) | yes | `field_gradient_balanced`, `driftRate_eq_fieldRate`; cites `driftRate_balanced`, C-051 `diffRate_balanced` | — |
| 2 exact condition, exponential family | TRUE (new) | yes | `fieldRate_balanced_iff`, `triangle_field_iff` | — |
| 2(b) cubic | TRUE | yes | `cubicH_loop`, `cubicH_loop_012`, `cubic_not_balanced`, `cubic_loop_products`, `cubic_triangle_iff` | — |
| 2 difference form (lead) | ratio condition sufficient; exact on triangles | yes | `triangle_diff_iff`, `lead_counterexample_triangle`; cites C-051 `diffRate1_balanced_eq_zero` | necessity of `G(d)=G(−d)e^{βd}` for all `d` (paper; needs Cauchy plus regularity) |
| 3 balance ⇔ symmetric table | TRUE WITH CORRECTION (index convention) | yes | `balanced_iff_weight_symm`, `stepTable_eq_stepWeight`, `two_wrong_side`; cites C-051 `balanced_iff_table_symm` | continuous time |
| 3 one later lag insufficient | TRUE (also strictly inside the step condition) | yes | `lag_symm_not_balanced`, `oneway_half_three`, `oneway_boundary_three` | — |
| 3 positive semi-definite | TRUE WITH CORRECTION ("each keeps ≥ half", sufficient; exact on the ring of four) | yes | `weight_quad_identity`, `weight_psd`, `ring_psd_iff`, `ring_quad_alt`, `ring_not_psd_049` | — |
| 4(a) continuous-time decrease | TRUE, for any law | yes | `hasDerivAt_relEnt`, `netFlow_log_nonpos`, `relEnt_antitoneOn`, `relEnt_deriv_balanced`, `netFlow_pair_balanced`, `balanced_dissipation_nonneg` | existence of positive solutions (assumed) |
| 4(b) one-step decrease | TRUE, any law | yes | `relEnt_stoch_le`, `relEnt_flowStep_le`, `flowStep_pos`, `relEnt_flowRun_antitone` | — |
| 4 steepest descent | NOT CHECKABLE HERE (Maas 2011, Thm 1.2) | — | — | all |
| 4(c) weighted square distance | TRUE | yes | `weightedSq_dist_fall`, `weightedSq_dist_le` | — |
| 5 upkeep | TRUE WITH CORRECTION (rates positive both ways) | yes | `entProd_nonneg`, `entProd_eq_zero_iff`, `entProd_eq_zero_iff_current`, `tri_entProd_pos` | — |
| 6 traffic | TRUE (dual form) | yes | `traffic_dual`, `flowStep_traffic`, `flowRun_traffic` | equality via duality |
| 7 judgments 3, 4 | TRUE except the continuous-time clause; "any period" now proved | yes | `onewayRing_step`, `onewayRing_run`, `onewayRing_period`, `onewayRing_not_before`, `onewayRing_not_balanced`, `onewayRing_settled_even`, `onewayRing_connected`, `onewayRing_boundary` | continuous-time convergence |

## Statements in FINDINGS.md that are false or need correction

1. "Its combined value round a closed loop does not change if each place's unit of amount is changed and the rates are re-expressed": true. The re-expression to name is `k̂ i j = c_i k_ij`. Under it the per-link ratio changes by `c_i/c_j`, and the rescaled law has the unit in front of the change.
2. "Every loop gives one exactly when the law is balanced, on a connected set of places where every link carries a rate both ways": true, and the two-way clause need not be assumed (it follows). "Connected" must be in the direction of flow.
3. "The collecting law uses the difference of the field between the two ends, so its loops cancel": false as a reason. The ratio condition is what is needed.
4. "For C-046's discrete step, exactly when the one-step table so weighted is symmetric": true with the right index convention and `τ ≠ 0`. `π_i P_ij` with C-051's `stepTable` is the wrong side.
5. "Symmetry at a single later lag is not enough": true. It fails even strictly inside the step condition, not only at the boundary.
6. "It is positive definite only for small enough steps": needs correction to "positive semi-definite when each place keeps at least half (sufficient); on the ring of four exactly then".
7. "A balanced law … is the steepest descent …": as corrected by review A it is a cited continuous-time statement (NOT CHECKABLE HERE). Separately, the decreasing quantity needs no balance.
8. "Keeping the pattern going has upkeep at a positive rate": holds only with rates positive both ways, and only in that field's accounting.
9. Section 6 row "traffic … at least the transport distance": true in dual form; the equality form rests on unproved duality.
10. Placement-methods judgment 3's "in continuous time" convergence: not proved in the records.

## Not checked

- The continuous-time propagator statements.
- The joining of C-046, C-042 and C-047 (Green's function against a separation kernel; review A finding 2).
- Maas's theorem and the non-uniqueness of the gradient structure.
- Dechant's minimum-dissipation results (review A finding 11).
- Existence and positivity of continuous-time solutions (assumed in `relEnt_antitoneOn`).
- Several periods within a single driven law.

## Build record

- **Toolchain.** Lean 4.34.0 with the main checkout's pinned Mathlib. The library is read-only from `/Users/will/Developer/obelisk/theory/proofs/lean/.lake`, with the main checkout at `c2a9ea2e`.
- **Command.** `sh records/runs/20261111-theorist-check/leancheck.sh records/runs/20261111-theorist-check/lean/T4_BalancedLoops.lean`. Exit status 0, no errors, no warnings. No `lake` was run.
- **Gaps.** No `sorry`, `admit`, `native_decide` or `axiom` in the file.
- **Axiom report.** `#print axioms` for all 68 theorems: every one depends on exactly `[propext, Classical.choice, Quot.sound]` (`t4_axioms.log`).
- **Hashes (SHA-256).**
  - `lean/T4_BalancedLoops.lean`: `34bf24c778c0c353690a39d08cda09412115f367d0ce083b7e46e1502d8828d2`
  - `t4_axioms.log`: `f2bc7b16b3e68a8df56f0dbae7b444607175f715d741fcd97763ff9bf338de4a`
  - `t4_checks.py`: `23936e63b2e146340cb097aff6ca9684f07e10040a9b857398d4e83c68cfa72a`
- **Exact checks.** `python3 -I t4_checks.py`: 49 PASS, 0 FAIL.
- Nothing was committed.
