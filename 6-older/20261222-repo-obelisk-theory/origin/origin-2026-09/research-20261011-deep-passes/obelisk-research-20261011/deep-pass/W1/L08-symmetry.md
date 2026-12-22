# W1 · Lens 8 · Scales and symmetry: candidate additions

**Status: everything here is PROPOSED or HYPOTHESIS. None of it is Obelisk's theory.** Each candidate becomes part of the theory only on Will's words. Assumptions that no ruling supplies are labelled **ADDED**. Rulings are cited by number. No web search was used in this wave. Prior work is named from memory and has not been checked.

**Lean:** `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L08Symmetry.lean`, namespace `Obelisk.Deep.L08`.
- It builds with no `sorry`.
- Every key theorem uses only `propext`, `Classical.choice` and `Quot.sound`; `curie_unique_cycle` uses only `propext` and `Quot.sound`.
- **Proved:**
  - `fold_domain`, `cylinder_iff_departure_le_height`, `fold_fold`, `departure_fold`, `fold_outside_iff`, `fold_eq_self_iff`, `fold_axis`, `reflMer_one`, `reflMer_quadrant_iff`;
  - `turn_mem_cone`, `measurePreserving_turn`, `residualVolume_turn`, `gap_change_le_turn`, `gap_draw_turn`, `L3_rigid_turn`;
  - `curie_unique_cycle`.

---

## 0. The symmetry ledger (DERIVED from the rulings; shared ground for a–d)

| Layer | What it is invariant under | Why |
|---|---|---|
| **Coordinates (passive re-labelling)** | Height: the identity only. It is an absolute scale, because both ends are fixed (G18/S49; PW7). Direction: rotating the angle origin *together with the pole labels* (G29/S49). Departure: the identity only, since its zero is the surface and its unit is fixed by the cone. | Stevens/Suppes–Zinnes meaningfulness |
| **The 45° cone alone** (unbounded, tip at A) | Dilations about A, and the Lorentz group of the form (1−h)² − r² that keeps the cone's direction: ℝ>0 × O⁺(1,2) | Standard result on the automorphisms of the second-order cone (PW2, PW4) |
| **The cone with the base level and the apex level** (A7 slab) | **Only O(2) about the axis**: rotations, and reflections through vertical planes that contain the axis | Fixing A removes translations. Fixing the material end removes dilations and every boost. |
| **Per-expression quantities** (height, departure, compatibility) | A much larger group: "twists" (h, θ, r) ↦ (h, θ + φ(h, r), r), which preserve volume and the cone | Departure = r − (1 − h) does not involve θ |
| **The gap, L3 and V** | O(2), for any drawing rule that commutes with turns (proved below) | The cone and volume are both O(2)-invariant |
| **The four labelled poles** | As names they pin the angle completely, so nothing is left. **But no rule, measure or law uses them.** | Neither the State Law nor A1–A13 refers to a pole |

Two findings from the ledger:
1. **Q2 answered by symmetry.** "Height is absolute" is the same statement as "the cone's own symmetry, dilations and boosts, is cut down to turns about the axis by its two fixed ends." The material end and A together are what break that symmetry.
2. **The primitive pairs are inert.** The local/global and input/output pairs (S16, S17, G29) are primitives with *no quantitative role*. Every reading is blind to the reflection that swaps input and output. The CANON observation, "direction plays no role in L3", is therefore not an accident. It is the State Law's O(2)-invariance. Candidates a, b and d say exactly what that blindness hides and how the poles could start to count without selecting a law.

---

## L08-symmetry-a. Internal motion as motion along the symmetry orbit; turning is invisible to L3 *(deepest)*

**Plain.** Every change of state splits into two parts:
- **Turning** the pattern about the central axis. No reading can see this part.
- **Reshaping** it in height and departure. This is the only part L3 can register.

