# Review: the cone as valid tables, the boundary flow, the fold, closure and leak

**tracker #225.** Independent review by starscream (Claude Code subagent, Opus), 2026-11-14. Agent-written. Nothing here is approved or adopted by anyone; only Will approves.

**Verdict: pass with changes (16 findings: 0 blocking, 5 major, 11 minor).**

**What was reviewed.** No commit holds this run. Everything is staged on branch `claude/stokes-hermitian-cone-c382c2` over base `c0ac4efc`, and `RESULTS.md`, `brief.md` and `leanc.sh` also have unstaged edits. I reviewed the working-tree files with these SHA-256 hashes, and the verdict applies only to them:

| File | SHA-256 (first 16) |
|---|---|
| RESULTS.md | 19670cf4706de39e |
| brief.md | 98c7876ed3662c3f |
| leanc.sh | 4dea7490316104dd |
| LEAN-BRIEF.md / LEAN-NOTES.md | 382e1cb09fa36604 / 42035f77a72b7ba5 |
| verify_breakthrough.py, vb_common, vb_stage1 to 4, vb_pins | 6b7ed75e…, 92af5955…, 2c8e32ef…, 1f8f66c8…, 47f0b83d…, 11b7bcd9…, 83755a84… |
| Obelisk/StokesCone.lean / FoldClosure.lean | f462bc82b3f4b5a7 / 173ea348fd4a5bd7 |
| check/StokesConeAxioms.lean / FoldClosureAxioms.lean | 8f9f92992b37069 / af33a6ce96072b6 |

I wrote nothing except this file and scratch files under my scratch directory. I did not run `lake`, as the brief instructs.

---

## Findings, by severity

### Major

**1. B8.4 and section 6 of the plain words: "the lean at rest is the arrival's lean times κ²/(κ² + ω²)" is false as worded.** It holds only when the arrival's arrow has no component along n × e, where e is the turning axis. At rest, with n = z and e = x, the equations are κ s_y + ω s_z = q_y and κ s_z − ω s_y = q_z. So the lean at rest is κ(κ q_z + ω q_y)/((κ² + ω²) q0). The cross term ω q_y is missing from the claim.
- *Counterexample (my script, κ = 1, ω = 0.7):* an arrival with arrow (0, 0.5, 0.6) has a lean at rest of 0.6376. The claim gives 0.4027. With arrow (0, 0, 0.6) the two agree (0.4027).
- *Why the suite does not see it:* S2-12 builds only arrivals along the reading axis (`q = np.array([q0, 0, 0, qn])`, commented "arrivals polarised along the reading axis"), so its line claims more than it tests.
- *Fix:* state the hypothesis (an arrival arrow in the plane of n and the turning axis, or no component along n × e), or give the general formula. Then make S2-12 test arrivals with a component along n × e.

