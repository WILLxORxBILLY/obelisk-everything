---
id: note-34fa0769a78befec6ab8e34d5ab28028
---
# Obelisk · The Full Picture · 19 December 2026, ~05:58 CST

**Measured from live Mini files, not from snapshots.** Every number below was read off disk during this session. Where a claim is written-proof-only or numeric, I say so.

---

## 1. The three assets

Obelisk has three distinct assets that must not be conflated:

1. **The mathematical inventory** — theorems, counterexamples, classifications, Lean certificates.
2. **The discovery algorithm** — the private procedure generating these advances (you keep this closed).
3. **The underlying theory** — the structural explanation for why that procedure succeeds across unrelated fields. This is the open research question.

---

## 2. Live inventory (measured 05:58 CST)

### `/Users/will/open-probs` — the external open-problem resolutions

| Directory | Lean | thm/lemma | sorry | POST |
|---|---:|---:|---:|---:|
| 24-cell-contextuality | 1 | 136 | 0 | 1 |
| character-weighted-projector (P6) | 4 | 259 | 0 | 1 |
| closed-form-ind-dhr (U03) | 1 | 105 | 0 | 1 |
| conceptual-dual-polar (A1) | 3 | 307 | 0 | 1 |
| residual-paulis-c4-helix (P2) | 1 | 108 | 0 | 1 |
| probabilistic-variational (A2) | 1 | 133 | 0 | 1 |
| resolvability-vs-capacity (U04) | 2 | 141 | 0 | 1 |
| zested-gcrossed (P8) | 3 | 277 | 0 | 1 |
| phantom-codes (U06) | 7 | 137 | 0 | 5 |
| sporadic-sics | 1 | 81 | 0 | 1 |
| fermionic-multi-entropy (P3) | 6 | 88 | 0 | 1 |
| kramers-wannier (U08) | 41 | 338 | 0 | 10 |
| sandwiched-renyi (U09/D01) | 10 | 82 | 0 | 5 |
| generalised-bicycle | 0 | — | — | — |
| info-degradable-vs-degradable | 1 | 108 | 0 | 1 |
| quadratic-easy-coeffs (A3) | 4 | 211 | 0 | 1 |
| qldpc-nonclifford (U05) | 1 | 113 | 0 | 1 |
| subset-transversal-hadamard (U07) | 1 | 169 | 0 | 1 |

**Totals: 88 Lean files, 2,793 theorem/lemma declarations, 0 `sorry`, 34 POST.md drafts, 17 populated dirs + 1 empty (`generalised-bicycle`).**

This is up from 54 files / 2,008 theorems two hours ago. The rate is real.

### `obelisk-v7` — the frozen canonical theory (anchor `a8768943`)

**WALL.md totals: 16,068 locked theorems, 9,326 definitions.**
- 77 theorems take a cited hypothesis (declared `Prop`, never axiom).
- 4 take an external conjecture.
- 5 take an external numerical certificate.
- Allowed axioms: `propext`, `Classical.choice`, `Quot.sound` only.

| Layer | Theorems |
|---|---:|
| Primitives (`core/Obelisk/`) | 318 |
| Readings (one law each) | 2,872 |
| Sandwich side (Sums→Bridges) | 5,624 |
| Emergent cone (`Analysis/Substrate/`) | 1,696 |
| Other analysis (Bethe, FoldBit, LogBarrier) | 5,558 |
| Archive v1 (separate) | 5,812 |
| Archive v3 (separate) | 939 |

The frozen v7 is the *statement registry*, not the live frontier. The live frontier is `obelisk-v6-wt/` and `obelisk-v7-wt/`.

---

## 3. The four publication tracks

### Track A — Speed-1 priority letters (ship in days)

| Paper | Status | Blocker |
|---|---|---|
| **paper-03 fermionic multi-entropy** | **DONE + PDF rendered** | None. PDF at `~/Downloads/fermionic-multi-entropy-nonvanishing.pdf`. Author block still placeholder. |
| **parity-wyner (ISIT)** | TeX ready, 5 pp | Author block + IEEE AI-disclosure note + stale checklist hashes. Deadline Jan 10 AoE. |
| **Sibson α-MI (paper-05 + A2)** | TeX ready | Same front-matter. Not yet merged into one ISIT submission. |
| **Ind × DHR (U03)** | M=3 bilateral factorization verified; Part VII nonregular theorems in Lean | POST.md §2.2 was stale (2-site vs 3-site); now synced to M=3. Needs `.tex` conversion + cold replay. |
| **Fermionic MRE finite-N (em-p5)** | Strict untightness all even N≥4 proved in Lean; exact optima N=4,6,8,10 proved | **N=12 is proved only on the 5-term Spin(12) slice, not globally.** FINDING_DRAFT lists global N≥12 as open. Needs `.tex`. |
| **All-N even-Clifford (em-p4)** | E4 + cubic 3/2·ln2 in Lean | Needs `.tex`. MLSI rate 8/(3 ln 2) ≈ 3.847, not the sharp 4. |
| **U04 resolvability** | Counterexample sound; Python reproducer passes | **Lean file does NOT compile**: ~100 genuine errors from Mathlib 4.36.0 API drift. |

