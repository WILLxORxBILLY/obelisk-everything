# W1 / L03: Dynamics and attractors: candidate additions

**Wave 1 (diverge), lens 3. Every item here is PROPOSED or HYPOTHESIS. None is Obelisk's theory.** Will's standing rule applies: "Do not present your added laws as my theory." Every assumption no ruling supplies is marked **ADDED**. No driving law is selected (S27). Nothing computes or sets A (S41).

**Lean.** Every theorem marked "proved" is in `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L03Dynamics.lean` (namespace `Obelisk.Deep.L03`). The file checks with exit status 0, has no `sorry`, and each theorem prints only `propext`, `Classical.choice`, `Quot.sound`. Every ADDED condition is a hypothesis of the theorem that uses it. Nothing is an axiom.

| ID | Candidate | Kind | Lean | Self-score |
|---|---|---|---|---|
| L03-dynamics-a | The reference gap: what an agent adds to the gap, and what L3 reads in the long run | theorem + object | 3 theorems proved | 7.5 |
| L03-dynamics-b | Surface-anchored agents, and H1 read in full (approached and never reached) | property + theorem | 2 theorems proved | 7 |
| L03-dynamics-c | Return neutrality: L3 sums to zero over a closed loop only under a linear normalization, and only with a cutoff | property + theorem | 2 proved; the converse is a target | 7 |
| L03-dynamics-d | Ray rigidity: internal motion splits into radial motion and turnover, and circulation needs more than a half-turn | theorem | core proved | 6 |

**Shared setting for a, b and d (all ADDED unless marked R):**
- Moments: a linear order (S46, R). "Late" means the `atTop` filter of that order (ADDED: the run has a tail).
- `G`: a finite set of top-level agents whose clusters cover every content expressed in the run (ADDED: **full agency**). A remainder term for unclustered content can be added as one more index.
- `x_g(s)`: the agent's own expressions at moment s (ADDED, as in E1).
- `r_g`: the agent's reference state (S48, R).
- **Union-form drawing rule (ADDED, a candidate like the cylinder):** `S(σ) = cone ∪ ⋃_{g∈G} R_g(σ)`. Here `R_g(σ)` is built from g's own expressions in σ and nothing else. E3's shadow rule is one instance: `R_g = ⋃_{e∈g} conv(cone ∪ {place e})`. The hull rule is not one, because it is not local.
- **Volume displacement (ADDED; E2 candidate 3):** `δ_g(s) := vol(R_g(σ_s) Δ R_g(r_g))`. This is the distance in which "the pattern tends toward that state" is read.

---

## L03-dynamics-a. The reference gap

**Plain.**
- Put every agent at its reference state. The gap of that state is the **reference gap**.
- Under a union-form drawing rule, the actual gap differs from the reference gap by at most the sum of the agents' own displacements: how much volume each agent's region has gained or lost relative to its reference region.
- So the most an agent can add to the gap's departure from the reference gap is its own displacement.
- Agents tend toward their references, so the gap tends toward the reference gap. No driving law is needed for this, only the attractor property that S48 already states.
- Three consequences follow:
  1. Once the agents have settled at fixed references, every late window reads a raw change near zero.
  2. If the references move slowly (E8), late windows read the change in the reference gap, not the motion of the expressions.
  3. An agent pushed toward the surface reads negative L3 while it returns. The sign of L3 does not tell a disturbance from a return.

**Formal.**