**2. The Lean coverage is overstated in three places.**
- (a) Plain words section 2: "Three more exact facts came out, all in Lean. Half the sum of the two landings is the place's own table with its negative value set to zero, and that is also the valid table nearest to it". Lean proves only `half_arms_eq`: half the sum equals ((r + D)/2)·projN n. That this is J's positive part (the spectral split of J) and that it is the nearest valid matrix are not in Lean. B1 itself says "nearest" was checked by direct search, S2-02.
- (b) D1: "P e^{tL} = e^{tL̄} P" is listed under "Lean: closure_iff, closure_unique, closure_pow, family_closure_iff, projectable_iff". No exponential is in Lean; `closure_pow` covers powers only.
- (c) The "What failed" row on the mission's "P∘U_t = Ū_t∘P iff L(ker P) ⊆ ker P" answers "Proved in Lean for linear maps and for families". `family_closure_iff` is `forall_congr'` of `closure_iff`: each map closes exactly when each map keeps the kernel. It never mentions the generator L. The step "e^{tL} keeps ker P for every t exactly when L does" is by hand (finite dimension), not Lean.
- D2's fold instance is also partial. "Closed exactly when carrying along the boundary does not depend on depth; any exchange within a column is allowed. Lean: `depth_independent_closes`, `shear_breaks_closure`, `shear_no_closure`." Lean proves sufficiency only for laws of the form ρ(θ, w) ↦ Σ A θθ′ ρ(θ′, w), with no exchange within a column, plus a single 2×2 counterexample. The "exactly when" and the within-column exchange are checked (S4-03), not Lean.
- *Fix:* label each of these as by hand or checked. Keep "Lean" only for what the cited theorem states.

**3. Two of Will's words are given a meaning, or turned into support, in the plain words.**
- (a) Section 6: "This is 'smoothed' in your sense: the state is the running, fading sum of the flux." The page records only that "smoothed" means calculus. Saying that one construction (an exponentially weighted running integral) is his sense reads his meaning. It belongs in the "Mine" row as a reading, or should be dropped.
- (b) Section 5: "Your balance is an identity in this law: what arrives is what is sent back, plus what is taken in, plus what is lost at the boundary". Two problems.
  - It holds by construction: B2 defines the third term as Tr((1 − R*R − T*T)C), the remainder. So it is not evidence of anything.
  - His sentence ("whatever energy the cone doesn't reflect, it absorbs") has two terms, not three. Calling a three-term remainder identity "your balance" puts his statement of meaning into the proved lane. The model page (§5, "The energy sentence") keeps it as "his intended meaning … not a stipulated law … to be derived".
- *Fix:* say "in this law, arrival = sent back + taken in + lost at the boundary, by definition of the last term". Drop "your".

**4. The run reports a repository check as passing when it fails.** RESULTS.md, "Limits" and the last paragraph, says the run touched "the regenerated `records/runs/INDEX.md`" and that the tool tests "pass once `records/runs/INDEX.md` is regenerated". In fact INDEX.md is not modified (`git status --short records/runs/INDEX.md` prints nothing), and the tool tests fail:
  ```
  python3 -m unittest discover -s tests
  FAIL: test_the_repository_index_is_current (test_generated_files.RunIndex)
  ... '**221 runs.**' != '**222 runs.**' ... records/runs/INDEX.md is out of date
  Ran 108 tests ... FAILED (failures=1)
  ```
  *Fix:* regenerate INDEX.md with its script, rerun the tests and report what they actually give.

**5. Process: no commit exists.** The staged state is not the reviewed state: three files carry unstaged edits. This review can only name file hashes (table above), not a commit. *Fix:* commit, including the unstaged hunks, with `tracker #225` in the message, before integration. Record the commit in the tracker against this review. If any reviewed file changes before that commit, recheck the change.

### Minor

**6. Some planted-error tolerances are far looser than the agreement actually reached, so real errors in the stated constants pass.** My planted errors R-01 to R-05 all survive (see the table below).
- S4-09 allows 0.2 on "2/Pe⁴ = (1 − λ)⁴/8". The exact value agrees to about 1e-15 at Pe = 60 and 200 (κ_T(60)/(2/60⁴) = 1.0000000000000002), so 2.3/Pe⁴ and (1 − λ)⁴/7 both pass.
- S3-10 allows 5% on the onset coefficient (the true agreement is 0.16% at ε = 1e-3) and 5e-3 on λ_c.
- S3-09 allows 2% on (2/e)e^{−x}, where agreement is 1e-12 at x = 6.
- S3-03 tests "shrinks in proportion to 1 − λ" only as "decreasing, and the error at 0.999 below 2% of the error at 0.9". That is consistent with linear, but also with any faster rate.
- S2-12's "a direction cosine equals the two-port contrast only at full length" is the arithmetic `abs(m cos θ − cos θ) > 1e-3`, which tests no flow.
- *Fix:* tighten to the accuracy actually reached, or state the claim as the asymptotic it is.

**7. D2, the reading axis, and plain words section 9: "with even fading: exactly when the inside turns only about that axis".** This also needs the coupling a from the arrow to the total to lie along n. With Γ = γ·1, Ω ∥ n and a = e_x, n = e_z, the hidden vector (0, 1, 0, 0) is sent to a vector with total 1, so the system is not closed. S4-04 does test the full condition ("a along n and …"), but its random cases almost never separate the two halves: dropping the a-clause (my R-06) is not caught. *Fix:* add "and the arrow does not feed the total except along n" (or a = 0) to the even-fading sentence, and add S4-04 cases with the Γ, Ω part closed and a not along n.

