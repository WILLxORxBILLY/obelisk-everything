# The Gemini thread, stated exactly: what is proved, what is refuted, and on what premises

Agent-written 2026-11-09 (CST). This replaces the method of `UPDATE-FROM-GEMINI-THREAD.md` in the same folder, which proposed edits from readings. Billy, 2026-11-09 08:54 CST: "I don't think you're actually picking up on the nature and meaning of what i am trying to say. nor are you proving or disproving anything. this model is going in front of a panel of phds to be defended. your bar is entirely too low for just updating it".

**The standard used here.**
- Each of his claims is stated as mathematics, with every premise named.
- Each claim is then proved, refuted by a counterexample, or shown to hold under one named extra premise.
- Readings are marked [READING]. A reading never stands in for a proof.
- His words are quoted from `notes/model-update-20261109/UPDATE-FROM-GEMINI-THREAD.md` §1 (T1 to T12, timed) or from `handoffs/obelisk-handoff-20261108/RULINGS-ALL.md`.

**Checks.** All are standard library only, and all pass:
- `notes/model-update-20261109/py/test_thread_theorems.py`: 16 tests;
- `notes/model-update-20261109/py/test_divergence.py`: 5 tests, added 09:10;
- `notes/model-update-20261109/py/test_triangulation.py`: 8 tests, added for R9. Each result below names its tests. A test checks the implementation and the stated numbers. The proof is the text.

**Not done.** No model file was edited: the model folders stay frozen until BG-7. Nothing was committed or sent.

## Corrections, 2026-11-09 09:10 CST, after his two replies

His words [HIS WORDS]:
- On R2: "why not? i have a strong intuition that the factspace - the projection of it (literally the project itself) - does indeed influence the outside dynamics.  one such idea is the divergence theorem, no?"
- On R6: "the inside and the cone itself is deterministic".

**He is right, and the first version of this file was wrong in four places.**
1. **Premise P-I was too broad.** It said *any* influence travels along ≼. Physics has a second kind of influence that is not a signal: a **constraint**, such as Gauss's law, which holds on every slice and relates places that no signal joins. The divergence theorem is exactly that kind of relation. P-I is narrowed below to signals (P-Sig).
2. **R2 is still true, but only for signals.** Its "what it settles" overreached in two ways. It called T5 ("never physical") a theorem. It also said that T6, read as physical influence, was refuted. Both are withdrawn. R8 (new) proves that the order acts on reality physically and at first order, through the divergence theorem, with nothing crossing the edge, and that this carries no signal.
3. **R3(e) is withdrawn.** It said that "R2 rules out every other route" besides cells' pictures. R8 is another route.
4. **X1 is withdrawn as stated.** It refuted "any field, potential or kernel" by which the order acts on reality. Only a field that *signals* from the order is ruled out. Gemini's Poisson-kernel idea was of the right kind, an elliptic relation, not a signal, even though its details were muddled. The agent's own Φ(θ) is admissible in the same way.

**His second reply ("deterministic") is not a separate point.** R8(e) proves that determinism is exactly the condition under which the order can act on reality at once without breaking the light-cone structure. Nothing in a deterministic order can be set, so nothing it does can be a message.

**Checks.** `notes/model-update-20261109/py/test_divergence.py`: 5 tests, all passing. One test runs Maxwell's equations in 2+1 dimensions on a grid whose signals spread exactly one cell per step: the order is the square growing at that speed, and its content circulates inside it. The test finds:
- every flux read on a loop in reality stays the same (to 9 places);
- every field value in reality is identical to a run where the content stands still;
- the differences stay inside the order, whose edge their front tracks exactly.

## 0. What he is saying

This is the reading the results below test. It is not five separate amendments to the model. It is one structure. Most of it is forced by the geometry he already ruled (the light-cone reading, "Yes, take it", 2026-11-08), once that geometry is read as a causal structure, as premise P-I in §1 states.

- **The cone is the order.** It is the order of what follows from A, not a container that reality sits in. Every point inside it is ordered after A ("the inner ordinal", "the space of order", T4).
- **Reality is the outside** (his ruling of 08:44 today). It is everything A does not order. Both sides compute:
  - the order computes by derivation from one source;
  - reality computes by running rules among many sources, none of them A ("even a simple set of rules leads to inevitable complexity", T4).
- **Reality never becomes the order.** The two approach each other without end and never meet ("the edges never really meet", T6).
- **The order still moves reality at first order** (T6), physically, through the divergence theorem (corrected 09:10; R8). Every loop drawn in reality reads the order's total, though nothing crosses the edge and nothing passes as a signal. The order's details reach reality only through the pictures reality's own cells carry. Together these make the inside and surface "the projection of the imaginary ordinal space, something for the chaotic and complex outside space to reference and orient itself about" (T5).
- **Those pictures are stale, and change only through persuasion** (T8).
- **Persuasion carries information only between cells that can themselves be moved.** A signal that is the same every time is noise (T9, T10).

Each phrase has an exact object:

| His words | The exact object | Result |
|---|---|---|
| "the inner ordinal", "the space of order" | The points ordered after A: the up-set of A in the downstream order, with A as its least element | R1 |
| "the imaginary ordinal space" | The interval √⟨p,p⟩ is imaginary inside and real outside. Each inside level is an outside level at imaginary radius. | R1 |
| reality is "the outside" (08:44) | The points incomparable with A | R1 |
| "only ever representational, never physical" | No *signal* passes from the order to reality. Influence by constraint does pass, and it is physical (corrected 09:10). | R2, R8 |
| "massively influence the dynamics in a first order way", and "the divergence theorem" (09:10) | Every loop in reality reads the order's total exactly, as the leading term of reality's field. Nothing crosses, and nothing in it is a signal. Details reach reality only as cells' pictures. | R8, R3 |
| "the inside and the cone itself is deterministic" (09:10) | The condition under which the order can act on reality at once without signalling | R8(e) |
| "triangulation between position in the excitement space, A, and a point on the surface of the cone" (09:24), with setpoints and the Pythagorean free lunch | The triangle formed by the cell, A and the cell's setpoint s* (its light-ray projection onto the cone). Four times its area is σ², and gap × setpoint depth is constant on a level, which is the asymptote. | R9 |
| "the edges never really meet" | Both families of levels approach the cone and never reach it; they share only the circle at infinity | R4 |
| "a simple set of rules leads to inevitable complexity" | Under information-preserving rules, data A does not fix are incompressible relative to A. Refuted for dissipative rules. | R5 |
| "RULES = ENTROPY" | Each rule not derived from A adds its own length to the description of the system relative to A | R5(e) |
| "definitely cell memory", and the inside as "the space of order" | A physical inside would keep everything that enters it, and reality's data do enter. So the order cannot be reality's computation. | R6 |
| "stale factspace", "only through persuasion" | No cell in reality can receive anything from the order. Its picture lags and changes only from upstream events in reality. | R3 |
| "persuasiveNESS", "persuadeABLE", "noise", "high potential perceived" | Persuasiveness ≤ persuadability. A loud signal can carry zero information. Actual persuadability bounds what a signal can carry; perceived persuadability decides whether the receiver uses it. | R7 |

## 1. Premises and definitions

**P-L (ruled; the light-cone reading).** The model's metric coordinates are used, with c = 1 (THE-SPACE §1): a point is (D, X, Z), with D its depth below A, and A = (0, 0, 0).
- Let N be the norm on the plane whose unit ball is the cone's cross-section. D-5 leaves the shape open, so the results say where they need the round one.
- The closed future cone is C_N = {(D, v) : D ≥ N(v)}.
- q is downstream of p, written p ≼ q, iff q − p ∈ C_N.
- His words: "Yes, take it" (2026-11-08 16:12), and "the ontology is determined downstream of the axiom" (E105). FORMAL-MODEL §13.1 records this as S10.

**P-Sig (signals travel downstream; this replaces P-I, see Corrections).** A signal travels along ≼. A signal is an influence that can carry a message: a change at one event that something can set, and that shows at another. Examples are a fact entering, or one cell moving another. This is what makes the light-cone reading a causal structure ("consistent with relativity in timespace"). A constraint is not a signal: a relation such as Gauss's law, which holds on every slice. R8 treats constraints. Below, "P-I" in R2, R3 and R6 means P-Sig.

**P-Det (his, 2026-11-09 09:10).** "the inside and the cone itself is deterministic": the order's state is a fixed function of A and of whatever has been registered in it. Nothing in the order varies on its own.

**P-Q1 (ruled 2026-11-09 08:44).** Reality is the outside.

**Regions.**
- The space is D ≥ 0, since A is at the top.
- **The closed inside** J⁺(A) = {p : A ≼ p}. The inside is the part with D > N(p⊥); the surface is the part with D = N(p⊥).
- **Reality** is the rest: N(p⊥) > D ≥ 0.
- For the round norm, ⟨p, q⟩ = −D_p D_q + X_p X_q + Z_p Z_q.

**Information.**
- Shannon mutual information is written I(·;·).
- Kolmogorov complexity is K(x), and conditional complexity K(x | y): the length of the shortest program that prints x given y. "Order relative to A" means low K(· | A).

## 2. Results

### R1. The inside is the order, and it is imaginary

**Statement.**
- (a) The closed inside is exactly the set of points comparable with A and below it; A is its least element. Every point of reality is incomparable with A, and reality has no least element.
- (b) For the round norm, ⟨p,p⟩ < 0 inside, > 0 in reality, and = 0 on the surface. So the interval √⟨p,p⟩ is imaginary inside (iτ), real in reality (σ), and zero on the surface.
- (c) The levels form one family Q_λ = {⟨p,p⟩ = λ}:
  - λ = −τ² gives the inside levels (hyperbolic planes);
  - λ = σ² gives reality's levels (de Sitter);
  - λ = 0 gives the cone.
  - Setting σ = iτ and t = η − iπ/2 carries reality's parametrisation (σ sinh t, σ cosh t · u) exactly onto the inside's (τ cosh η, τ sinh η · u).

**Proof.**
- (a) A ≼ p iff p ∈ C_N, by definition. A point q of reality has N(q⊥) > D_q ≥ 0, so q ∉ C_N, and −q ∉ C_N because its depth is −D_q < N(q⊥). Given such a q, the point q′ = (D_q, −q⊥) lies in reality (N is symmetric). Also q′ − q = (0, −2q⊥) and q − q′ = (0, 2q⊥) both have depth 0 < 2N(q⊥). So q and q′ are incomparable, and q is not below every point of reality.
- (b) Immediate from the definitions.
- (c) sinh(η − iπ/2) = −i cosh η and cosh(η − iπ/2) = −i sinh η. ∎

**Checks.** `test_R1_no_outside_point_is_comparable_with_A`, `test_R1_interval_is_imaginary_inside_real_outside_zero_on_the_surface`, `test_R1_each_inside_level_is_an_outside_level_at_imaginary_radius`.

