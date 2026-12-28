# Referee audit, 17 Dec 2026: three ArkenOS papers and four Palomar challenges

Scope: `obelisk-v7-ship/papers/{even-clifford-harper, monitored-quantum-memory, c76-borromean-gauging}` and `obelisk-v7-ship/palomar/{parity-wyner, hc4-nine, rectangular-harper, two-port-visibility}/Challenge.lean`.

The `palomar/` folder is a git repository at `ed45faa` ("Package four standalone Lean 4.36 formalizations with 19 Palomar statements"). The ship tree above it is not a repository.

Both repositories were read only. Every program ran on copies in `/tmp/dec17-audit/`. No Lean or lake was run anywhere. Registry statements were read from `obelisk-v7/WALL.md` at `a8768943`.

## Bottom line

No theorem in the three papers is false. Every cited declaration is registered, with only the axioms `propext`, `Classical.choice` and `Quot.sound`. The toolchain is v4.36.0, as the papers say. All three `checks.py` reproduce their shipped `checks.out` byte for byte.

**Must fix before submission (8 items):**

| # | Target | Location | Problem | One-line repair |
|---|---|---|---|---|
| M1 | c76 | §4, l.252, `e_k` | Formula bug. `\frac{q(g)}{4}` is not a bit: q(g) ∈ {0,3,4,7} on M_k. As written, ω − δe_k is non-integral on 256 of 4096 quadruples. `checks.py` l.153 uses `(g%8)//4`, which gives 0 failures. | `e_k(g,h,k)=\frac12\,\lfloor q(g)/4\rfloor\,x(h)\,a(k)` |
| M2 | c76 | §6, l.347–407; abstract l.35–38 | The three-strand model is asserted, not derived from ω. `checks.py`'s `borromean()` never calls ω. The base holonomy is never named. | After l.362: "The base holonomy is the central flux $t$; the quarter-turn term is $4\pi_{a,t}(g)$ and the triple phase is $4\iota_t\omega$, by Theorem~\ref{two}." In the abstract, replace "In the corresponding (3+1)-dimensional Dijkgraaf–Witten theory" with "In a three-strand model of the reduction along the central flux $t$". |
| M3 | c76 | Thm 6.1, l.56–58 and §6 | The text misattributes the −8. The triple phase telescopes on fixed states and contributes nothing. For fixed charge labels, the twisted and untwisted traces agree label by label. The inversion comes from the spin-+1 relabelling. | Add a remark: "For fixed charges the two traces coincide and the triple phase telescopes on fixed states; the inversion is carried by the quarter-turn shift $s\,x(k)y(k)$ of the $k$-line's self-transport phase, i.e. by the spin-$+1$ labelling." |
| M4 | mqm | §4 l.315–317; table l.711 | Overclaim against Lean. `ty_line_completeIndex_eq_n` gives index = n only at the Frobenius–Perron data with χ = `tyDimChar`. For every positive weight it gives only ≥ n. The paper says "index n for every positive dimension function and every positive weight". | "the duality line has complete index $n$ at the Frobenius–Perron data, and at least $n$ for every positive weight" (same fix in the table cell) |
| M5 | mqm | Prop 6.7 proof, l.629–656 | The construction is right; three sentences of the proof are wrong. P and R are not closed walks and do not each visit every site d times. "Extend by the identity" breaks routing. The fairness reason is a non sequitur: a 2-cycle on one edge moves every line to a neighbour and is still unfair. "Two continuations" is not the mechanism. | See MQM-1 below: four replacement sentences. |
| M6 | ech | Prop 7.3, l.907–908 | "Lemma~\ref{prod} then upgrades … to $4D(\rho)$" does not follow. The lemma's two inequalities point the wrong way. ΣΔ_j ≥ 2D alone gives only rate 2. | "Since $h(z)\ge\ln2+z-1$ (tangent at $z=1$), $J(a,b)\le(\sqrt a-\sqrt b)^2$, so $\tau(XN(X))\ge D(\rho)$ and Lemma~\ref{prod} gives $\tr(N(\rho)\ln\rho)\ge4\tau(XN(X))\ge4D(\rho)$." |
| M7 | Palomar parity-wyner / ISIT paper | `Challenge.lean` l.129–130; ISIT tex l.110, 132, 512 | The paper says Lean "checks Theorem 1", which includes "at most $1+2^{n-1}$ values". `finite_attainment` has no cardinality bound. | Either the paper: "attained by a finite auxiliary (Lean); the bound $1+2^{n-1}$ is a written step". Or the Lean: add `∧ (∀ D', info D ≤ info D') ∧ ((univ.filter (D.q · ≠ 0)).image D.a).card ≤ 1 + 2^(n-1)`. |
| M8 | Palomar hc4-nine | l.72, l.76 | `noEight : Dag 12 8 → …` and `noSevenTwo : Dag 12 7 → …` fix the gate count exactly. The paper's J₁ ≥ 9 and J₂ ≥ 8 need s ≤ 8 and s ≤ 7. The padding step is informal. | `theorem noEight {s} (hs : s ≤ 8) (D : Dag 12 s) …` (and likewise `noSevenTwo` with `s ≤ 7`), or state the padding as a written step in the paper. |

