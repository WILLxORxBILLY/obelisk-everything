# Audit and salvage of the 2026-11-09 cone dynamics work

Agent-written 2026-11-09, late evening CST, on Billy's order of the same evening (the mission text he pasted, with his note: "you will not be doing lean proofs here on this machine. but that is the standard for the obelisk repo, which is run on a different machine").

**What was read.** `notes/model-update-20261109/UNIFIED-MODEL-20261109.md` (§1–§6.9, §9.7, §10), `notes/cone-model/PROOF-DYNAMICS.md`, `PROOF-HORIZONTAL-PLANE.md`, `THE-SPACE.md`, `py/cone_3d_law.py`, the test for P4, `notes/practice-evaluation-20261109/` (report, contract §4, Table 10), `notes/empirical-prep-20261109/OBELISK-SEAM.md`, the two live HTML pages, and in `obelisk-theory` (branch `research/cone-3d-dynamics-20261109`, read-only): the dossier's START-HERE, VERIFICATION, CONJECTURE-RESOLUTIONS, the Lean files it cites, C-036, C-037, AGENTS.md, STATUS.md.

**What was run.** The model folder's Python tests, once, without writing bytecode (result in §0). One scratch script checking two identities used in §4 (not kept in the repo). Nothing else.

**What was not done.** No Lean was written or compiled. No sealed movement was opened. Nothing in `blob/` was touched. Nothing was committed. No file other than this one was created or changed.

**Labels used here, as ordered.**
- **[Formal]**: machine-checked in Lean 4 with no `sorry`. Status of today's dynamics: none.
- **[Paper]**: a deductive proof in prose, with its premises.
- **[Numerical]**: a Python check of a finite implementation.
- **[Metaphor]**: a heuristic or analogy.
- **[Construction]**: true because the code or definition was written that way. It says nothing beyond the definition.

---

## 0. Findings first

1. **Zero lines of Lean were written today.** The dossier pushed to `obelisk-theory` defines its label [M] as "proved, in UNIFIED or in Obelisk's Lean", and then tags *definitions* with Lean line numbers and [M] (for example "wedges apart … `Wedges.lean:261` [M]"). A definition is not a theorem. The September and October Lean files prove facts about Obelisk's static geometry. They prove nothing about today's law.
2. **`positive_gap_barrier` is cited for something it does not say.** It is a continuous-time differential-inequality lemma in a September archive file (`origin/…/17-dynamics-certificate/DynamicsCertificate.lean:85`), outside the 26-module build root. Today's level motion is a discrete recursion g(s+1) = g(s)·e^(−k). Its positivity is one line (a product of positive numbers) and is not an instance of that lemma.
3. **Three of the files listed as today's are dated 2026-11-08 by their own headers and file times:** `PROOF-DYNAMICS.md`, `PROOF-HORIZONTAL-PLANE.md`, `THE-SPACE.md`. `PROOF-DYNAMICS.md` states a *different* law (facts as probability clouds inside the cone, a Wilson–Cowan network of five nodes). Its own §12 and §14 record that it lost to persistence and did not generalize, and today's UNIFIED lists it as made false by "reality is the outside" (X6). It was bundled into the Obelisk dossier as a "foundational proof" (commit `6266cdf`).
4. **The 3D cone in `cone_3d_law.py` is a wrapper.** The geometry enters the dynamics in exactly two places: which cells are linked (window overlap), and a gap that can only shrink. The inside of the cone has no state at all: no facts, no positions, no height y. The order is a list of per-cell counters read with a ring-distance delay.
5. **The practice evaluation did not test the law that was simulated, and did not test the cone at all.** It scored an agent-built "four-pole mean field". It imports neither `cone_3d_law.py` nor the 24-cell simulator. The fitted values give zero weight to fatigue in 4 of 5 movements, zero to the M↔K cross-reaction in 4 of 5, zero to symmetric exchange in 2 of 5 and in the pooled fit, and opposite signs of the loop direction across movements.
6. **Q_latent exists only as a label on two web pages.** It is not in UNIFIED, not in any Python file, not in any test. `the-space-live.html` prints an equation for it and does not integrate that equation: the reservoir is a straight-line ramp hard-coded to weeks 160–360 of the BLM calendar, and Floyd's amplitude is typed in as 10.0.
7. **The Python tests pass as numerical checks.** Rerun for this audit: 175 tests in 194 seconds, all passing, with the one declared expected failure. That shows the code agrees with itself. It proves no theorem.
8. **Two results of this audit that are new, both [Paper], both elementary** (§4):
   - Obelisk's `WedgesApart p q` holds exactly when ⟨ŵ_p, ŵ_q⟩ ≤ −1 in the Lorentz form. So the link rule is a property of the cone's own geometry, not of the drawing.
   - With y defined as a *share* (THE-SPACE §1), height is not a ratchet. A new fact raises the facts it rests on and lowers every other fact.

---

## 1. The ledger of salvage

