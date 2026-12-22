# BREAKTHROUGH (pass 2) — Wave 5 synthesis (2026-10-12)

**Status: PROPOSED — not Obelisk theory until Will says yes.** Every assumption no ruling supplies is marked **ADDED**. Rulings are cited by number. Nothing here changes the record, the formalization folder, any repository, or Hermes. The interior result from pass 1 (CANON §3b) is RULED and is used as given.

---

## What this would mean for the theory, in plain words

- **One line in the picture behaves differently from everywhere else.** That line is the top level of the cone: the height of A itself, away from A's own point.
  - Your rulings reserve only A's point for A (S49, review item 3; A13). So, under them, content may still sit at A's height anywhere off the axis.
- **What is special about that level.** Lower down, the cone's surface is a circle that an expression can sit on exactly. At A's height the surface shrinks to A's single point, which is reserved.
  - So content at A's height can come as close to the surface as you like, but it can never touch it. It is never fully compatible. This already follows from your current rulings.
  - In plain terms, for that content alone, the surface is something it can approach without end but never reach, by rule. This is not your hypothesis H1, which is about the gap as a whole.
- **Four separate questions in the theory get the same answer.** The first three come out cleanly exactly when nothing sits at A's height, and each breaks when something does. The fourth can only go wrong when something sits at A's height.
  1. **Does the inside follow closeness?** Below A's height, when every expression comes close to the surface, the unaccounted part of the inside shrinks too, at a known rate. One content at A's height keeps at least half of the inside unaccounted (exactly half if it is alone), however close it comes.
  2. **Does "approaching the surface" mean the same thing inside and outside?** This bears on your hypothesis H1 and on its pending wording (never zero, comes arbitrarily near zero, or tends to zero). The "never zero" wording agrees inside and outside always. For the other two, inside and outside agree for every history exactly when nothing sits at A's height. Here the outside is measured with one of the candidate drawings, which are not selected.
  3. **Can the third way of drawing the state space be used?** That way is the widest drawing that leaves the accounted inside unchanged. It is a usable drawing exactly when nothing sits at A's height. Whenever something at A's height is expressed off the axis, its volume is infinite.
  4. **Can the inside ever be fully unaccounted?** Only through content at A's height. Below it, never.
- **The result is one switch, checked by the computer.** For a fixed finite set of contents, "nothing at A's height" is exactly equivalent to each of questions 1 to 3. It also guarantees 4.
- **Below A's height, the inside and the outside become comparable in size.** This uses the third drawing and two size laws.
  - The gap is never more than the unaccounted inside times a factor. The factor is set by how far out the expressions sit, measured against the cone's width at their own heights. The computer has now checked this one.
  - The unaccounted inside is never more than twice the outside gap. This one is still proved on paper only.
  - Question 2 also holds for the third drawing: below A's height, its gap and the unaccounted inside approach zero together. The computer checked this without either size law.
- **Honest verdict.** The mathematics behind every piece is elementary and mostly known: quantities that depend only on direction from a corner, shapes paired with their mirror-image ("polar") shapes, and slices of circles.
  - What is new for the theory is that one ruling question, whether content may sit at A's height, decides the first three questions exactly and is the only way the fourth can go wrong.
  - It is the closest thing to a breakthrough this pass found. Read strictly, it is not a new law.
- **What I need from you:** one yes or no, in section 6. Do you keep your present ruling that only A's own point is reserved, which lets content sit at A's height off the axis? I recommend **yes, keep it**, and record the switch as a consequence.

---

## Plain glossary (every formal term used below)

| Term | Plain meaning |
|---|---|
| A's level | height 1, the top of the cone; on the axis it is A's own point (reserved), off the axis it is ordinary space at A's height |
| content ray | the line along which a content's expressions lie (fixed height and direction; A10, ruled across moments) |
| departure δ | distance of an expression beyond the cone's surface along its ray (D2) |
| D01 … D10 | numbers of the pass-2 dossiers (files in `W3/`); not the RULES definitions D1–D10 |
| relative departure ρ | departure divided by the cone's radius at that height; undefined (infinite) at A's level |
| pairing, oppose | with A as the corner, two places oppose when they are more than a right angle apart (ruled, §3b) |
| accounted inside I(σ) | the part of the cone that no expression of the state opposes (ruled, §3b) |
| interior residual IRV, share ι | the unaccounted rest of the cone, its volume, and that volume as a share of the cone (ruled, §3b) |
| gap | the outside residual: state space volume minus cone volume (S50) |
| hull drawing, shadow drawing | the two pass-1 candidate ways to draw the state space; neither is selected (§12) |
| polar drawing S# | the third candidate: every place between base and A's level that no accounted inside place opposes; the widest drawing that leaves the accounted inside unchanged (dossier D10; not selected) |
| gap# | the gap computed under the polar drawing |
| R-a | the proposed restriction "no content ray at A's level"; a ruling question, used only as a hypothesis |
| control | one quantity controls another when the second is small whenever the first is small, uniformly |
| run | a sequence of states of one fixed content set, one per record (ADDED: indexed 0, 1, 2, …) |
| limit form / liminf form | two of the pending readings of H1: "tends to zero" / "comes arbitrarily near zero again and again" |
| Lean | the proof checker; "proved" means the computer checked it |