Everything below is a should-fix (a gap or wrong wording, with the result intact) or cosmetic.

---

## 1. even-clifford-harper (14 pp.)

**Verdict: the core mathematics is correct.** I checked the five proofs the brief named step by step:
- Lemma 3.1: both pairings of four words; the P→V relabelling.
- Lemma 3.2: the dilation.
- The Section 4 criticality proof of (rect).
- Lemma 5.3, together with the reversal proof of Harper for p ≥ 1/8.
- Section 7: Lemma 7.1 (three lines) and Lemma 7.2 (Golden–Thompson).

The auditor also confirmed them numerically with independent code in `/tmp/dec17-audit/work-ech/`:
- Lemma 3.1 to 1e-13 for n ≤ 3, including z > 1.
- Theorem A's ratio supremum equals 1 for n ≤ 3.
- No violation of (rect) for l = 2–6 letters, including odd l and a reducible representation.
- No violation of Harper p ≥ 1/8 at any parity rank for n = 2, 3, 4.
- Both constants of Lemma 5.3 are sharp.

Findings:

- **ECH-1 (M6)**: rate-4 upgrade in Proposition 7.3; see the table. The repair inequality J(a,b) ≤ (√a−√b)² was verified numerically. It follows from the convexity of h already in the paper.
- **ECH-2 (likely bug)**: closing remark of §4, l.397–399. "At ranks 4+4 each row and column of $(T_{ab})$ then sums to three inside the cut." Equality forces x = 0, so m_a = α = S/r = 24/4 = 6. The numerical maximiser at n = 3, ranks 4+4, has row and column sums [6,6,6,6].
  - Repair: "…sums to $S/4=6$ (of $\tfrac12T_{ab}$, to three)", unless "inside the cut" names a restriction that is never defined.
- **ECH-3 (bug in description)**: the Proposition 7.3 table, l.876–878. "Largest admissible prefix sums" is false for raw sums (r = 2: true maxima (2,4,5,6), table (2,4,4,4)). The table is reproduced exactly as centred, doubled sums.
  - Repair: "The entries are the largest values of $\sum_{i\le l}(2c_i-r)$, where $c_1\ge c_2\ge\cdots$ count neighbours in the $r$-subset; type $0$ is a vertex neighbourhood and type $1$ a subcube."
- **ECH-4 (gap)**: Proposition 7.3 proof, l.870–906. "Every pair of ranks is dominated by the same combination of classical subset sums" is asserted, not proved. The proof bounds each prefix separately, and at rank 4 no single ordering attains both rows. The inequality holds numerically for n ≤ 4.
  - Repair: label the proof "Sketch", and route Theorem C's n ≤ 4 case through Proposition 7.4. Alternatively, add the simultaneous-domination lemma.
- **ECH-5 (wording, false claim)**: l.934. "Both sides are … invariant under adding a scalar" is false for Ent_τ(X²): X = I + Z₁ gives 2 ln 2, while X = Z₁ gives 0. The proof does not use it.
  - Repair: "Both sides are homogeneous of degree two, so a violation may be normalised by $\tau(X^2)=1$."