```
Gref(s) := vol(cone ∪ ⋃_g R_g(r_g(s))) − π/3          the reference gap: the gap with every agent at its reference
                                                        (constant if references are fixed; r_g(s) allows E8)
δ_g(s)  := vol(R_g(σ_s) Δ R_g(r_g(s)))                 how far agent g's region sits from its reference region
(1)  |gap(σ_s) − Gref(s)| ≤ Σ_{g∈G} δ_g(s)             the gap's distance from the reference gap is at most the
                                                        sum of the agents' displacements          [proved]
(2)  ∀g, δ_g(s) → 0  (S48 attraction, read in δ)        each agent settles onto its reference
     ⇒  gap(σ_s) − Gref(s) → 0                          the gap settles onto the reference gap
(3)  Gref constant ⇒ ∀ε>0 ∃T ∀ t′ ≤ t, T ≤ t′ ⇒ |rawChange(t′,t)| < ε
                                                        late windows read almost no raw change   [proved]
(4)  in general ∀ε>0 ∃T ∀ t′ ≤ t, T ≤ t′ ⇒ |rawChange(t′,t) − (Gref(t′) − Gref(t))| < ε
                                                        late windows read the reference gap's own change [proved]
(5)  n continuous at 0 (ADDED) ⇒ late L3 → n(Gref(t′) − Gref(t)), and with L2 ≤ 1, |V| ≤ |L3|
                                                        the late reading is set by the references, not the expressions
(6)  R_g monotone in departure (E3 P2, ADDED) ∧ r_g off the surface ∧ x_g pushed inward then returning
     ⇒ rawChange < 0 on the return window               a return toward a reference off the surface reads negative L3
```

**What it adds.**
- The first theorem that links S48's agents to the gap and to L3 with no driving law selected.
- It answers "what does an agent contribute to the gap?": at most its own volume displacement, in the sense of the bound (1).
- It splits every reading into two parts:
  - a **relaxation** part, the agents settling, which fades;
  - a **reference-motion** part, the references themselves moving, which remains.
- A sustained non-zero L3 then becomes a diagnostic. It signals at least one of:
  - unclustered content;
  - a moving reference (E8);
  - a cycle (Q1);
  - repeated disturbance;
  - a non-local drawing rule.
- A side finding about A11. A11 admits normalizations that are discontinuous at 0. For example, `n(x) = (x/(1+|x|) + sign x)/2` is strictly increasing, has `n(0) = 0`, and stays in [−1, 1], yet any positive change, however small, reads L3 > 1/2. So any "small change, small reading" result needs **continuity of n at 0 (ADDED)**. Will's cylinder candidate has it.

**What it requires.**
- A union-form drawing rule (ADDED candidate; §12 stays open).
- Volume displacement as the distance for attraction (ADDED; E2).
- Full agency over a finite set of top-level agents (ADDED).
- The run stays inside the agents' basins, i.e. the agents persist (S47 calls persistence empirical, so this is ADDED per run).
- For the L3 form (5): n continuous at 0 (ADDED).

**ADDED assumptions:**
- the union-form drawing rule;
- δ_g as the attraction distance;
- full agency;
- persistence of the agents inside their basins over the run;
- n continuous at 0;
- a run with a tail;
- for (6), monotonicity of R_g in departure.

**Rulings touched:**
- S48: used as is. Attraction is read in a chosen distance, with no wording change.
- §12 / G08 / S50: the drawing rule stays a candidate.
- S27: no law is selected. Only S48's own attraction is used.
- S45 / A11: continuity at 0 is added, not ruled. It is a question for Will, not a conflict.
- S47: agent persistence stays empirical, and the theorem is conditional on it.
- S48 "L2 is never computed from agents": untouched. Only the gap is decomposed.

**Open items served:**
- governing dynamics (structure with no law);
- internal motion;
- the drawing rule (it gives a criterion: locality);
- measurement (what late readings measure);
- Q1 / E8.

**Enabled theorem (proved, Lean):**
- `gap_dev_le_sum_agents`: if `S₁ = cone ∪ ⋃_{i∈s} A i` and `S₂ = cone ∪ ⋃_{i∈s} B i`, and each `vol(A i Δ B i) < ∞`, then `|gap S₁ − gap S₂| ≤ Σ_{i∈s} vol(A i Δ B i)`.
- `late_windows_small`: `Tendsto gap atTop (𝓝 G)` gives, for every ε > 0, a T such that every window with T ≤ t′ ≤ t has `|gap t′ − gap t| < ε`.
- `late_windows_track`: the same with a moving `Gref`.

**Falsifier.**
- *Observation:* fix A. Take a system with independently identified agents, i.e. attractors established by perturb-and-return tests, and a declared union-form drawing rule. Every agent's displacement δ_g decays, yet L3 on equal late windows stays bounded away from 0.
- *What it would show:* given theorem (1), either the drawing rule is not local for that system, or content outside the identified agents is moving the gap.
- *Kind of system:*
  - physical relaxation of several coupled elements (a settling granular packing, a lattice relaxing after strain);
  - multi-variable regulated networks after a pulse (ecological communities after a removal experiment, regulatory networks in cells);
  - chemical networks approaching a steady state.