---

## Verdict against the bar (CANON §1)

| Test | Winner W = D10 ⊕ D04 (with D03's leg and the D04-attack exterior face) | Plain |
|---|---|---|
| 1 Fits | **Yes**, as a set of derived facts. It uses only ruled objects plus the candidate S#. It changes no ruling. It **isolates** one ruling question (S49 review item 3 / A13) and states what each answer costs. | Nothing selects A, a drawing rule, a normalization, a law or an H1 encoding. |
| 2 Moves the theory | **Yes.** It is a non-trivial composite theorem in Lean (`a_level_switch`, 0 `sorry`). It settles the inside-versus-outside side of the pending H1 encoding question exactly, with the outside measured by a candidate drawing (hull for F3/F4, polar for F7; neither selected). It gives the drawing-rule item a characterized third candidate with an exact domain. It gives "the interior and its residual" its one singular set. | Four open-item answers that looked separate turn out to be one fact. |
| 3 General | **Yes.** It uses only heights, directions, departures, volumes and contents. | No system-specific words. |
| 4 Testable | **Partly.** The switch itself is a theorem, so data cannot refute it. Its consequences test *mappings and drawing candidates* (§1.9): polar against hull near A's level, and how height errors propagate near A. | Same status as pass 1: tests go through a declared mapping. |
| 5 New | **Partly, no more.** The pieces are known: degree-0 against degree-1 homogeneity, the bipolar theorem, Florian-type polar area sums, and the Stolz-type restricted approach. Pass-1 H4 had already located the singularity. What is new is the exact equivalence of four theory-level questions with one ruling question, and its proof in Lean. | **Read strictly, nothing in pass 2 clears test 5. This composite is the closest.** |

Scores after attack: D01 4.5, D04 4.5, D10 4, D05 4, D09 4, D08 3.5, D03 3.5, D02 3. The composite is about **5/10**. It beats each part, because each part supplies a missing piece of another:
- D10 alone filed its A-level failure as an ADDED assumption, which the attack called a hidden ruling change.
- D04 alone had the right equivalence, but only for the hull gap.
- Joined, D10's cost becomes D04's switch, and the switch gains a fourth leg (S#'s existence) plus a conditional fifth (S#'s limit forms).

---

## 1. The winner: "A's level is the one switch"

Sources:
- `W3/D10.md` + `W4/D10-attack.md` (polar drawing);
- `W3/D04.md` + `W4/D04-attack.md` (relative departure, R-a);
- the full-carving leg from `W3/D03.md` + `W4/D03-attack.md`;
- the exterior face from `Deep2/D04Attack.lean`.

Every attack repair is applied below. Section 3 lists them.

### 1.1 Plain statement

Take any fixed, finite set of contents, each on its own ray (A10). Ask whether any of those rays lies at A's level, height 1, away from the axis. The answer decides four things.

1. **Inside follows departure** (ι is small whenever every departure is small) **iff** no ray is at A's level. Below A's level the rate is explicit: ι ≤ 2·δ_max/(1 − h_top).
2. **H1's "tends to zero" form agrees inside and outside, for every history, iff** no ray is at A's level. With the outside measured by the hull gap, "inside tends to zero" always implies "outside tends to zero". The converse needs the condition.
3. **The same holds for H1's "comes arbitrarily near zero" form.** (The "never zero" form agrees unconditionally; this was pass 1's zero-set result.)
4. **The polar drawing S# is a usable state space at every profile iff** no ray is at A's level. Otherwise one profile makes its volume infinite (A8 fails).

Two further statements follow without being equivalences:
5. **No ray at A's level ⇒ the inside is never fully carved.** For general finite states, full carving happens exactly when the A-level directions fit in no open half-turn (D03). For a fixed content set, some profile carves the whole inside exactly when the directions of its A-level rays fit in no open half-turn. That needs at least two contents at A's level (Lean).
6. **No ray at A's level ⇒ the polar gap and ι tend to zero together along every run, and come arbitrarily near zero together.** This is proved in Lean with no size law assumed. It uses a simpler bound: S# lies inside the cone of slope 1 + ρ_max (F13).

When a ray **is** at A's level, a single content on it holds ι at exactly ½ for every positive departure, and S# is infinite. Under the approved rules (A12 + A13), the same content is **never fully compatible**, yet its departure can be as small as you like. The outside picture already shows the same seam.

### 1.2 Formal statement (plain gloss on every line)

| # | Line | Gloss | Status |
|---|---|---|---|
| F0 | C finite, nonempty; ray (h_c, n_c), 0 ≤ h_c ≤ 1, ‖n_c‖ = 1; profile d : C → ℝ, d ≥ 0; place(c, d_c) := ((1 − h_c + d_c)·n_c, h_c); state(d) := {place(c, d_c)} | ADDED run model (G4 `Rays`): one outermost place per content (ruled outermost lemma); an absent content is recorded at departure 0 (ADDED convention; that place is in the cone and carves nothing) | definition |
| F1 | R-a(C) :⟺ ∀ c, h_c < 1 | no content ray at A's level; **a ruling question, used only as a hypothesis** | hypothesis |
| F2 | R-a(C) ⟺ Ctrl(δ_max, ι) | inside follows departure exactly when no ray is at A's level | **Lean** `a_level_switch` (leg 1, via G4 `Rays.ctrl_iff`) |
| F3 | R-a(C) ⟺ ∀ run, (gap_hull → 0 ⟺ ι → 0) | H1's limit form agrees inside and outside for every run exactly then | **Lean** (leg 2, via G4) |
| F4 | R-a(C) ⟺ ∀ run, (liminf form for gap_hull ⟺ liminf form for ι) | the same for "comes arbitrarily near zero" | **Lean** (leg 3, via G4) |
| F5 | R-a(C) ⟺ ∀ d ≥ 0, vol S#(state(d)) < ∞ | the polar drawing is admissible at every profile exactly then | **Lean** `polar_admissible_iff` (new: joins G1 `polarDrawn_volume_ne_top` and `polarDrawn_volume_top_of_level`) |
| F6 | R-a(C) ⇒ ∀ d ≥ 0, ι(d) < 1 | never fully carved below A's level | **Lean** `iota_lt_one_of_Ra` (the Rays form of D03's `iotaE_lt_one_below_A`) |
| F7 | R-a(C) ⇒ ∀ run, (gap# → 0 ⟺ ι → 0) ∧ (liminf form for gap# ⟺ liminf form for ι) | the polar gap also tends to zero (and comes near zero) exactly with the inside | **Lean** `polar_limit_forms_agree` (unconditional beyond R-a: no size law assumed; via F13 and `polar_controls`) |
| F8 | h_c = 1, t > 0 ⇒ ι(single c t) = ½ ∧ vol S# = ∞ | the seam: one content at A's level, any departure | **Lean** `fault_at_level` |
| F9 | Place p outside the cone, h_p = 1 ⇒ δ_p > 0 and compat(p) < 1; and ∀ε > 0 ∃ such p with δ_p < ε | the exterior face of the same seam, from the approved rules alone | **Lean** `top_never_full`, `top_departure_inf` (from the D04 attack) |
| F10 | R-a, h ≤ h_top < 1, δ ≤ D ⇒ ι ≤ 2D/(1 − h_top) | the explicit rate below A's level | **Lean** G4 `iotaE_le_rate` (copied into Part B) |
| F11 | finite, below A's level: IRV ≤ 2·gap#, sharp; gap# ≤ (1 + ρ_max)²·IRV, sharp | the two size laws between inside and outside under S# | exchange law IRV ≤ 2·gap#: **paper only** (D10 §4.1; `sorry` in G1, not stated in Breakthrough2). Reverse law gap# ≤ (1 + ρ_max)²·IRV: **Lean** `gapPolar_le_sq_mul_irv` (G1's exact statement; finiteness not needed) |
| F12 | X finite: ι(X) = 1 ⟺ the A-level directions lie in no open half-plane | full carving happens only at A's level | **Lean** D03 `G8.iotaE_eq_one_iff` (copied into Part C); profile form `full_carving_iff`, `full_carving_needs_two` |
| F13 | every place within H cone radii of the axis (H ≥ 1) ⇒ S# ⊆ cone of slope H, so gap# ≤ (H² − 1)·π/3 | a simple size bound for the polar gap, from directions alone | **Lean** `polarDrawn_subset_innerCone`, `gapPolar_le_dilation` (new in wave 5) |

