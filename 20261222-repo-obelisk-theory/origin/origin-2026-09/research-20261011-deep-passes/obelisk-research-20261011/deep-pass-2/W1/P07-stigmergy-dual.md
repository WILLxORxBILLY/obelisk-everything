# W1 · Lens P07 · Stigmergy through the ruled interior

**Status: PROPOSED research. Nothing here is Obelisk theory** (CANON §0 rule 1). Every assumption that no ruling supplies is marked **ADDED**. No driving law, drawing rule, normalization, measurement method or work law is selected (S27, §12, S45, S30). Nothing computes or sets A (S41). The interior share ι is never a reading. It never enters L3, V or the State Law, and it is never called compatibility (§3b limits). Everything below is interior accounting.

**Lean:** `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/P07Stigmergy.lean` (namespace `Obelisk.Deep2.P07`). The check status is at the end of this file (section 5).
**Numerics:** a pure-Python Monte Carlo (60k uniform points in the cone) checked every closed form below. On 120 random pairs, the coupling criterion of (a) agreed with sampled overlap 120/120. The interaction range θ\*(ρ) held at ±4° for ρ = 0.25, 1, 3. The saturation ceiling of (c) held for rings at ρ = 0.25, 1, 3, 20: 0.359 vs 0.360, 0.751 vs 0.750, 0.937 vs 0.9375, 0.998 vs 0.998. A full-carving case at A's own level gave 1.000.

---

## 0. The move common to all three candidates (plain)

Pass 1 treated the *drawn state space* as the shared medium (C07). That needed an ADDED drawing rule and produced order-theory facts under new names. Pass 2 has a **ruled** shared object that needs no drawing rule: the dual interior I(σ) and the directions at A, Cdir(σ). Every content in one space carves the same cone, measured from the same A. So the interior is literally shared.

The stigmergy conjecture reads: "Work changes a shared object or environment, and that change affects subsequent work." It gets an exact form here with **no driving law**:
- *the shared object* is I(σ);
- *work* is a content's shrink or growth event (the two-routes law already says these are the only ways IRV moves). **ADDED reading.**
- *affects subsequent work* means the change alters how much interior residual a *later* event of *another* content can release. This is the **leverage**. **ADDED reading and name.**