- **ECH-6 (cross-reference)**: l.153. `Theorem~\ref{five}` points at a section label and renders as "Theorem 8". Repair: `Section~\ref{five}`.
- **ECH-7 (attribution)**: §9, l.1043–1047. `matrix_young` is used only in `complex_even_dual` (ExteriorDual.lean:135). `complex_even_23` and `complex_even_24` use `heat_domination`, `positive_cubic` and `positive_four`.
- **ECH-8 (wording)**: l.321. "On its parity sector": the setting has no parity, and neither does `RH.Letters.rectangular`. Repair: "on the whole space".
- **ECH-9 (edge case)**: the p ≥ 1/8 proof, l.568. P₂ = 0 is not treated. Insert: "If $P_2=0$ then $s=0$ and \eqref{target} holds since $h\ge1$ on $[1,2]$."
- **ECH-10 (edge case)**: Lemma 5.3 (sgB), l.512–518. Up to 11 angles, not 3, may exceed π/4, and q = 1 is unhandled.
  - Repair: "Fix three such angles and let $q$ be the geometric mean of their $-\cos2\theta_i$; the other factors have modulus at most one, and $q=1$ forces $P=0$."
- **ECH-11 (gap)**: Section 6, l.643–705. Several symbols are undefined:
  - index k; D₁ and D_{n−1};
  - h in "p − p² + h²/d²";
  - q in "W₂/p² ≤ q(1+1/(4p))";
  - "one-sided index 2" and "slopes".

  The results are asserted without proof. The checkable arithmetic is right: all nine seven-mode caps exceed their targets by less than 3/8. At l.643, "identity" should read "inequality".
  - Repair: define the notation, or retitle as "Computational remarks (not used in Theorems A–C)".
- **ECH-12 (claim scope)**: Theorem C, l.141. "For n ≤ 8 one may take λ = 4" rests on the Proposition 7.4 certificate, which is not kernel-checked and is not in the paper folder.
  - Repair: add "(computer-assisted, Proposition~\ref{eight})".
- **ECH-13 (wording)**: symbol clashes.
  - E is both the energy and a frame; use the defined `\cE` for the energy.
  - S, H, D and t are each overloaded.
  - "at first order" at l.843 should go: N(X) = 2tZ₁ exactly.
  - F at l.856 is the mixing entropy, not a "binary divergence".
- **ECH-14 (wording)**: §8, l.982–986. "21 polynomial identities" should say 21 facet orbits, each certified by an SOS identity. "The polar dual has 108 generators" should say "the hull has 108 generators and 1782 facets". The five-, seven- and eight-mode certificates are not in the folder.
- **ECH-15 (bibliography)**: check the Carlen–Lieb range "1 < p ≤ q". CL93 is believed to give p ≤ 2 ≤ q, which is all the paper uses. Bonami, Beckner, Lean4 and Mathlib are in the bibliography but never cited.

Registry:

| Declaration | In WALL.md | Matches paper | Note |
|---|---|---|---|
| `Obelisk.Substrate.Exterior.complex_even_24` | yes | stronger | no irreducibility needed |
| `…complex_even_23` | yes | stronger | |
| `…complex_even_dual` | yes | stronger | |
| `…matrix_young` | yes | yes | see ECH-7 |
| `RH.Letters.rectangular` | yes | exact | arbitrary letters and frames, no parity |
| `RH.Letters.rankEight` | yes | exact | |
| `RH.Letters.normalized` | yes | yes, with hypotheses | needs `Quiet E`, `Quiet F`, E ⊥ F; Lemma 5.1 is written |
| `RH.Letters.projectionHarper` | yes | yes | |
| `RH.projection_witness` | yes | yes | |
| `RH.dyadicSplit` | yes | exact | |

`checks.py`:
- It reproduces `checks.out` (0.03 s).
- It checks only the seven arithmetic bullets of §9. None of the analysis is tested: Lemma 3.1, (rect), Lemma 5.3, the reversal, and the entropy lemmas.
- It also omits several claimed checks: the four-mode 512-subset table (claimed "replayed in exact arithmetic"), the seven-mode excess, and the five-mode weights.
- `check_rate` contains a vacuous assertion: `… or 8*1920 == 15360`.

---

## 2. monitored-quantum-memory (10 pp.)

**Verdict: everything stated precisely is correct.** This covers:
- Lemma 2.1 and Theorem 2.2 (`scheduleIff`).
- Lemmas 3.1–3.3 and Theorem 3.4: h₂(1/4) = 0.8112781244…, a reduction of 18.87219%; 2 − ¾ log₂ 3 = h₂(1/4); the series enclosures are sound.
- The index statements of Section 4, except M4.
- The six-cycle construction in Proposition 6.7.