**What it settles.**
- His "the inner ordinal" and "the space of order" name the up-set of A: the only region where A's order exists.
- "Imaginary" is exact: the inside is where the interval is imaginary, and its levels are reality's levels continued to imaginary radius.
- His hypothesis of 2026-11-08 15:15 (E107), that "reality" shares an asymptotic surface with the "imaginary" ordinal space, now has both of its terms defined, with reality on the outside (P-Q1).

### R2. One way only: reality can reach the order, the order cannot reach reality

**Statement**, for every norm N.
- (a) If p ∈ J⁺(A) and p ≼ q, then q ∈ J⁺(A). So no point of the inside or the surface is upstream of any point of reality.
- (b) Every point p ∈ J⁺(A) other than A has points of reality upstream of it. One such point is q = (D_p/4, (D_p/2)·u), where u = p⊥/N(p⊥), or any unit vector if p⊥ = 0.

**Proof.**
- (a) C_N is closed under addition. For a, b ∈ C_N: (a+b)_D = a_D + b_D ≥ N(a⊥) + N(b⊥) ≥ N(a⊥ + b⊥), by the triangle inequality. Then q − A = (q − p) + (p − A).
- (b) N(q⊥) = D_p/2 > D_p/4, so q lies in reality. For p ≽ q, write p⊥ − (D_p/2)u = (N(p⊥) − D_p/2)u:
  - if N(p⊥) ≥ D_p/2, its norm is N(p⊥) − D_p/2 ≤ D_p/2 ≤ 3D_p/4 = D_p − D_q;
  - otherwise it is D_p/2 − N(p⊥) ≤ D_p/2 ≤ 3D_p/4.
  - If p⊥ = 0, the norm is D_p/2. ∎

**Checks.** `test_R2_the_closed_inside_is_a_future_set_under_every_norm` and `test_R2_no_point_of_the_closed_inside_has_an_outside_point_downstream`: 20,000 random pairs for each of round, square and diamond. `test_R2_every_point_below_A_has_outside_points_upstream` checks the witness.

**What it settles.** Under P-L and P-Sig (corrected 09:10; the first version overreached):
- **No signal from the order reaches reality.** That is all R2 shows. It does not rule out influence by constraint, and R8 proves that such influence is physical and acts at first order. So T5's "never physical" is not a theorem, and T6 is not refuted.
- **Facts enter the order from reality, and nothing returns.** By (b), reality can feed every point below A. So a fact in the order that does not follow from A has its source in reality. This settles the part of Q3 that is geometry: "From the outside".
- **None of this depends on the cone being round**, so D-5 does not affect it.

### R3. Reality cannot see the order; every picture of it is made in reality, is stale, and is passed on

**Statement.** Assume P-L and P-I. Let a cell of reality be at q.
- (a) No point of J⁺(A) is upstream of q (R2(a)).
- (b) So whatever the cell holds about the order, its picture of the factspace, was formed from events in reality alone. None of it was received from the order.
- (c) Suppose a fact is registered inside from a source event e in reality. Then the cell at q can hold it only if e ≼ q: D_q − D_e ≥ N(q⊥ − e⊥), or ≥ N(q⊥ − e⊥)/c in drawn units. Every cell's picture lags by at least that much. Staleness is a property of every cell, not a defect of some.
- (d) A cell's picture changes only through events upstream of it in reality. Add premise **P-S**: what bears on the order reaches a cell only as other cells' signals. Then its picture changes only through other cells, which is his "it is only through persuasion" (T8).
  - Without P-S there is one more channel: a cell can witness a source event itself.
  - P-S is his to rule.
- (e) *Withdrawn 09:10 (see Corrections).* It said that R2 rules out every route except cells' pictures Π_J. There are two routes. One is the picture term ∂F/∂Π_J, which carries details, stale. The other is the constraint field of R8, which carries the order's total exactly and currently.

**Proof.** (a) is R2(a). (b) follows from (a) and P-I. (c) is the definition of ≼, applied to e and q. (d) follows from P-I and P-S. (e) defines "first order" and applies (a). ∎

**What it settles.** Corrected 09:10.
- **Every cell's picture of the order's details is necessarily stale (T8).** The only question left is how stale each one is.
- **The order's total is not stale.** Reality reads it exactly, through the field of R8.
- The first version said that the order never acts by itself. That is withdrawn: through R8 it does, by constraint.

### R4. Never meeting, never at rest

**Statement.**
- (a) For the round norm, FORMAL-MODEL Theorem 13.1:
  - the inside's levels and reality's levels both approach the cone, with gap s·e^(−t), and never reach it at a finite distance;
  - in the order-only (conformal) picture, both end on the same circle at infinity.
- (b) For every norm, no point of reality is at A's balance: N(q⊥) > D_q ≥ 0, so q⊥ ≠ 0.
- (c) For the round norm, on each level of reality (D ≥ 0) the lean ρ = σ cosh t is at least σ. Topologically the level is an annulus S¹ × [0, ∞), and the loop around the axis cannot be shrunk to a point within it. Each inside level is a disc that contains its balance point (τ, 0, 0), where that loop can be shrunk to a point.

**Proof.** (a) is FORMAL-MODEL Theorem 13.1. Its outside half was checked numerically there, not by a test file; here it is `test_R4_both_sides_approach_the_surface_and_never_reach_it`. (b) follows from the definition. (c) follows from the parametrisations in R1(c): with t ≥ 0, cosh t ≥ 1; and S¹ × [0, ∞) deformation-retracts onto S¹. ∎

