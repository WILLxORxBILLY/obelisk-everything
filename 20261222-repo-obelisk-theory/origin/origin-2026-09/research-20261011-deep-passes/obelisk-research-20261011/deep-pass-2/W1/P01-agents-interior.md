# W1 / P01 — Agents meet the interior

**Status: PROPOSED research and HYPOTHESIS only. Nothing here is Obelisk's theory** (CANON §0 rule 1). Every assumption no ruling supplies is marked **ADDED**. No driving law, drawing rule, normalization, distance or measurement method is selected (S27, §12, S45). Nothing computes or sets A (S41). L2 is untouched (S44, S48). ι is never a reading and never enters L3, V or the State Law (§3b limits).

Lens: an agent (S48) is a cluster of content whose expressions form a pattern with a reference state as an attractor. The interior residual obeys the ruled two-routes law (§3b). What does the attractor imply for the interior, with no driving law selected?

Candidates:
- **P01-agents-interior-a. The restoring sign law** (surface agents and offset agents). The deepest of the three.
- **P01-agents-interior-b. The separation law** (when agents' interior residuals add, in closed form, and when they mask each other).
- **P01-agents-interior-c. The breathing band** (cycling agents; conditional on Q1).

Notation used throughout (all from §3b or the Lean names in `Obelisk.Deep.Breakthrough`):

| Symbol | Meaning (plain) | Basis |
|---|---|---|
| ⟨⟨q,p⟩⟩ = ⟨x_q,x_p⟩ + (1−h_q)(1−h_p) | the pairing measured from A | §3b (RULED) |
| I(X) = {q ∈ cone : ∀p ∈ X, ⟨⟨q,p⟩⟩ ≥ 0} | the dual interior of a set of places X (`exprInterior`) | §3b (RULED) |
| carve(X) = cone \ I(X), irv(X) = vol(carve(X)) | the interior residual of X (`irv`) | §3b (RULED) |
| τ(p) = axisDist(p)/(1 − h(p)) ≥ 1 (τ = ∞ at h = 1) | the slope of p seen from A; τ = 1 exactly on the surface; τ − 1 = departure/(1−h) | derived from D2; S49 |
| G ⊆ Content, x_G(s) = {e ∈ config(s) : expresses e ∈ G} | an agent's own expressions at moment s | S48; E1's x_g (ADDED name) |
| irv_G(s) = irv(placesOf P (x_G(s))) | the agent's own interior residual | ADDED name |

---

## P01-agents-interior-a. The restoring sign law: where an agent rests decides how it must return

### Plain statement
Take an agent and look only at its own expressions. At its reference state they carve some amount of the interior: call it the agent's **reference carve** κ_G. If every reference expression sits on the surface, κ_G = 0 and the agent is a **surface agent**. If some reference expression sits beyond the surface, κ_G > 0 and it is an **offset agent**.

- A surface agent's reference carve is the least its carve can ever be. So any disturbance can only raise its carve, and every return to the reference must contain an inward move or a ceasing of the agent's **own** content. A surface agent never needs growth to return.
- An offset agent can be disturbed **toward** the surface, so that it carves less than at rest. Then its return **must** contain an outward move or an appearance of its own content. Its restoring motion grows the interior residual.

So the sign of restoring motion is fixed by where the reference lies, for any driving law. Restoring growth is the signature of an agent that rests beyond the surface; a surface agent's restoration is shrink only.

### Formal statement (theory terms; plain gloss on every line)

```
P : Placement Ct Ex                         content fixes the ray at every moment (A10, ruled across moments §3b)
G ⊆ Ct                                      an agent's cluster (S48)
R ⊆ Ex, every e ∈ R expresses content in G  the agent's reference state, as a set of expressions (S48; ADDED: the reference is a configuration of G's own expressions)
κ_G := irv(placesOf P R)                    the reference carve: the interior residual of the reference (ADDED name; RULED irv)
Surface(G) :⟺ ∀ e ∈ R, departure(place e) = 0    every reference expression is on the surface
Offset(G)  :⟺ ¬ Surface(G)                 some reference expression lies beyond the surface
Surface(G) ⟺ κ_G = 0                        ruled `irv_eq_zero_iff`: zero interior residual iff every departure is 0
Returns(S₀, S₁, R) :⟺ OuterLE P S₁ R ∧ OuterLE P R S₁
                                            at the end record, each content's outermost departure equals the reference's
                                            (ADDED: "returned" read through outermost departures; inner expressions do not matter, ruled `exprInterior_outermost`)
(a1) Returns(S₀,S₁,R) ∧ irv(S₀) < κ_G  ⟹  GrowthEvent P S₀ S₁
                                            disturbed below the reference carve: the return contains an appearance or an outward move
(a2) Returns(S₀,S₁,R) ∧ κ_G < irv(S₀)  ⟹  ShrinkEvent P S₀ S₁
                                            disturbed above it: the return contains a ceasing or an inward move
(a3) Surface(G) ⟹ ∀ S, κ_G ≤ irv(S)        a surface agent's reference is the minimum of its carve
(a4) Surface(G) ∧ Returns(S₀,S₁,R) ∧ 0 < irv(S₀) ⟹ ShrinkEvent P S₀ S₁ ∧ irv(S₁) = 0
                                            a surface agent with any carve returns only through shrink
(a5) Offset(G) ⟹ ∃ S (a disturbed state of G's contents) with irv(S) < κ_G
                                            an offset agent can always be pushed to carve less (move one off-surface expression to the surface)
Asymptotic form (ADDED): for continuous moments, "returns" as a limit; a1/a2 then hold for some window
(t₀, t₁] provided irv is continuous in each content's outermost departure (a lemma to prove; see Requires).
```

Because the events are of G's own content (all expressions in S₀, S₁, R express content in G), the law is about the agent, not about the system. Under the conditional dominance-respecting drawing rules of §3b (hull or shadow, which stay candidates), the same two implications hold for the agent's drawn gap, since the gap obeys the same two routes there.

### What it adds
- The first law in Obelisk that ties S48's attractor to anything measurable in the geometry, with no driving law: the **kind** of event a return requires (appearance/outward vs ceasing/inward) is forced by where the reference lies.
- A two-way classification of agents by the ruled interior: surface agents (reference at full compatibility, S51) and offset agents (reference at partial compatibility). It uses compatibility's ruled order only (A12), no formula.
- An asymmetry that comes from A13 (departure ≥ 0, the surface is a floor): a surface agent cannot overshoot its reference in departure, so it cannot be disturbed "inward". An offset agent can be disturbed on both sides.
- A drawing-free test of an unrecorded object: references are not in records, but the sign of restoring windows reveals whether the reference is on the surface.

### What it requires
- Ruled: A10 across moments; the dual interior, ray dominance, `exprInterior_outermost`, `irv_eq_zero_iff`, the two-routes law (§3b); S48 (agent, reference, return when disturbed); A13.
- For the asymptotic form: continuity of irv in finitely many places (provable: each single carve is open with a planar boundary of measure zero, so dominated convergence applies) and a distance under which convergence of the agent's pattern implies convergence of each content's outermost departure.

### ADDED assumptions
1. ADDED: an agent's reference is a configuration of its own content's expressions (S48 says "reference state"; reading it as a set of places is ADDED).
2. ADDED: "returned" is read through outermost departures per content (`OuterLE` both ways), or, in the asymptotic form, through an unselected distance (E2) that controls each content's outermost departure.
3. ADDED: content identity across records (shared `Placement`), as in pass 1.
4. ADDED (asymptotic form only): continuity of irv along convergent departures (a theorem to prove, not an axiom).
5. ADDED names: reference carve κ_G, surface agent, offset agent, restoring growth.

### Rulings touched or conflicted
- Uses S48, A10, A12, A13, §3b; conflicts with none. Does not change S48's wording.
- Does not compute L2 from agents (S48) and does not touch the State Law (S42). ι stays out of readings (§3b).
- Does not answer Q1 (single reference only here; c treats cycles conditionally).

### Open items served
- **The interior and its residual:** the first agent-level law of the ruled interior.
- **Governing dynamics:** a necessary condition every driving law must satisfy, whatever it is: a law with an offset attractor must produce own-content appearance or outward motion after an inward disturbance.
- **Internal motion:** names a class of endogenous motion (restoring growth) and says when it must occur.
- **Measurement:** a sign test for whether an agent's reference lies on the surface.

### Theorem it enables (Lean-ready)

```lean
-- namespace Obelisk.Deep.Breakthrough; Ct Ex : Type*
theorem restoring_growth (P : Placement Ct Ex) (R S₀ S₁ : Set Ex)
    (hret₁ : OuterLE P S₁ R) (hret₂ : OuterLE P R S₁)
    (hlow : irv (placesOf P S₀) < irv (placesOf P R)) :
    GrowthEvent P S₀ S₁

theorem surface_return_is_shrink (P : Placement Ct Ex) (R S₀ S₁ : Set Ex)
    (hR : ∀ e ∈ R, (P.place e).departure = 0)
    (hret₁ : OuterLE P S₁ R) (hret₂ : OuterLE P R S₁)
    (hpos : 0 < irv (placesOf P S₀)) :
    ShrinkEvent P S₀ S₁ ∧ irv (placesOf P S₁) = 0
```
Proof route: `exprInterior_eq_of_outerLE` gives I(S₁) = I(R), so irv S₁ = κ_G; then `interior_growth_routes` (resp. `interior_two_routes`); for the surface case `irv_eq_zero_iff`. The asymptotic version needs the continuity lemma `irv_continuous_of_departures` (to prove).

### Falsifier (observation and kind of system)
HYPOTHESIS HY-a: under a declared mapping, an agent whose reference is mapped onto the surface never restores through net interior growth; an agent mapped off the surface, pushed toward the surface, restores through appearance or outward motion of its own content.
- Falsifier: in a system with an independently established attractor (a damped mechanical oscillator, a regulated temperature or concentration with a set point, a gene-expression level with a homeostatic set point, a population at carrying capacity), a disturbance toward the surface followed by a full return during which **none** of the agent's own contents moved outward or appeared. Given the theorem, this can only happen if the mapping violates A10 (a content's ray moved), the return was not to the same reference, or the agent was misidentified. So the falsifier tests the joint claim "this mapping + this agent identification is admissible".
- Diagnostic use: a restoring window with net interior growth refutes "this agent's reference is on the surface" under that mapping.