| Component | Class | What it actually is | Why |
|---|---|---|---|
| Theorem C (UNIFIED §3.7), both parts | **Keep** [Paper] | Two short proofs, rechecked line by line here | Sound. It is also the day's most important result: it proves the cone's own order cannot carry a turn round the compass |
| R1, R2, R9 (interval signs, one-way order, the triangle) | **Keep** [Paper] | Elementary Lorentz geometry | Sound; R9's identities rechecked here |
| THE-SPACE 2.2, 4.2, 4.4, 5.1, 7.2 (levels, dividing lines, standing, the mirror) | **Keep** [Paper] | Standard hyperboloid-model facts | Sound. Two wording repairs in §2.1 |
| PROOF-HORIZONTAL-PLANE Prop. 1, Thm 3, Lemma 4, Thm 5 | **Keep, with a gap** [Paper] | Each follows from its premises | Thm 5 proves the cone in *steps* of presupposition. The axis y is defined as a *share*. No theorem joins them (§4.5) |
| PROOF-DYNAMICS Theorem 1 (the lean turns and shrinks) | **Keep** [Paper] | A four-state circulant chain | Sound; rechecked here. It is about a four-part probability chain, which the same file's Theorem 2 says cannot carry the cycle |
| Standard theorems applied (Hopfield energy, M1–M6, Prop. 3, C4, C5) | **Keep** [Paper, cited] | Textbook results on toy chains | Correct as cited. They are properties of the toy, not evidence for the model |
| P1, P2, P3 (π = 0 isolates; information bound; anonymity) | **Keep** [Paper] | Short and correct | P2's bound (β·g·w)²/8 rechecked |
| Prop. 1 (zero-noise limit), Prop. 2 (no direction without χ) | **Keep** [Paper] | Union bound; mirror symmetry | Sound as stated. The converse of Prop. 2 is not proved, and UNIFIED says so |
| R8 (the divergence route) | **Needs revision** [Paper sketch, conditional] | One-line appeals to Gauss and Maxwell | It assumes a field E and a density ρ that the model has not defined ("still to rule"). Conditional physics, not a result about the model |
| R5 (complexity), R7(d) (Bayes) | **Needs revision** | R5's chain rule is "cited from memory"; R7(d) assumes P-Bayes | Premise-dependent |
| The integrated ring law (`integrated_law.py`, `field_law.py`, `clock_gate.py`) | **Needs revision** [Numerical instrument] | A well-defined Markov chain: a kinetic Ising ring with gates | Keep as a simulator. Every structural choice is an agent's (§2.2) |
| TT1, SP2–SP4, HC1, CP1, C3D1–C3D6 | **Keep, relabelled** [Construction] | Statements that the code does what it was written to do | They are labelled [M]. They are true and they are tautologies of the definitions |
| "C-036 resolved [M]", "R7 resolved [M]", "R9 resolved [M]" (CONJECTURE-RESOLUTIONS) | **Scrap the word "resolved"** | The code does not call the motion function when no moment ticks | A conjecture about systems is not resolved by a program that was written to obey it |
| `cone_3d_law.py`: the dictionary (σ, g, α, s*) | **Keep** [Paper + Numerical] | R9 in code | Correct |
| `cone_3d_law.py`: links from windows | **Keep the rule, revise the use** | See finding 8 | The rule is geometric. The ring case was obtained by picking α₀ to reproduce the ring |
| `cone_3d_law.py`: level motion | **Needs revision** | A gap that only shrinks, η_g undeclared, default 0 | It drives height h → −∞, out of Obelisk's `Place` (§5.2). It contradicts C-037 part 1 |
| P4, the "100-fold" meld | **Needs revision** [Numerical] on a toy + [Metaphor] | §2.3 | Ordinary Ising metastability at hand-set parameters |
| π-E2 (the meld travels), C-007 and C-011 figures | **Needs revision** [Numerical] | Runs of the law *before* 18:08 | Not rerun under symmetric poles, where "the ring does not keep one lone front" |
| Practice evaluation: the pipeline (contract first, frozen hashes, one scoring) | **Keep** | Honest procedure, honest report | The discipline held |
| Practice evaluation: the candidate ("four-pole mean field") | **Scrap as a test of the law** | An agent's reduction, not derived | §6.1 |
| "Q2 pass" | **Needs revision** | Bounded because μ ≤ ν + 2C by construction | The report itself notes the rule cannot see gun's saturation |
| Lean line citations in the dossier and in code comments | **Scrap as evidence** | Pointers to pre-existing definitions | Findings 1 and 2 |
| PROOF-DYNAMICS §4–§7 (cloud chain, five-node network, the helix) in the dossier | **Scrap from the dossier** | The superseded law of 2026-11-08 | Finding 3 |
| `the-space-live.html`, `cone3d-live.html` (untracked) | **Scrap as dynamics; keep as drawings** | Scripted animations | Finding 6. Neither runs the Python law |
| Q_latent | **Scrap as it stands** | A caption | §6.2 gives a candidate equation |