### 1.3 What it adds

- **One question replaces four.**
  - H1's inside and outside wording, the use of the third drawing, whether the inside follows closeness, and whether full carving can happen were four separate threads in pass 1 and pass 2.
  - They are one thread, and its knot is the scope of S49 review item 3.
- **A precise status for the polar drawing S#.**
  - It is the widest drawing that leaves the ruled inside unchanged (D10, Lean). It equals pass-1's direction closure cut at the slab. It is dominance-respecting, so every pass-1 conditional law holds for it.
  - It is admissible on exactly the states the switch allows.
  - Under the current ruling it is a **partial** candidate: defined only for states with nothing at A's level.
- **H1's pending encoding question gets an exact inside/outside table.**
  - Inside forms always imply outside forms (hull gap). The converse holds for every run iff R-a.
  - "Never zero" agrees always (pass 1).
  - No encoding is chosen.
- **The seam has an exterior face in the approved rules.**
  - At A's level the surface is a single reserved point. Content there is the one kind of content for which full compatibility is impossible by rule, though it can be approached without limit (F9).
  - This is an observation, not a claim about H1. H1 is about the gap, not a single content.

### 1.4 Open items closed or served

| Open item | Effect |
|---|---|
| H1 encodings (G25/S50; pending) | **The inside/outside side is settled exactly** (F2–F4, F7), with the outside measured by the hull (F3, F4) or polar (F7) candidate; neither is selected. Which encoding is meant stays Will's question. H1 stays a hypothesis (T17). |
| Drawing rule (§12, G08/S50) | **Served:** a third candidate with an exact domain (F5). Nothing is selected. |
| The interior and its residual | **Served:** its one singular set is located exactly (F2, F6, F8, F12). This closes pass-1 attack H4 ("no continuity bound near A"). |
| Measurement | Served weakly: below A's level the gap bounds the inside, IRV ≤ 2·gap# (paper; the "gap alone brackets IRV" lower half is **retracted**, §3), and the inside bounds the gap, gap# ≤ (1 + ρ_max)²·IRV (Lean). Errors in assigned height near A move ι by about (2/π)ε/r (by hand). |
| 45° meaning | **Not closed.** At A's level the 45° surface degenerates to A's point. That is why the seam is there. The meaning of 45° stays open (3b). |