### Nearest prior work (no search in this wave)
- Le Chatelier's principle and Lenz's law: a displaced equilibrium responds against the displacement. They need a specific dynamics or free energy and say nothing about a boundary floor.
- Lyapunov stability; attractors on the boundary of a constrained region (projected dynamical systems; equilibria on the boundary of a simplex in replicator dynamics); one-sided convergence.
- Set-point regulation in physiology (homeostasis, allostasis; PRIOR-WORK PW20).
- Pass 1 C10 (the gap settles on the reference gap); C06 (two-routes law, ruled).

Where it differs: no dynamics, energy or Lyapunov function is assumed; the sign of the forced event comes from the ruled geometry (ray dominance of the dual interior) plus the attractor definition; and the surface/offset asymmetry comes from A13's floor, which no prior principle has. C10 says where the gap ends up; this says what kind of event the return must contain, per agent, drawing-free.

### Why it could be a breakthrough
S48's "reference state as an attractor" had no geometric consequence until now. This gives one that holds under every driving law, is drawing-free, splits agents into two kinds by a ruled quantity, and turns an unrecorded object (the reference) into something a window's events can test. It is also the first place where full compatibility (the surface) acquires a dynamical meaning: it is the only kind of rest that is never defended by growth.

### Why it is not known mathematics relabelled
The proof is short (monotonicity plus the ruled two-routes law), and we say so. The content is not a known theorem: no prior principle predicts that restoring motion has a fixed event type determined by whether the rest point lies on a reference surface of a dual-cone geometry, and none has the floor asymmetry. The mathematics is elementary; the law is new to the theory and to the cited prior work.