The proposal is to define **internal motion** as the turning part: change the readings cannot register. Proved consequences:
- **A rigid turn has L3 = 0.** A pattern that turns rigidly about the axis, at any speed and through any angle, has L3 = 0 on every window. So V = 0 for every reading with L2 > 0. This is a concrete class of dynamics behind §4's sentence "a measured V of zero … does not establish that no dynamics occurred".
- **Turning is free.** The gap can change by no more than the volume the state space moved *after the best turn is removed*.
- **L3 follows the reshaping, not the circulation.** A circulating reference cycle splits into a rigid circulation, which L3 cannot see, and a change of shape, which L3 sees. L3 therefore repeats with the shape's period, not the circulation's period.

**Formal (namespace `Obelisk.Deep.L08`):**

```
turn L p := (L p.1, p.2), L a linear isometry of the horizontal plane
    a rotation about the axis, or a reflection through a vertical plane containing it; height unchanged
turn L p ∈ cone ↔ p ∈ cone                                   [turn_mem_cone, PROVED]
    turning maps the cone onto itself
turn L preserves volume                                      [measurePreserving_turn, PROVED]
    turning neither creates nor destroys volume
gap(turned state space) = gap(state space)                   [residualVolume_turn, PROVED]
    turning cannot change the gap
TurnEquivariant draw :⟺ draw(L·X) = L·draw(X)                ADDED: a candidate constraint on the open drawing rule (§12)
    drawing the state space commutes with turning (the hull and shadow rules of E3 satisfy this: DERIVED)
gap(draw(L·X)) = gap(draw X)                                 [gap_draw_turn, PROVED]
    turning every expression leaves the gap unchanged
|gap S₁ − gap S₂| ≤ vol(S₁ Δ L·S₂) for every L               [gap_change_le_turn, PROVED]
    the gap changes by at most the volume moved, after any turn is removed
d_shape(S₁,S₂) := inf over L of vol(S₁ Δ L·S₂)               DERIVED: a distance between shapes (it ignores turning)
    so |rawChange(W)| ≤ d_shape(state space at t′, state space at t)
Internal(W) :⟺ ∃ L, state space at t = L · state space at t′  ADDED definition: the window's motion is a pure turn
Internal(W) ⇒ L3(W) = 0 for every normalization n           [L3_rigid_turn, PROVED]
    a pure turn reads as zero net change
drift(W) := a turn L attaining d_shape (when unique)         ADDED measure: how far the window turned the pattern
    the part of the motion that L3 does not register
```

**Reference cycles** (requires E1 and dynamics that commute with turns, ADDED). A cycle of the *shape* returns after a period T, with the pattern turned by some drift angle φ_T. This is a "relative periodic orbit".
- Every window of length T is Internal, so L3 = 0 on it.
- L3 repeats with period T. The circulation period, 2πT/φ_T, is not visible in L3 at all.

**Content constraint (A10).** Content fixes its ray, so an expression never changes direction. A turn of the state therefore needs contents at the turned directions. **ADDED:** a turn-closed family of contents, for example contents at all four poles for quarter-turns, or a continuum of directions. What travels around the axis is the *pattern of departures across contents*. Each content's expressions move only along its own ray, like a wave travelling around a ring of fixed oscillators.

**What it adds:**
- A precise, symmetry-based mapping for the open item "internal motion" (S34): the kernel of the readings.
- A non-trivial bound: the gap's change is controlled by a turn-free shape distance.
- An exact explanation of the CANON observation that direction plays no role in L3.
- A refinement of HY4.

**What it requires:** the approved geometry (A5–A8, D1–D3), plus Research.lean's `gap_change_le`. Optionally, E1 and E6.

**ADDED:**
- turn-equivariance of the drawing rule;
- the definitions Internal(W) and drift(W);
- a turn-closed family of contents;
- for the cycle statement, dynamics that commute with turns.

**Rulings touched:**
- S34 (internal motion: gives it a candidate mapping);
- §4 / S29 ("V = 0 … does not establish that no dynamics occurred": supplies a class of examples);
- §12 / G08/S50 (the drawing rule stays open; this adds only a candidate constraint);
- A10 / S51 (honoured: rays are fixed);
- S27 (no law selected; equivariance is a property a law may or may not have).