### 1.5 Every ADDED assumption

1. **ADDED:** the run model `Rays`: a fixed finite content set, one outermost place per content, and an absent content recorded at departure 0. For open-ended content sets (new contents ever nearer A), per-content R-a is not enough; sup h < 1 is needed (D04).
2. **ADDED:** runs indexed by ℕ (one record after another). S46 gives only an order of moments; with continuous moments, the statements hold along every sequence of records, not over the order itself.
3. **ADDED:** the hull candidate for the gap in F3/F4 (the shadow gives the same lines by hand, not in Lean).
4. **ADDED:** the polar drawing S# as a candidate (F5, F7, F11). Not selected.
5. **ADDED as a hypothesis only:** the exchange law IRV ≤ 2·gap# (paper proof, not in Lean). F7 no longer uses it. It appears only in Part A's record-layer theorems, copied from G1. The reverse law is proved in Lean and is not an assumption.
6. **ADDED names:** R-a, Ctrl, LimZero, LiminfZero, S#, gap#, run, profile, the "switch".
7. **Not ADDED but a question:** R-a itself. It is never assumed as theory; it appears only on the left of an equivalence or as a hypothesis.
8. Flagged as in pass 1: content identity across records.

### 1.6 Rulings touched, and what would have to change

| Ruling | Touched how | If Will keeps the present ruling (recommended) | If Will adopts R-a |
|---|---|---|---|
| S49 review item 3 / A13 (only the apex reserved) | **the decision point** | unchanged | widened: A's whole level reserved for A |
| G18/S49 ("where expressions land on [height] is the application's mapping") | constrained by R-a | unchanged | applications could not map any content to height 1 |
| S51 / RULES D10 (`Applicable`), theorem `applicable_of_height` in the approved encoding's Geometry.lean (S52) | A-level rays are applicable now | unchanged | must change: A-level rays could carry no content |
| 3b remark "at A's level input opposes output" | | stays a statement about expressions | true of places only; no expression could sit there |
| D03's full-carving criterion (F12) | | live: ι = 1 is possible | empty for finite states: ι < 1 always |
| §12, G08/S50 (drawing rule open) | S# offered as a candidate | S# is a **partial** candidate (states below A's level only) | S# is a full candidate |
| G25/S50, T17 (H1 a hypothesis; encoding pending) | inside/outside table (hull candidate) | the inside "tends to zero" and "comes arbitrarily near zero" forms of H1 are strictly stronger than the outside forms, exactly through A-level content; the "never zero" forms coincide | inside and outside forms coincide |
| S45 (cylinder a candidate cutoff) | under S#, the cylinder does not bound gap# | as is | as is |
| 3b limits; S41; S27 | respected | ι is never a reading; A is only the corner of the pairing; no law is selected | same |

### 1.7 Lean status

**File:** `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/Breakthrough2.lean` (Part D in namespace `Obelisk.Deep2.Breakthrough2`; Parts A–C keep their source namespaces `Obelisk.Deep2.G1`, `.G4`, `.G8`; starts with `import Obelisk.Deep.Breakthrough`; 3,103 lines). Final version by the wave-5 Lean finalizer, 2026-10-12.
- Checked with `leancheck.sh`, and re-run by the wave-5 compliance check: **EXIT_STATUS=0, 0 errors, 0 `sorry`**. All 34 `#print axioms` outputs show only `[propext, Classical.choice, Quot.sound]`. The copies in Parts B and C were diffed against G4.lean and G8.lean and match; Part A differs from G1.lean only in its section 8 note.
- Parts A, B and C are copies of G1.lean (D10), G4.lean (D04) and G8.lean (D03). They are copied because none of them has a built `.olean` and `lake build` is not allowed. No existing file is edited.
  - Part A leaves out G1's two `sorry` statements. A note replaces their section heading.
  - Parts B and C are verbatim apart from their `#print axioms` lines and blank lines.
- Part D is the composite. It adds four ADDED names: `gapP`, `topRayDirs`, `polarP` and `baseK`.