The written Section 6 proofs are an outline, not proofs.

**Proposition 6.7, the walk, as the brief asked.** I checked this myself with `/tmp/dec17-audit/work-main/walk.py`. The auditor checked it independently with `/tmp/dec17-audit/work-mqm/prop67.py`, which builds the device and its kernels literally from Lean's `step` and `covered`.

Facts about the construction, for every d = 2..100:
- P = 0,1,2,1,(0,1)^{d−2} has 2d entries.
- R = 0,5,4,3,(2,3)^{d−1},(4,5)^{d−1} has 4d entries.
- PR has length 6d. Each vertex occurs exactly d times in PR.
- Every consecutive step, including the wraparound 5→0 and the junction P→R (1→0), is a hexagon edge, and hence a step of exactly one matching.

What the device built from it gives:
- The first line of P stays in {0,1,2} through step 2d and reaches vertex 5 at step 2d+1. So it lies in ker E₂d but not in S.
- With U the single 6d-cycle, S = 0. ker E₂d ≠ S, and ker E_n = S for every n ≥ 2d+1.
- The largest finite escape time is exactly 2d+1.

So the walk is valid for every d ≥ 2. If P and R were instead built as two separate cycles, the P-lines would stay confined forever, so "U is the single cycle along PR" must be said.

Random fair permutation devices (3000 for each d = 1..6) never exceed escape time 2d+1, which is consistent with Theorem 6.6.

Findings:

- **MQM-1 (M5)**: four replacement sentences for Proposition 6.7.
  - l.634–635: "Let $U$ be the cyclic permutation of the $6d$ lines along the closed walk $PR$; each site occurs $d$ times in $PR$, so its $d$ lines are assigned bijectively to its visits." (P alone visits 0 d−1 times and 2 once.)
  - l.639–640: delete "Extend it by the identity on any unused matching edge…".
  - l.643–645: "U is a single $6d$-cycle, so every nonzero $U$-invariant subspace contains an eigenvector of that cycle, which is nonzero on all $6d$ lines; hence none is supported on one edge."
  - l.651–656: "In a permutation device $E_n$ is the coordinate projector onto lines whose length-$n$ word is uncovered; the first line of $P$ has a covered word of length $2d$ and an uncovered word of length $2d+1\le3d$, so it lies in $\ker E_{2d}$ but not in $S=0$."
  - Also cite that the kernels decrease in n (the prefix half of Lemma 6.1). Failure at 2d then implies failure at every n ≤ 2d.
- **MQM-2 (edge case, improvement)**: d = 1, abstract l.41–42 and l.616–620. The registered cyclic shift already gives the exact horizon. Every line escapes at step 3 = 3d, so S = 0 and ker E₂ = H, giving horizon(1) = 3.
  - Repair: "The cyclic shift has $S=0$ and $\ker E_2=H$, so the horizon at $d=1$ is exactly $3$." Then state Proposition 6.7 for every d ≥ 1.
- **MQM-3 (gap)**: Lemma 6.1, l.427–437.
  - "For every n" is argued only up to 3d. Append: "Since the arc subspace has dimension $\le 3d$, the decreasing chain of arc-confined subspaces is constant from $n=3d$ on, so each is $U$-invariant." Lean has this as `stable`, `keepU` and `trapAll`.
  - "The two matching images are orthogonal by routing into distinct vertices" is false for a vector spread over several sites. For example, T_false at vertex 0 and T_true at vertex 2 both land at vertex 1. Repair: "because $T_0v+T_1v=Uv\ne0$". This is what Lean's `visibilityDown` uses.
- **MQM-4 (gap)**: Lemmas 6.2–6.3 and the proof of Theorem 6.6.
  - The two lemmas cite each other: l.464–466 uses "the length count in the next lemma".
  - l.495–499 ("linearly dependent in the sense that…") is not an argument.
  - Notation problems: "y = Ux" should be $T_bP_Xx$; T_{XK} is undefined; K, L, P, R clash with K(w), the projections P_i, and the walks.
  - Theorem 6.6, l.604–605, is asserted.
  - The arithmetic 1+2r+2(d−r) = 2d+1 is correct.
  - Repair, at the head of §6: "Lemmas 6.2–6.5 outline the kernel-checked proof; the proof of record is `ConfinementClock.ClockDevice.twoPortVisibility`."
