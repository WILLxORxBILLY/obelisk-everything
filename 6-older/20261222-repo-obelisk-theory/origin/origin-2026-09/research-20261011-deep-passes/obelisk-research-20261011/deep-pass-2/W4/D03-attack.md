# W4 · Attack on D03 (file G8.lean): "Ceilings of the interior"

**Status: PROPOSED research review. Nothing here is Obelisk theory** (CANON §0 rule 1).
Attacker did not build D03. Inputs read in full: CANON.md, W3/D03.md, Deep2/G8.lean.
Scratch: `lean-test/Obelisk/Deep2/D03Attack.lean` (EXIT_STATUS=0, 0 sorry, standard axioms);
numerics `scratchpad/d03/fin.py` (exact polar integration, no Monte Carlo).

**Verdict: REPAIRABLE. Score after attack: 3.5 / 10** (dossier self-score 5).

---

## 1. Lean audit

- `leancheck.sh Obelisk/Deep2/G8.lean` re-run: **EXIT_STATUS=0**. `grep -c sorry` = **0**.
- All 17 `#print axioms` give `[propext, Classical.choice, Quot.sound]`. **Axioms OK.**
- Statements versus the dossier: they match. Checked `iotaE_eq_one_iff`, `pole_exhaustion`, `iotaE_le_three_quarters(_poles)`, `iotaE_le_relDeparture`, `protectedSet_subset_interior` and `silenced_of_mem_Cdir`. `iotaE`, `exprInterior` and `Cdir` are Breakthrough's ruled objects. Theorems over `Set Point` also allow places inside the cone, which only makes them more general.
- Non-vacuity: `model_full`, `model_quarter` and `model_radial` witness the hypotheses of the exhaustion criterion, the ¾ ceiling and the radial ceiling. The hypotheses of `iotaE_le_three_quarters_poles` are satisfied by `MA` (global direction), although no model invokes that theorem. **Hypotheses are satisfiable.**
- What is **not** in Lean is the headline new result: the capacity J, its sharpness, the 3/2 expansion, and the general-Θ angular ceiling. The dossier says so honestly. The Lean part covers only the consequences that are elementary (see §4).
- Minor point: `model_quarter` proves only ι ≤ ¾. In fact ι = ¾ exactly (two A-level half-cones), so ¾ is attained. That small sharpness lemma is missing.

## 2. Ruling conflicts

No hard conflict. Nothing selects a law, normalization, drawing rule or measurement. Nothing computes A or L2. ι is never used as a reading. Three soft problems need repair:

1. **"Exhaustion" collides with ruled §5 text (S30).** §5 says: "The geometry alone does not establish exhaustion, inactivity, shock, or another cause". The blister/boyle/bruise/bomb hypotheses name "exhaustion near a boundary" as a residual *form*. D03 uses "exhaustion" as the name of a purely geometric event (ι = 1), in its title, theorem names and plain text. That reads as geometry establishing exhaustion, which §5 denies. **Rename** it, for example "full carving" (ι = 1), and drop "exhaustion" from the theorem names and the prose.
2. **"Capacity" collides with ruled §5 "available capacity".** §5 lists available capacity as a quantity distinct from L2, work and residual change. Calling J "the capacity of the interior" invites reading it as that quantity. **Rename** it, for example "carving ceiling J" or "ceiling function".
3. **The pole grid is over-credited (S49/G29: "a placement, not a claim of independence").** `iotaE_le_three_quarters` holds for contents in *any* closed quarter-turn arc, wherever the poles are, because the problem is rotation-invariant. The poles are only the coordinate axes that make the Lean proof easy (reflections Ra, Rb). `pole_exhaustion` is a fact about the coordinate cross {±e0, ±e1}: a subset of it that fits in no open half-plane must contain an antipodal pair. Saying "the S49 pole grid gets interior consequences" or "meaning of the quarter-turn pole spacing" assigns meaning to a placement that the result does not use. **Restate** it as "any quarter-turn arc gives ≤ ¾; on the coordinate cross, full carving needs an antipodal pair". Do not list it as serving the 45°/pole-meaning open item.

One interpretive gap is not labelled ADDED: **contents whose ray is at height exactly 1, off the axis.**
- The full-carving criterion's positive side lives *only* there. A place there has infinite relative departure, because the cone's radius at h = 1 is 0.
- Review item 3 reserves the apex point. Whether a content may sit at A's own height away from the apex is not ruled.
- The approved `Placement` type allows it (height ∈ [0,1]). So it is encoding-consistent, but the theory never ruled on it.
- Every "only at A's level" headline depends on this degenerate boundary layer. It should be **marked ADDED/interpretive** and posed as a question, not presented as a located fact about the theory.