**8. B6 and plain words section 5: an outside place's own table "takes the inside out of the cone at once".** That holds only from J(0) = 0, or from a start on the boundary with the right orientation; S2-14 tests only f·raw, a scaling from zero. From an inside start it leaves later. With J(0) = ½·1, κ = 1 and the landing J(0.5, 0.8n) arriving steadily, the least eigenvalue is 0.65 e^{−t} − 0.15, which reaches zero at t = 1.47. *Fix:* "eventually, and at once from an empty inside".

**9. B3's statement and proof.**
- (a) "For all t ≥ 0" assumes the solution exists for all time. With coefficients that grow with J it need not: T = (1 + tr J)·1, C = 1, K = 0 gives d tr J/dt = (1 + tr J)², which blows up at t = 1 (my run: 998.9 at t = 0.999, exact 999.0). Say "for as long as the solution exists".
- (b) The proof says "the B terms add a positive map of J". Only B J B* is a positive map; the −½{B*B, J} part has to be absorbed into K (K → K + ½ Σ B*B) before the iteration.

The conclusion itself is right: my 40 runs, half of them with gain (Re K < 0), with state-dependent T, K and B and dephasing-type B terms, never went below a relative least eigenvalue of −2e-16.

**10. "Which picture each result lives in" opens with "No result here mixes pictures", then says "The only bridge to the table picture is B6".** B6 lands a table-picture object (an outside place's matrix) as a wave-picture arrival, so it is a result that joins two pictures. The plain-words sentence that reads the cast as making an outside table something the boundary can take in is correctly marked as a reading of the author's. The opening sentence should say "except B6, which joins them, as stated".

**11. A candidate reading appears once without its qualifier.** Plain words section 10, bullet 2: "there are three zeros, and the third (nothing there) is not a state at all". The bullet does not say that this holds under the mission's candidate reading of L2 and L3 as length and cosine. The table in "What failed" does say so. Add the qualifier to the bullet.

**12. The "Yours" row is not quoted "as on the model page".**
- The page quotes the W-100 sentence starting "the points in expressionspace…"; RESULTS adds "there is only the law that", which is in `theory/CURRENT-POSITION.md` line 271 but not on the page.
- The page does not quote the W-095 sentence at all (it refers to "The energy sentence"). RESULTS starts the quote mid-sentence, at "whatever energy…", with no ellipsis; the full sentence (CURRENT-POSITION line 269) begins "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy:".
- The other four quoted sentences, and "diffusion being the countervailing force i guess?" (ledger, 2026-11-10T20:53Z), match exactly.
- *Fix:* say "as quoted in the approved text and on the model page", and mark the cut with "…".

**13. Plain words section 8, "each halving of what is still unfolded costs the same fixed amount", holds only for strong folds.** Φ(2P) − Φ(P) is 0.33 at P = 2, 0.68 at P = 6 and ln 2 = 0.693 only in the limit. C4 says so ("→ ln 2"); the plain words do not.

**14. Lean details.**
- (a) The docstring of `mirror_posSemidef` says "uniqueness of that root is not proved here". It is proved: `mirror_eq_abs` uses `CFC.sqrt_mul_self`. The docstring is stale.
- (b) The conjunct `(1 : ℝ) * 0 + 0 * 0 + 0 * 1 = 0` in `two_angles` is literal arithmetic, not tied to `jonesStokes`. The 90° statement follows only together with `jones_diag`. Harmless, but it states less than its docstring suggests.

Every other statement matches A, B1, B7 and D1 as worded, given finding 2. I found nothing vacuous by hidden hypothesis: the hypotheses are a unit n, 0 ≤ D ≤ r, a surjective P, and `P.Outside`, each of which the prose mentions or implies. There is no space-and-time language in either module. LEAN-NOTES line 135 names "the forward light cone … used here only as a cone"; that is a mention, not a claim.

**15. The registration matches tracker #203's pattern in every place:** both lists in `check_proofs.py`, the three blocks of `claim-map.json` (with counts 7/90 and 5/15, which match the sources), the axiom report files, and the steps in `reproduce.sh` right after #203's. The one difference is the axiom reports. #203's reports list an environment scan (auxiliary lemmas included); these list the definitions and theorems read off the source. That meets `check_proofs.py`'s rule: FULL_THEOREM_COVERAGE requires every `theorem`/`lemma` in the source to be printed, and `check_proofs.py` passes. It is also sound, because `#print axioms` on a theorem traverses its auxiliaries. The claim-map notes state the difference honestly. Not checked: whether `lake build Obelisk.StokesCone` and `Obelisk.FoldClosure` work as `reproduce.sh` assumes. No Lake build has been run, and by the standing rule the Lean counts as done only after one. RESULTS says this.

**16. Plain words: unexplained terms, and a forward reference.**
- These appear in the user-facing part without explanation: "coherent sideways state", "even mixture", "relative entropy", "two-point landing", "the even-share shadow and the flat shadow", "the surface place of each band", "pace", "a noisy reading", t₊ and t₋, and "laying" (section 7 explains it once).
- Section 5 introduces "the wave" with no sentence saying it is a candidate model; it is labelled only in the "What is whose" table.
- Line 5 says the review "and what was done about it are in review.md and at the end of this file"; there is no such section yet.

---

## My own checks (step 1, written before reading the run's scripts)

The scripts are `scratchpad/rev/mine.py`, `mine2_src.py`, `b3m.py` and a corrected inline Choi check. They use numpy and scipy, and my own routes: von Neumann entropy of the dephased matrix, nearest PSD by optimising over A A*, a primal/dual check, a Choi matrix built with complex Pauli coefficients, finite-volume spectra, and direct Gaussian conditioning.

| Claim | My route | Result | Agrees |
|---|---|---|---|
| A2 | eigenvalues of J against (S0 ± r)/2, 20,000 random S | 0 mismatches | yes |
| A5 inequalities, both equality cases, relative-entropy identity | dephased-matrix entropy, D(ρ‖Δρ), 5,000 states | max deviation 2.4e-15; antiparallel gap 0; full sideways arrow gap 1 | yes |
| A5 example | m = 0.8 at 60° | 0.8813, 0.4690, gap 0.4123 | yes |
| B1 arms, mirror, nearest valid matrix | nearest PSD by BFGS over A A* (20 starts), sqrtm(J²) | nearest = half-sum to 2e-9, distance 0.15; mirror = √(J²) to 3e-16 | yes |
| B3 | 40 ODE runs: state-dependent T, K, B, half with gain, dephasing B terms, start on the cone | min relative eigenvalue −2.0e-16 | yes (but see 9a, blow-up) |
| B4 equivalences and "the two numbers are equal" | min of x·QGx over surface rays (random search plus local minimisation) against max over ξ of λ_min(QG + GᵀQ − ξQ), 40 random G | max difference 4.3e-13; equal, not just same sign | yes |
| B4 exit time | ln 2/0.3 | 2.3105 | yes |
| B5 triangle rule | Choi matrix of e^{tL} at t = 1e-3 to 5, 1,499 random rate sets | CP iff triangle: 1499/1499; positive iff g ≥ k0: 1498/1499 (the one miss is my 300-point sampling of pure states) | yes |
| B5 example k0 = 0, g = (1, 0, 0) | Choi λ_min at t = 0.1 | −0.0476 (not CP); positive | yes |
| B8.1 | by hand | (t₊ + t₋ − 1) + (t₊ − t₋)x | yes |
| B8.2, B8.3 | by hand (P_n commutes with H; d S0/dt = Tr Q − κ Tr J) | as stated | yes |
| B8.4 turning factor | steady-state solve | 0.6376 against the claimed 0.4027 for an arrival with arrow (0, 0.5, 0.6) | **no** (finding 1) |
| C1 volume ratio | by hand (cylindrical Jacobian) | as stated | yes |
| C2 limit, pole density, unique level laying | by hand (sin α α′ = c q(1 − q), cos α(1) = 0 ⇒ c = 6, unique ODE solution); numeric pole limit | 0.405284 = 4/π²; cos α = 1 − 3q² + 2q³ = (1 − q)²(1 + 2q) | yes |
| C4 rest profile and λ values | direct ⟨w⟩ quadrature | 0.3130, 0.6716, 0.8333, 0.95 | yes |
| C4 mode rates | Scharfetter–Gummel finite volume, N = 800, P = 3 | 12.1196, 41.7282, 91.0754 against 12.1196, 41.7284, 91.0764 | yes |
| C4 work identity | ∫ P d⟨w⟩ to P = 8 | 1.082462 against Φ(8) = 1.082462 | yes |
| C5 threshold 6, onset 5/3 | by hand (L′(0) = 1/3; series) | λ² = 0.01641 against 0.01667 at gI = 6.06 | yes |
| C5 gI = 8 | brentq | 0.59984 | yes |
| C5 sudden fold | maximise L(x)²/x; root counts | I = 13.2369, λ = 0.6405; 0 roots at I = 13.0, 2 at 13.3 | yes |
| D1 | by hand | standard | yes (Lean coverage: finding 2) |
| D2 lattice "exactly when" | by hand: invariance of span(AK) under diag τ, with the surface places fixing the coefficients | as stated, given a_p ≠ 0 and every band having a surface place landing wholly on it | yes |
| D2 reading axis | by hand | general condition right; even-fading sentence needs a ∥ n | partly (finding 7) |
| D3 formula | direct conditioning of the joint Gaussian | 0.99162669249 both ways | yes |
| D3 two-point bits, d²/(8 ln 2) | by hand (log-likelihood ratio, small-SNR expansion) | as stated | yes |
| D4 0.311 | formula and small-φ limit | 0.311278; 1.80336e-5 against 1.80331e-5 at φ = 0.01 | yes |
| D4 1/120, 87, fourth power | my own nested quadrature of ∫G²/π | 1/120 exactly; ratio 86.86; 2/P⁴ exact to O(e^{−P}) | yes |
| D4 two paces | e^{−ln 2} − e^{−2 ln 2} | 0.25 | yes |

---

## The run's suite and the Lean script, as I ran them

```
/Users/will/Developer/obelisk/package/.venv/bin/python -B records/runs/20261114-stokes-fold-breakthrough/verify_breakthrough.py
=== Summary ===
checks: 63 of 63 pass
planted errors: 62 of 62 caught
time: 50.1 s          (exit 0)

sh records/runs/20261114-stokes-fold-breakthrough/leanc.sh <scratch>/rev/lean
leanc: ConeStateSpace: exit 0, errors 0, warnings 0, axiom reports 35, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
leanc: StokesCone: exit 0, errors 0, warnings 0, axiom reports 90, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
leanc: StokesConeAxioms: exit 0, axiom reports 97 of 97 asked, sorryAx or compiler-trust reports 0, axioms other than the three standard ones: none
leanc: FoldClosure: exit 0, errors 0, warnings 0, axiom reports 15, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
leanc: FoldClosureAxioms: exit 0, axiom reports 20 of 20 asked, sorryAx or compiler-trust reports 0, axioms other than the three standard ones: none
(exit 0, 4 min 25 s)
```

Across all five logs the axiom lines are 253 × [propext, Classical.choice, Quot.sound] and 4 × [propext, Quot.sound]; none says "does not depend". The main checkout's tracked state was unchanged afterwards. The diff touches no existing `.lean` file. `python3 .github/scripts/check_proofs.py` passes. `check_docs.py` failed only for the then-missing `review.md`.

**Reading the checks.** Most compare a claimed formula with an independent route: Pauli traces, exact rational arithmetic, numerical Jacobians, solving ODEs, direct conditioning, rank tests by exact elimination. The exceptions are in findings 1 and 6 (S2-12's restricted arrivals and its tautological subcheck; S2-14 tested from zero only; loose tolerances in S3-03, S3-09, S3-10 and S4-09) and finding 7 (S4-04).

The owner's seven listed errors are really fixed:
1. `lmi_margin` now takes the form from the caller, and every check passes unmutated.
2. S2-08 now has 26 laws that keep the cone and 34 that do not.
3. The root counts start at λ = 1e-3, with a direct bisection count.
4. Φ uses `log1p`, and Φ(1e6) > 12 is checked.
5. `binary_info` uses adaptive quadrature at 1e-14 (agreement 2.9e-11 against a 400,001-point reference).
6. The first-order shear test now uses k·t ≤ 0.01.
7. In-against-out is integrated by `solve_ivp`.

Of the run's 62 planted errors, none looked like an accidental catch: each mutates an entry of `Formulas` that the named check reads. The pins stage has no planted errors and is not rerun under stage planted errors. That is acceptable, because the pins test quoted numbers, not formulas.

## Errors I planted (copies in `scratchpad/rev/mut/`, driver `mydriver.py`; each reruns the whole stage)

| # | Planted error | Caught by |
|---|---|---|
| R-01 | folded-column spreading 2.3/Pe⁴ (15% off) | **missed** |
| R-02 | (1 − λ)⁴/7 in place of /8 | **missed** |
| R-03 | sudden-fold size λ_c + 0.004 | **missed** |
| R-04 | onset coefficient × 1.04 | **missed** |
| R-05 | unfolded part (2/e)e^{−x} × 1.015 | **missed** |
| R-06 | reading-axis closure with "a along n" dropped | **missed** |
| R-07 | peak time 1/√(g1 g2) | S4-07 |
| R-08 | complete-positivity rule missing the third triangle inequality | S2-10 |
| R-09 | positivity rule with 0.05 slack | S2-10 |
| R-10 | structural margin from the eigenvalues of the non-symmetrised Γ | S2-08 |
| R-11 | leak formula linearised (trace in place of log det) | S4-05 |
| R-13 | level-to-level laying perturbed by 0.002 q(1 − q) | S3-04 |
| R-14 | κ_T 0.15% high everywhere | S4-09 |
| R-15 | fold coordinate with Pe/2.02 | S3-07, S3-10 |
| R-16 | flux contrast with lean·\|lean\|^0.02 | S2-15 |

R-12 was a control (an algebraically identical rewrite of the turning factor), and nothing failed, as expected. Of 15 real errors, 9 were caught and 6 missed. All six misses come from findings 6 and 7.

---

## Citations (from my own knowledge; I opened nothing)

- **Confirmed:**
  - Baumgratz, Cramer and Plenio 2014, the relative entropy of coherence, S(Δρ) − S(ρ).
  - Schneider and Vidyasagar 1970, cross-positive matrices.
  - Stern and Wolkowicz 1991, exponential nonnegativity on the ice-cream cone, with the LMI QA + AᵀQ − ξQ ⪰ 0.
  - Polyak 1998, convexity of the joint range of three quadratic forms for n ≥ 3; this is what makes my primal and dual equal.
  - Nagumo; Gorini, Kossakowski and Sudarshan 1976.
  - The Langevin function and the Curie–Weiss form; the barometric law; Taylor–Aris dispersion, with 1/120 for linear shear (Couette) in this normalisation; the Stokes/Mueller correspondence with the maps keeping S0² − |s|².
- **Mildly doubtful as attributions, not as mathematics:**
  - Kemeny and Snell's lumpability is about Markov chains and partitions. The general statement (closure exactly when the kernel is invariant) is elementary linear algebra, often called aggregation or exact reduction.
  - The qubit triangle rule on decay rates is a consequence of GKS's form rather than a statement in that paper.
- No novelty is claimed anywhere, and I saw none implied.

## What I did not check

- Lake: no `lake build` and no `reproduce.sh`, per the brief; whether the `reproduce.sh` steps work is untested.
- `make check`, `check_research.mjs`, `verify_repository.py`, `operating_state.py` and the claims-register check: I did not rerun these, and the stated base-identical failures are taken on the owner's word.
- The claim in plain words section 1 that last week's side "also held some mixed tables".
- S3-01 to S3-06 line by line beyond their structure; the column ODE runs in S3-08 and S3-10; and S4-08, the nonlinear reply, beyond reading it.
- The svg figure.
- Whether the brief paraphrases the user's pasted mission faithfully (I have only the paraphrase).
- Anything about the tracker itself: I have no tracker write or read.

---

## Recheck (commit e44e7fbb)

**tracker #225.** Recheck by starscream, 2026-11-14, agent-written. It covers only `git diff 56200055 e44e7fbb`: RESULTS.md, LEAN-NOTES.md, vb_stage2/3/4.py, vb_pins.py, records/runs/INDEX.md, and two docstrings in StokesCone.lean. Commit 56200055 is the state reviewed above.

**Verdict after recheck: pass.** All sixteen findings are closed. Two new minor findings follow; neither blocks.

### Reruns at e44e7fbb

- **Suite:** `verify_breakthrough.py` gives `checks: 66 of 66 pass`, `planted errors: 69 of 69 caught`, exit 0, 40 s.
- **Tool tests:** `python3 -m unittest discover -s tests` gives `Ran 108 tests … OK`. That was before this section was appended. Appending it changes the run folder's size, which INDEX.md records, so the index test will need the index regenerated once more (new finding N2).
- **Docs and proofs checks:** `check_docs.py` gives `PASS: local file links in 1212 tracked Markdown documents`. `check_proofs.py` gives `PASS`.
- **Lean, my own recompile into a clean scratch folder:** `leanc.sh` exits 0. Every line matches the owner's lines at the end of LEAN-NOTES.md: StokesCone has 90 axiom reports and its report file 97 of 97; FoldClosure has 15 and its report file 20 of 20. No error, no warning, no `sorry`/`admit`, and only the three standard axioms. StokesCone.lean's sha256 is `d4e10a4a…`, as LEAN-NOTES says.
- **The Lean diff:** only docstring lines changed. No statement or proof changed, and nothing changed under `check/`, `claim-map.json` or `check_proofs.py`.

### My planted errors against the new scripts

The six that survived before are now caught:

| Planted error | Caught by |
|---|---|
| R-01, 2.3/Pe⁴ | S4-09 |
| R-02, (1 − λ)⁴/7 | S4-09 |
| R-03, λ_c + 0.004 | S3-10 |
| R-04, onset coefficient × 1.04 | S3-10 |
| R-05, (2/e)e^{−x} × 1.015 | S3-09 |
| R-06, closure without "a along n" | S4-04 |

Seven fresh ones aimed at the new code are also all caught (driver `scratchpad/rev/mut2/fresh.py`; an unmutated control run fails nothing):

| Planted error | Caught by |
|---|---|
| F-1, `rot_lean` with the sign of its n × e term flipped | S2-12 |
| F-2, `rot_lean` without its outer factor k | S2-12 |
| F-7, `rot_lean` with a stray 1e-6 cross term | S2-12 |
| F-3, `raw_exit_time` with 2kc/N (confusing c with the total 2c) | S2-14 |
| F-4, `raw_exit_time` linearised as c/N | S2-14 |
| F-5, reading-axis closure demanding a = 0 instead of a along n | S4-04 |
| F-6, 2/Pe⁴ with a spurious 1/Pe correction | S4-09 |

F-1 being caught confirms that S2-12's generator, −κ·1 + ω[e]×, follows the stated convention ds/dt = q − κs + ω e × s.

### The sixteen findings

1. **Closed.**
   - The new B8.4 rule is right for every arrival under ds/dt = q − κs + ω e × s. At rest (κ − ω e×)s = q. The part along e is q_e/κ. The part across e is (κ + ω e×)q⊥/(κ² + ω²): q⊥ turned about e by arctan(ω/κ), with length |q⊥|/√(κ² + ω²). Hence the lean at rest is κ(κ q·n + ω q·(n × e))/((κ² + ω²) q0). This matches my earlier solve, and with n = z, e = x my counterexample gives 0.6376, now pinned as PIN-13.
   - The plain words in section 6 are true when "arrow" is read as the arrow relative to the total. In absolute terms the part along e is q_e/κ, not q_e. Section 4 defines the arrow's length relative to the total, so I accept the wording. Saying "relative arrow" in section 6 would remove the last ambiguity.
   - S2-12 now draws n, e and the arrival arrow in random directions, checks the part along e separately, and catches F-1, F-2 and F-7.
2. **Closed.** Section 2, B1, D1, D2 (fold) and the "What failed" row now separate Lean from by hand and checked, each correctly. I found nothing still labelled Lean that is not. Two acceptable remnants: D1's heading still reads "(closure; Lean)", with the exponential disclaimed inside it. Section 9's "it is in Lean" refers to the one abstract statement only, and the instances that follow carry no label; "checked" would make that explicit.
3. **Closed.** Both readings are gone. "Smoothed" no longer appears. The balance is now "bookkeeping, true by the way the last part is defined, and not evidence for anything", and "your" is dropped.
   - The new opening of section 5 ("Suppose, as a candidate model and not as yours, …") reads nothing of Will's.
   - The new sentences in section 9 define "pace" and "surface place" as instrument terms and read nothing of his either.
   - No new reading has crept in.
4. **Closed.** INDEX.md was regenerated in 56200055, the tool tests pass at e44e7fbb, and the repository-checks paragraph now matches what I see. Not rechecked: the new claim that the package tests pass (241 pass, 2 skipped).
5. **Closed.** 56200055 and e44e7fbb exist. The review now names commits.
6. **Closed.** The tolerances in S3-03, S3-09, S3-10 and S4-09 are tightened to the agreement actually reached. S3-03 now requires each tenfold step to shrink the error by a factor between 0.07 and 0.11, which tests proportionality. The tautological sub-check of S2-12 is replaced by a check on the rest state of the flow.
7. **Closed.** The even-fading sentences now carry "with the arrow feeding the total only along that axis" (section 9) and "a along n (or zero)" (D2). The new mode 4 of S4-04 separates the two conditions, and M4-r, R-06 and F-5 are all caught.
8. **Closed.** The exit time ln(1 + κc/N)/κ is right: the least eigenvalue is c e^{−κt} − N(1 − e^{−κt})/κ. For c = ½, κ = 1, N = 0.15 it gives 1.466, matching my earlier number. S2-14 brackets the time at 0.999 t* and 1.001 t*. Its trajectory is the closed form, not an integrated ODE; that is acceptable for a linear law. Nit: in the plain words of section 5, "otherwise after a time" is not quite general, since a start on the cone's surface with the wrong orientation also leaves at once. B6's precise statement covers only starts c·1, and it is right.
9. **Closed.** "For as long as the solution exists" is added, with the blow-up example. The proof sketch now moves −½{B*B, J} into K before iterating.
10. **Closed.**
11. **Closed.**
12. **Closed.** The "Yours" row now says "as quoted in the approved text and on the model page", and the W-095 cut is marked with "…".
13. **Closed.** The values 0.33 and 0.68 are right: my earlier computation gave ln 2 − 0.3653 and ln 2 − 0.0173. They are pinned as PIN-14. See N1 for the wording.
14. **Closed.** Both docstrings are corrected, as comments only.
15. **Closed.** No change was needed. `lake build` and `reproduce.sh` remain not run, as stated.
16. **Closed.** Terms are explained at first use, t₊ and t₋ became u and v, the wave is introduced as a candidate, and the forward reference now points at the review log.

### New findings

- **N1 (minor), RESULTS section 8.** The parenthesis reads: "Before that it costs less: doubling the push costs 0.33 of that amount's unit at push 2 and 0.68 at push 6, against 0.69 in the limit". It has two problems:
  - It switches from "halving of what is still unfolded" to "doubling the push". These agree only for strong folds: from push 2 to push 4 the unfolded part goes from 0.687 to 0.463, not to half.
  - "of that amount's unit" is unclear.
  - *Fix:* "doubling the push costs 0.33 at push 2 and 0.68 at push 6 (in the same units), against ln 2 ≈ 0.69 for a strong fold."
- **N2 (minor, bookkeeping).** Appending this section changes the folder's size, which `records/runs/INDEX.md` records. Regenerate INDEX.md with its script after committing review.md, or the index test fails again.

REVIEW (recheck): pass, 0 open findings from the first review, 2 new minor findings (N1, N2).