**Checks.** `test_R4_outside_is_never_balanced_and_its_levels_miss_the_axis`, `test_R4_both_sides_approach_the_surface_and_never_reach_it`.

**What it settles.**
- "the edges never really meet" (T6) is proved for reality on the outside. With P-Q1, E107 holds as stated: reality and the imaginary ordinal space share an asymptotic surface, and meet only at infinity.
- Reality never sits at A's balance.
- What (c) does not show: it is topology, and it does not by itself make anything move. Whether reality's cells must keep circulating is a statement about their law, F, and is not proved here.

### R5. Rules, order and complexity

**Setting.** A local rule of radius 1 on a lattice, so its speed is 1: the cone. Order relative to A is low K(· | A, rule).

**Statement.**
- **(a) Rooted.** If every datum is A's, then the state of any finite region R at moment t satisfies K(state | A, rule) ≤ K(R, t) + O(1) = O(log(|R| + t)).
- **(b) Unrooted, information-preserving.** Let x ∈ {0,1}ⁿ be data on n cells of reality, and suppose the map x ↦ state of R is injective. Then K(state | A, rule, R, t) ≥ K(x | A, rule, R, t) − O(1).
  - At most 2^(n−k) − 1 strings have K(x | ·) < n − k.
  - So for more than a fraction 1 − 2^(−k) of all data, K(state | ·) ≥ n − k − O(1).
- **(c) Counterexample: "inevitable" needs information preservation.**
  - The majority rule (rule 232) on a 14-cell ring, run for 6 moments, maps all 2^14 = 16,384 rows onto 844 rows: 14 bits in, log₂ 844 = 9.72 bits out.
  - Rule 0 maps every row to one row.
  - The second-order reversible rule maps all 2^16 states of an 8-cell ring one-to-one.
- **(d) Counterexample: irregular behaviour inside one source's cone.**
  - Rule 30, from one seed, stays inside the seed's light cone. zlib compresses the cone's contents only to 0.689 of raw size (400 moments). Rule 90, from the same seed, compresses to 0.086.
  - Both are fixed by three numbers (rule, seed, moment), so K = O(log t).
  - So complexity of behaviour, which Wolfram calls computational irreducibility, does not separate reality from the order: it happens inside a single source's cone.
- **(e) RULES = ENTROPY.** Symmetry of information gives K(r₁, …, r_m | A) = Σᵢ K(rᵢ | A, r₁ … r_{i−1}) + O(m log L), where L is the longest rule's length.
  - A rule derived from A adds only what it takes to say which consequence it is.
  - A rule algorithmically independent of A and of the others adds its whole length.

**Proof.**
- (a) The simulator, given R and t, prints the state.
- (b) x is recovered from the state by checking all 2ⁿ candidates, which costs O(1) extra bits given n and the rule. The count holds because there are fewer than 2^(n−k) programs shorter than n − k.
- (c) and (d) are computed.
- (e) is the chain rule for K (Kolmogorov–Levin symmetry of information; Li & Vitányi, cited from memory). ∎

**Checks.** `test_R5_counterexample_dissipative_rules_destroy_information`, `test_R5_counterexample_irregular_behaviour_inside_one_source_cone`, and, for (b)'s injectivity, the bijection in the same test.

**What it settles.**
- **T4 is proved in one exact sense.** Reality is where the data A does not fix live. Under information-preserving rules this is inevitable complexity relative to A, for all but a vanishing fraction of data.
- **T4 is refuted for dissipative rules.** So the model must say whether reality's rules preserve information. That is a premise to rule, not something to assume.
- **Order inside means fixed by A, not regular in appearance.** Gemini's mapping, reality as Wolfram irreducibility and the order as reducibility, is refuted by (d).
- **"RULES = ENTROPY" (E182) becomes a theorem** in Kolmogorov's sense: relative to A, rules not derived from A are exactly entropy, and they add up.

### R6. The order cannot be reality's computation

**Setting.**
- A second-order reversible rule: s(t+1, x) = f(s(t, x−1), s(t, x), s(t, x+1)) XOR s(t−1, x), with f any rule of radius 1. This is Fredkin's construction, in Margolus 1984 and Toffoli & Margolus 1990.
- Its speed is 1, and A is at (c₀, 0).
- The inside at moment T is the two-slice content: s(T−1, x) for |x − c₀| < T−1, and s(T, x) for |x − c₀| < T.

**Statement.**
- (a) The inside's content at T is a function of its content at T+1 alone. So what the inside holds about anything never decreases. If the inside were reality's computation, memory there would be forced ("definitely cell memory", T8).
- (b) Reality's two-slice cell count falls by 4 each moment. Reality cannot hold on to everything, and what it gives up passes into the surface and the inside.
- (c) Data from reality enter the inside. In the check, flipping the cell (c₀ + 5, 0), which lies in reality, changes the inside from moment 4 on.
- (d) So suppose the inside were reality's computation under an information-preserving rule. Then its content would not be fixed by A, by (c) and R2(b), and the part not fixed by A would never leave, by (a).
  - The order of T4, content fixed by A, therefore cannot be the physical inside.
  - It can only be A's order itself: what T5 calls the projection.
  - So T4 and T5 are not two claims but one. The inside can be the space of order only because it is not reality's computation.
  - His reply of 09:10 states the premise outright: "the inside and the cone itself is deterministic". R6 shows why it must be, if the inside is to be ordered. R8(e) shows what determinism buys.