- **MQM-5 (gap, a false step as written)**: Lemma 6.5, l.576–583.
  - The divided difference gives $E_\lambda W(P)=f'(\lambda)E_\lambda PE_\lambda y$. Scalars p_λ and q_λ exist only if $E_\lambda PE_\lambda=p_\lambda E_\lambda$. Without that, "every term is nonnegative" fails.
  - Counterexample: P = |a⟩⟨a| and Q = |b⟩⟨b| with a = (1,0), b = (1,1)/√2, v = (1,−2). Then ⟨Pv, Qv⟩ = −1/2.
  - Maximising the number of distinct eigenvalues does not guarantee simple spectrum. Lean assumes the compression as a field (`Gate.compress`).
  - Repair: add to the hypotheses "and $E_\lambda PE_\lambda=p_\lambda E_\lambda$, $E_\lambda QE_\lambda=q_\lambda E_\lambda$ on each eigenspace of $U_0$ (e.g. $U_0$ has simple spectrum)."
- **MQM-6 (wording)**: Lemma 6.4, l.512–516. The statement says "sum of the response operators", but the proof gives one operator, h_z†h_z, per end. Everything else checks out: I − A(z)†A(z′) = (1 − z̄z′)h_z†h_{z′}, ρ(D) < 1, and ker = ker C.
- **MQM-7 (M4)**: see the table above.
- **MQM-8 (claim false as stated)**: §3 remark, l.295–299, and abstract l.34. "Every minimum-index realization costs one bit" fails if an M₂⊕M₂ carrier may sit in M₄ arbitrarily.
  - Counterexample: V₁ = span{u, (1,−1,0,0)/√2}, with u uniform. Then Q = J₄/4 and (I−Q)/3 are both block-diagonal, so the h₂(1/4) realization fits in M₂⊕M₂.
  - The claim holds if the carrier contains the display's diagonal algebra.
  - Repair, l.295: "Two blocks of size two, spanned by display basis vectors (equivalently, containing the display's diagonal algebra), are a minimum-index carrier…"
- **MQM-9 (gap)**: Proposition 4.1, l.325–351.
  - Undefined: the cyclic Fourier defect, offset coordinates, cut states, perfect recovery, admissible carrier, and what the minimum ranges over.
  - The Jensen step assumes equiprobable labels.
  - The identification of the hidden entropy with Lean's `coherence` is not argued.
  - Repair: define the task (uniform prior, $E_bX_b=X_b$) before the proposition.
- **MQM-10 (wording)**: l.309–310. "Coherence" is relative to the diagonal (maximal abelian) subalgebra, not to the block-diagonal one; relative to that, it would be zero.
- **MQM-11 (wording)**: Proposition 2.3, l.156–158. The paper uses the reversal S; Lean `monitorEntries` uses the transposition (1 2). Both satisfy SN = N, so say "either works". S is also overloaded.
- **MQM-12 (gap)**: the d = 2 branch paragraph, l.668–679. The labels and the other ten columns are undefined, so 144/625, 256/625 and 9/25 cannot be checked from the text. The auditor reproduced them with the numbering below.
  - Repair: "Lines are numbered by their position along $PR$; replace the columns of lines 1 and 3 by $U|1\rangle=(3|4\rangle+4|2\rangle)/5$, $U|3\rangle=(-4|4\rangle+3|2\rangle)/5$; start at line $0$."
- **MQM-13 (table)**: l.691–726.
  - Use the full names: `ConfinementClock.ClockDevice.*`, `ConfinementClock.Hexagon.clock_witness`, `Obelisk.Substrate.OperationalFusionIndex.*`.
  - `sharp_undercut` alone does not state the two values. Add `SaturationRigidity.rival_lower`, `restricted_cost` and `expanded_cost`.

Registry: all 12 names are registered with the three standard axioms.