---

## 2. Task 1: what is mathematics and what is a shortcut

### 2.1 Sound on paper

Rechecked here by hand, each a few lines:

- **Theorem C(b).** p ≼ q gives ⟨q − p, q − p⟩ ≤ 0, so 2⟨p, q⟩ ≥ σ_p² + σ_q². Expanding ⟨p, q⟩ gives the bound. Correct.
- **Theorem C(a).** Opposite directions need D_p + N(p⊥) < 0. Correct for every norm.
- **R9.** s* is on the cone, s* − q is null and future-directed, and the triangle's area is σ²/4. Correct.
- **Theorem 1 of PROOF-DYNAMICS.** With u_next = −i·u_current, dℓ/ds = −[(k⁺ + k⁻) + i(k⁺ − k⁻)]ℓ. Correct.
- **The mirror (THE-SPACE 7.2).** ⟨m(f), f⟩ = −ρ′D + Dρ′ = 0. Correct.

Two wording repairs:
- **"The hyperbolic metric ds² = −dD² + c⁻²(dX² + dZ²)."** That form is the flat Minkowski metric of the whole space. Hyperbolic geometry is what it induces on each inside level (τ constant). On each outside level (σ constant) it induces de Sitter geometry, which has one time-like direction. This matters in §4: an outside level is not a place where a wave equation runs "round the ring" freely. Its own light advances at most 90° (UNIFIED §6.1, W1/W2).
- **"Krioukov reflection."** The identity is one line and needs no citation. Attributing the map to Krioukov et al. 2012 was not checked against that paper by any file read here.

### 2.2 The shortcuts

Each of these is an agent's choice, and UNIFIED §10 admits most of them ("still agent choices after 18:08"):

| Billy's ontology (THE-SPACE v8) | What the code has |
|---|---|
| Facts at (x, y, z) on hyperbolic levels inside the cone | Nothing inside. The order is Q_A plus cumulative counts per cell |
| y, the presupposition axis | Absent. UNIFIED §5.11: "No depth dimension. One level only." PROOF-DYNAMICS §7: "The law does not move heights" |
| The ratchet | Absent from the law. In the HTML page each fact's height is a typed list of keyframes |
| A continuous de Sitter manifold of expressions | 24 cells on one circle (N = 24 is declared, not derived) |
| Wave amplitude per cell | One bit per species per cell, with a 3-moment refractory count |
| Standing s(f, w) between a fact and an expression | Not used anywhere in the law |
| The cone's light-cone order | Not used for dynamics. Theorem C forced influence onto an index s ("moments") that is not a coordinate of the space |

The last row is the root. Theorem C is correct, and its consequence was drawn correctly: the cone's order cannot carry the loop. What followed was a law on an abstract ring with its own speed limit ("one cell per moment"), unrelated to the cone's c. The cone was then attached afterwards.

### 2.3 Where Levin's meld stands

- **It is a rigorous dynamical system** in the narrow sense: the gated kinetic Ising chain is a well-defined Markov chain.
- **g_ij = π_i·π_j is a choice.** UNIFIED §5.4 says any symmetric gate with g ≤ min(π_i, π_j) and g(1, 1) = 1 gives the same theorems, and §10 lists "the product gate" among agent choices.
- **What is proved** is P1 to P3, all near-trivial.
- **P4 is [Numerical] on a toy that is not the declared law.** Six cells, w = 4, β = 2, no refractoriness, π set by hand (not the endogenous law), and a bias retuned for each p to the balance point (−3p² in `test_PU5`). The effective coupling β·w·p² goes from 0.32 at p = 0.2 to 8 at p = 1. Glauber relaxation time grows exponentially in that number. 6.9 → 690 is that exponential at these four settings. At other settings the ratio would be 2 or 10⁴. It is ferromagnetic Ising metastability, known since the 1960s.
- **The Levin content** is one quotation (gap-junction signals carry "no metadata") and the observation that a symmetric sum over neighbours has no sender label (P3).
- **Verdict:** a qualitative narrative on top of a standard Ising coupling. Mathematically honest where it is labelled [N]; not a theorem about melding; not rerun since the 18:08 rulings.

---

## 3. Task 2: the disconnect, stated exactly

In `cone_3d_law.py`:
1. Each cell carries (D, ρ, θ). From these the code computes α = arccos(D/ρ) and links two cells when α_i + α_j > angle(θ_i, θ_j).
2. With η_g > 0 a cell's gap is multiplied by e^(−η_g·π·u) each moment. η_g defaults to 0 and no value is declared.
3. Everything else is the ring law, unchanged.

So:
- The "ring equivalence" C3D1 runs the wrong way. All 24 cells are given one identical (D, ρ), and α₀ is chosen in (π/24, π/12] so that the link graph is the ring. The ring is not derived from the cone. The cone is tuned until it returns the ring.
- No quantity inside the cone affects any firing, except the running total of deposits.
- Deposits have no position. R9 proves a specific point s*(q) where a cell's light ray meets the cone. The code computes s* and never deposits there.