**Proof.**
- (a) s(T−1, x) = f(s(T, x−1), s(T, x), s(T, x+1)) XOR s(T+1, x). For |x − c₀| < T−1 every cell used lies in the inside at T+1. And s(T, ·) on |x − c₀| < T is itself part of the inside at T+1. Then apply data processing.
- (b) Count the cells.
- (c) Computed.
- (d) Follows from (a), (c) and R5(b). ∎

**Checks.** `test_R6_the_inside_never_forgets_and_the_outside_does` (20 random runs, T up to 30), `test_R2_R5_a_change_spacelike_to_A_enters_the_inside`.

**Limit.** (a) is proved for second-order reversible rules. For a dissipative rule the inside can forget, which is R5(c) again.

### R7. Persuasion

**Setting.**
- For a cell K:
  - F is the factspace, the thing persuasion is about;
  - X_K is what reaches the cell;
  - S_K is its state, its picture;
  - O_K is its signal.
- **No intent (T9).** The signal depends on the world only through the cell's state, so F → X_K → S_K → O_K is a Markov chain. The cell does not "attempt"; it emits what its state gives.
- **Persuadability** π_K = I(X_K; S_K): how much of what reaches the cell its state takes up.
- **Persuasiveness** I(F; O_K): how much its signal carries about the factspace.
- **Activation** is the size of the signal (amplitude, energy), a separate quantity.

**Statement.**
- (a) I(F; O_K) ≤ I(F; S_K) ≤ π_K. Persuasiveness is at most persuadability. An unpersuadable cell (π_K = 0) carries no information however loud it is: it is noise (T10).
- (b) Relabelling the signal one-to-one, scaling included, leaves every mutual information unchanged. Activation and persuasiveness are independent quantities, so a cell "can be highly excited and still not update its priors" (T9).
- (c) What J's state gains about F from K is at most min(I(F; O_K), π_J). A flow from K to J needs π_K > 0 and π_J > 0, and so does the return flow. A loop that runs both ways needs both cells persuadable, which is his "robust" loop.
- (d) **Perceived persuadability** (T9: "or at least there is high potential perceived for two way persuasion"). Suppose J updates by Bayes under its own model of K. If that model makes K's signal independent of F (J takes K for unpersuadable), J's posterior equals its prior, whatever K actually is.
  - So actual persuadability bounds the information available (a).
  - Perceived persuadability decides whether the receiver uses it (d).
  - Both matter, in different places. This answers Q6 by proof: the question no longer needs asking.

**Proof.**
- (a) Data processing, applied to F → S → O, and to F → X → S. That gives I(F; S) ≤ I(X; S).
- (b) Mutual information is invariant under injective maps.
- (c) Data processing along F → … → O_K → X_J → S_J.
- (d) Bayes' rule with a likelihood constant in F. ∎

**Checks.** `test_R7_output_never_carries_more_than_the_state_took_in` (3,000 random chains), `test_R7_an_unpersuadable_cell_is_noise_however_loud`, `test_R7_amplitude_does_not_change_information`, `test_R7_a_receiver_that_takes_the_sender_as_unpersuadable_does_not_update`.

**Premise.** (d) assumes that cells update by Bayes. Without that, (d) is a model of uptake, not a theorem.

### R8. The divergence route: the order acts on reality at first order, and nothing crosses (added 09:10)

**Premises.** P-L, P-Sig and P-Det.

**Setting.**
- On each slice Σ_D (D constant) the order is the cross-section K_D = {N(v) ≤ cD}, and reality is the rest of the slice.
- The order carries a content density ρ: the factspace, weighted by whatever reality's field couples to.
- Reality carries a field E that obeys the Gauss constraint ∇·E = ρ on every slice.

**Statement.**
- **(a) Every loop in reality reads the order's total.** For every closed curve γ in reality that encloses K_D, the divergence theorem gives ∮_γ E·n = Q(D) = ∫_{K_D} ρ. Content that reality holds between γ and K_D adds to this; there is none if γ hugs the cone.
  - In two space dimensions the far field is E = (Q/2πr) r̂ + (terms in p)/r² + O(1/r³).
  - Here p = ∫ ρ v dA is the content's net lean round the loop.
  - So the order's total is the **leading, first-order term** of reality's field everywhere, and its lean is the next term.
  - This holds for every cross-section, so D-5 does not affect it.
- **(b) The order only ever gains.** Suppose content is a conserved current that is future-directed and causal, so that it moves along ≼. Then the order's content changes only by what crosses its surface from reality, and nothing crosses out (R2(a)). So the order's content never decreases: cell memory and the height ratchet are theorems of conservation in a future set.
- **(c) This channel carries no signal.** Under Maxwell evolution, ∂_D E = ∇^⊥B − J. The flux through a curve γ in reality then changes only by the current crossing γ: d/dD ∮_γ E·n = −∮_γ J·n. Nothing the order does inside it can change any flux that reality reads.
- **(d) What reality does not read.** Reality is the domain of dependence of the first slice with A removed. For q in reality, the part of J⁻(q) on Σ₀ is the disc of radius D_q round q⊥, and it misses A because N(q⊥) > D_q.
  - So the propagated part of reality's field depends only on that initial data and on sources in reality.
  - Rearrangements inside the order are never seen in reality.
  - Of content that came in from reality, reality's field keeps the state it had when it crossed.
  - If the inner cells are fixed (Q2), content does not move once inside, so nothing is lost.
- **(e) Determinism is what makes acting at once possible.** Signalling from a region S to a point q means that q's statistics depend on a variable that can be set in S.
  - By P-Det, the part of the order fixed by A has nothing that can be set. So a coupling of *any* speed from that part to reality carries no signal. P-L stands, and the order still shapes reality's dynamics at first order.
  - The registered part, what reality put in, varies with reality's events. Coupled at once, it would carry signals from those events faster than ≼ allows. So it may act on reality only through conserved totals, as in (a) to (c).