| Declaration | Matches paper |
|---|---|
| `MonitoredSchedule.scheduleIff` | exact |
| `SignedRelay.monitoredDivisible` | exact |
| `SaturationRigidity.sharp_undercut` | weaker as a single statement (MQM-13) |
| `IndexEntropy.relativeEntropy_le_log_index` | matches (see MQM-10) |
| `IndexEntropy.tyBridge` | matches |
| `IndexEntropy.ternarySeparation` | matches |
| `…ty_line_completeIndex_eq_n` | paper stronger (M4) |
| `…operational_fusion_index_levelA_dichotomy` | matches, at Frobenius–Perron data |
| `ClockDevice.twoPortVisibility` | exact |
| `ClockDevice.visibilityAfter` | exact |
| `ClockDevice.twoPortHorizon` | exact |
| `Hexagon.clock_witness` | exact |

`checks.py`:
- It reproduces `checks.out`.
- It checks arithmetic only. For d = 4..100 it checks counts and adjacency, and the word comparison only at d = 2, 3. It never computes coverage, kernels or fairness.
- `assert 27 > 16` is a tautology.
- The d = 2 branch check is arithmetic on numbers the script supplies itself.

---

## 3. c76-borromean-gauging (7 pp.)

**Verdict: the cohomological core is correct.** It was reproduced from raw quaternion multiplication, without the tables in `checks.py`:
- ω = ½x·x·y·a is a 4-cocycle: the coboundary is integral on all 16⁵ tuples.
- The 44-chain C is closed and ⟨ω, C⟩ = −3/2, so the class is nontrivial in H⁴(G, U(1)).
- G has exactly 19 subgroups, so there are 18 proper ones, matching the masks.
- ω is a coboundary on each proper subgroup. For the H_φ this was checked by an independent F₂ linear solve; the same solve confirms that xxy itself is not a coboundary.
- τ_{g,h} = δπ_{g,h} is an exact rational identity on 16⁴ tuples, and there are 160 commuting pairs.
- The spin-+1 Borromean trace is +8 / −8. It is robust over 64 coset-representative choices, 64 trivialization changes, and the mirror word.

Must-fix items M1–M3 are in the table above. Further findings:

- **C76-4 (overstatement)**: the gauge checks, l.215–218, l.398–402, abstract l.37–38.
  - The 3-cochain test is automatic once C is closed.
  - The six rephasings move only the triple phase, and in the code only slot 1. They are not images of ω → ω + δη.
  - Repair, l.402: "this checks invariance under the listed rephasings of the triple phase; a full gauge check would transport $\omega\mapsto\omega+\delta\eta$ through Section 6." Abstract: "The sign is unchanged under the rephasings checked with the article."
- **C76-5 (edge case)**: l.374–375. Weights are defined only for phases 0 and 2, and `checks.py` l.283 gives odd phases weight 0. This is harmless, since every phase here is 0 or 2. Repair: "with weight $i^{\varphi}$ for total phase $\varphi$."
- **C76-6 (edge case)**: l.357. For g with a(g) = 1 there is no solution of g·r = t·a^ℓ. Repair: "by an element $g\in Q_8$".
- **C76-7 (gap)**: Lemma 3.1, l.169–173. It is stated for rational cochains but used for U(1) = ℝ/ℤ. Repair: "If a real $4$-cochain differs from the coboundary of a real $3$-cochain by an integer-valued cochain on the support…"
- **C76-8 (wording)**: proof of Theorem 3.2, l.203–205. Repair: "Only the slot $(s;g,h,k,t)$ can contribute, and it contributes $s\,c_3(g,h,k)/2$."
- **C76-9 (improvement, framing)**: l.184 and l.32–33, l.55–56.
  - c is itself a closed 3-chain of Q₈, so ∂C = 0 follows from the shuffle formula.
  - ⟨ι_tω, c⟩ = +3/2, so the single slant along the central t is nontrivial in H³(Q₈, U(1)).
  - "No abelian two-flux probe detects the class" is true only of double slants; the detection in §6 goes through this single slant.
  - Add both facts.
- **C76-10 (gap)**: l.265–270. The H_φ trivializations exist only as hex tables in `checks.py`.
  - Written repair: "On $H_\phi\cong Q_8$, $\omega=\frac12x^2y\chi_\phi$; in $H^*(Q_8;\mathbb F_2)=\mathbb F_2[x,y,e]/(x^2+xy+y^2,x^2y+xy^2)$ every degree-4 monomial in $x,y$ vanishes, so $\omega|_{H_\phi}$ is a coboundary."