### Self-score: 6.5 / 10

---

## P01-agents-interior-b. The separation law: when agents' interior residuals add, exactly, and when they mask

### Plain statement
Each expression carves the interior on the **far side** of the axis from its own direction. The carved part is a cone from A over a circular segment of each level's disk. Its angular half-width is β = arccos(1/τ), where τ is the expression's slope seen from A. So:

- Two expressions carve overlapping parts **only if** their directions are less than β₁ + β₂ apart. Expressions on opposite poles never overlap.
- An agent's carve lies inside the union of the half-cones opposite its directions. Agents whose direction bands are separated by more than their carve half-widths carve disjoint parts, so **their interior residuals add exactly**, and the total has a closed form: a sum of one circular-segment term per content.
- Near the surface each term is a **3/2-power law** of relative departure: (4√2/9)·(departure/(1−h))^{3/2}, and the half-widths shrink like √(2·departure/(1−h)). So near the surface, agents in different directions compose additively.
- On a shared direction, only the steepest slope from A counts, across contents and across agents: an agent whose expressions all lie on directions where another agent is steeper is fully **masked**. Its motions there change nothing in the interior.
- Nesting: a contained agent's carve lies inside its container's carve.

### Formal statement (gloss on every line)

```
For p a place with h(p) < 1 and departure(p) ≥ 0:
  τ(p) := axisDist(p) / (1 − h(p)) ≥ 1            slope of p seen from A (derived; τ = 1 on the surface)
  d(p) := 1/τ(p) ∈ (0,1]                           chord distance in the unit-disk picture (derived)
  û(p) := unit vector of p's direction (dirVec)    p's direction (G29/S49)
(b1) carve({p}) = {q ∈ cone : x_q · (−û(p)) > (1 − h_q) · d(p)}
                                                   each level's disk of radius 1−h_q loses the segment beyond a chord at
                                                   distance (1−h_q)·d(p), on the side opposite p's direction
(b2) q ∈ carve({p}) ⟹ ⟨x_q, x_p⟩ < 0;  the axis {x_q = 0} is never carved
                                                   contralateral carving; A's axis always lies in the interior
(b3) vol carve({p}) = (1/3)·Seg(d(p)),  Seg(d) := arccos d − d·√(1 − d²)
                                                   the single-expression law (Seg ≤ π/2 gives the ruled ι ≤ ½)
(b4) vol(carve{p} ∩ carve{p'}) > 0  ⟺  ∠(û(p), û(p')) < arccos d(p) + arccos d(p')
                                                   two carves overlap iff the directions are closer than the sum of half-widths
(b5) Separated(X) :⟺ pairwise ∠(û p, û p') ≥ arccos d(p) + arccos d(p') for p ≠ p' in X on distinct directions
     Separated(X) ⟹ irv(X) = (1/3) Σ_{θ} Seg(d*(θ)),  d*(θ) := min over p ∈ X on direction θ of d(p)
                                                   closed form: one term per occupied direction, steepest slope only
(b6) Agents G, H with direction bands B_G, B_H; if every pair across the bands is separated, irv(X_G ∪ X_H) = irv(X_G) + irv(X_H)
                                                   separated agents add exactly; antipodal single-direction agents always add
(b7) Near the surface: departure δ ≪ 1 − h ⟹ (1/3)Seg(d) = (4√2/9)(δ/(1−h))^{3/2}·(1 + O(δ/(1−h))), arccos d = √(2δ/(1−h))·(1+O(δ/(1−h)))
                                                   the 3/2-power law; half-widths vanish like a square root
(b8) Masked(G | H) :⟺ carve(X_G) ⊆ carve(X_H);  Masked ⟹ irv(X_G ∪ X_H) = irv(X_H)
                                                   a masked agent's motions within the mask change no interior residual
(b9) G ⊆ H (nesting, S48) ⟹ carve(X_G) ⊆ carve(X_H)
                                                   a contained agent carves within its container (ruled anti-monotonicity of I)
```