What is new is not the order theory but the **geometry of who-affects-what between contents** (in theory words: which contents' carvings interact). This geometry turns out to be decided by a Lorentzian inequality hidden inside the ruled Euclidean pairing. It yields a closed-form **interaction range** that grows with relative departure, and a tight **saturation ceiling** for the shared interior.

Notation, used throughout. For a place p = (x, h): its vector from A is v(p) = (x, s) with s = 1 − h (the cone radius at p's height). The ruled pairing is ⟨⟨q,p⟩⟩ = ⟨x_q, x_p⟩ + s_q s_p. r = axisDist. departure = r − s. **Relative departure** ρ(p) := departure / s = r/s − 1 (for h < 1; ρ = ∞ at A's own level h = 1). The **carving** of p is C_p := {q ∈ cone : ⟨⟨q,p⟩⟩ < 0}, so cone \ I(σ) = ⋃_{e∈σ} C_{place e} (Breakthrough `carved_eq_iUnion`).

---

## P07-stigmergy-dual-a · Interior stigmergy is exactly carving overlap, decided by a Lorentzian test with a closed-form interaction range

### Plain statement
Two departing contents in one space influence each other through the shared interior **exactly when their carvings of the cone overlap**. Whether they overlap is decided by their directions from A alone:
- they are **independent** (carvings disjoint) exactly when some positive mix of their two directions from A falls inside the 45° cone. Call this "they compensate": their departures balance across the axis;
- one is **masked** by the other (its carving lies inside the other's) exactly when its direction lies in the span of the cone and the other's direction;
- otherwise they are **coupled**.

The independence test reduces to one inequality in the places' coordinates. It is a *Lorentzian* inequality: the 45° cone is also the light cone of the form r² − s². For two contents at the same height with the same relative departure ρ, they are coupled exactly when their angle apart around the axis is below the **interaction range θ\*(ρ) = 2·arccos(1/(1+ρ))**.

Near the surface (ρ → 0) the range shrinks to zero (≈ 2√(2ρ)): nearly compatible contents interact only with contents in nearly the same direction. At ρ = 1 (departure equal to the cone radius) the range is 120°. At A's own level the range is 180°: every pair interacts except exact opposites.

**Stigmergy theorem (locality):** one content's shrink or growth event changes another content's leverage only if the two are coupled within the interior the rest leaves. A shrink never lowers the other's leverage; a growth never raises it. Hence the interior residual is additive over the components of the coupling graph, and influence through the interior never jumps across a gap wider than θ\*.

### Formal statement (gloss on every line)
| # | Line | Plain gloss |
|---|---|---|
| a1 | `C_p := cone \ I({p})` | the part of the cone that p opposes (ruled objects; ADDED name "carving") |
| a2 | `lev(c; σ) := vol(I(σ∖c) \ I(c)) = vol(C_c ∩ I(σ∖c))` | **leverage** of content c: the interior residual that c alone holds, i.e. what c's ceasing would release (ADDED name) |
| a3 | `vol(cone \ I(σ)) = vol(cone \ I(σ∖c)) + lev(c; σ)` | **screening:** c acts on the shared residual only through the interior the rest leaves (Lean `carved_insert`) |
| a4 | `Indep(p,p') :⟺ ∃ a,b ≥ 0, a+b > 0, a·v(p) + b·v(p') ∈ K` (K the untruncated 45° cone ‖x‖ ≤ s) | the two compensate: a positive mix of their directions from A lies in the cone |
| a5 | `Indep(p,p') ⟺ C_p ∩ C_{p'} = ∅ ⟺ vol(C_p ∩ C_{p'}) = 0` | independence is exactly disjoint carving. ⇒ is Lean `carvings_disjoint_of_compensate`. ⇐ is derived: separate the convex cone {(⟨⟨q,p⟩⟩, ⟨⟨q,p'⟩⟩) : q ∈ K} from the open negative quadrant (a Gordan alternative), then use self-duality of K. The volume form holds because a nonempty overlap is relatively open in a convex body |
| a6 | `Mask(p,p') :⟺ p ∈ Cdir({p'})` and `Mask(p,p') ⟺ C_p ⊆ C_{p'}` | p is masked by p': its direction lies in the span of the cone and p'. ⇒ is the ruled certificate (`interior_certificate`). ⇐ is the bipolar theorem (derived) |
| a7 | `κ(p,p') := r r' cos(θ − θ') − s s'`, `L(p) := √(r² − s²)` | the Lorentz product of the two directions, and a departing place's Lorentz length. L(p) > 0 exactly when departure > 0, since L² = departure·(departure + 2s). Derived quantities, ADDED names |
| a8 | `Indep(p,p') ⟺ κ(p,p') ≤ −L(p)·L(p')` (both departing) | **closed-form test.** Proof: the mix w = t v + (1−t) v' lies in K iff its Lorentz square t²L² + 2t(1−t)κ + (1−t)²L'² ≤ 0. A quadratic with positive end values has a non-positive interior value iff κ ≤ −L L' (derived, MC-checked 120/120) |
| a9 | same height, same ρ: `Indep ⟺ |θ − θ'| ≥ θ*(ρ) := 2 arccos(1/(1+ρ))` | **interaction range** (derived from a8: (1+ρ)cos(Δ/2) ≤ 1; MC-checked) |
| a10 | if neither `C_c ∩ C_{d,t′}` nor `C_c ∩ C_{d,t}` meets `I(rest)` in positive volume, and the rest is unchanged, then `lev(c; σ_t) = lev(c; σ_t′)` | **locality:** d's event cannot change c's leverage unless they are coupled within the rest's interior |
| a11 | d moves in (RayDom d d_old) ⇒ `lev(c; …d…) ≥ lev(c; …d_old…)`; generally `I(R₀) ⊆ I(R₁) ⇒ lev(c;R₀) ≤ lev(c;R₁)` | **sign law:** others' inward work never reduces c's leverage, and others' outward work never raises it (Lean `lev_mono`, `lev_of_inward`) |
| a12 | the components G₁…G_m of the coupling graph give `IRV(σ) = Σ_j IRV(G_j)` | additivity across uncoupled groups (derived from a5) |

### What it adds
- The first **formal stigmergy statement in the theory that needs no drawing rule and no driving law**. The shared object is ruled (I). "Affects subsequent work" becomes a theorem about leverage, with an exact *when* (coupling) and an exact *sign* (shrink raises, growth lowers).
- A **relation between contents** (independent / masked / coupled). The theory had none: content relations so far were only "same ray". It is computable from coordinates.
- A **hidden Lorentzian structure**: the ruled Euclidean pairing's duality questions about two expressions are answered by the form r² − s², whose light cone is the 45° cone. This is a new handle on why the 45° cone behaves specially. It is offered as an observation only: the 45° meaning stays OPEN (§3b).
- A **closed-form interaction range** θ\*(ρ), monotone in relative departure: departure widens the reach of a content's influence through the interior.

### Requires
The ruled pairing, I, Cdir, the two-routes law, ray dominance, and A10 across moments (all §3b). Content identity across records (already ADDED in pass 1). Finitely many expressions per state for a12 and for outermost places.

### ADDED assumptions
1. ADDED reading: "work" = a content's shrink or growth event between two records; "affects subsequent work" = changes another content's leverage. This is an accounting reading, not a law of motion.
2. ADDED names: carving, leverage, independent / masked / coupled, compensate, Lorentz product κ, Lorentz length L, interaction range θ\*, coupling graph.
3. ADDED (a12 only): finitely many expressions per state.
No ADDED dynamics, drawing rule or normalization.

### Rulings touched / conflicted
§3b: uses the core only. ι is not a reading, and nothing enters L3/V. S27 is untouched: no driving law. S41: A only serves as the origin of directions, never computed. S48 is not used ("agent" is avoided; the statements are about contents, which nest freely). §2 "No additional modeled interior is required merely because the reference cone has an interior" is already superseded in effect by the §3b ruling, and nothing more is added. **No conflict.**

### Open items served
**Stigmergy** (main): an exact conditional form with a proved locality and sign law. **Interior and its residual**: the internal structure of IRV across contents. **Meaning of 45°**: a Lorentzian observation, offered as data and not as a ruling. **Internal motion**: coupling is a medium through which one content's motion can matter to another without a direct link.

### Theorem it enables (Lean-precise)
```
theorem lev_unchanged_of_uncoupled (c d d' : Point) (R : Set Point)
    (h  : volume (carvedBy c ∩ carvedBy d  ∩ exprInterior R) = 0)
    (h' : volume (carvedBy c ∩ carvedBy d' ∩ exprInterior R) = 0) :
    lev c (insert d R) = lev c (insert d' R)
```
Gloss: if c is uncoupled from d's old and new places within the rest's interior, d's event leaves c's leverage unchanged. Already in Lean: `carvings_disjoint_of_compensate`, `carved_insert`, `lev_mono`, `lev_of_inward`. Next steps: `indep_iff_lorentz` (a8) and its converse via a 2-D separation.

### Falsifier
- *Mathematical:* one pair satisfying κ ≤ −L L′ whose carvings share positive volume. 120 random pairs gave none.
- *Empirical (HYPOTHESIS HY-P07a):* in a system mapped against one A with many contents, the dependence between one content's departure change in a window and another's in the next window is concentrated on interior-coupled pairs. Pairs beyond θ\*(ρ) show no more such dependence than a shuffled baseline. **Falsified by** equal lagged co-movement for coupled and independent pairs. It is falsified more strongly if the co-movement range does *not* widen with relative departure. **Systems:** any multi-component system with a declared mapping and a fixed reference, for example a population of molecular species measured against a reference expression profile, a multi-robot structure built toward a fixed target form, or an array of coupled oscillators with a declared phase/amplitude mapping.

### Nearest prior work
- Gordan's and Farkas' theorems of the alternative for cones.
- The second-order (Lorentz) cone, its Euclidean self-duality and its Jordan-algebra spectral decomposition (departure = −λ_min, already noted in CANON §4).
- Causal relations in Minkowski space: the test a8 is "v and −v′ causally related" after normalizing.
- Coverage functions.
- The stigmergy literature: Grassé 1959; Theraulaz & Bonabeau 1999; Heylighen 2016 (PW23). These are qualitative response-rule models.

**Where it differs:** prior work gives the tools (the alternative, cone duality) but no notion of *interaction between expressions mediated by a reference cone at a fixed apex*. Nor does it give the departure-dependent interaction range. The stigmergy literature specifies response rules. This candidate specifies **no response rule** and still proves when and with what sign a medium-mediated effect exists.

### Why it could be a breakthrough
It closes the stigmergy item in the strongest form the theory currently allows without selecting dynamics. Every dynamics later chosen for an application must respect the locality and sign law. The Lorentzian test exposes a second geometric structure inside the ruled pairing. It gives the theory its first relation between contents and its first scale of interaction (θ\*). Both are testable.

### Why it is not known math relabelled
The tools are known: Gordan, cone duality, coverage additivity. The **results are about the theory's own objects and are not in any source**:
- the coupling relation between *expressions* in A's space;
- the reduction of a Euclidean-duality question to the Lorentz inequality κ ≤ −LL′ *in departure coordinates* (L² = departure·(departure + 2·cone radius));
- the interaction range θ\* as a function of *relative departure*;
- the locality and sign law for leverage across consecutive windows.

Pass 1's C07 used a drawn medium and closure facts. Here the medium is ruled and the content is quantitative geometry.

**Self-score: 6.5/10.**

---

## P07-stigmergy-dual-b · Release is cooperative, carving is crowding: the held residual and the order law across successive windows

### Plain statement
Within the shared interior, **carving crowds and release cooperates**. Each new departing content carves less when others have already carved: the marginal carving of a place never grows as the state gains expressions. Each release (a content ceasing or moving in) frees *more* when coupled contents have already released: a content's leverage never falls as others move in.

Define the **depth** of a point of the cone as the number of contents opposing it. The **held residual** is the interior residual of depth ≥ 2. No single content's work can release any held residual. A window in which j contents shrink and none grows releases only points of depth ≤ j, and only points whose every carver is among those j.

Across successive windows the *total* release of a set of contents is fixed, but its *distribution* depends on order. A content that releases later frees at least as much as it would have earlier. The excess equals the volume it shares with the contents that released in between, inside the rest's interior. This is the stigmergic order law: earlier work on the shared interior pre-conditions later work.

### Formal statement (gloss on every line)
| # | Line | Plain gloss |
|---|---|---|
| b1 | `m_σ(q) := #{c : q ∈ C_{c,σ}}` (outermost places, finite σ) | depth: how many contents oppose cone point q (ADDED name) |
| b2 | `Held(σ) := vol{q ∈ cone : m_σ(q) ≥ 2} = IRV(σ) − Σ_c lev(c;σ)` | held residual: residual no single content holds alone (ADDED name; derived identity) |
| b3 | `μ_σ(p) := vol(I(σ) ∩ C_p) = IRV(σ ∪ {p}) − IRV(σ)` | marginal carving of a new expression at p (Lean `carved_insert` gives the identity) |
| b4 | `σ ⊆ σ' ⇒ μ_{σ'}(p) ≤ μ_σ(p)` | crowding: carving is submodular across contents |
| b5 | `S ⊆ T ⊆ N∖{c} ⇒ lev(c; N∖S) ≤ lev(c; N∖T)` | cooperation: release is supermodular. c frees more after more others have released (Lean `lev_mono`) |
| b6 | window with shrink set J and no growth event: `IRV(t′) − IRV(t) ≤ vol{q : ∅ ≠ carvers_{t′}(q) ⊆ J}` | a window releases only points whose every carver shrank in it (derived from the two-routes law, pointwise) |
| b7 | windows W₁…W_n, each with exactly one content ceasing (or reaching the surface) and nothing else changing: `Σ_k rel(W_k) = IRV(σ_0) − IRV(σ_n)` for every order, and for c's window `rel_c = vol(C_c ∩ I(not yet released))` | order law: total fixed; each content's share grows with the number of coupled contents released before it |
| b8 | for two contents c, d in that sequence: `rel_c(c after d) − rel_c(c before d) = vol(C_c ∩ C_d ∩ I(others still carving))` | the order effect is exactly their coupled overlap. It is zero iff they are uncoupled within the rest (links to a5, a8) |

### What it adds
A quantitative account of how the interior residual is distributed among contents and windows. It adds three things the two-routes law does not have: the held residual, the depth bound on what a window can release, and the order law. It gives "subsequent work" a measurable dependence on earlier work by other contents.

### Requires
Candidate (a)'s leverage. The ruled two-routes law, ray dominance, and A10 across moments. Finitely many expressions per state.

### ADDED assumptions
1. Same reading of "work" as in (a).
2. ADDED names: depth, held residual, marginal carving, release.
3. ADDED: finitely many expressions per state.
4. ADDED (b7): "nothing else changes" in each window (a bookkeeping hypothesis, not a law).

### Rulings touched / conflicted
None in conflict. IRV and release stay outside readings (§3b). No order of events is predicted (S27).

### Open items served
Stigmergy (the order law); the interior and its residual (held residual); internal motion (the order of releases is an internal pattern that IRV's total cannot see; compare pass-1 C12).

### Theorem it enables (Lean-precise)
```
theorem release_supermodular (c : Point) {S T : Set Point} (hST : S ⊆ T) (R : Set Point) :
    lev c (R \ T) ≥ lev c (R \ S)
```
Gloss: removing more of the rest (more releases) never lowers c's leverage. This is a corollary of `lev_mono` and `exprInterior_anti`. Next: the depth bound b6 on `Placement` with `ShrinkEvent`.

### Falsifier
- *Mathematical:* a window whose IRV fall exceeds the volume of points all of whose carvers shrank.
- *Empirical (HYPOTHESIS HY-P07b, a test of stigmergy proper):* if contents release independently, a region of depth k is released only after the last of k independent shrink events, so its expected release time grows with k. **Stigmergic co-release** predicts that coupled contents' shrink events cluster in time, so held residual is released in fewer windows than the independent-maximum prediction. **Falsified by** release times of depth-k regions that match the independent prediction, for all k, in a system claimed to coordinate through the medium. **Systems:** collective construction or repair with mapped components (robot swarms, self-assembling materials under a target form), and community or network relaxation after perturbation with mapped components.

### Nearest prior work
Submodularity of coverage functions (Nemhauser, Wolsey & Fisher 1978; Fujishige); supermodular games (Topkis 1979); Shapley values (order-dependent marginal contributions); pass-1 C06 (two routes) and C07 (the ratchet). **Where it differs:** coverage submodularity is the tool. The depth bound per window, the order law tied to the theory's own events (Ceased/Inward), and the identification of the order effect with interior coupling (b8 ↔ a8) are new for the theory.

### Why it could be a breakthrough
It turns the two-routes law (which events) into an account of *how much and in what order*. That is the minimum structure any future work law (§5 density: "the energy required to reduce a unit of residual space") would have to be consistent with for the interior.

### Why it is not known math relabelled
Honestly, b4 and b5 *are* standard coverage facts. The candidate is offered for b6–b8, which are statements about windows, shrink sets and orders of the theory's own events, plus their link to the Lorentz coupling test. **This is the weakest of the three on novelty.**

**Self-score: 4.5/10.**

---

## P07-stigmergy-dual-c · The saturation ceiling of the shared interior, and silencing

### Plain statement
However many contents share one space, the share of the cone they can carve together is capped by the **most departed** content's relative departure:

**ι(σ) ≤ 1 − 1/(1 + ρ_max)²**, where ρ_max is the largest relative departure (departure divided by the cone radius at that height).

The cap is tight: contents spread all around the axis at relative departure ρ approach it. A single content carves at most ½ (ruled), but a crowd can reach the ceiling. At ρ_max = 1 the ceiling is ¾; as ρ_max → ∞ it tends to 1. Consequently:
1. **No full carving below A's level.** If no expression sits at A's own height, ι < 1 strictly.
2. **Full carving criterion.** For finitely many expressions, ι = 1 exactly when the expressions at A's own height point in directions not all inside one open half-turn around the axis. For example, input and output both at A's level carve everything, which matches the ruled remark that at A's own level input opposes output.
3. **Silencing.** Once the contents surround the axis at relative departure ρ (their directions span the round cone of slope 1 + ρ), every later content with relative departure ≤ ρ carves nothing. Earlier work has made later work of lesser departure invisible in the interior.

### Formal statement (gloss on every line)
| # | Line | Plain gloss |
|---|---|---|
| c1 | `ρ(p) := r/s − 1` (h < 1); `K := 1 + ρ_max`; hypothesis `∀ p ∈ X, r_p ≤ K s_p` | every expression's slope from A is at most K (relative departure at most K − 1) |
| c2 | `core K := {q : 0 ≤ h ≤ 1, r_q ≤ s_q / K}` | the inner round cone of slope 1/K under A (ADDED name) |
| c3 | `K ≥ 1 ⇒ core K ⊆ I(X)` | nothing of slope ≤ K opposes the inner cone of slope 1/K (Lean `core_subset_exprInterior`; it is cone duality `dual_roundCone`) |
| c4 | `vol(core K) = π/(3K²)` | its volume (Lean `volume_core`) |
| c5 | `vol(cone \ I(X)) ≤ vol(cone \ core K)`, i.e. `ι ≤ 1 − 1/K²` | the saturation ceiling (Lean `carved_le_ceiling`, plus c4 and `volume_cone`) |
| c6 | tightness: `sup{ι(X) : finite X, ρ_max(X) ≤ ρ} = 1 − 1/(1+ρ)²` | rings of n equally spaced contents approach it (derived; MC 0.751 vs 0.750 at ρ = 1) |
| c7 | finite X: `ι(X) = 1 ⟺ {x_p : p ∈ X, h_p = 1}` lies in no open half-plane | full carving needs expressions at A's own level that surround the axis (derived: Cdir(X) is pointed unless such a line exists; Gordan) |
| c8 | `Cdir(X) ⊇ roundCone(1+ρ) ∧ ρ(p) ≤ ρ ⇒ μ_X(p) = 0` | silencing (the ruled certificate applied to the ring's span) |

### What it adds
The first **global quantitative bound** on the interior residual in terms of departures, beyond the ruled single-expression ½. It gives a criterion for the extreme ι = 1, which only the constitutive end (A's level) can reach. It gives a precise sense in which a surrounding crowd silences later, less departed contents.

### Requires
The ruled I and Cdir, ι, and the one-expression ½ bound (for comparison only). Finitely many expressions for c6 and c7.

### ADDED assumptions
1. ADDED names: relative departure ρ, core, ceiling, silencing.
2. ADDED: finitely many expressions per state (c6, c7).
3. Reading c8 as "stigmergic silencing" is ADDED interpretation. The statement itself is a theorem.

### Rulings touched / conflicted
No conflict. The result bears on the ruled remark "at A's own level input opposes output and local opposes global" (§3b): c7 shows such opposite pairs are exactly what saturates the interior. The 45° meaning stays OPEN. c3 uses only that the cone's slope is 1, so the inner cone has slope 1/K.

### Open items served
Interior and its residual (bounds and extremes). Stigmergy (silencing: earlier work fixes whether later work registers). Indirectly the H1 discussion, since a dual question ("is ι ever 1?") now has an exact answer.

### Theorem it enables (Lean-precise)
```
theorem iotaE_le_ceiling {K : ℝ} (hK : 1 ≤ K) (X : Set Point)
    (hX : ∀ p ∈ X, p.2 ≤ 1 ∧ ‖p.1‖ ≤ K * (1 - p.2)) :
    iotaE X ≤ 1 - 1 / K ^ 2
```
This combines `carved_le_ceiling`, `volume_core` and `volume_cone`. The set and volume forms are proved; only the real-number assembly remains.

### Falsifier
- *Mathematical:* any finite X with ι(X) > 1 − 1/(1+ρ_max)². The MC check found none (300 random contents with ρ ≤ 1 gave 0.739 ≤ 0.75).
- *Data-consistency (applications):* an application that reports places and an interior share above the ceiling for its own places has inconsistent records. The check is analogous to the State Law's incompatibility flag, but it is never a reading.
- *Empirical (HYPOTHESIS HY-P07c):* in systems whose interior share approaches its ceiling, subsequent change in ι comes from the most departed contents (raising ρ_max) or from releases, not from new contents of lesser departure, which are silenced. **Falsified by** sustained ι growth near the ceiling with no rise in ρ_max. Strictly that is impossible by c5, so it would show a mapping error. The informative version is the *rate*: HY-P07c predicts that the share of new expressions that carve anything falls to zero as ι nears the ceiling. **Systems:** any mapped multi-component system with many contents (molecular populations against a reference profile, collective structures against a target form).

### Nearest prior work
Duality of circular cones (Research.lean `dual_roundCone`: the dual of slope k is slope 1/k); spherical cap covering; Gordan's alternative; the ruled ½ bound. **Where it differs:** the ceiling is stated in the theory's own coordinate (relative departure). It is tight, and it links the extreme ι = 1 to expressions at A's level that surround the axis. None of this is in pass 1 (C01 had the single-expression bound only).

### Why it could be a breakthrough
It gives the interior residual a **capacity law**: a crowd of contents can carve the shared interior only up to a ceiling set by the most departed member, and only the constitutive end can exhaust it. This is the interior's first statement that distinguishes "many small departures" from "one large departure".

### Why it is not known math relabelled
c3 is cone duality (known, and already in the project). The **ceiling in relative-departure form, its tightness, the full-carving criterion at A's level, and silencing** are new results for the theory's own objects. They are not restatements of a definition.

**Self-score: 5.5/10.**

---

## 4. How the three fit together
(a) says *when* one content's work affects another's through the interior (coupling, decided by κ ≤ −LL′, with range θ\*(ρ)) and *with what sign*. (b) says *how much* and *in what order* (held residual, order law), and its order effect is exactly (a)'s coupled overlap. (c) says *how far* the shared interior can be carved at all (ceiling 1 − 1/(1+ρ_max)²) and when later work is silenced. All three need only ruled objects plus bookkeeping names. None selects dynamics.

## 5. Lean status
File: `lean-test/Obelisk/Deep2/P07Stigmergy.lean`. It holds `carvings_disjoint_of_compensate`, `carved_insert`, `lev_mono`, `lev_of_inward`, `pair_nonneg_of_slopes`, `core_subset_exprInterior`, `volume_core` and `carved_le_ceiling`, with `#print axioms` lines. **Check result: EXIT_STATUS=0, no `sorry`. All seven `#print axioms` lines show only `[propext, Classical.choice, Quot.sound]`.** Only linter warnings remain (deprecated names, one unused hypothesis).

**Derived only (not in Lean):**
- the converse of a5 (overlap ⇒ no positive mix in the cone: Gordan separation);
- the bipolar half of a6;
- the Lorentz test a8 and the range a9 (algebra, checked by Monte Carlo);
- a10 and a12 as stated;
- b6–b8;
- the tightness c6 and the full-carving criterion c7.

**Lean-proved:** a3 (screening identity), the ⇒ half of a5, a11 (sign law), b5 (the release monotonicity behind supermodularity), c3, c4 and c5 (ceiling, set and volume forms).