**Nearest prior work:**
- Lyapunov functions and LaSalle's invariance principle (PW13, PW18);
- Tikhonov singular perturbation and adiabatic tracking of a slow manifold;
- small-gain and sum bounds in input-to-state stability ("input" in the source's own word);
- the Fréchet–Nikodym symmetric-difference metric (PW11).

*Where it differs:*
- Here there is no vector field, and the bound holds for every dynamics.
- The tracked quantity is a residual volume read between two records, not a function on a phase space.
- The deviation is attributed to agents through a set identity: a union's symmetric difference lies inside the union of the symmetric differences.
- Tracking (4) follows from S48's attraction alone, with no separation of timescales assumed.

**Why it could be a breakthrough.**
- It says what V measures over long windows. Once the agents have settled, a reading is a reading of their **references**: the states they tend toward. It is not a reading of where their expressions happen to be.
- Long-run positive V then means the references moved toward the surface. A transient means relaxation.
- This gives the theory a dynamical content without a dynamics. It also makes "governing dynamics" separable into:
  - relaxation, which the agent definition already fixes in kind;
  - reference motion, the genuinely open part.

**Self-score: 7.5.**

---

## L03-dynamics-b. Surface-anchored agents, and H1 read in full

**Plain.**
- Call an agent **surface-anchored** when every expression of its reference state sits on the surface (zero departure).
- Will's H1 says "the surface is an asymptotic limit". As encoded today ("the gap is never zero"), H1 also holds for a system that stays far from the surface forever. The encoding keeps "never reached" and loses "approached".
- Proposed full reading, **H1-full**: the gap is never zero, and in every tail of the run it comes below every positive bound.
- Theorem: under a union-form drawing rule, H1-full forces every settling agent's reference to lie on the surface. An agent whose reference sits off the surface puts a positive floor under the gap.
- So the long-run gap has exactly three behaviours, fixed by the references:
  1. **floor**: some reference sits off the surface; the gap tends to Gref > 0;
  2. **asymptotic**: every reference lies on the surface, and none is reached; this is H1 in full;
  3. **arrival**: every reference lies on the surface, and it is reached in finite time; H1 fails. By E4 this needs a rate law that changes infinitely sharply at zero, or a jump.
- A second result: an agent's own residual is a Lyapunov-type measure, zero exactly at its reference and positive elsewhere, **if and only if** the agent is surface-anchored. This answers when the gap "behaves like a Lyapunov-type quantity".

**Formal.**

```
SurfaceAnchored(g) :⟺ ∀ e ∈ x_g(r_g), departure(place e) = 0      the reference sits on the surface (not the apex: S49)
res_g(σ) := vol(R_g(σ) \ cone)                                    agent g's own residual
P3_g (ADDED; E3 P3 for the shadow rule): res_g(σ) = 0 ⟺ every expression of g in σ has departure 0
A10 (R): for a fixed set of expressed contents, "all departures 0" is exactly one configuration
(i)   SurfaceAnchored(g) ⟺ res_g(r_g) = 0                        anchoring is a zero reference residual
(ii)  SurfaceAnchored(g) ⇒ res_g(σ) > 0 for every σ ≠ r_g with the same expressed contents
                                                                   positive away from the reference
      ¬SurfaceAnchored(g) ⇒ res_g is not least at r_g              the residual then points away from the reference
(iii) gap(σ) ≥ res_g(σ) for every g (union form); |res_g(σ_s) − res_g(r_g)| ≤ δ_g(s)
                                                                   each agent's residual is a lower bound for the gap,
                                                                   within its displacement of its reference value
H1Full(gap) :⟺ (∀s, 0 < gap s) ∧ ∀ε>0 ∀T ∃s ≥ T, gap s < ε       never zero, and approached in every tail
(iv)  H1Full ∧ (iii) ∧ δ_g → 0  ⇒  res_g(r_g) = 0  ⇒ (with P3_g) SurfaceAnchored(g)
                                                                   H1 in full forces every settling agent onto the surface
                                                                   [proved: refResidual_eq_zero_of_H1Full]
(v)   Trichotomy: floor (∃g ¬anchored) | asymptotic (all anchored, gap > 0 always) | arrival (all anchored, gap hits 0)
```

**What it adds.**
- A precise property, surface anchoring, defined geometrically from existing primitives.
- An exact answer to when the gap is Lyapunov-type: for surface-anchored agents only.
- A sharper reading of Will's own H1 words that separates "approached" from "never reached".
- A classification of long-run gap behaviour by where the references sit. H1's "limit" half becomes a statement about agents, and its "never reached" half a statement about rate laws (E4).

**What it requires:**
- the union-form drawing rule;
- P3_g;
- volume displacement;
- agent persistence;
- A10 (ruled).

**ADDED assumptions:**
- the union-form drawing rule;
- P3_g;
- δ_g as the attraction distance;
- H1-full as a reading of H1;
- agents persist and settle in the run.

**Rulings touched:**
- G25 / S50: H1-full is a *proposed stronger encoding of Will's own words*. It needs his yes, and H1 stays a hypothesis.
- S49: anchoring on the surface puts nothing at the apex.
- A13: departure 0 is allowed.
- S48: used as is.

**Open items served:**
- H1;
- governing dynamics (the long-run classification needs no law);
- the drawing rule (P3 as a criterion);
- internal motion.

**Enabled theorem (proved, Lean):**
- `refResidual_le_zero_of_approach (gap res δ : M → ℝ) (c : ℝ) (hge : ∀ s, res s ≤ gap s) (hdev : ∀ s, |res s − c| ≤ δ s) (hδ : Tendsto δ atTop (𝓝 0)) (happ : ∀ ε > 0, ∀ T, ∃ s ≥ T, gap s < ε) : c ≤ 0`.
- `refResidual_eq_zero_of_H1Full`: the same, concluding `c = 0` from H1Full and `0 ≤ c`.

**Falsifier.**
- *Observation:* a system's declared gap tends to zero while an independently identified agent's reference has positive departure for some content.
- *What it would show:* given the theorem, the declared drawing rule is not union-form, or P3 fails for it, or the agent is misidentified.
- *Empirical hypothesis HY-b:* systems whose gaps approach zero are exactly those whose agents are all surface-anchored.
- *Kind of system:*
  - construction toward a specified target form (template-guided assembly, where the target is the reference);
  - crystal growth toward a lattice;
  - error-correcting decoding converging to a codeword.

**Nearest prior work:**
- Persistence and permanence theory in population dynamics (Hofbauer & Sigmund; Hutson): uniform persistence (liminf > 0) against extinction (approach to the boundary).
- Finite-time extinction needs a non-Lipschitz rate (Bhat & Bernstein, PW25).
- Lyapunov positive-definiteness (PW13).

*Where it differs:*
- The boundary here is the reference surface. The coordinates are departures, fixed in direction by A10.
- The classification is driven by the agents' references (S48 attractors), not by a given vector field.
- The quantity is a residual volume.
- "Floor" is attributed to an identifiable off-surface reference.

**Why it could be a breakthrough.**
- It repairs a quiet loss in the current H1 encoding.
- It turns "the gap behaves like a Lyapunov-type quantity" from an analogy (PW13) into a theorem with an exact condition.
- It ties Will's one standing hypothesis to the agent primitive. "The surface is an asymptotic limit" becomes: every agent is anchored on the surface, and none arrives.

**Self-score: 7.**

---

## L03-dynamics-c. Return neutrality

**Plain.**
- When the gap leaves a value and comes back to it, the raw changes over the chained windows in between add to zero. This happens every period if an agent's reference is a cycle (Q1).
- Should their L3 readings also add to zero? Call that **return neutrality**.
- Results:
  1. No normalization meeting A11 is return-neutral for every real change (proved). Additivity plus the bound |n| ≤ 1 contradicts strict increase.
  2. On a bounded range of changes [−R, R], the linear normalizations n(x) = x/K with K ≥ R are return-neutral (proved). The converse also holds: return neutrality on [−R, R] forces n(x) = x/K there (a local Cauchy equation plus monotonicity; target theorem).
  3. Will's cylinder candidate x/(2π/3) is exactly the return-neutral normalization whose scale is the cylinder's room. It reaches ±1 at the largest change possible inside the cylinder.
- So "the cylinder is a chosen cutoff" is not a matter of taste. **Any** return-neutral reading must choose some cutoff, and inside the cutoff its form is fixed up to one scale.

**Formal.**

```
ReturnNeutral n      :⟺ ∀ x₁…x_k, Σ x_i = 0 ⇒ Σ n(x_i) = 0        L3 adds to zero whenever raw change does
ReturnNeutralOn R n  :⟺ the same, for |x_i| ≤ R                     the same, on changes within a cutoff R
(c1) ∀ n meeting A11, ¬ ReturnNeutral n                            impossible without a cutoff      [proved]
(c2) (∀|x| ≤ K, n x = x/K) ∧ R ≤ K ⇒ ReturnNeutralOn R n           linear forms are neutral within their range [proved]
(c3) ReturnNeutralOn R n ⇒ ∃ K ≥ R, ∀|x| ≤ R, n x = x/K            neutrality forces the linear form [target]
(c4) every gap change between state spaces inside the cylinder has |x| ≤ 2π/3 (change_within_room, proved earlier);
     ReturnNeutralOn (2π/3) n ∧ n(2π/3) = 1 (ADDED: saturation) ⇒ n = cylinderNorm on [−2π/3, 2π/3]
                                                                   the cylinder candidate is the saturated neutral form
```

**What it adds.**
- A *property* of readings that cuts the normalization family down to one parameter, the scale K, and proves that a cutoff is necessary.
- It reconciles CANON's observation "rawChange is additive across chained windows but L3 is not": they agree exactly when n is linear within a cutoff.
- It makes cycles (Q1, HY4) read net zero per period. Without it, a pure cycle can show a spurious net L3 under a curved n (e.g. tanh).

**What it requires:**
- return neutrality as a candidate property;
- a cutoff range R;
- for (c4), saturation n(R) = 1.

**ADDED assumptions:**
- return neutrality;
- the range R;
- saturation.

**Rulings touched:**
- S45 / G11 "No formula is selected": nothing is selected here. If Will adopted return neutrality, it would fix the form up to a scale, which would narrow S45. That needs his yes.
- S20 / A11: used as is.
- S42: windows chained inside one invocation.
- Q1 / E1: the motivating case.

**Open items served:**
- the normalization formula;
- cycles and internal motion (Q1);
- windows and gluing;
- the meaning of Will's cylinder cutoff.

**Enabled theorem:**
- `not_returnNeutral (n : Normalization) : ¬ ReturnNeutral n` (proved).
- `linear_returnNeutralOn` (proved).
- Target: `ReturnNeutralOn R n → ∃ K, R ≤ K ∧ ∀ x, |x| ≤ R → n.toFun x = x / K`.

**Falsifier.**
- *Testable consequence HY-c:* under the cylinder candidate, the L3 values over the chained windows of one period of a cycling agent sum to zero, within the record's resolution, whatever the window cuts. Under a curved normalization (tanh-type), the sum varies with where the cuts fall.
- *Observation that counts against the cutoff's adequacy:* raw changes larger than 2π/3, i.e. state spaces leaving the cylinder, in a system whose readings are meant to be return-neutral.
- *Kind of system:*
  - chemical oscillators in an open flow reactor;
  - daily or seasonal cycles measured against a fixed reference;
  - any limit-cycle system whose declared gap returns each period.

**Nearest prior work:**
- Cauchy's functional equation, where monotone solutions are linear (Cauchy; Darboux);
- state functions and exact differentials (∮ dU = 0);
- Kolmogorov's cycle criterion for reversibility;
- Fisher's circularity test for index numbers.

*Where it differs:* those settings impose no bounded range. Here boundedness ([−1, 1], S20) plus strict increase makes global neutrality impossible and forces a cutoff. That is a new consequence, specific to a bounded signed reading of a set distance.

**Why it could be a breakthrough.**
- It is the first principled route into the normalization open item that selects nothing, but shows which choices a natural property allows.
- It explains Will's own remark that the cylinder is "a chosen cutoff": a cutoff is forced, and the cylinder is its saturated form.

**Self-score: 7.**

---

## L03-dynamics-d. Ray rigidity, turnover and circulation

**Plain.**
- Content fixes its ray (A10 / S51). So an expression of a given content can move only in and out along its ray, never around the axis.
- An agent's motion therefore has exactly two kinds:
  - **radial**: departures change;
  - **turnover**: which of its contents are expressed changes.
- "Directional circulation" (S34) cannot be one expression travelling around the axis.
- With no turnover, an agent's aggregate direction (any positive mix of its contents' directions) can circle the axis only if its contents' directions do not fit inside any half-turn. That needs at least three contents spread over more than 180°.
- Otherwise circulation needs turnover.