No conflict.

**Open items served:** internal motion; directional circulation; endogenous cycles; the drawing rule (an equivariance constraint); measurement (a diagnostic, see the falsifier).

**Theorem enabled (Lean, proved):**
- `L3_rigid_turn : D.gapStart = some S.residualVolume → D.gapStop = some (turnSS S L).residualVolume → D.L3 n = some 0`
- `gap_change_le_turn : |S₁.residualVolume − S₂.residualVolume| ≤ (volume (symmDiff S₁.carrier (turnSS S₂ L).carrier)).toReal`

**Falsifier (HY-L08a: L3 repeats with the shape's period, not the circulation's).** For a circulating agent measured with a turn-equivariant gap, L3 should oscillate only at the shape period, and it should be about 0 on windows of one shape period.
- **Counts against it:** strong L3 swings at the *circulation* frequency in a pattern that is rigid up to a turn. This is impossible under the theorem. Seeing it shows that the declared drawing rule or gap measure is not turn-equivariant, so the hypothesis doubles as a measurement diagnostic.
- **Counts against the empirical half** ("persistent circulation in natural systems is mostly turning"): shape distance per window comparable to the raw symmetric difference.
- **Systems to check:** rotating spiral waves in excitable media; rotating activity bumps in ring networks; rotating convection patterns in an annulus.

**Nearest prior work:**
- Noether (1918): a symmetry gives a conserved quantity, but only for variational dynamics. Obelisk has none, so the right analogue is *symmetry reduction*: the orbit space or shape space (Marsden–Weinstein; Field 1980), and relative equilibria and relative periodic orbits (Krupa 1990; Golubitsky & Stewart, *The Symmetry Perspective*, 2002). Meandering spiral waves are the standard example (Barkley 1994).
- Gauge invariance: observables are constant on gauge orbits.
- **Where it differs:**
  - the readings are fixed by rulings, and they are *proved* to factor through the shape space;
  - "internal motion" gets a definition as the readings' kernel;
  - the shape distance bounds L3;
  - no dynamics is selected.

**Why it could be a breakthrough:** it turns the theory's one symmetry into a split of all motion into a seen part (shape, L3) and an unseen part (turning, internal motion). That gives three things the theory lacks:
- a definition for one open item;
- a sharp theorem about what V = 0 can hide;
- a measurable companion to L3 (drift) that needs no new primitive.

**Self-score: 7/10.**

---

## L08-symmetry-b. The input/output pair can matter only as a handedness, under pole-neutral dynamics (a Curie-type result)

**Plain.** No reading can tell a state from its mirror image with input and output swapped. That was proved above, because reflections are turns too. So the poles can matter only through the governing dynamics. Classify any law by which turns and reflections it commutes with. The choices are a short, finite list.
- **If the law treats every direction alike** (it commutes with all rotations), it has exactly two options:
  - it is **mirror-blind**, and then input and output, and likewise local and global, play identical roles;
  - or it is **handed**: it prefers one sense of going around the axis.
- **So under such a law, input differs from output only as a handedness.** Read against the ruled order (global 0°, output 90°, local 180°, input 270°), handedness +1 means the pattern passes from input to output *through global* and returns through local. Handedness −1 means it passes from input to output *through local* and returns through global.
- **Curie-type lemma (proved).** Suppose an agent's reference is the *unique* attracting cycle and that cycle circulates (non-zero winding, E6). Then the law cannot be mirror-blind. It must treat input and output differently.

**Formal:**