| Theorem (Part D unless marked) | Says | Status |
|---|---|---|
| `a_level_switch` | F2 ∧ F3 ∧ F4 ∧ F5 | proved |
| `a_level_switch_full` | legs 1–4 as equivalences with R-a, plus F6, the profile form of F12, and F7 | proved |
| `polar_admissible_iff` | F5 | proved |
| `iota_lt_one_of_Ra` | F6 | proved |
| `full_carving_iff`, `full_carving_needs_two` | profile form of F12: some profile carves the whole inside iff the directions of the A-level rays lie in no open half-plane. This needs at least two contents at A's level. | proved (new; uses Part C's `iotaE_lt_one_of_halfPlane` and `iotaE_eq_one_of_not_halfPlane`) |
| `G8.iotaE_eq_one_iff` (Part C) | F12 | proved (copy) |
| `G4.iotaE_le_rate` (Part B) | F10 | proved (copy) |
| `polarDrawn_subset_innerCone`, `gapPolar_le_dilation` | F13 | proved (new) |
| `gap_le_gapP`, `polar_controls` | under R-a: hull gap ≤ gap#; gap# controls ι and the largest departure, and each of them controls gap# | proved (new) |
| `polar_limit_forms_agree` | F7, limit and liminf forms, assuming R-a only | proved (new; the earlier version assumed both size laws) |
| `planar_reverse`, `vol_polar_le`, `gapPolar_le_sq_mul_irv'`, `gapPolar_le_sq_mul_irv`, `gapP_le_sq_mul_irv` | F11, second half: gap# ≤ H²·IRV whenever every place lies within H ≥ 1 cone radii of the axis. `gapPolar_le_sq_mul_irv` has G1's exact hypotheses. `gapP_le_sq_mul_irv` is the profile form, with H = 1 + dmax/(1 − h_top). | proved (new; was `sorry` in G1.lean) |
| `fault_at_level` | F8 | proved |
| `top_departure_pos`, `top_never_full`, `top_departure_inf` | F9 | proved |
| `model_switch_on` | non-vacuity: `modelRa` (one content at height ½) satisfies leg 1, leg 4, F6 and the limit form of F7 | proved |
| `model_switch_off` | `modelRays` (a second content at height 1) fails all four equivalence legs | proved |
| `model_off_not_full`, `model_full_carving` | `modelRays` (only one content at A's level) is never fully carved. Two opposite A-level contents (`modelFull`, global and local) carve the whole inside at some profile. | proved |
| exchange law IRV ≤ 2·gap# (F11, first half) | | **not proved in Lean.** It is not stated in Breakthrough2 and is still `sorry` in G1.lean. Part A's record-layer theorems take it as an explicit hypothesis. |

How the reverse law is proved: at each height below A, the slices of the cone, of the uncarved inside and of S# are one planar figure each, scaled by the cone radius. In each direction from the axis, the polar's excess runs from radius 1 to some T ≤ H, while the uncarved figure misses at least the radii from 1/T to 1. The radial weights give (T² − 1)/2 ≤ H²·(1 − 1/T²)/2. Mathlib's spherical decomposition (`homeomorphUnitSphereProd`) adds up the directions. This follows D10's paper argument (§4.2), with a direct bound in each direction in place of support functions.

### 1.8 Nearest prior work, and where it differs

The searches were done by the wave-3 and wave-4 agents. I did no new searches and re-verified none. "Verified" below repeats the status recorded in the named file. The prior work cited in §3 and §4 for the runners-up (Beltrami–Klein, normal-Helly circular-arc graphs, cap bodies, Reztsov–Sloan, VC dimension of halfspaces, perimeter monotonicity) carries the status recorded in the matching `W4/*-attack.md` table: verified by search results, primary text not always opened; VC dimension only partly.

| Source | Verified (by whom) | Where W differs |
|---|---|---|
| Degree-0 homogeneous functions are constant on rays and typically discontinuous at the vertex (standard; ProofWiki "Homogeneous Function/Zero Degree") | yes (W4 D04) | This is the core of F2. W applies it to the ruled inside and ties it to three other theory questions. |
| Stolz regions: nontangential versus unrestricted approach (Abate, "The Lindelöf principle and angular derivatives"; arXiv 2011.05874) | yes (W4 D04) | Closest analogue of F3/F4, with ρ = δ/s in the role of the Stolz ratio. The analogy is the attacker's. |
| Bipolar theorem (Wikipedia; Brannath–Schachermayer preprint) | yes (W3 D10) | S# is the bipolar of the ruled inside. W adds its exact domain (F5). |
| Florian, "On the area sum of a convex set and its polar reciprocal"; for K ⊇ unit disk, \|K\| + \|K°\| ≥ 6 (as cited in arXiv 2602.14750) | verified as cited only (W4 D10: search results; Florian's original not opened) | **Nearest prior work for F11**, missed by D10. The exchange law 2\|P\| + \|P°\| ≥ 3π is an elementary relative in the same additive family. Its novelty is low. |
| Rockafellar–Wets Thm 11.35 (polar continuity only in truncated topologies) | partly: secondary citation only (W4 D04) | The classical reason polarity degenerates near the vertex, which is the mechanism behind F5 and F8. |
| Dual cone is solid iff the primal is pointed (Wikipedia "Dual cone and polar cone"; standard in Rockafellar, *Convex Analysis*) | yes, by search result; Rockafellar not opened (W4 D03) | **Nearest prior work for F12.** With the 45° cone's self-duality, the full-carving criterion is this theorem. W adds only the profile form and its place in the switch. |
| Pass-1 H4 caveat and W7 (one expression at A's level carves exactly ½) | yes (W4 D04) | F8's ½ is a pass-1 fact, formalized here; not new. |

### 1.9 Hypotheses and falsifiers

The switch is a theorem and data cannot refute it. Its testable content runs through mappings and drawing candidates.

- **HY-W1 (polar against hull near A's level; from D10, repaired).**
  - **ADDED premise:** an application declares a mapping, and the occupied region of the system is measured independently of the mapped places.
  - **Prediction for contents near, but below, A's level (h ≥ 0.8, ρ ≥ 0.5):**
    - If the region is polar-drawn, the measured gap is at least IRV/2. Sliding one component along its line through A, at fixed relative departure, leaves the gap unchanged.
    - If it is hull-drawn, the gap shrinks toward 0 as the component approaches A's level while IRV stays fixed (IRV/gap_hull ≈ 6.5 at h = 0.8 and 13.7 at h = 0.9, by Monte Carlo).
  - **Falsifier:** either pattern refutes the other candidate *for that application*. Neither touches the theorem.
  - **Systems:** tracked facets of a growing crystal against a reference form; probe arrays in a stratified fluid column with an imaged envelope.
  - **Caveat (attack):** this is dominated by directly comparing the measured envelope with S# computed from the places. Its value is as a cheap discriminator when only the gap is measured.
- **HY-W2 (height error near A's level; from D04, by hand).** Assigning height 1 − ε instead of 1 at axis distance r moves ι by (2/π)·ε/r + O((ε/r)³).
  - **Prediction:** record-to-record jitter of ι from height assignment concentrates on contents with small r near A's level, and falls as 1/r when they are removed.
  - **Falsifier:** jitter that does not fall when small-r, near-A contents are removed.
  - **Systems:** fixed probe arrays in a stratified column; a vibrating plate against a reference profile. This tests the mapping, not Obelisk (§8).
- **Mapping consequence (a theorem, not a hypothesis).** An application that maps content to height exactly 1 must accept:
  - an inside that does not follow departure;
  - an inside H1 form strictly stronger than the outside form;
  - no polar drawing.
  Any record set showing otherwise has a mapping or arithmetic error.

### 1.10 Attack findings on the winner's parts, and answers

| Finding | Source | Answer in this write-up |
|---|---|---|
| D10 filed "no expression at A's level" as ADDED; it restricts a ruled ontology | D10 attack R1 | **Accepted.** It is now the single ruling question (§6). Under the present ruling, S# is stated as a partial candidate. |
| "The gap alone brackets IRV" is nearly empty (lower bound ≤ ι ≈ 0.058; certificate fires only for start gap ≲ 0.03) | D10 attack §5 | **Retracted.** Only IRV ≤ 2·gap# is kept as a gap-alone statement. |
| Florian's area-sum inequality is close prior art | D10 attack §6 | Added (§1.8). The exchange law is downgraded to an elementary relative of a known family. |
| κ_ex = M/(1−λ) is definitional | D10 attack §4 | Demoted. Not used. |
| Undisclosed pathology: under S#, a nearly compatible expression near A's level gives gap# above the cylinder room (depth 0.001, δ = 0.01 gives gap# ≈ 3.16; a base expression with δ = 1 gives 0.228) | D10 attack R3 | **Stated as a cost of S#.** It is the same seam seen from below: S# depends only on direction from A, so it blows up as content nears A's level. |
| "Unconditional" H1 transfer | D10 attack §2 | Dropped. F7 is conditional on R-a and on S# being the drawing at every record. In Lean it no longer needs the two paper laws (wave-5 finalizer). |
| D04 claimed "pass 1 had only ≤ ½" | D04 attack §5 | Corrected: exact ½ is pass-1 H4/W7, formalized here. |
| `iotaE_top_pair` duplicates D03 | D04 attack §5 | Credited to D03 (`iotaE_eq_one_of_opposed`). |
| R-a under-costed: also constrains G18 and S51/`applicable_of_height`; a no-rule-change option exists (A12 + A13) | D04 attack §2 | **Accepted in full.** Both are in §1.6. The no-rule-change option is the recommendation in §6. |
| ℕ-indexed runs unlabelled | D04 attack §3 | Labelled ADDED (§1.5 item 2). |
| ℓ¹ two-routes law merges "appeared" with "moved out" | D04 attack §3 | Not used in W. Noted under runners-up and repairs. |
| The first "consistency test" cannot fail | D04 attack §6 | Removed. |
| Exhaustion/capacity words collide with §5 | D03 attack | "Full carving" and "ceiling" are used instead. |
| A-level boundary case unruled-in-spirit | D03 attack | It is ruled (A13 allows it); its consequences are now the question. |
| Language: "reads", "sees", "Will's cylinder" | D10 attack §3 | Replaced with "depends only on" and S45. |

**Self-attack on W.**
- (a) Each leg is elementary. The composite is a bundling theorem. Its value is structural, not mathematical.
- (b) The switch is for a fixed finite content set; open-ended sets need sup h < 1.
- (c) Legs 2 and 3 use the hull gap, a candidate. F7 uses S#, also a candidate. Of the two size laws, only the exchange law is still unproved in Lean, and F7 does not need it.
- (d) The switch cannot be tested directly. Its hypotheses test mappings and candidates.
- (e) Leg 5 has no converse: a single A-level content gives ι = ½, not 1.

---

## 2. Composition tests (every pairing tried)

| Pair | Composes? | Result |
|---|---|---|
| D10 ⊕ D04 (+ D03 leg, + D04-attack exterior face) | **Yes → winner** | One switch for four questions (Lean, §1). |
| D10 ⊕ ruled pass-1 interior | Yes (already in D10) | S# = bipolar of the ruled inside. Galois pair, maximality, S# = Cdir ∩ slab, dominance-respecting, so every 3b conditional law covers S# (G1, Lean). |
| D10 ⊕ D01 | Yes, but adds nothing new | Same chart from A. The inside figure is D ∖ ⋃Seg = −P°. On states where no two contents couple, the exchange ratio is a weighted mean of single-content values (D10 G1.17 uses D01's coupling law). |
| D10 ⊕ D05 | **No (negative result)** | S# contains the hull, so it lies outside D05's band [shadow, hull]. D05's "every band rule gives the same L3 on decoupled states" does not cover S#. Already on one-expression states, gap# > gap_hull, and IRV/gap_hull varies with height while IRV/gap# does not (G1.19). |
| D01 ⊕ D05 | **Yes → runner-up 1** | The same coupling relation is proved twice: Lorentz form (G3 `couple_iff_lorentz`) and segment form (G5 `coupled_iff_miss`). With D05's two-place correspondence it becomes one relation, inside and outside (§4.1). |
| D08 ⊕ D10 | Yes (a check) | Under S#, the void gives S#(∅) = cone and gap# = 0 (G1 `polarDrawn_eq_cone`). The void/surface collision persists under the third candidate too, so D08's question stands for all three candidates. |
| D02 ⊕ D01 | Yes, as a table | D02's depth spectrum is an order-statistic formula in D01's chart. A computation aid; no new law. |
| D03 ⊕ D04 | Absorbed | Both are A-level facts. F6 and F12 are leg 5 of the winner. |
| D09 ⊕ any | No | D09's opposition (two expressions more than a right angle apart) is a different relation from D01's coupling (two carvings overlap). Its capacity law uses no cone geometry. |

---

## 3. Required repairs applied (in this write-up; no dossier or Lean file edited)

| Survivor | Repairs applied |
|---|---|
| D10 | R-a as a ruling question, not ADDED; S# partial under the present ruling. Gap-alone bracket retracted. Florian cited; exchange law downgraded. κ_ex identity demoted. Pathology stated. "Unconditional" dropped. Measurability of the region and the drawing-as-property labelled ADDED (HY-W1). Language fixed. Lean: the exchange law is not restated in Breakthrough2; the reverse law is proved there (`gapPolar_le_sq_mul_irv`); record-layer theorems are not used. |
| D04 | ½ credited to pass 1. Opposed pair credited to D03. `ctrl_iff` reclassified as degree-0/degree-1 homogeneity; novelty claimed only for the exact table. R-a costs completed (G18, S51/`applicable_of_height`). No-rule-change option added. ℕ runs labelled ADDED. ℓ¹ law noted as sign-only. Shadow lines marked [hand]. Unfalsifiable test removed. Larson citation replaced by classical perimeter monotonicity. K and the constant-2 law kept [hand]. |
| D03 | Renamed to "full carving" and "ceiling". Cites the pointed/solid dual-cone theorem as prior work for `iotaE_eq_one_iff`. Pole-grid credit dropped (¾ holds for any quarter-turn arc). "Spread before depth" corrected to ι ≤ min(n·f(a_min), J). |
| D01 | Beltrami–Klein identification stated (expression = spacelike pole, carving = hyperbolic half-plane, coupling = the classical secant/parallel/ultraparallel trichotomy). "Strictly beyond the surface" added. "Interact/independent" replaced by "carvings overlap/disjoint; residuals add". "Invisible" replaced. 60° result credited to normal-Helly circular-arc graphs. "Measurement served" removed. |
| D05 | n-place claim restated with X* (argued; false as worded: `D05Attack.attack_three_place`). Masking stated as one-directional. Cap-body literature cited for the correspondence itself. Interior half credited to D01. 45° item removed. "Sees" replaced. |
| D08 | EC presented as an application record convention, or as EC-s needing Will. Neutrality criterion and its memoryless restriction labelled ADDED (`carry_forward_neutral`). H1 split marked candidate-dependent. "Void" used, not "absence". ExprFlag kept in the zero direction only. Shear pair kept as the real result. |
| D09 | S41/C02 sentence deleted. Set-point-as-A labelled ADDED. Cylinder use labelled ADDED. "Θ = 4 = number of poles" dropped (4 = 360°/90°). Reztsov–Sloan and the slicing recursion cited. Novelty limited to a possibly new closed form. |
| D02 | "Who" removed. "Work" stays a §5 quantity: R-stig's events are called "events". Content-as-unit and one-content windows labelled ADDED. Coverage facts reclassified. VC-dimension-2 credited as known. |

---

## 4. Runners-up (short)

### 4.1 Runner-up 1: D01 ⊕ D05 — one coupling relation, inside and outside

- **Plain.** Take two expressions strictly beyond the surface, neither inside the other's shadow. Their carvings of the inside overlap exactly when the straight segment between them misses the cone. That happens exactly when the hull and shadow drawings differ on them.
  - When the carvings do not overlap, the inside residuals add exactly, and hull and shadow agree (D05, any finite number of pairwise-decoupled places).
- **Lean.** G3.lean (0 `sorry`): `couple_iff_lorentz`, `irv_pair_add_iff`, `joint_carve_iff_rim`. G5.lean (0 `sorry`): `coupled_iff_miss`, `hull_eq_shadow_of_decoupled`, `inside_outside_correspondence`.
- **Repairs.**
  - It is the Beltrami–Klein / cap-body picture moved to the self-dual 45° cone: the coupling law is the classical polar-line trichotomy, and the correspondence is the known cap-body equivalence.
  - The n-place claim needs X* (argued only; the three-place counterexample is in Lean).
- **Value.** It locates exactly where the open drawing rule can matter: records with a coupled, non-dominated pair. Score about 4.5.

### 4.2 Runner-up 2: D08 — void accounting

- **Plain.** A moment with nothing expressed looks, in the numbers, exactly like a moment with everything on the surface: ι = 0 and, under every candidate drawing including S#, gap = 0. Something must be said about such moments. Otherwise every signed change across them carries a false sign.
- **Genuine exact result** (G2.lean, 0 `sorry`, `gap_not_sufficient`): the gap number alone does not fix ι, by an exact pair related by a volume-preserving shear. It sits at A's level, which is the winner's seam again.
- **Repairs.**
  - "No number at a void moment" is an application's record convention, or a theory option (EC-s) that needs Will. It is not forced.
  - The H1 split is candidate-dependent.
- Score about 3.5. Chosen over D09 (4) because D09's only theory content is the 90° opposition threshold, and its capacity law is known torus cube-packing combinatorics resting on an unruled multi-space placement.

---

## 5. Where the files are

- This file: `~/exports/obelisk-research-20261011/deep-pass-2/BREAKTHROUGH.md`
- Lean: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/Breakthrough2.lean` (EXIT 0, 0 `sorry`, standard axioms; status in §1.7)
- Sources: `deep-pass-2/W3/D10.md`, `D04.md`, `D03.md`, `D01.md`, `D05.md`, `D08.md`; attacks in `deep-pass-2/W4/`; Lean `Deep2/G1.lean` (2 `sorry`), `G4.lean`, `G8.lean`, `G3.lean`, `G5.lean`, `G2.lean`, `D04Attack.lean`, `D05Attack.lean`

---

## 6. One question for Will

**Your present ruling (S49, review item 3) reserves only A's own point. So content may sit at A's height anywhere off the axis. Do you keep that, now that you know that this one level decides four things?**

The four things:
1. whether the inside follows how close expressions are to the surface;
2. whether "approaching the surface" (H1) means the same inside and outside;
3. whether the widest drawing that keeps the accounted inside unchanged can be used;
4. whether the inside can ever be fully unaccounted.

- **Yes, keep it (recommended).**
  - Nothing in the rulings changes. The four facts are recorded as consequences.
  - The third drawing is a candidate only for states with nothing at A's height.
  - For the "tends to zero" and "comes arbitrarily near zero" wordings of H1, the inside version asks strictly more than the outside version, and only because of content at A's height. (The "never zero" wording agrees either way.)
- **No, reserve the whole level for A (rule R-a).**
  - All four questions come out cleanly.
  - But no application could map any content to the constitutive end itself (G18).
  - An approved theorem would have to change: content on height-1 rays is now "applicable" (S51; RULES D10).
  - Full carving of the inside would become impossible for finitely many contents.

**Why I recommend keeping it.**
- Every gain from R-a falls on objects that are still unselected proposals: the third drawing and the H1 wording.
- Every cost falls on rulings you have already made.
- The approved rules already make content at A's height a distinct class: it can approach the surface without limit and never reach it.
- Recording that, rather than forbidding it, keeps your rulings intact and keeps the switch visible for whenever the drawing rule or the H1 wording is decided.

This is the only question this pass asks. Earlier pending questions (CANON §3c) and D08's EC-s option are not asked here.