**The deeper reason, which is a theorem of the day's own work.** If the order is read only through its total (R8(a) with nothing more), then no rearrangement inside can ever matter outside. A law built that way is forced to treat Factspace as a counter. The wrapper is not a coding accident. It is what "the order acts only by its total" implies.

---

## 4. The mathematical bridge

Everything in this section is agent-written and proposed. Each statement carries its label. Nothing here is ruled, simulated or tested.

**Setting.** Metric coordinates p = (D, v), v = (X′, Z′), ⟨p, q⟩ = −D_p·D_q + v_p·v_q. Inside: ⟨f, f⟩ = −τ². Outside: ⟨w, w⟩ = σ². Unit points f̂ = f/τ on the hyperbolic plane, ŵ = w/σ on de Sitter. The evolution index is s (moments). It is not a coordinate (P-Sig′; Obelisk S46).

### 4.1 The one invariant [Paper]

**Lemma B0.** Let K(f, w) be defined for f inside and w outside, and unchanged by every Lorentz map fixing A. Then K depends on (f, w) only through τ_f, σ_w and the standing s(f, w) = −arsinh⟨ŵ, f̂⟩ of THE-SPACE 4.3.

*Proof.* The Lorentz maps fixing A act transitively on the unit hyperbolic plane. Those fixing the point (1, 0, 0) are the rotations about the axis. A rotation orbit on de Sitter is {ŵ : ⟨ŵ, (1, 0, 0)⟩ = c}. So a pair (f̂, ŵ) is fixed up to symmetry by the single number ⟨ŵ, f̂⟩. ∎

**What it says.** If Factspace and Expressionspace are to interact through the cone's own geometry, the interaction is a function of standing. There is no other geometric handle.

**Its premise, which is Billy's to rule.** Lorentz maps mix depth with lean. THE-SPACE gives depth and lean separate meanings (how much rests on a fact; which part of the loop). If that reading singles out the axis, the symmetry is only rotation, and K may also depend on each point's depth. B0 is the strongest form; the weaker form adds two arguments.

### 4.2 Links [Paper; checked numerically on 200,000 random pairs]

For two outside points with half-widths α = arccos(D/ρ) and directions Δθ apart:

  ⟨ŵ₁, ŵ₂⟩ = (cos Δθ − cos α₁·cos α₂) / (sin α₁·sin α₂).

*Proof.* ŵ = (cot α, u/sin α), since D/σ = cot α and ρ/σ = 1/sin α. ∎

So there are exactly three cases:

| Case | Angles | Lorentz form | Meaning |
|---|---|---|---|
| Apart | Δθ ≥ α₁ + α₂ | ⟨ŵ₁, ŵ₂⟩ ≤ −1 | Obelisk's `WedgesApart`. The dividing lines never meet |
| Crossing | \|α₁ − α₂\| < Δθ < α₁ + α₂ | \|⟨ŵ₁, ŵ₂⟩\| < 1 | The dividing lines cross inside, at one point on every level |
| Nested | Δθ ≤ \|α₁ − α₂\| | ⟨ŵ₁, ŵ₂⟩ ≥ 1 | One window inside the other |

**Corollary (Theorem C sharpened).** If p ≼ q in reality then the pair is nested. *Proof.* Theorem C(b)'s bound, with σ_p² + σ_q² ≥ 2σ_pσ_q and σ/ρ = sin α, gives cos Δθ ≥ cos(α_p − α_q). ∎

**What it says.** The cone's order lives entirely in the nested pairs. The crossing pairs are the ones the order cannot reach, and they are exactly the pairs whose dividing lines share a point of Factspace. The current code links crossing and nested pairs alike and gives both the same weights.

### 4.3 The bridge equations [Construction, proposed]

State at moment s:
- μ_s, the registered facts: a measure on the inside, tagged M or K, that only gains (P-Det, R8(b));
- on the outside, the law's present state per expression w: activity, fatigue, π;
- 𝔸(f, w) ∈ {0, 1}, which expression addresses which fact. THE-SPACE Theorem 6.1 proves position cannot carry this. It is data.

**(E1) Registration, outside to inside.** A firing at w adds one unit at a point φ(w) of the inside:

  μ_{s+1} = μ_s + Σ_{w fired at s+1} δ_{φ(w)}.

R9 offers one candidate fixed by geometry alone, φ(w) = s*(w). Any other placement needs content.

**(E2) The read, inside to outside.**

  n_X(w, s) = Σ_f 𝔸(f, w)·k(s(f, w))·[μ^X_{s − d(f, w)}({f}) − μ^X_{s − 1 − d(f, w)}({f})],