- **C76-11 (wording)**: letter clashes.
  - a is a character and also an argument of π and τ.
  - k is a variable and also the quaternion.
  - t is the generator and also a coset representative.
  - s and q are each used several ways.
  - Rename the character to α and the π, τ arguments to u, v.
- **C76-12 (wording)**: l.153. "differs from an integer by zero" should read "is an integer".
- **C76-13 (wording)**: l.107–110. Display δf for a 4-cochain, and say "for some rational $3$-cochain $\eta$".
- **C76-14 (wording)**: §5, l.297–316. The slant formula has no conjugations, so it is the slant only on centralizers.
  - Repair, l.314: "Thus $\tau_{g,h}$ is a coboundary as a cochain on $G$; for commuting $g,h$ its restriction to the joint centralizer is a trivial class."
- **C76-15 (gap)**: §7, Theorems 7.2 and 7.3.
  - Add "Assume $B$ is finite." Lean has `[Finite B]`, and without it "length equal to the rank" is meaningless.
  - Theorem 7.2 is missing its surjectivity step (Lean `realizes`). Insert: "Every $\lambda\in V^*$ is induced by a fixed character: extend $\lambda$ from $K$ to $B$ by divisibility; it vanishes on $\mathrm{im}(f-1)$, hence is fixed."
  - Theorem 7.3: "lift a basis of the quotient" should read "take a basis of the annihilator $U^\circ\subset V$, lifted to $K$", and "the state space" should read $V^*$.
- **C76-16 (table)**: l.485.
  - Theorem 6.1 has no kernel declaration; `C76Gauging.transport` is a different statement.
  - The count 160 is certified by program only.
  - `C76Gauging.C76GaugingSeparation` and `ObeliskV6.Bridges.QuaternionFourClass.not_coboundary` exist and cover Theorems 2.3 and 3.2, but are not listed.
  - Repair: "Theorem~\ref{trace} and the count $160$ are certified by the program only", and add the two rows.
- **C76-17 (reference)**: l.572, `arXiv:2611.40806`. The five-digit number is unusually high and could not be verified offline. Check it, and also KPY.

Registry: all 9 rows are registered with the three standard axioms.

| Declaration | Matches paper | Note |
|---|---|---|
| `C76Gauging.census` | exact | |
| `C76Gauging.complete` | exact | |
| `C76Gauging.proper_blind` | exact | |
| `C76Gauging.two_exact` | exact for the identity | the 160 count is not in Lean |
| `C76Gauging.all_abelian_loops` | different | the paper says so |
| `C76Gauging.blind_dichotomy` | exact | |
| `Signs.Action.sign_invariant` | exact | |
| `Signs.Action.exact_minimum` | paper stronger | Lean has `[Finite B]` |
| `Signs.Action.restricted_minimum` | matches | modulo finiteness |

`checks.py`:
- It reproduces `checks.out` (about 10 s).
- The cocycle, chain, census and slant checks are sound.
- "blind" uses the floor version of e_k, which disagrees with the paper (M1).
- The gauge check on 3-cochains is vacuous.
- `borromean()` never references ω.

---

## 4. Palomar `Challenge.lean` (ed45faa)

Package-level checks:
- All four files import only `Mathlib.*`.
- Each `comparator.json` lists exactly the challenge theorems (7 / 4 / 4 / 4) and permits only the three standard axioms.
- No `sorry`, `native_decide`, `axiom`, `implemented_by`, `extern` or `unsafe` appears outside the Challenge files. The proofs use `decide +kernel` only.
- Each Challenge definition matches its solution-side definition. `ParityModel.lean` equals Challenge l.1–97 exactly.
- No definition departs from the textbook notion, and no theorem is vacuous or has a trivial proof.

**parity-wyner (7 theorems): submittable after M7.**
- The definitions are textbook n-variable Wyner common information in nats: binary entropy, product law, parity law, I(S;W), the lower convex envelope, artanh, and the tangent condition.
- PW-2 (vacuity guard): `wyner := ⨅ D, info D` (l.66) is the true infimum only because `Decomp` is nonempty (`decomp_nonempty`) and info ≥ 0 (Gibbs). The second fact is never stated, and an unbounded-below range would silently return 0. The minimality clause in the M7 repair covers this, or add `theorem wyner_le (D : Decomp n lam) : wyner n lam ≤ info D`.
- PW-3 (cosmetic): the ISIT paper cites `per_variable_limit`, which is not in the package, and the namespace `ParityWyner`; the package uses `NoisyParity`. `finite_attainment` excludes the trivial case n = 1.