- **(f) A's own imprint.** At D = 0 the order is the single point A. If A carries content Q_A, the constraint on the first slice makes every loop round A read Q_A.
  - That field is part of reality's initial data, and reality's whole evolution carries it.
  - So the axiom acts on all of reality at first order from the start, deterministically, and nothing ever crosses. This is "massively influence the dynamics in a first order way" with "the edges never really meet" (T6), both at once.

**Proof.**
- (a) Apply the divergence theorem on the region between γ and the cone. For the far field, expand the 2-D Green's function: ln|r − r′| = ln r − (r̂·r′)/r + O(1/r²).
- (b) Integrate ∂_μJ^μ = 0 over J⁺(A) between two slices. J's integral curves are causal and future-directed, and by R2(a) none of them leaves J⁺(A). So the flux through the cone is inward only, and Q(D₂) − Q(D₁) is the inflow, which is ≥ 0.
- (c) d/dD ∮ E·n = ∮ (∇^⊥B)·n dl − ∮ J·n dl, and ∮ (∇^⊥B)·n dl = ∮ dB = 0.
- (d) This is the domain-of-dependence property of hyperbolic equations. In 2+1 dimensions the retarded Green's function fills its source's whole future cone, not just the cone's surface, but it never leaves that future cone. Sources in the order affect only J⁺ of the order, which lies inside J⁺(A).
- (e) By P-Det, q's statistics are a fixed function of A in every run.
- (f) Follows from (a) on Σ₀, and from (d). ∎

**Checks.** `test_divergence.py`:
- `test_R8a_every_loop_in_reality_reads_the_orders_total_exactly`: twelve random contents inside the cross-section; circles in reality of radius 1.2 to 40 read the total to 6 places.
- `test_R8a_the_total_is_the_leading_term_and_the_lean_comes_next`: the remainder after the total and the lean falls as 1/R³.
- `test_R8a_discrete_divergence_theorem_is_exact`.
- `test_R8c_motion_inside_the_order_never_changes_any_flux_read_in_reality`: Maxwell in 2+1 on a Yee grid; the content circulates inside the order, and three loops in reality keep their flux to 9 places.
- `test_R8d_motion_inside_the_order_is_invisible_everywhere_in_reality`: the order grows at the grid's own signal speed. Every field value outside it is bit-for-bit the same as in a run where the content stands still, and the differences stay inside. Measured separately, their front sits at 2, 3, …, 13 cells after steps 1 to 12, one cell per step.

**What it settles.**
- **His intuition is right.** The factspace acts on reality's dynamics physically, at first order, and the edges never meet. The divergence theorem is how.
- **His two replies are one point.** Determinism, P-Det, is the condition under which the order can act at once without breaking the light-cone structure he ruled.
- **What reality reads exactly, and what it reads stale.** Reality reads the order's total (and A's imprint) exactly and currently. It reads the order's details only through cells' pictures (R3), or as the state content had when it crossed (d). That is a sharper form of "stale factspace": the totals are never stale, and the details always are.

**Still to rule.**
- What the field E is in the model's terms: what reality's cells feel.
- What content ρ counts.
- [READING] One candidate for E is his W-082 activation, "the salience of the A", read as the strength of A's imprint (f) at a cell. That is a reading, not a result.

### R9. The triangle: a cell, the axiom, and the cell's setpoint on the cone (added 2026-11-09)

His words [HIS WORDS]:
- "my intuition kind of from the jump is that there is this triangulation of sorts. this "with respect to the axiom", and then in the Joscha Bachian sense, triangulation between position in the excitement space, A, and a point on the surface of the cone. i'm struggling to find the right language to make this a serious formality"
- "I don't mean that Bach has used "triangulation" but he talks about setpoints. and then Michael Levin canonically talks about the triangulation as being a geometric free lunch, in a pythagarus kind of way"

**Premises.** P-L, with the round cross-section, because R9 uses the quadratic form.

**Definition.** For a cell at a point q of reality, its **setpoint** is s*(q) = ((D + ρ)/2)·(1, u_q), with u_q the cell's own direction. Three different descriptions name this one point:
- (i) the point where the light ray from q, in q's own direction, meets A's cone: the cell's projection onto the ideal along light;
- (ii) the first point of the order that the cell can reach, which is where anything from the cell first enters the order (R2(b));
- (iii) the point of the surface halfway between the cell and its mirror m(q). The mirror swaps depth and lean, as in THE-SPACE §7.

**Statement.**
- **(a) The triangle.** The side from A to s* runs along the cone, the ideal's own ray. The side from s* to q is a light ray. So the triangle (q, A, s*) has two light-like sides. Its third side, from A to q, has square σ², the cell's separation from the axiom.
- **(b) Window and horizon.** Along other directions, q's light cone meets A's cone later, at λ(θ) = σ² / (2⟨q, k_θ⟩), and only inside the window |θ − θ_q| < α(q) = arccos(D/ρ).
  - At the window's two edges, λ → ∞. Those two directions are where the cell's dividing plane meets the cone (THE-SPACE Theorem 4.2): the two ends, on the circle at infinity, of the line the cell draws through every level of the order.
  - This is the standard duality in which a point of de Sitter space is a geodesic of the hyperbolic plane, named by its two ends on the boundary (Czech, Lamprou, McCandlish & Sully 2015, "kinematic space").