```
R_IO : θ ↦ −θ        fixes global (0°) and local (180°); swaps output (90°) and input (270°)
R_GL : θ ↦ π − θ     swaps global and local; fixes output and input
gap, L3, V are R_IO- and R_GL-invariant          [residualVolume_turn with L a reflection, PROVED]
    no reading tells input from output, or local from global
F : the governing dynamics                                      unselected (S27)
Sym(F) := { g ∈ O(2) : F ∘ g = g ∘ F }                          ADDED: F's symmetry type, a closed subgroup of O(2)
Sym(F) ∈ { O(2), SO(2), D₄, ℤ₄, D₂ (pole axes), D₂ (diagonals), ℤ₂ (half-turn), ⟨R_IO⟩, ⟨R_GL⟩, …, {1} }
    DERIVED: the pole-role classes compatible with the quarter-turn placement; finite apart from the two continuous ones
SO(2) ⊆ Sym(F) ⇒ Sym(F) = SO(2) or O(2)                        DERIVED: SO(2) has index 2 in O(2)
    a pole-neutral law is either mirror-blind or exactly handed
wind(c) ∈ ℤ                                                     E6: net turns of a cycle about the axis
wind(R c) = −wind(c) for every reflection R                     a mirror reverses the sense of turning
R ∈ Sym(F) ⇒ R maps attracting cycles to attracting cycles      DERIVED
Att(F) = {c} ∧ R ∈ Sym(F) ⇒ wind(c) = 0                         [curie_unique_cycle, PROVED]
    a mirror-blind law cannot have a unique circulating attractor
χ(F) := sign(wind(c)) for the unique attracting cycle c, against the order global → output → local → input
                                                                ADDED measure: handedness, +1, 0 or −1
```

**What it adds:**
- The first rule-level role for the primitive pairs (S16, S17), which are inert today.
- An exhaustive, law-free taxonomy of how *any* governing dynamics can use the poles.
- A link between three open items: internal motion, directional circulation, and the role of input/output.

**What it requires:** E1 (a cycle reference) and E6 (winding). Mirror-blindness and handedness are properties of F; F is never selected.

**ADDED:**
- Sym(F) as an object;
- χ as a measure;
- uniqueness of the attracting cycle, a hypothesis of the lemma.

**Rulings touched:**
- G29/S49 ("a placement, not a claim of independence": honoured; only the cyclic order of the placement is used);
- S40 ("the input pole does not necessarily lean toward constitutive": untouched; this concerns direction, not height);
- S48 / Q1 (cycles: depends on E1);
- S27 (no law selected).

No conflict. **Language:** "input/output" appear only as pole names, never as roles of a law. No "feedback".