with d the delay and k a fixed profile of standing. This replaces n_all, n_M, n_K of UNIFIED §5.2.
- **k ≡ 1 and 𝔸 ≡ 1 is today's law exactly.** It is the one member of the family in which positions inside are invisible.
- k = 1 for s > 0 and 0 otherwise reads the content *within* the standard: the hyperbolic counterpart of Obelisk's `interior_share_single`.
- The read is retarded and μ changes only by registration, so R2 and R8(d) are kept: nothing an expression reads is anything but reality's own earlier firings (P-Det).

**(E3) Exchange weights from shared facts.**

  W_s(w, w′) = Σ_f 𝔸(f, w)·𝔸(f, w′)·k(s(f, w))·k(s(f, w′))·μ_s({f}).

[Paper, immediate] W_s is symmetric and positive semidefinite (it is a Gram matrix), it is zero for two expressions that address no common fact, and it changes only when a fact is registered. This is a Hopfield weight matrix whose stored patterns are the facts. It replaces the hand-set w_S.

**What (E3) does not give.** A Gram matrix is symmetric. By Proposition 2 a symmetric law has no direction. The chiral term stays a separate premise (P1). The bridge does not derive the loop's direction, and nothing proved today does.

**(E4) The limit that recovers the ring.** One circle of N expressions, all facts addressed by all, k ≡ 1, weights replaced by constants: UNIFIED §5. So the bridge nests today's law, and a nested model can be compared with it by likelihood once a ruling on a cell's unit exists.

### 4.4 An exact operator identity [Paper for rotation-symmetric f, checked numerically at four points; general case by a standard argument, cited from memory]

Let (Rf)(ŵ) be the integral of a function f on the hyperbolic plane along ŵ's dividing line. With □ = −∂_t² − tanh t·∂_t + sech²t·∂_θ² on de Sitter (D = σ sinh t):

  □(Rf) = −R(Δf).

*Proof for f = φ(cosh r).* On the line, cosh r = cosh t·cosh ℓ. Differentiate under the integral and integrate by parts once in ℓ; the remainder cancels. ∎ The general case follows because R commutes with the Lorentz maps and both operators are the same Casimir element (Helgason; Czech et al. 2015–16, not opened here).

**What it says.** If facts spread on a hyperbolic level by any rule built from Δ, the line-integrated field outside obeys the matching wave rule. This is the continuous statement behind "the outside is the space of the hyperbolic levels' lines" (THE-SPACE §8). It is a fact about the two geometries. Whether facts spread at all is not ruled, and under P-Det they do not.

### 4.5 The ratchet [Paper]

THE-SPACE §1 defines y as the *share* of facts that presuppose the fact. Let m_f(s) count the registered facts that rest on f, and M(s) all registered facts. Then y_f = 2·m_f/M − 1, and when one fact g is registered:

- if g rests on f: m_f/M becomes (m_f + 1)/(M + 1), which is higher unless f already carries everything;
- if g does not rest on f: it becomes m_f/(M + 1), which is **lower**.

In continuous form, dy_f/ds = (2/M)·(ṁ_f − (m_f/M)·Ṁ). A fact rises exactly when the share of new facts resting on it exceeds its present share.

**Consequences.**
1. Share-height is not a ratchet. Every registration lowers every fact it does not rest on. Only A, on which everything rests, never moves. A height that never falls needs a count, not a share, and that is a different axis.
2. The vertical half of Reach survives: if g rests on f then everything resting on g rests on f, so y_g ≤ y_f always.
3. The horizontal half can break. y_f − y_g = 2(m_f − m_g)/M shrinks as M grows whenever new facts rest on both. Reach then demands |lean_f − lean_g| ≤ c·(y_f − y_g), with the leans fixed. So either leans must move too, or the cone condition fails over time.
4. PROOF-HORIZONTAL-PLANE Theorem 5 proves the cone with depth counted in *steps* of presupposition. Its Example 7 checks ten facts at one instant with share-heights. No theorem connects step-depth to share-height.

---

## 5. Task 3: the Lean blueprint

Toolchain as found: Lean `v4.34.0`, Mathlib at the same tag, `autoImplicit = false`, build root `theory/proofs/lean/Obelisk.lean` (26 modules, no `sorry`, no `axiom`). `make check` does not run Lean; `theory/proofs/reproduce.sh` does.

### 5.1 Directly usable

| Lean object | File | Use |
|---|---|---|
| `Place` (height ∈ [0,1], direction, axisDist), `Place.Outside`, `Place.departure`, the four pole directions | `Geometry.lean` | A cell's position |
| `Point`, `cone`, `apexPt`; `fromA`, `slab`, `toPoint`, `dirVec` | `Geometry.lean`, `Interior.lean` | Coordinates; `fromA p = (p.1, 1 − p.2)` is (lean, depth) |
| `wedge`, `halfWidth`, `mem_wedge_iff_angle`, `WedgesApart`, `wedge_inter_wedge_eq_empty` | `Wedges.lean` | The link rule |
| `segA`, `interior_share_single` | `CircleSegment.lean` | cos α; the share on a cell's side |
| `Cells Label M` (a place per label and moment; `present`), `Ceased`, `Appeared`, `Persists` | `Cells.lean` | Trajectories of cells. C-036 part 3 (a cell leaving) already has vocabulary |
| `Dynamics M St := (M → St) → Prop` | `Core.lean` | A law as a predicate on histories |
| `H1_SurfaceAsymptoticLimit gap := ∀ s, 0 < gap s` | `Core.lean` | The target for the gap lemma |
| `L2Val := Set.Icc (0 : ℝ) 1` | `StateLaw.lean` | The carrier for π |