- **(c) The free lunch: Pythagoras.**
  - In reality, ρ² = D² + σ²: the lean is the hypotenuse.
  - In the order, D² = ρ² + τ²: the depth is the hypotenuse.
  - On the surface the triangle collapses.
  - And 4·Area(A, s*, q) = σ² in every frame, because the frame changes that fix A (Lorentz boosts) keep area. **The triangle's area is the cell's one invariant.**
- **(d) The asymptote is the same law.** On a level of reality the area is fixed, so |q s*| · |A s*| = σ²/2. The gap from the cell to its setpoint and the setpoint's distance down the cone are inversely proportional. As the setpoint deepens the gap shrinks, and it never reaches zero. "the edges never really meet" is Pythagoras on a level of reality. This is FORMAL-MODEL Theorem 13.1's gap σe^(−t), now read off a triangle.
- **(e) The cell and its image share one triangle.** The mirror m(q) is a point of the order with τ = σ. It has the same setpoint, and the same triangle area. Each point of reality and its image in the order are triangulated on the same point of the surface.
- **(f) Coordinates.** q corresponds one-to-one to (σ, θ_q, α), with D = σ cot α and ρ = σ / sin α.
  - As the cell nears the cone (ρ → D), α → 0. Its window closes onto its setpoint's direction, and its two horizon points merge into one.
  - Far from the cone, at A's level (D = 0), the window is a half circle.

**Proof.**
- (a) s* − q = ((ρ − D)/2)(1, −u_q), which is null and future-directed.
- (b) Solve ⟨λk − q, λk − q⟩ = 0, which gives λ = σ²/(2⟨k, q⟩). This needs ⟨k, q⟩ = ρ cos(θ − θ_q) − D > 0. The least λ is at θ = θ_q: (ρ² − D²)/(2(ρ − D)) = (ρ + D)/2.
- (c) In q's plane, with v = D + ρ, s* = (v/2)(1, 1). So Area = ½|det(s*, q)| = (v/4)(ρ − D) = σ²/4. Boosts have determinant 1.
- (d) |A s*| = v/√2 and |q s*| = (ρ − D)/√2, and their product is (ρ² − D²)/2. On a level, ρ − D = σe^(−t) and ρ + D = σe^(t).
- (e) m(q) = (ρ, D·u_q) has the same D + ρ, and ⟨m, m⟩ = −(ρ² − D²).
- (f) cos α = D/ρ, and σ² = ρ² sin²α. ∎

**Checks.** `notes/model-update-20261109/py/test_triangulation.py`, 8 tests, all passing:
- the setpoint lies on the cone and is joined to the cell by light;
- it is the first point of the order the cell can reach (brute force over 720 directions);
- 4·Area = σ², the same in boosted frames;
- Pythagoras holds on both sides;
- gap times setpoint depth stays constant along a level;
- the mirror shares the setpoint;
- the window closes as the cell nears the cone.

**What it settles: the language.**
- **The triangle needs no new primitive.** It is the cell q, the axiom A and the setpoint s*. The cell fixes s* (the free lunch), and four times the triangle's area is σ².
- **"With respect to the axiom" has exact content.** A cell's place relative to A is its setpoint (which consequence of A it faces), its gap (how far it stands from that ideal), and its window (how much of the order it can reach). Only the area is the same in every frame. The split into gap and setpoint depth is the one in A's own frame, the frame whose axis is the balance.
- **[READING] The authors he names.**
  - Bach's setpoint is s*: the point of the ideal that the cell regulates toward. Its regulation error is the gap |q s*|, which can be reduced on a level of reality but not removed.
  - Levin's geometric free lunch is (c) and (d): Pythagoras gives the third side, and the asymptote with it, for nothing.
  - These are readings of his words about those authors, which are his. No source of theirs was checked here.
- **[READING] A prediction, untested.** On a level, a small gap needs a deep setpoint. A cell that faces a constitutive setpoint, shallow and near A, stands far from the ideal. A cell that faces a material setpoint, deep down, can come close.
- **Two cells, in Davidson's sense of triangulation** (two creatures and a shared object; Davidson, "Rational Animals", 1982). Two cells' windows overlap on the surface iff |θ_J − θ_K| < α_J + α_K, and the overlap is the arc of the order both can reach. [READING] This is close to his earlier "the alpha is in finding the exact overlap, and the intersection" (how-will-reasons.md line 257). It is not formalised further here.

## 3. What is refuted

- **X1. Withdrawn as first stated (09:10).** The first version refuted "any field, potential or kernel" by which the inside acts on reality. Only a field that *signals* from the order is ruled out (R2). A constraint field is allowed and is proved in R8. Gemini's Poisson-kernel surface potential was of that kind, though its details were muddled. The agent's own Φ(θ) is admissible as a constraint, not as something cells receive.
- **X2. Gemini: reality is computational irreducibility and the order is reducibility, because "points fly apart faster than light signals from the origin `A` can ever catch up to them".** Refuted twice:
  - no signal from A reaches reality at all, so it is not a race (R2);
  - irreducible-looking behaviour occurs inside a single source's cone (R5(d)).