**hc4-nine (4 theorems): submittable after M8.**
- `Dag` is the paper's normal form: each AND gate multiplies two affine forms over the inputs and strictly earlier gates; XOR is free; the output is affine.
- The six Hamiltonian-cycle masks and the 12 `sample` masks were recomputed.
- HC-2 (low content): `nine_gate_witness` holds by construction; `sample` is the literal nine-product formula. Optionally add `∧ ∃ x, sample x ≠ hc4 x`.
- HC-3 (framing): `noSevenTwo` is a corollary of `noEight` through the decoder lemma.
- HC-4 (paper text): the hc4 preprint's `part-formal.tex` says "The statement file uses no definitions beyond Mathlib". Replace with "The statement file imports only Mathlib and states every definition it uses."

**rectangular-harper (4 theorems): submittable.**
- `Letters`, `Frame`, `S`, `project` and `energy` match the paper, and `projectionHarper` is equivalent to S ln 2 ≤ R ln R under `Quiet`.
- RH-1 (cosmetic): `(hp : 0 < r+s)` at l.66 is unused (named `_hp` in `Harper.lean`); delete it.
- RH-2 (informational): `projectionHarper` restates `rankEight` in energy form; it does not encode the 2n-letter algebra. The paper says so. Optionally make the docstring "rank-≤8 energy form".

**two-port-visibility (4 theorems): submittable.**
- `ClockDevice` matches §6 exactly. `safe`/`trap` at 3d equals "confined forever".
- The `sInf` in `horizon` is guarded by `settles`, so it cannot take a junk value.
- `covered` from origin 0 is not a restriction: walks from other starts are translates or reflections. Zero mismatches over all words of length ≤ 12.
- TP-1 (vacuity guard, low): nonemptiness is exhibited only at d = 1. Add `theorem clock_witness' (d) (hd : 0 < d) : Nonempty (ClockDevice (EuclideanSpace ℂ (V × Fin d)) d)` (shift ⊗ I_d).
- TP-2 (acknowledged): the lower bound horizon = 2d+1 is not formalized; the paper labels it as written. Optional: `theorem horizon_eq (d) (hd : 2 ≤ d) : horizon d = 2*d+1`.

| Challenge | Theorems | Issues | Ready? |
|---|---|---|---|
| parity-wyner | 7 | M7, PW-2, PW-3 | after M7 |
| hc4-nine | 4 | M8, HC-2..4 | after M8 |
| rectangular-harper | 4 | RH-1, RH-2 | yes |
| two-port-visibility | 4 | TP-1, TP-2 | yes |

---

## Reproducibility

- **Copies and reruns:** in `/tmp/dec17-audit/`.
- **checks.py reruns:** each rerun output (`checks.rerun`) matches its shipped `checks.out`.
- **Independent scripts:**

  | Script | Checks |
  |---|---|
  | `work-main/walk.py` | Proposition 6.7 walk, d = 2..100 |
  | `work-mqm/prop67.py`, `xcheck.py`, `randperm.py`, `branch.py` | the device and kernels from the Lean definitions; origin independence; random fair devices; the d = 2 branch |
  | `work-c76/indep.py`, `graphs.py`, `borro*.py` | cocycle, chain, census, e_k, slants; the F₂ solves for H_φ; Section 6 rebuilt from the text |
  | `work-ech/` | Lemma 3.1, (rect), Harper p ≥ 1/8, Lemma 5.3, the Proposition 7.3 table |
  | `work-palomar/checks.py` | masks and covered-origin cross-check |

- **Method:** independent auditors wrote the per-paper and Palomar sections. I personally verified:
  - the Proposition 6.7 walk;
  - M1 (paper l.252 against `checks.py` l.153);
  - M4 (WALL.md entry against paper l.315–317);
  - M6 (l.907–908);
  - M7 (Challenge l.129–130 against ISIT l.110 and l.512);
  - M8 (Challenge l.72, 76);
  - ECH-6 (l.153 against `\label{five}` at l.962).