### 5.2 Not there, and two obstacles

- No Lorentz form, no τ or σ, no levels. `pair` in `Interior.lean` is the Euclidean pairing.
- No probability, no Markov chain, no clock, no persuadability, no deposits, no presupposition order.
- **Obstacle 1 (W-016, "nothing can be placed inside the cone").** Obelisk's `Cells` requires every place to be `Outside`. Facts inside the cone have no type to live in. A Factspace module needs either a ruling that facts are not cells, or stays outside Obelisk's library.
- **Obstacle 2 (level motion leaves `Place`).** On a fixed level, D = (σ² − d²)/(2d). As the gap closes, D grows without bound, so height h = 1 − D falls below 0, and the cell is no longer a `Place` (`height_mem`). The dossier notes this in passing ("level motion can leave it"). As written, the motion cannot be stated on `Cells` beyond the moment D reaches 1.
- **Obstacle 3 (W-050).** The theory says nothing about how cells move. So the dynamics should build as a separate library that imports `Obelisk` and is not imported by it. Where it sits is the Obelisk lead's and Billy's call.

### 5.3 Structures to define

```lean
-- (a) state.  `unitInterval` is Mathlib's Set.Icc (0:ℝ) 1 with multiplication.
structure UnitState (R : ℕ) where
  lit        : Bool
  refractory : Fin (R + 1)
  fatigue    : NNReal

structure CellState (R : ℕ) where
  M K : UnitState R
  pi  : unitInterval

structure FieldState (N R : ℕ) where
  cell     : ZMod N → CellState R
  deposits : ℕ → ZMod N → ℕ × ℕ      -- moment, cell ↦ (M, K) registered
  moment   : ℕ

def gate (a b : unitInterval) : unitInterval := a * b     -- g_ij = π_i π_j

-- (b) transition.  Given the firings, the rest is deterministic (UNIFIED §5.7).
def update (P : Params) (x : FieldState N R) (fired : ZMod N → Bool × Bool) : FieldState N R := sorry
noncomputable def fireLaw (P : Params) (x : FieldState N R) : PMF (ZMod N → Bool × Bool) := sorry
def stepDet (P : Params) (x : FieldState N R) : FieldState N R := sorry      -- β = ∞
def RingLaw (P : Params) : Obelisk.Dynamics ℕ (FieldState N R) :=
  fun h => ∀ s, h (s + 1) = stepDet P (h s)

-- (c) the ratchet, on a finite set of facts with a presupposition preorder.
def share [Preorder F] [DecidableRel (α := F) (· ≤ ·)] (S : Finset F) (f : F) : ℚ :=
  ((S.filter (· ≤ f)).card : ℚ) / S.card          -- g ≤ f : g rests on f
```

The three `sorry`s above mark definitions still to be written. They are a sketch of shape, not Lean that has been compiled.

For the compass ODE of Theorem 1: `p : ℝ → (Fin 4 → ℝ)` with `HasDerivAt p (Q.mulVec (p s)) s`, Q a `Matrix.circulant`, and the lean as a map to ℂ.

### 5.4 The first lemma

**Persuadability stays in [0, 1] under one close-then-open step.** It is the day's own dynamics (UNIFIED §5.3, π-E1). It needs nothing from Obelisk. It is what makes `CellState.pi : unitInterval` a legitimate state.