### What it adds
- The first **exact formula** for the interior residual of many expressions (pass 1 had only bounds, a single-expression segment law and a sum bound). It holds on an explicit, checkable regime (separation), which includes every state close enough to the surface with distinct directions.
- A composition law for agents in the interior: agents on separated direction bands are independent; agents on opposite poles always are. This is the interior counterpart of "agents are where an application may break things down" (S48), without touching L2.
- A strengthening of the ruled "only each content's outermost expression matters": only each **direction's** steepest slope from A matters, across contents and agents. Height enters the interior only through the slope from A.
- The 3/2-power law: near the surface, interior residual is of higher order than departure. Small departures barely carve; carving accelerates with departure.

### What it requires
- Ruled: the pairing, the dual interior and irv (§3b), the placement of directions (G29/S49), A10.
- Lebesgue volume of a cone over a planar region (the slicing lemma `volume_slices` already used for the cone).

### ADDED assumptions
1. ADDED: finitely many expressions per state for b5 (as in pass 1's W9).
2. ADDED names: slope from A τ, chord distance d, separated, masked, direction band.
3. ADDED for b6: an agent's direction band is the set of directions its content's rays occupy (A10 makes it constant across moments).
None of b1–b9 needs a drawing rule, a distance or a dynamics.

### Rulings touched or conflicted
- Uses §3b, S49, A10, S48 (nesting). Conflicts with none.
- Bears on the 45° question only through the pairing (as §3b says, self-duality depends on the pairing); it does not claim a meaning for 45°.
- It confirms in closed form §3b's remark that at A's level input opposes output and local opposes global: opposite poles carve disjoint halves.

### Open items served
- **The interior and its residual:** closed form, composition, masking.
- **Internal motion:** masked motion is internal motion the interior cannot see, with an exact criterion (cf. pass-1 C12, which was about the gap).
- **Measurement:** the 3/2 law fixes how interior residual scales with small departures, which any measurement of ι must respect.
- **Meaning of 45°:** supplies the exact segment law that any reading of the angles through the pairing must match.

### Theorem it enables (Lean-ready)

```lean
-- b2, b4 and b6 in their simplest form; Point = EuclideanSpace ℝ (Fin 2) × ℝ
theorem carve_contralateral {p q : Point} (hp : p.2 ≤ 1) (hq : q ∈ cone \ exprInterior {p}) :
    inner ℝ q.1 p.1 < 0

theorem irv_add_of_opposed {X Y : Set Point} (u : EuclideanSpace ℝ (Fin 2))
    (hX : ∀ p ∈ X, p.2 ≤ 1 ∧ ∃ c ≥ 0, p.1 = c • u)
    (hY : ∀ p ∈ Y, p.2 ≤ 1 ∧ ∃ c ≥ 0, p.1 = c • (-u)) :
    irv (X ∪ Y) = irv X + irv Y

theorem carve_overlap_iff (p p' : Point) (hp : p ∈ slab) (hp' : p' ∈ slab) (h1 : p.2 < 1) (h2 : p'.2 < 1) :
    0 < (volume ((cone \ exprInterior {p}) ∩ (cone \ exprInterior {p'}))).toReal ↔
    angle p.1 p'.1 < Real.arccos (1 / τ p) + Real.arccos (1 / τ p')
```
`irv_add_of_opposed` follows from `carve_contralateral` (the two carves lie in disjoint open half-spaces) and `carved_eq_iUnion`; it is the quickest to formalize.

### Falsifier (observation and kind of system)
HYPOTHESIS HY-b: in any application that estimates the interior residual share ι from mapped expression places (for instance by sampling cone points and testing the pairing), (i) for states near the surface, ι scales as the 3/2 power of relative departure; (ii) the estimated ι of two agents mapped on opposite poles equals the sum of their separate estimates.
- Falsifier of the encoding: a numerical estimate, in any constructed or empirical mapping, of ι for two antipodal agents that differs from the sum of their separate estimates beyond sampling error, or a near-surface scaling exponent different from 3/2. Either would mean the estimator does not implement the ruled pairing.
- Falsifier of the use (empirical): in a system where two agents are independently known to act on opposite poles (an input-side and an output-side subsystem of a chemical or electrical network), an intervention on one that changes the other's estimated interior contribution. The theorem says they cannot interact in the interior; if they do, the mapping places them on non-opposed rays.

### Nearest prior work
- Dual cones and polar sets (Rockafellar); circular segments (classical geometry); cones over planar regions; coverage functions and inclusion–exclusion; the contact angle/visibility cones of computational geometry.
- Pass 1 C01 (single-expression bound ι ≤ ½, the segment law W7 named but not used), `exprInterior_ray` (scale invariance from A).

Where it differs: the separation criterion, the exact multi-expression formula on the separated regime, the cross-content masking reduction, and the 3/2 near-surface law are statements about the ruled interior of a 45° cone read from its apex. They are not in the cited sources as results; they are computations specific to this geometry, applied as a composition law for agents.

### Why it could be a breakthrough
It turns the ruled interior from a definition with bounds into something computable in closed form on a large, natural regime, and it gives agents an exact rule of composition in the interior. The 3/2 law says the interior is insensitive to small departures to first order, which explains why near-surface systems carve almost nothing: a quantitative reading of how close "representation" and "reality" stay when expression stays near the surface.

### Why it is not known mathematics relabelled
The ingredients (segments, duals) are classical; the results are not relabellings of a named theorem. They are new computations in the theory's own ruled geometry, and the agent composition law and masking criterion have no counterpart in the sources. Honest risk: an attacker can call b3–b5 "elementary geometry"; the defence is that pass 1 lacked them and they unlock a closed form the theory did not have.

### Self-score: 6 / 10

---

## P01-agents-interior-c. The breathing band: cycling agents (conditional on Q1)

**Conditional on E1/Q1** (an agent's reference may be a repeating cycle). Q1 is pending; nothing here answers it for Will. Every statement below is void if Q1 is answered "option 1".

### Plain statement
If an agent's reference is a repeating cycle of states, its reference carve is not one number but a loop of numbers along the cycle. Call its lowest and highest values the **breathing band** [κ_min, κ_max].
- If the band has positive width, the agent **breathes**: on every traversal of the cycle its own content must both grow and shrink the interior (an appearance or outward move, and a ceasing or inward move).
- A disturbance below the band forces restoring growth; above the band, restoring shrink; inside the band nothing is forced (a extends to cycles).
- A cycle whose states all lie on the surface has band {0}: it never breathes, however it moves (interior-silent motion).
- In the separated regime of b, the breathing decomposes exactly, content by content, and each content's term lies on the far side of the axis. So when a breathing agent circulates around the axis (pass-1 C14), the part of the interior it carves circulates with it, half a turn out of phase.

### Formal statement (gloss on every line)

```
E1 (ADDED, Q1 pending): R = (R₀, …, R_{p−1}), R_{k+p} = R_k        the reference is a cycle of configurations of G's own expressions
κ_k := irv(placesOf P R_k)                                          reference carve along the cycle
κ_min := min_k κ_k,  κ_max := max_k κ_k                             the breathing band (ADDED name)
(c1) κ_min < κ_max ⟹ ∀ traversal R_j → R_{j+1} → … → R_{j+p}, ∃ k₁,k₂ in it:
        GrowthEvent P R_{k₁} R_{k₁+1} ∧ ShrinkEvent P R_{k₂} R_{k₂+1}
                                                                    a breathing cycle grows and shrinks the interior every period
(c2) Returns-to-cycle(S₀, S₁) :⟺ ∃ k, OuterLE P S₁ R_k ∧ OuterLE P R_k S₁
     irv(S₀) < κ_min ∧ Returns-to-cycle(S₀,S₁) ⟹ GrowthEvent P S₀ S₁
     κ_max < irv(S₀) ∧ Returns-to-cycle(S₀,S₁) ⟹ ShrinkEvent P S₀ S₁
                                                                    restoring sign law for cycles; nothing forced inside the band
(c3) (∀k, ∀e ∈ R_k, departure = 0) ⟹ κ_min = κ_max = 0             a surface cycle never breathes
(c4) Σ over one period of (κ_{k+1} − κ_k) = 0, and Σ_k |κ_{k+1} − κ_k| ≥ 2(κ_max − κ_min)
                                                                    a period's net is zero; the gross breathing is at least twice the band
(c5) Separated (b5) at every R_k ⟹ κ_{k+1} − κ_k = (1/3) Σ_θ [Seg(d*_{k+1}(θ)) − Seg(d*_k(θ))]
                                                                    breathing splits exactly by direction
(c6) Λ_k := ∫_{carve(R_k)} x_q dq  (horizontal first moment of the carve)
     single-lobe cycle (one occupied direction θ_k with d* < 1 at each k) ⟹ Λ_k = −λ_k û(θ_k), λ_k > 0
     ⟹ wind(Λ) = wind(û(θ_·)) under C14's SmallSteps
                                                                    the carve's offset points opposite the lobe; it winds with the agent, half a turn out of phase
```

### What it adds
- A formal consequence of Q1's option 2 inside the ruled interior: cycling agents split into breathing (band > 0) and silent (band = 0, surface cycles).
- The restoring sign law extended to cycles, with a neutral band.
- A quantitative lower bound on gross interior motion per period (c4), and an exact per-direction decomposition in the separated regime (c5).
- A link between pass-1 circulation (C14) and the interior: the carved part circulates in phase opposition (c6).

### What it requires
- E1 (Q1, pending). A10, §3b, a (for c2), b (for c5, c6), C14's discrete winding under SmallSteps (for c6).

### ADDED assumptions
1. ADDED (pending Q1): the reference may be a cycle of configurations.
2. ADDED: content identity across records; returns read through outermost departures (as in a).
3. ADDED for c6: the single-lobe condition and C14's winding definitions (ADDED there).
4. ADDED names: breathing band, breathing, silent cycle, carve offset Λ.

### Rulings touched or conflicted
- Would change S48's wording only through Q1; until then the candidate is conditional and says so.
- No conflict with S27 (no law selected), S46 (step-by-step moments used; continuous form needs the continuity lemma of a).
- Does not touch L3/V; HY4 (L3 swings with the cycle) is a gap statement under a drawing rule and is not used.

### Open items served
- **Internal motion, directional circulation, endogenous cycles** (S34): breathing and silent cycles, phase-opposed circulation of the carve.
- **The interior and its residual.**
- **Governing dynamics:** any law with a breathing reference cycle must generate both event types every period.

### Theorem it enables (Lean-ready, c1)

```lean
theorem breathing_needs_both (P : Placement Ct Ex) (R : ℕ → Set Ex) (p : ℕ) (hp : 0 < p)
    (hper : ∀ k, R (k + p) = R k)
    (hband : ∃ i j, irv (placesOf P (R i)) < irv (placesOf P (R j))) (j : ℕ) :
    (∃ k ∈ Finset.Ico j (j + p), GrowthEvent P (R k) (R (k + 1))) ∧
    (∃ k ∈ Finset.Ico j (j + p), ShrinkEvent P (R k) (R (k + 1)))
```
Proof: periodicity puts both a strict rise and a strict fall of κ inside any p consecutive steps (a non-constant periodic sequence); apply `interior_growth_routes` and `interior_two_routes` to those steps.

### Falsifier (observation and kind of system)
HYPOTHESIS HY-c: a system with an independently established limit cycle whose states are mapped off the surface shows, in every period, both appearance/outward motion and ceasing/inward motion of the cycling agent's own content; a cycle mapped entirely on the surface shows ι ≡ 0 along it.
- Falsifier: a chemical oscillator, circadian expression cycle, or driven-damped mechanical oscillator with a stable cycle, mapped so that the cycle carries a positive breathing band, in which some period shows only one event type. With the theorem, that refutes the mapping (A10 violated, or the cycle is not a reference cycle of that agent).
- For c6: a single-lobe circulating mapping whose carve offset is not antiparallel to the lobe direction refutes the encoding of the pairing.

### Nearest prior work
- Limit cycles and periodic orbits (Poincaré, Milnor 1985 attractors); total variation of periodic functions; winding numbers; phase opposition in coupled oscillators.
- Pass-1 C13 (residual offset, circulation as swept area), C14 (circulation needs spread and a handed law), HY4.

Where it differs: c1–c3 are about which event types a periodic reference forces in the ruled interior, and the silent/breathing split depends on the surface; c6's phase opposition is a property of the dual-interior pairing (contralateral carving), not of oscillator theory. c4 is elementary and is listed only as a bound.

### Why it could be a breakthrough
If Will answers Q1 with option 2, this gives endogenous cycles (a retained open statement, S34) their first theorems in the interior: a cycle is either silent (on the surface) or breathing, and breathing has a fixed event signature every period. Combined with b, the carved interior circulates opposite the agent, which is a concrete, checkable form of "directional circulation".

### Why it is not known mathematics relabelled
The step from periodicity to "both rise and fall" is elementary (we say so). What is new is the coupling to the ruled event types, the surface-based silent/breathing split, and the contralateral phase of the carve, which follow from the theory's pairing and have no counterpart in the oscillator literature. It is the weakest of the three on novelty, and it is conditional on Q1.

### Self-score: 4.5 / 10

---

## Notes for later waves
- a is the strongest: drawing-free, dynamics-free, and gives S48 its first geometric consequence. Its Lean core (`restoring_growth`, `surface_return_is_shrink`) is a few lines from existing theorems; the asymptotic form needs `irv_continuous_of_departures`.
- b's `irv_add_of_opposed` is the quickest new Lean result; `carve_overlap_iff` and the closed form need the segment-area computation (`volume_slices` with a segment-area integrand).
- Overlap with pass 1 checked: C10 (reference gap; gap settles on it) is the gap-side neighbour of a and is not re-proposed; C12/C14 (motion the gap cannot see; circulation) are cited, not re-proposed.