- **X3. "Inevitable" complexity under every rule.** Refuted for dissipative rules (R5(c)).
- **X4. Gemini's derivation of the persuasion coupling χ_J·χ_K from Onsager reciprocity and fluctuation and dissipation.** It is not a derivation. R7 gives the bound without it; the product is one form among many that meet the bound.
- **X5. Gemini's PageRank ratchet with "zero free parameters".** PageRank has a damping parameter, and it would change y's ruled meaning.
- **X6. Version 8 statements made false by P-Q1 and R2.**
  - THE-SPACE §3 heads the inside "reality's levels".
  - FORMAL-MODEL §12.0 reads reality as the inside.
  - PROOF-DYNAMICS places the network's cells inside the cone (reference leans at 0.8 of reach). Under P-Q1 they belong in reality.
  - Version 8's one coupling, active cells pulling facts' clouds, runs from the cells to the facts. Once the cells are in reality, that is the allowed direction (R2(b)). The law has no coupling the other way, and R2 says it must never have one.
- **X7. The agent's earlier proposal that a cell "sees the factspace through its dividing line"** (`UPDATE-FROM-GEMINI-THREAD.md` U3). This survives as geometry and fails as perception (R3(a)).

## 4. What is still open, now narrower

1. **Information preservation.** Do reality's rules preserve information? R5's "inevitable" and R6(a) need it.
2. **P-S.** Is the only source a cell has about the order other cells' signals? Or can it witness source events too? R3(d) needs this to give "only through persuasion".
3. **The first-order term.** There are two parts. One is the field E of R8: what reality's cells feel of the order's total, and what content ρ counts. The other is the picture term F(x, Π) of R3. Both are laws to write, and then to test through the ml-pipeline gates.
4. **The shape (D-5).** R1(b, c) and R4(a, c) use the round section. R2, R3, R4(b), R5, R6 and R7 hold for any section.
5. **Q2.** In the order, a position is a point of the order, so it cannot move. A fact changes position only when what rests on it changes, and then it is registered again. This follows from the definitions once the inside is the order (R6(d)). It stays listed because the 08:46 reply picked nothing.
6. **Q4, Q5, Q7 and Q8 of the earlier file stand as they were.** Q3 is settled as geometry by R2(b), and Q6 by R7(d), each under the premises named there.

## 5. What this does to the model, when BG-7 allows

- Rename "reality's levels" (THE-SPACE §3) and correct FORMAL-MODEL §12.0, by P-Q1.
- Add R1 to R7 as theorems with their premises, and the checks to the model's test suite.
- Move the agentic cells to reality. Couple them to the order in two ways:
  - through the constraint field of R8, which carries the totals, exactly;
  - through each cell's picture Π (R3), which carries the details, stale.
- No coupling may carry a signal from the order (R2). Couplings from the order's deterministic part may act at once (R8(e)). The registered part may act only through conserved totals.
- Retire facts' motion as clouds inside. Facts are registered in the order, from reality (R2(b), R6(d)).
- Keep Theorem 13.1. With reality on the outside, it now carries E107 directly.

## 6. Citations

These were checked against OpenAlex on 2026-11-09.

- E. C. Zeeman, "Causality implies the Lorentz group", J. Math. Phys. 5 (1964) 490, doi:10.1063/1.1704140.
- S. W. Hawking, A. R. King, P. J. McCarthy, J. Math. Phys. 17 (1976) 174, doi:10.1063/1.522874.
- D. B. Malament, J. Math. Phys. 18 (1977) 1399, doi:10.1063/1.523436.
- R. Penrose, "Conformal treatment of infinity" (1964), republished in Gen. Rel. Grav., doi:10.1007/s10714-010-1110-5. OpenAlex dates the republication 2010; FORMAL-MODEL gives 2011.
- J. de Boer, S. N. Solodukhin, Nucl. Phys. B 665 (2003) 545, doi:10.1016/s0550-3213(03)00494-2.
- S. Wolfram, Rev. Mod. Phys. 55 (1983) 601, doi:10.1103/revmodphys.55.601; and "Random sequence generation by cellular automata", Adv. Appl. Math. 7 (1986) 123, doi:10.1016/0196-8858(86)90028-x.
- N. Margolus, "Physics-like models of computation", Physica D 10 (1984) 81, doi:10.1016/0167-2789(84)90252-5.
- T. Toffoli, N. Margolus, "Invertible cellular automata: a review", Physica D 45 (1990) 229, doi:10.1016/0167-2789(90)90185-r.
- G. A. Hedlund, Math. Systems Theory 3 (1969) 320, doi:10.1007/bf01691062. This is background on when a cellular automaton is invertible; no result above uses it.
- T. M. Cover, J. A. Thomas, *Elements of Information Theory*, Wiley, doi:10.1002/0471200611. Data processing.
- C. H. Bennett, "Logical depth and physical complexity". OpenAlex matched it only as uncertain, to a 1990 Oxford chapter (doi:10.1093/oso/9780198537748.003.0008); the year needs checking. No result above uses it; it is the standard name for an object that is short to describe and slow to generate, which is the case in R5(d).
- M. Li, P. Vitányi, *An Introduction to Kolmogorov Complexity and Its Applications* (Springer). Not found in OpenAlex; cited from memory, for the counting bound and symmetry of information.
- B. Czech, L. Lamprou, S. McCandlish, J. Sully, "Integral geometry and holography", JHEP (2015) 175, doi:10.1007/jhep10(2015)175. Kinematic space: the geodesics of the hyperbolic plane form de Sitter space (R9(b)).
- D. Davidson, "Rational Animals", Dialectica 36 (1982), doi:10.1111/j.1746-8361.1982.tb01546.x. Triangulation of two creatures and a shared object (R9).
- K. Ludwig, "Triangulation Triangulated" (De Gruyter, 2011; OpenAlex dates it so, with a likely match), doi:10.1515/9783110326833.69. It separates the trigonometric sense of triangulation from Davidson's sense.