```lean
import Mathlib.Analysis.SpecialFunctions.Exp

namespace Obelisk.Dynamics

/-- (1 − t)·a + t·b stays in [0,1]. -/
theorem mix_mem_Icc {a b t : ℝ} (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (ht : t ∈ Set.Icc (0:ℝ) 1) : a + t * (b - a) ∈ Set.Icc (0:ℝ) 1 := by
  obtain ⟨ha0, ha1⟩ := ha; obtain ⟨hb0, hb1⟩ := hb; obtain ⟨ht0, ht1⟩ := ht
  constructor
  · nlinarith [mul_nonneg ht0 hb0, mul_nonneg (sub_nonneg.2 ht1) ha0]
  · nlinarith [mul_nonneg ht0 (sub_nonneg.2 hb1), mul_nonneg (sub_nonneg.2 ht1) (sub_nonneg.2 ha1)]

/-- One close-then-open step: close on fatigue, relax to π₀, open on excitation. -/
noncomputable def piStep (γ lam α π₀ F E π : ℝ) : ℝ :=
  let πb := π * Real.exp (-(γ * F))
  let πr := πb + lam * (π₀ - πb)
  πr + (1 - Real.exp (-(α * E))) * (1 - πr)

theorem piStep_mem_Icc {γ lam α π₀ F E π : ℝ}
    (hγ : 0 ≤ γ) (hF : 0 ≤ F) (hα : 0 ≤ α) (hE : 0 ≤ E)
    (hlam : lam ∈ Set.Icc (0:ℝ) 1) (hπ₀ : π₀ ∈ Set.Icc (0:ℝ) 1) (hπ : π ∈ Set.Icc (0:ℝ) 1) :
    piStep γ lam α π₀ F E π ∈ Set.Icc (0:ℝ) 1 := by
  have hc : Real.exp (-(γ * F)) ∈ Set.Icc (0:ℝ) 1 :=
    ⟨(Real.exp_pos _).le, Real.exp_le_one_iff.2 (neg_nonpos.2 (mul_nonneg hγ hF))⟩
  have ho : 1 - Real.exp (-(α * E)) ∈ Set.Icc (0:ℝ) 1 :=
    ⟨sub_nonneg.2 (Real.exp_le_one_iff.2 (neg_nonpos.2 (mul_nonneg hα hE))),
     by linarith [Real.exp_pos (-(α * E))]⟩
  have hb : π * Real.exp (-(γ * F)) ∈ Set.Icc (0:ℝ) 1 :=
    ⟨mul_nonneg hπ.1 hc.1, by nlinarith [hπ.1, hπ.2, hc.1, hc.2]⟩
  exact mix_mem_Icc (mix_mem_Icc hb hπ₀ hlam) ⟨zero_le_one, le_refl 1⟩ ho

end Obelisk.Dynamics
```

**This has not been compiled.** It was written on a machine with no Lean. The statements are what to prove; the tactic lines are a first attempt and may need adjusting on the Obelisk machine. It becomes [Formal] only when `lake build` passes there with no `sorry`.

### 5.5 Targets, in order

| Tier | File | Targets | Size |
|---|---|---|---|
| 0 | `Gate.lean` | `mix_mem_Icc`, `piStep_mem_Icc`; `gate a b ≤ a`, `gate a b ≤ b` | hours |
| 1 | `GapMotion.lean` | g(s+1) = g(s)·exp(−k s), g 0 > 0 ⟹ `H1_SurfaceAsymptoticLimit g`; closed form; g antitone when k ≥ 0 | hours |
| 1 | `Lorentz.lean` | the form on `fromA`; Theorem C(b) and C(a) | days |
| 1 | `Triangle.lean` | s* on the cone; s* − q null; 4·area = σ²; the mirror identity | days |
| 1 | `WedgeLorentz.lean` | `WedgesApart p q ↔ ⟨ŵ_p, ŵ_q⟩ ≤ −1`; p ≼ q ⟹ nested | days |
| 1 | `LeanMode.lean` | Theorem 1's algebra: lean(Q·p) = −((k⁺+k⁻) + (k⁺−k⁻)i)·lean(p) | a day |
| 1 | `Ratchet.lean` | `share` monotone along presupposition; the insert identities of §4.5 | a day |
| 2 | `RingLaw.lean`, `Clock.lean`, `ConeField.lean` | `stepDet`; one cell per moment; mirror symmetry at χ = 0; SP3; TT1; C3D1 | weeks |
| 3 | `Stochastic/` | `fireLaw`; Proposition 1; detailed balance (Prop. 3); concavity of the likelihood (N2) | months |
| 4 | not planned | R5 (Kolmogorov complexity), R8 (Gauss and Maxwell), the levels as manifolds, §4.4 | Mathlib lacks the foundations; each is a project of its own |

Tier 2 would make C3D1–C3D6 honest: today they are "the code does this"; in Lean they become "the definition implies this".

---

## 6. Task 4: the data, and dormancy

### 6.1 Why 0 of 5

**What was scored.** Not the ring and not the cone. Contract §4.2: "each quadrant's six cells share one firing share, and every term of §5 is averaged over the quadrant's cells", marked [agent]. No derivation shows that this average is the large-population limit of the binary law, and no check compares it with the 24-cell simulator.

**1. Aperture.**
- The law was run only in the ring case, windows at most 15° wide, nearest-neighbour links.
- The data arrive as four channels 90° apart. Influence between adjacent poles must relay across 6 cells. The clock allows at most 6 moments a day.
- The placement puts M at 90° and K at 270°. Two opposite cells can never link at any aperture: each α is below 90°, so α₁ + α₂ < 180°, and the code says so ("the opposite cell: never linked"). The movement and its counter sit exactly where the geometry forbids a link, 12 moments apart.
- Result in the fit: the cross-reaction got zero weight in 4 of 5 movements.