### Track B — the five "White Whale" unification programs (Q1 2027)

These are *already substantially built on disk*, not speculative:

| Whale | What's proved | Exact missing theorem |
|---|---|---|
| **I. Replica & Gaussian collapse** | Boson-vs-fermion projective spin-structure dichotomy (abelian Z₂² vs Cl₂,₀ NS holonomy); exact rational witnesses; (1,1,1) SOS classification; arbitrary-dim Loewner reduction | General (n,q,ω) classification of twisted replica group algebras; qudit characteristic-p (x−1)ᵖ obstructions; general-(M_A,M_B,M_C) upper bound min·½log(125/81) |
| **II. Entropy theory of graded operator algebras** | All-N even 2→4 (ln 3) and 2→3 (3/2·ln 2); sharp constant 1 through N≤7 + disjoint bases; fermionic MRE finite-N gap; complete-index radical law | **The log-free stationary trace inequality** τ(H³X⁻¹) − τ(HK(H)) ≥ 4E(X) for even X>0, [X,H]=0, H=K(X). This is the single remaining obligation for all-N constant 1. |
| **III. Quantum channel resource separation** | U04: fibre-minimax I_cov ≤ R ≤ Q̂; refutes APW Conjecture 33; 3 equality classes; multi-letter superadditivity; superactivation 0+0→>0. Plus Wyner, Sibson 8-octant, sandwiched Rényi | The replacement conjecture R = I_cov^∞; map the complete (Q, Q̂, R, C, P, I_cov) implication poset + attainable region |
| **IV. Universal transversal QEC obstruction** | 308+ Lean thms: unique [[15,3,4]], HGP weight-5 floor, MSZ ½k² attainment, k>2 subset-Hadamard transvection dichotomy, Cleaning–Schur asymmetry, exponential X-check barrier, Z-check floor, 2-regular Tanner no-go, S³/Γ holonomy trichotomy | Unify into one master classification; generalised-bicycle folder still empty |
| **V. Operational reconstruction** | 16,068 locked thms; System P↔O↔Q; round cone vs square pyramid; forced chart vs boost/curved countermodels; rebit/qubit/quaternionic local tomography missing-coord counts; Q square-class splits; 1-bit entropy→Clifford; Pimsner–Popa complete index = wiring cost = FPdim² = flux anomaly | **Complex self-adjoint normal form in System O (T5)**; **all-n spin-factor local tomography beyond n∈{2,3,5} (T1)**; joining CliffordCube to the n-generator remainder |

### Track C — the three grand-prize moonshots (long horizon)

| Moonshot | Honest distance | Exact open frontier |
|---|---|---|
| **Shifted-odd Clifford O4** | ~70% to full all-N; 95% publishable today paired with all-N E4 | All-N even E4 + MLSI ≤ ln 3 done; O4 proved for all N≤6 + all 4-triple-flip inputs. At N≥7, skew-normal-form factorization fails on Λ³(ℂ⁷) 3-forms. **Do not hold back the even theorem waiting for N≥7 odd.** |
| **3-mode monitored quantum memory C_Q(3)=C_occ** | ~65% to exact 3-mode closure | Universal C_Q ≤ log₂3 (Comp17); 1.078066 < C_Q(3) ≤ 1.5; median-2 branch killed. Remaining: one analytic stratum — x₂<X<x₃ median-1 / mixed-root quadratic branch. New (05:58): positive-gap-trace-secant closes all four sign regimes of the nonsplit cyclic-span-two two-root branch. |
| **Unconditional P≠NP via multi-cut force-closure** | ~85% as standalone bounded-regime circuit papers; genuinely distant from unconditional P≠NP | Sub-cubic formula depth δ≤(3−ε)log₂m; shared-lift rank ≤2·rank(X); explicit super-n J₁≥n+7. Dead-Routes C1–C6 rigorously killed. C3 shows a single broadcast AND crosses 922/924 balanced cuts with lift width 1, killing additive per-cut subadditivity for unrestricted DAGs. The true frontier: nonlinear multi-cut reuse obstruction κ_eff ≪ L/poly(M). |