**Formal.**

```
A10 (R): expresses e = c ⇒ (height, direction)(place e) = ray c       content fixes the ray; only departure varies
Radial(g, W)   :⟺ the set of contents of g expressed is the same at every moment of W     no turnover
v_g(s) := Σ_{e ∈ x_g(s)} w_e(s) · u(direction(place e)),  w_e(s) > 0  (ADDED weights)
                                                                       the agent's aggregate direction as a positive mix
(d1) Radial(g, W) ∧ ∃a, ∀c expressed, ⟨a, u(ray c)⟩ > 0 ⇒ ∀s ∈ W, ⟨a, v_g(s)⟩ > 0
                                                                       all directions within an open half-turn ⇒ the mix
                                                                       never crosses the line: winding 0  [core proved]
(d2) Radial(g, W) ∧ Circulates(g, W) ⇒ the expressed contents' unit directions positively span the plane
                                                                       circulation without turnover needs a spread beyond a
                                                                       half-turn, so ≥ 3 contents          [target]
(d3) Radial(g, W) ⇒ the gap changes over W only through departures     radial motion alone moves the gap when contents are fixed
```

**What it adds.**
- A geometric split of internal motion into radial motion and turnover, derived from a ruled axiom (A10) with no law.
- A necessary condition for directional circulation, which makes E6 precise and avoids its undefined-direction case.
- A role for the opposed poles (0°/180°, 90°/270°). Circulation without turnover must straddle a pair of opposite poles in both directions of the plane.