**2. Capacity.**
- "What one cell is in data" is unruled (UNIFIED §8.1 item 2). The evaluation chose a capacity C from a four-point grid on the training maximum.
- Gun: C_M = 1,134, a quarter of the 2018 walkout day. An ordinary day of 1 to 6 events is then a share of 0.001 to 0.005. The law cannot see it.
- With β·κ_E at its bound of 50, any trigger read switches a quadrant fully on. Forecast: a median of 790 on days whose observed median was 1. Squared error 649 times stays-put.
- A quadrant of six binary cells has seven levels. Daily counts span three orders of magnitude.

**3. No derived aggregation.**
- A population law would give each sector many units, a lit fraction x, a rate equation for x, and counts drawn around n·x. Then capacity is a parameter with a meaning.
- The reduction used instead pushes averages through σ, takes the refractory ceiling in expectation, and uses a deterministic clock for the state and a Poisson clock for the forecast. Each step is marked [agent].

**4. What the fitted values say (Table 10).**
- Fatigue: weight 0 in 4 of 5. Symmetric exchange: 0 in gun and abortion, and 0 in the pooled fit.
- Direction (β·w_K): +, −, −, +, −. No common loop direction.
- Many values sit at ±50, the bound.
- The routine floor ν, "outside the law", carries 19% to 85% of each forecast.
- With π₀ = 0.3 uptake scales as π² ≈ 0.09. On ordinary days the clock barely ticks. Calendar relaxation pulls gates back to 0.3 every day and makes this worse; the arm without it fitted better in 4 of 5.

**What follows.** The operationalization failed. The law's own terms each got zero or inconsistent weight, so these data support none of them. They do not refute the ring law as simulated either, because that law was not what was scored.

### 6.2 Why there is no latent accumulation, and a candidate equation

**Why the code cannot do it.**
1. With k₀ = 0, no uptake means no moment, and the wave state is frozen. This is proved as a feature (C1, TT1).
2. Ruling 1's calendar step only decays fatigue and returns π to π₀. Both move toward a baseline. Nothing integrates. The recovery runs show the ceiling: after 400 quiet windows a repeat draws about the first episode's size (median 1.035), not more.
3. A binary unit below threshold keeps no trace of what pushed on it.
4. Every input is scaled by π_i. The part (1 − π_i) that the gate refuses is discarded.
5. Routine activity is not in the law. The evaluation had to add it outside as ν.
6. The load G is a constant.

So a 2017–2019 lull can at best return the system to rest. It cannot make 2020 larger than 2014.

**The page's equation.** dQ/dt = κ·(1 − A_macro) − γ·Q charges from the *absence* of activity. A system with no routine and no events would still charge. C-036 says the opposite: quiet is maintained by loops. And the page does not integrate it.

**A candidate [agent-written; not ruled, not simulated, not tested].** Per cell i, in calendar time t:

  dQ_i/dt = (1 − π_i(t))·J_i(t) − Q_i(t)/τ_Q − δ·π_i(t)·u_i(t)·Q_i(t)

- J_i(t) ≥ 0: everything offered to cell i per unit time. Outside events, routine activity, and exchange offered by lit linked cells.
- (1 − π_i)·J_i: the part the gate refused. π_i·J_i is the part taken up, which is what the clock already counts as uptake.
- τ_Q: forgetting.
- δ·π_i·u_i·Q_i: discharge, in proportion to uptake u_i.

Q enters only the coupling, as C-037 part 4 requires ("enters only the transition law"; "with no coupling it does nothing"):

  w_ij → w_ij·(1 + c·(Q_i + Q_j)/2).

**Exact properties [Paper, immediate].**
- With c = 0, or with J ≡ 0, the law is today's, firing for firing.
- In a quiet span with routine rate ν and the gate at π₀: Q(t) = Q(t₀)·e^(−(t−t₀)/τ_Q) + (1 − π₀)·ν·τ_Q·(1 − e^(−(t−t₀)/τ_Q)). It rises toward (1 − π₀)·ν·τ_Q.
- A cell with no routine and no events does not charge.
- A trigger below threshold discharges nothing, since there is no uptake. That is the Breonna Taylor case of PROOF-DYNAMICS §13: high charge, no ignition.

**What it predicts.** Surge size rises with the refused input accumulated since the last discharge, at fixed trigger size. A long lull charges only if routine or refused events continued through it, and only if τ_Q is of the order of the lull.

**What stands against it.**
- It adds three constants (τ_Q, δ, c). BLM has two large cycles. They cannot be identified from BLM alone.
- It is a near relative of the tension term of 2026-11-08. That term's only cross-movement test was ruled not of record (D-3, "Does not stand"). So there is no evidence of record either way.
- Any test goes through the ml-pipeline gates on unseen episodes, which stay sealed.

---

## 7. What is his to rule (not asked here; listed for when he wants them)

- Whether the cone's symmetry or only rotation governs the bridge (§4.1).
- Where a deposit lands inside (§4.3, E1).
- Whether height is a share or a count (§4.5).
- Whether facts are cells, given W-016 (§5.2).
- Whether the dossier on the pushed branch should stand as it is.