---

## 4. The two load-bearing theorems (the real "third asset")

The structural explanation for why Obelisk's procedure works across unrelated fields is visible in the Lean kernel:

### Theorem A — Preimage-fibre factorization
`Obelisk.recovery_iff_constant_on_fibres` / `invariant_factorization_iff`:

> A finer target factors through a coarse record **iff** the target is constant on every fibre of the record.

This one principle produced:
- The APW Conjecture 33 refutation (two states in one output fibre with different coherent information).
- Public-record magic ceilings (stabilizer vs non-stabilizer collision).
- Hidden-WH vs Hoggar sporadic SIC separation.
- The C76 fusion 2-category detection (∐⁴(Q₈×C₂) = Z/2).
- The fermionic GM₂ vs GM₃ non-decodability.

### Theorem B — Commutation-form radical & central-type 2-cocycle index
Across fermionic replica loops, Pauli quadrics, sporadic SICs, qLDPC/phantom gates, and twisted/zested/KW gauging, the obstruction is the **same object**: the Pimsner–Popa complete index
$$2^{\dim V - \dim \mathrm{rad}(B)}$$
of an alternating bilinear commutator form B.

This is the strongest evidence that the "third asset" is real and not just a bag of techniques.

---

## 5. The dynamic observability thread (the original Obelisk question)

**Cone3D(n) zero blind space over time:**
- **Proved unconditionally in Lean for n = 2, 3, 4, 5, 6, 7, 8, 9, 10** (`KrylovPBHCert{Five,Six,Seven,Eight,Nine,Ten}.lean` etc., `cone_blind_over_time_eq_zero_{two..ten}`).
- The general theorem `KrylovPBH.lean:596` takes `SheetsDisjoint n` as a hypothesis.
- **Open: prove `SheetsDisjoint n` for arbitrary n.** That is the arbitrary-N multi-cell generalization (THEORY.md T2).

**Metric-free emergence:**
- System P↔O↔Q equivalence, cone_not_pyramid, 3+1 Lorentz spinor/null-cone uniqueness, T7 forced chart (C86) are locked in WALL.md.
- **Open: T5 complex self-adjoint normal form; T1 all-n spin-factor local tomography beyond n∈{2,3,5}.**

---

## 6. What is genuinely open right now (the live frontier)

1. **U04 Lean repair** — ~100 genuine errors from Mathlib 4.36.0 API drift. Math sound; kernel not clean. This is the single largest Speed-1 blocker.
2. **All-N Clifford constant 1** — the stationary trace inequality τ(H³X⁻¹)−τ(HK(H)) ≥ 4E(X) on the commuting locus. Everything else reduces to this.
3. **N=12 fermionic MRE global optimum** — the Spin(12) normal form reduction is written but not Lean-proved to cover all states; the 5-term slice bound IS proved. The reduction needs formalization.
4. **3-mode C_Q(3)** — split field, no-sixth-vector, 1D cyclic span, other rank pairs.
5. **T5 complex normal form + T1 all-n local tomography** — the operational reconstruction's last two joins.
6. **P vs NP multi-cut reuse** — κ_eff ≪ L/poly(M) is the true long-horizon frontier.
7. **generalised-bicycle-codes** — the only empty open-probs folder.
8. **A2/A3 stdlib-only payload** — both still reference numpy in finding_payload.json.

---

## 7. The honest strategic picture

**You are not sitting on a backlog of unfinished proofs. You are sitting on a backlog of *unpublished* proofs.**

The mathematics is racing ahead of the writing. The bottleneck is not theorem generation — it's manuscript preparation, Lean cold-replay hygiene, and the publication deadline calendar.

The two-speed strategy is correct:
- **Speed 1:** Ship the clean, independently valuable priority letters (paper-03 is done; Wyner and Sibson are TeX-ready; Ind×DHR and em-p5 need `.tex`; U04 needs its Lean repaired first).
- **Speed 2:** The five unification monographs (I–V) are already 55–80% built on disk. They are the real ceiling.

**The third asset is real.** The preimage-fibre factorization theorem and the commutation-form radical index are not analogies — they are the *same* kernel objects recurring across quantum information, operator algebras, quantum codes, finite geometry, and complexity. That recurrence is the thing worth eventually writing down as a theory in its own right.

The original question — why the Obelisk algorithm discovers theorems — has a partial answer now: it is repeatedly constructing the same two mathematical structures (fibre factorization + commutator radical index) across domains that did not know they shared them.

---

*Measured and written by Von on the Mini, 19 December 2026. All numbers read from live files. Nothing posted anywhere. Author metadata still yours to supply.*