## 3. Language

- No "feedback". No people, "who" or text vocabulary in the theory statements.
- In §3.3: "A **crowd** of slightly departed contents" is social imagery. Use "many contents".
- "Silencing" / "silenced" is voice imagery, inherited from pass-1 C07. Prefer "inert addition" or "no-carve addition". This is minor, and it is flagged as not new anyway.
- "Exhaustion" and "capacity": see §2 items 1–2. These are the main language defects.

## 4. Triviality: mostly known results under new names (pass-1's failure mode, repeated)

| Claim | What it actually is |
|---|---|
| Full-carving criterion (`iotaE_eq_one_iff`) | The standard convex-analysis fact that **a dual cone has nonempty interior iff the primal cone is pointed** (K* full-dimensional ⇔ cl K contains no line), applied to K = cone + conic hull of fromA(places). The cone is self-dual under the ruled pairing, so I(σ) = (cone + K_σ)*. The cone + K_σ contains a line exactly when A-level generators (zero vertical part) contain 0 in a nonempty convex combination. That is Gordan, which the dossier cites, but the dossier misses that the whole theorem is the pointed/solid duality. |
| "Never fully carved below A's level" | One line: the axis point (0,h), h < 1, pairs *strictly* positively with every place below A's level: ⟨0,x_p⟩ + (1−h)(1−h_p) > 0. Then use continuity and finiteness. Lean witness: `D03Attack.axis_strictly_protected`, 4 lines. |
| ¾ ceiling | Two vectors in the same closed quadrant have nonnegative inner product, and a quadrant is a quarter of the cone. Rotation-invariant; no pole content. |
| Pole form | A subset of {±e0, ±e1} lies in an open half-plane iff it contains no antipodal pair. Combinatorial. |
| Radial ceiling | `dual_roundCone` (Research.lean) in volume form. Already pass-1 C01 / P07 target; the assembly is new only as a Lean proof. |
| Capacity J | The area of a union of half-planes {⟨y,u⟩ < −a}, u in an arc, inside the unit disk: an annular sector plus two truncated end pieces. A textbook integral. The three "unified" special cases are the segment area, the annulus 1 − a² and the half-disk-plus-sector. |
| Spread vs depth, order 1 vs 3/2 | The classical expansion of a circular segment, area ≈ (4√2/3)√R·h^{3/2} (Archimedes' parabolic segment), versus a thin annular sector linear in thickness. |
| Inverse certificates | Algebraic inversion of the two ceilings. |
| Silencing, conserved arc | Pass-1 W11/C07 and C14 repeats (the dossier admits it). |

The dossier's own honest assessment ("every step is elementary convex geometry … not a structural advance") is correct. It **understates** how much of the Lean core is a single known theorem, because it omits the pointedness duality.

## 5. A substantive error: "spread before depth" is really "count before depth"

The dossier's §3.3 and HY-D03-spread claim that near the surface ι grows first order in the spread Θ and only at order 3/2 in depth. That is true **only for the supremum over unboundedly many contents**. For n contents, ι ≤ n·f(a_min) = n·(4√2/(3π))ρ_max^{3/2} + …. So at any fixed count, ι is O(ρ^{3/2}) whatever Θ is. The first-order term (Θ/π)ρ needs about Θ/(2√(2ρ)) distinct directions before the segments start to overlap.

Exact polar integration (n contents spaced equally over a half-turn):

| ρ | n | ι | n·f(a) | J(ρ, π) |
|---|---|---|---|---|
| 0.1 | 1 | 0.0162 | 0.0162 | 0.103 |
| 0.1 | 3 | 0.0487 | 0.0487 | 0.103 |
| 0.1 | 5 | 0.0804 | 0.0811 | 0.103 |
| 0.1 | 20 | 0.1021 | 0.3245 | 0.103 |
| 0.01 | 10 | 0.0059 | 0.0059 | 0.0104 |
| 0.01 | 20 | 0.0093 | 0.0118 | 0.0104 |

Until the segments overlap, ι is exactly additive over distinct directions. So the "6×" and "54×" comparisons set an infinite family against one content. The effect is the number of distinct directions, and that is already the ruled certificate (no new direction from A, no growth). Consequences:
- **HY-D03-spread is confounded.** "Θ rising" windows are windows where new directions appear. Under the ruled certificate and the two-routes law, those are the only windows in which a *new* carve can occur without a content moving out. So the hypothesis mostly restates ruled theorems. Its falsifier ("fixed-Θ ι-rising windows outnumber Θ-rising ones") does not separate spread from count.
- The 3/2 expansion should be restated with n explicit: ι ≤ min(n·f(a_min), J(ρ_max, Θ)). That combined bound is the correct and sharper statement. It is still elementary.

## 6. Hypotheses and testability

- **HY-D03-cap** and **HY-D03-pole** are consequences of proved or derived theorems. The dossier itself says any violation would be a mapping error. They are **not hypotheses** and should be relabelled as consistency checks for applications.
- **HY-D03-spread** is the only empirical claim, and §5 shows it is confounded. It also needs ι, ρ and Θ computed from records under a declared mapping. That is allowed for an application, but the systems are named only generically ("gene-regulatory networks … with a declared constitutive height"). There is no indication of how a direction would be assigned. Testability is weak.

## 7. Prior art (3 web searches + project files)

| Source | Verified | Overlap |
|---|---|---|
| Dual cone and polar cone: "if cl C is pointed then C* has nonempty interior; if C has nonempty interior then C* is pointed" (Wikipedia, Dual cone and polar cone; standard in Rockafellar, *Convex Analysis*; Boyd & Vandenberghe §2.6) | yes (search result; Rockafellar statement not opened) | This is the full-carving criterion, once the self-duality of the 45° cone (`dual_roundCone`/`selfDual_iff`) is applied. **Not cited by D03.** |
| Circular segment small-height expansion A ≈ (4√2/3)√R·h^{3/2} (Wikipedia, Circular segment; classical parabolic-segment area) | yes (search result; coefficient re-derived) | This is the "order 3/2" half of "spread before depth". |
| Halfplane coverage literature (Wang & Xue, SoCG 2024; arXiv 2506.16979) | yes (search results) | Covering by half-planes with directions on a circle is a studied combinatorial object. No area formula matching J was found. J is an elementary integral, not a published theorem; novelty is low but not refuted. |
| Gordan's alternative; Davis 1954 positive spanning (cited by D03) | accepted from dossier | Confirmed as relevant. The pointedness duality above is the closer match. |
| Research.lean `dual_roundCone`, Breakthrough `carved_single_le_half`, pass-1 C01 (f), W11/C07 (certificate, silencing), C14 (conserved arc) | yes (project files) | Radial ceiling, J(·,0) = f, silencing and the conserved arc are repeats. |

## 8. Required repairs

1. Rename "exhaustion" to something like "full carving", and "capacity" to something like "carving ceiling", throughout: title, theorem names, prose. Both collide with ruled §5 vocabulary.
2. Cite the pointed/solid dual-cone theorem as the nearest prior work for `iotaE_eq_one_iff`, and restate the novelty claim as "a Lean-checked instance, for the ruled interior".
3. Drop the claim that the S49 pole grid "acquires interior consequences" or serves the pole-spacing/45° open item. Restate ¾ for any quarter-turn arc (rotation invariance, labelled derived where Lean lacks it) and the pole form as a coordinate-cross fact.
4. Mark contents at height exactly 1 off the axis as ADDED/interpretive (unruled), and pose it as a question for Will. Every "only at A's level" headline depends on it.
5. Correct "spread before depth": state ι ≤ min(n·f(a_min), J(ρ_max, Θ)), and say the first-order term needs a number of distinct directions growing like ρ^{-1/2}. Withdraw or reformulate HY-D03-spread with count controlled. Relabel HY-D03-cap and HY-D03-pole as consistency checks.
6. Replace "crowd". Optionally replace "silencing".
7. Optional: add `ι = ¾` attained for {global, output} at A's level (sharpness), and put J's Θ = π/2, a = 0 case in Lean through the existing reflections.

## 9. Bottom line

The Lean work is clean, correct and non-vacuous. But its content is:
- the pointed/solid dual-cone theorem;
- a quadrant inner-product fact;
- `dual_roundCone` in volume form.

Its one genuinely new formula, J, is an elementary area integral. It is not in Lean, and its showcase reading ("spread before depth") is wrong as stated for any fixed number of contents. Two of its key words collide with ruled §5 text. It is useful as a reference table of exact ceilings for the ruled interior. It is not a breakthrough.