**What it requires:**
- aggregate direction weights (ADDED);
- E1 / Q1 for "cycle";
- A10 (ruled).

**ADDED assumptions:**
- positive weights w_e;
- the aggregate direction as a weighted vector sum;
- Circulates := non-zero winding of v_g over a cycle (E6).

**Rulings touched:**
- S51 / A10: used as is.
- S34: the internal-motion statement gets a precise form.
- S49: direction as a true scale and the pole placement.
- E6: refined.

**Open items served:**
- internal motion;
- directional circulation;
- endogenous cycles;
- the meaning of the poles' placement.

**Enabled theorem:**
- `mix_stays_in_halfplane` (proved): for a finite nonempty `s`, unit directions `u i` with `0 < ⟪a, u i⟫` and weights `0 < w i`, we get `0 < ⟪a, Σ w i • u i⟫`.
- Target (d2): with winding number defined, non-zero winding forces `0 ∈ interior (convexHull (u '' s))`.

**Falsifier.**
- *Observation:* an identified agent circulates (non-zero winding of its aggregate direction) over a stretch in which its expressed contents do not change, and their directions all fit within a half-turn.
- *What it would show:* that application's content-to-ray mapping violates A10, i.e. the content identification is wrong.
- *Kind of system:* systems with rotating activity patterns among a fixed set of components:
  - rotating waves among coupled oscillator populations;
  - spiral waves in excitable chemical media;
  - successional cycles in ecological communities.

**Nearest prior work:**
- positive spanning sets (Davis 1954);
- Gordan's theorem of alternatives;
- winding number and degree theory;
- amplitude–phase decomposition;
- the Kuramoto mean phase (PW14).

*Where it differs:* in those settings each unit's phase moves. Here each content's angle is frozen by A10, and only weights and presence vary. Circulation becomes a property of the angular span of the content set.

**Why it could be a breakthrough.** It turns a "strong unproved implication" (S34) into a precise dichotomy, radial against turnover, with a checkable necessary condition. It is drawn entirely from an existing ruling.

**Self-score: 6.**