**Open items served:** the input/output role (the critic's hole); directional circulation; internal motion; the governing dynamics (a classification that selects nothing).

**Theorem enabled (Lean):**
- `curie_unique_cycle (R) (wind) (hw : ∀ c, wind (R c) = −wind c) (Att) (hR : ∀ c ∈ Att, R c ∈ Att) (c) (huniq : Att = {c}) : wind c = 0`. **Proved.**
- Statable next: within O(2), the only closed subgroups containing SO(2) are SO(2) and O(2).

**Falsifier (HY-L08b: a fixed sense of circulation goes with input/output asymmetry).** In a system whose dynamics are mirror-symmetric by construction, circulation should occur in both senses, equally often across independent starts. A system that always circulates in one sense should show measurable input/output asymmetry in its dynamics.
- **Counts against it:** a verified mirror-symmetric system, with no symmetry-breaking imperfection found, that across many independent starts always circulates in the same sense while its circulating cycle is the only attractor.
- **Systems to check:** a symmetric ring of identical oscillators; an active fluid in a symmetric annulus; a chemical oscillator in a symmetric ring channel.

**Nearest prior work:**
- Curie's principle (P. Curie, 1894): effects keep the symmetries of their causes.
- Equivariant Hopf bifurcation with O(2) symmetry: rotating waves come in counter-rotating pairs (Golubitsky, Stewart & Schaeffer, 1988).
- Spontaneous choice of rotation sense in confined active matter (for example, bacterial vortices in circular confinement, around 2013).
- **Where it differs:** it is applied to the ruled four-pole placement. It yields a law-free classification of how dynamics can use the primitive pairs. It finds that, under pole-neutral dynamics, the input/output distinction *is* a handedness, readable as "through global or through local".

**Why it could be a breakthrough:** it gives the theory's inert primitive pairs their first precise dynamical meaning, a short finite menu, without selecting a law. It also yields a sharp yes/no prediction for circulating agents.

**Self-score: 6/10.**

---

## L08-symmetry-c. The 45° fold: the one symmetry that exchanges the cone's interior with the room outside it

**Plain.**
- **The fold.** At exactly 45° there is one natural way to fold A's space across the reference surface: swap each place's depth below A with its distance from the central axis, and keep its direction.
- **What the fold does:**
  - it leaves every surface place where it is, and A too;
  - it turns departure into its negative, so a place d inside the surface goes to a place d beyond it;
  - it carries the central axis to the apex level, and the base disk to the cylinder wall;
  - it carries the cone's interior onto the room between the cone and Will's cylinder, and back.
- **Its domain is exactly Will's cylinder.** Inside A's slab, the fold is defined precisely on the cylinder, which in theory terms is the set of places with *departure ≤ height*.
- **Why 45°.** A reflection across the surface's line keeps the space's quarter-plane (depth ≥ 0, distance ≥ 0) only when the sides are at 45°.

The fold therefore gives three things at once:
- a candidate meaning for the 45° angles;
- a geometric reason for Will's "chosen cutoff" (G11/S45), without making the cylinder theory;
- a canonical way to set the interior and its residual (Will's newest item) against the exterior.

*This is distinct from lens 6's "mirror theorem" (L06-interior), which is about the self-duality pairing. The fold is a map of places, not a pairing.*

**Formal (s := 1 − h, the depth below A; r := distance from the axis; departure d = r − s):**

```
fold(h, θ, r) := (1 − r, θ, 1 − h)                 ADDED object: swap depth below A with distance from the axis; keep direction
fold defined within 0 ≤ h ≤ 1 ⇔ r ≤ 1               [fold_domain, PROVED]   the domain is Will's cylinder
r ≤ 1 ⇔ departure ≤ height                          [cylinder_iff_departure_le_height, PROVED]
fold ∘ fold = id                                    [fold_fold, PROVED]      folding twice changes nothing
departure(fold p) = −departure(p)                   [departure_fold, PROVED] inside by d ↔ beyond by d
fold p = p ⇔ departure(p) = 0                       [fold_eq_self_iff, PROVED] the fixed set is the surface, A included
r = 0 ⇒ height(fold p) = 1                          [fold_axis, PROVED]      the axis goes to the apex level
fold(cone ∩ cylinder) = closure of the room          DERIVED from departure_fold: interior ↔ room
reflection across r = k·s keeps {s ≥ 0, r ≥ 0} ⇔ k = 1   [reflMer_quadrant_iff, PROVED]   45° is forced
vol(fold E) = ∫_E (s / r) dvol                       DERIVED: the fold weighs places by depth below A over distance from the axis
    so vol(room) = 2·vol(cone) (Pappus: the room's cross-section sits farther from the axis)
μ_fold := dvol / r  (= ds dr dθ)                      ADDED candidate measure: unchanged by the fold
μ_fold(cone) = μ_fold(room) = π                       DERIVED: on this scale the interior and the room balance
ρ_in  := μ_fold(interior residual) / μ_fold(cone) ∈ [0,1]
ρ_out := μ_fold(residual ∩ cylinder) / μ_fold(room) ∈ [0,1]
                                                     ADDED: interior and exterior residuals on one scale
Fold correspondence (HYPOTHESIS, ADDED): residual ∩ cylinder = fold(interior residual)
    what is unfilled at depth δ inside shows as residual at departure δ outside
```

**What it adds:**
- A symmetry that exists only at 45° and that ties together the cone, its interior, the room and the cylinder.
- A fold-invariant scale on which Will's "interior with its residual vs the cone's total volume" can be compared with the gap without a new primitive.

**What it requires:** the approved geometry only. The interior accounting uses whatever interior residual Will's item finally defines.

**ADDED:**
- the fold as an object of the theory;
- μ_fold;
- ρ_in and ρ_out;
- the fold correspondence, which is a hypothesis.

**Rulings touched:**
- G10/S49: the open remark on the angles (a candidate meaning, not theory).
- G11/S45: the cylinder stays a candidate. This only gives it a reason.
- §2 / C05: "No additional modeled interior is required merely because the reference cone has an interior". The fold requires no interior model; it supplies a map *if* the interior is pursued.
- S13 and S49: fold images of expressions are interior *places*, not expressions; the apex is fixed.
- **Cost against A10 / S51.** The fold does not keep content rays: a horizontal ray at height h folds to a vertical segment at distance 1 − h. It is a map of places and must not be read as moving content.

**Open items served:** the meaning of the 45° angles; the interior and its residual; the normalization (the cylinder candidate's reason); the drawing rule (the cylinder as the fold-closed extent of A's slab).

**Theorem enabled (Lean, proved):**
- `reflMer_quadrant_iff (k) (hk : 0 < k) : (∀ q, 0 ≤ q.1 → 0 ≤ q.2 → 0 ≤ (reflMer k q).1 ∧ 0 ≤ (reflMer k q).2) ↔ k = 1`
- `departure_fold : (fold p hp).departure = −p.departure`
- `fold_eq_self_iff : fold p hp = p ↔ p.departure = 0`

**Falsifier (HY-L08c: departure is at most height).** If the fold's domain is the natural extent of A's space, persistent expressions satisfy departure ≤ height. Content near the material end then shows almost no departure.
- **Counts against it:** persistent expressions with departure greater than their height, in any system with a declared mapping of height and departure.
- **Not yet testable:** the fold correspondence. It needs an application that maps interior places, and none exists yet.

**Nearest prior work:**
- Reflection of the unit square across its diagonal, and Pappus's centroid theorem (elementary).
- Kelvin inversion in a sphere: it fixes the sphere pointwise and swaps inside and outside. This is the closest analogue.
- The exchange of time and space coordinates in 1+1 Minkowski geometry, which swaps timelike and spacelike.
- **Where it differs:**
  - inversion is conformal and swaps a bounded region with an unbounded one, whereas the fold is an isometry of the meridian plane that swaps the cone with the bounded room;
  - the fold is defined exactly on the cylinder;
  - in 2+1 dimensions it is nonlinear, because r = ‖x‖;
  - it exists as a quarter-plane symmetry only at 45°.
- I know of no source that ties these facts to an interior/exterior account.

**Why it could be a breakthrough:** it is the only candidate here that answers Will's 45° remark, his cylinder cutoff and his interior item *with one object*, and that object is forced by the geometry rather than chosen. The surface comes out as the exact fixed set of the fold, the only places where the interior and the exterior coincide.

**Self-score: 6.5/10.**

---

## L08-symmetry-d. The forced forms of direction-sensitive measures (the pole spectrum)

**Plain.** Ask what any measure of "where around the axis the residual sits" can look like, if it is to respect the theory's symmetry. Symmetry leaves almost no freedom.
- **A single number that does not change when the state is turned** can only be a weighted total of the residual over directions. The gap is such a total, so L3 sees nothing about direction.
- **An arrow in the horizontal plane that turns with the state** must be a fixed multiple of the residual's first angular moment, its *lean*. Its two components are global-minus-local and output-minus-input.
- **If the arrow must also treat input and output alike**, the multiple is a plain number.
- **The next mode** measures the global–local axis against the input–output axis.

These are the first measures in which the four poles appear, and their form is forced, not chosen.

**Formal:**

```
a(h, θ) := ∫ 1_residual(h, θ, r) · r dr          DERIVED: residual per unit height per radian at (h, θ)
gap = ∫₀¹ ∫₀^{2π} a(h, θ) dθ dh                  DERIVED: the gap is the total over all directions (Fourier mode 0)
Φ linear, Φ(a ∘ turn) = Φ(a) for all turns ⇒ Φ(a) = ∫ c(h) ∫ a(h,θ) dθ dh
    forced scalar form (Haar uniqueness): an invariant number sees only the total at each height
Ψ linear into the plane ≅ ℂ, Ψ(a ∘ rot_{−φ}) = e^{iφ} Ψ(a) ⇒ Ψ(a)(h) = c ∫ a(h,θ) e^{iθ} dθ, c ∈ ℂ
    forced vector form (Schur's lemma for SO(2))
Ψ also commutes with R_IO ⇒ c ∈ ℝ                 treating input and output alike removes the twist
Λ(h) := ∫ a(h,θ) (cos θ, sin θ) dθ                ADDED measure: lean = (global − local, output − input)
Q(h) := ∫ a(h,θ) (cos 2θ, sin 2θ) dθ              ADDED measure: (global–local axis minus input–output axis, diagonal contrast)
a ↦ a′ with ∫ a′ dθ = ∫ a dθ at every h ⇒ gap and L3 unchanged     DERIVED: L3 is exactly blind to modes ≥ 1
Four-pole sampled version: Ψ : ℝ⁴ → ℝ² commuting with the quarter-turn
    ⇒ Ψ(a) = α·(a_G − a_L, a_O − a_I) + β·J(a_G − a_L, a_O − a_I)   (J = quarter-turn); R_IO-covariant ⇒ β = 0
```

Note: cos θ and sin θ are orthogonal as functions. That does **not** make Λ's two components independent quantities (G29/S49: "a placement, not a claim of independence").

**What it adds:**
- The poles' first measurable quantities, with their form forced up to one constant.
- An exact statement of L3's direction-blindness.
- The instrument that candidate b's handedness and HY-L08b would be tested with.

**What it requires:** the approved geometry; the residual's angular density, which exists for any measurable state space (Fubini in cylindrical coordinates).

**ADDED:**
- Λ and Q as measures;
- linearity and covariance as the requirements on a measure.

**Rulings touched:**
- G29/S49 (the placement only);
- S16 and S17 (the primitive pairs);
- §4 (L3 unchanged: these sit beside it, never in it);
- S30 (no law links them to work).

No conflict.

**Open items served:** the input/output role; measurement; directional circulation (Λ turns with a circulating pattern).

**Theorem enabled (statable in Lean):** the four-pole version is elementary linear algebra. For a linear Ψ : (Fin 4 → ℝ) →ₗ ℝ² with Ψ ∘ shift = J ∘ Ψ and Ψ ∘ swapIO = conj ∘ Ψ, there exists α with Ψ a = α · (a 0 − a 2, a 1 − a 3). The continuous version follows by Fourier analysis on `AddCircle`.

**Falsifier (HY-L08d: mirror-blind dynamics give zero mean output−input lean).** If a system's dynamics are input/output mirror-symmetric and its attractor is unique, the long-run mean of Λ's output−input component is 0. This is Curie with time-averaging.
- **Counts against it:** a persistent non-zero mean output−input lean in a verified mirror-symmetric system with a unique attractor.

**Nearest prior work:**
- Multipole and Fourier decompositions under rotation groups; Schur's lemma; the Landau order-parameter expansion by symmetry (PW14).
- Circular statistics: the mean resultant vector is the m = 1 moment.
- **Where it differs:** it is applied to the residual's angular density against the ruled poles. It shows that L3 is exactly the mode-0 projection, and that any pole-sensitive measure is forced into this form.

**Why it could be a breakthrough:** modest alone. It mostly supplies the instrument for b and a, and the proof that the poles cannot enter a direction-blind measure.

**Self-score: 4.5/10.**

---

## How the four fit together
- **a** splits all motion into a part the readings see and a part they cannot see, the turning.
- **b** says how a law can use the poles at all; under pole-neutral laws, only as handedness.
- **d** gives the forced measures that would detect that use.
- **c** is the one extra symmetry that 45° provides beyond turning. It is not a symmetry of the readings but an exchange of interior and exterior, and it bears on Will's interior item.

The strongest combination for wave 2 is **a + b**: internal motion = turning, and the primitive pairs = its handedness. **c** stands alone as the 45° and interior candidate.
