# W1 / L04: Work, energy, information

**Wave 1 (diverge). Lens L04. Every item here is PROPOSED. None of it is Obelisk theory.** Will's standing rule: "Do not present your added laws as my theory." Anything no ruling supplies is marked **ADDED**. No web search was used. Lean file: `lean-test/Obelisk/Deep/L04Work.lean` (status at the end).

**Starting point.**
- §5 (S30): "Density describes the energy required to reduce a unit of residual space."
- §5 keeps five quantities distinct: L2, available capacity, supplied work, required work and change in residual volume.
- No law is selected.
- PW26 warns about direction: reducing residual resembles ordering, and ordering costs work.

The three candidates nest:
- **a** gives density a definite form as a field over the exterior, and required work as an integral over the residual swept.
- **b** lets that field depend on the configuration left behind. This is where stigmergy and work cycles enter.
- **c** reduces the field to one function of the gap, and shows when energy alone forces H1.

Each one keeps the five §5 quantities distinct.

**Direction check (PW26), common to all three.** In every candidate, *reducing* residual is what requires energy. That is the direction of compression work: pushing a boundary inward against a pressure. The classical quantity "energy per unit volume reduced" is a pressure. So S30's "density" has the dimensions and the direction of a pressure, not of a fall toward equilibrium. That is a reading, not a selected law.

---

## L04-work-a. Density as a field over the exterior; required work as the density-weighted volume swept

**Plain.**
- Give each place outside the cone a density: the energy required to remove one unit of residual volume at that place.
- The energy required to reduce the state space from one region to a smaller one is the density added up over the region removed.
- The density-weighted residual is the *work gap*. It is the energy required to bring the whole residual down to the cone.
- With one density everywhere, the work gap is a fixed multiple of the gap and adds nothing new.
- With a density that varies from place to place, S30's two qualitative sentences become theorems:
  - "the same change in residual volume can require different work";
  - "a reduction in the work required does not, by itself, reduce the residual volume".
- In fact each sentence holds *exactly when* the density is not uniform.

**Formal (with a gloss on every line).**

```
ρ : exterior → [0, ∞), measurable, locally integrable       ADDED: a density field: energy per unit residual volume at each place
ν_ρ(E) := ∫_E ρ dvol                                        energy required to remove the residual region E (E ⊆ exterior)
Req(S → S′) := ν_ρ(S \ S′)          for S′ ⊆ S (a reduction)  required work: density added up over what was swept away
Γ_ρ(σ) := ν_ρ(residual σ) = ν_ρ(S_σ \ cone)                 the work gap: energy to bring the whole residual to the cone
ΔΓ(W) := Γ_ρ(σ_t′) − Γ_ρ(σ_t)                               the window's change in work gap (positive when it fell, as with L3)
ADDED (optional symmetry): ρ fixed by the cone alone ⇒ ρ(p) = φ(height p, departure p)
                                                            the cone's only symmetry is rotation about the axis, so direction cannot enter
```

**Theorems it enables** (from the current rules plus the lines above):
1. *Uniform case.* ρ ≡ k > 0 ⇒ Γ_ρ = k · gap, and ΔΓ(W) > 0 ⇔ rawChange(W) > 0. The work gap is only a rescaled gap. Lean: `uniform_density_same_sign` (cell version).
2. *S30, sentence 2.* There are two reductions with equal Δvolume and unequal required work ⇔ ρ is non-constant on a set of positive volume.
3. *S30, sentence 3.* There is a window with ΔΓ(W) > 0 (the work gap fell) while the gap grew ⇔ ρ is non-constant. Witness: remove a small dense region and add a larger sparse one. Lean: `nonuniform_opposite_signs` (cell version).
4. *Bounds.*
   - inf ρ · vol(S \ S′) ≤ Req(S → S′) ≤ sup ρ · vol(S \ S′);
   - |Γ_ρ(σ₁) − Γ_ρ(σ₂)| ≤ sup ρ · vol(S₁ Δ S₂).

   The second line extends the proved `gap_change_le`.
5. *Additivity.* Req is additive over chained nested reductions. Through n, L3 is not (CANON §4 observation).
6. *Departure shells (geometry the cone fixes).* departure = r + h − 1, so |∇ departure| = √2 everywhere off the axis. The level sets of departure are equally spaced parallel 45° surfaces. By the coarea formula, vol(E) = (1/√2) ∫ Area(E ∩ {departure = δ}) dδ. Under the optional symmetry with ρ = φ(departure), Γ_ρ(σ) = (1/√2) ∫ φ(δ) A_σ(δ) dδ, where A_σ(δ) is the area of the state space's residual at departure δ. So the required work depends on the state space only through its *shell-area profile*. Two state spaces with equal profiles have equal work gaps under every departure-only density. This √2 is the same √2 as PW9's departure = √2 × true distance.

**What it adds:**
- a definite mathematical form for S30's "density": a Radon–Nikodym derivative of required work with respect to residual volume;
- a form for required work. Q4/E5 lacked exactly this ("a form for work"), so stigmergy becomes statable (see b);
- a second reading of any window, ΔΓ, that never replaces L3.

**What it requires:**
- measurable state-space carriers (already in `StateSpace`). No drawing rule is needed: it works for any admissible state space.

**ADDED (no ruling supplies these):**
- (A-a1) required work is additive over disjoint swept regions, so it is a measure;
- (A-a2) removing a region of zero volume requires no energy (absolute continuity), so a density exists;
- (A-a3) the density does not depend on the rest of the state space (dropped in b);
- (A-a4, optional) the rotation symmetry ρ = φ(h, departure).

**Rulings touched:**
- S30: it gives "density" a form. It keeps L2, capacity, supplied work, required work and Δvolume as distinct objects, but adds the measure assumptions A-a1 and A-a2. Those are work/energy structure that CANON rule 5 keeps unselected, so this stays a candidate.
- Core.lean's `Density` (a bare real): this would become a field.
- G08/S50, A5, A8, T9.
- S31: the construction does not enter the general theory.
- No conflict with S27: no driving law. The candidate says what a reduction *would* require, not what happens.

**Open items served:**
- §5 work/energy form (§12 "governing dynamics and work/energy laws");
- stigmergy (it unblocks E5/Q4);
- measurement: what an application must declare to read work;
- possible extension to the interior (Will, 2026-10-11): the same measure construction on the cone's interior could be a candidate home for §5's *available capacity*. That would touch §2/C05 ("No additional modeled interior is required…") and is only flagged here.

**Theorem precise enough for Lean** (continuum form):
```
∀ (ρ : Point → ℝ) (hρ : 0 ≤ ρ, measurable, integrable on the slab),
  (∀ S₁ S₂ S₁′ S₂′ : StateSpace, S₁′ ⊆ S₁ → S₂′ ⊆ S₂ →
     vol(S₁ \ S₁′) = vol(S₂ \ S₂′) → ∫_{S₁\S₁′} ρ = ∫_{S₂\S₂′} ρ)
  ↔ ∃ k, ρ =ᵐ[vol.restrict exterior∩slab] (fun _ => k)
```
In words: equal residual removed always needs equal work exactly when the density is uniform. Proved here only in the finite-cell form.

**Falsifier.**
- Observation: in a system with a declared gap and a declared work measure, the energy required to reduce the state space scales with the *area* of the boundary swept, not with the volume removed. That is interface-dominated behaviour: small droplets, foams, soap films, crystal facets.
- Required work is then not absolutely continuous with respect to volume (A-a2 fails), and no volume density exists. The right object would be an area density on the state space's boundary.
- A second falsifier: two orders of the same reduction need different work. That falsifies A-a3, and b applies.

**Nearest prior work:**
- pressure–volume work, W = ∫p dV;
- mass from a mass density (the Radon–Nikodym theorem);
- the coarea formula (Federer);
- exergy (Rant; PW26).

**Where it differs:**
- The field lives on the exterior of a fixed reference cone.
- Reductions are set differences of state spaces, not changes of one scalar volume, so *where* the residual is removed matters.
- No physical quantity is identified with the gap or the density (§7).

**Why it could be a breakthrough:**
- It turns S30's two prose sentences into exact characterizations: both hold if and only if density is non-uniform.
- It gives work the form that two open items (stigmergy, E5/Q4) are blocked on, and adds no driving law.

**Self-score: 6.5/10.** A foundation more than a breakthrough. It is the base that b and c build on.

---

## L04-work-b. A removal potential: stigmergy is density that depends on the configuration; work cycles are non-integrability

**Plain.**
- Drop a's assumption that the density ignores the rest of the state space.
- The energy required to remove a piece of residual may now depend on what residual remains.
- Then three cases can be told apart exactly:
  1. **No interaction:** each piece's cost is fixed. That is a.
  2. **Interaction with a potential:** removing one piece changes what later pieces cost, but the total work between two configurations is the same whatever the order. Required work is a difference of a potential, as energy is.
  3. **No potential:** the order matters, and a closed cycle of configurations can carry net work.
- Case 2 or 3 is a precise geometric form of the retained stigmergy conjecture: "Work changes a shared object or environment, and that change affects subsequent work" (S34, S37). The shared object is the residual configuration. The change is the removal. The effect on subsequent work is the change in what later removals require.
- Within case 2 the potential's *curvature* splits stigmergy into two directions:
  - **approach gets dearer:** each removal raises the cost of the rest. This is consonant with H1;
  - **approach gets cheaper:** self-reinforcing, consonant with HY3.
- Case 3 gives the retained "internal motion, directional circulation, endogenous cycles" (S34) a work signature: net work per cycle.

**Formal (finite-cell form; the continuum form replaces cells by measurable subsets of the exterior).**

```
𝒞 : a finite set of residual cells, volume v(c) > 0           ADDED: a partition of the residual (resolution an application choice)
X ⊆ 𝒞                                                        a residual configuration: the cells still present
ρ(X, c) ≥ 0,  c ∈ X                                           ADDED: energy required to remove cell c when X remains (density ρ/v)
pathWork(X, [c₁,…,c_m]) := Σ_k ρ(X_k, c_k), X_{k+1} = X_k \ {c_k}
                                                             total required work of removing the cells in that order
Sq(X,a,b) :⟺ ρ(X,a) + ρ(X∖a, b) = ρ(X,b) + ρ(X∖b, a)        the two-step square closes: a-then-b costs what b-then-a costs
Pot(Φ)   :⟺ ∀ X c, ρ(X,c) = Φ(X) − Φ(X∖c)                  each step's cost is the drop of one potential Φ on configurations
NoStig   :⟺ ∀ X Y c, c ∈ X ∩ Y → ρ(X,c) = ρ(Y,c)            removing anything never changes the cost of anything else (case a)
Stig     :⟺ ∃ X a b, ρ(X∖a, b) ≠ ρ(X, b)                    a removal changed a later removal's cost (S34 conjecture, formal)
Dearer   :⟺ ∀ X a b, ρ(X∖a, b) ≥ ρ(X, b)                    each removal makes the rest no cheaper (Φ submodular in this order)
Cheaper  :⟺ ∀ X a b, ρ(X∖a, b) ≤ ρ(X, b)                    each removal makes the rest no dearer (self-reinforcing)
```

**Theorems it enables:**
1. **Integrability.** The following are equivalent:
   - (i) ∃Φ, Pot(Φ);
   - (ii) pathWork depends only on the start and end configurations;
   - (iii) Sq holds for every X and every a ≠ b in X.

   Proved in Lean: (i)⇒(ii) is `pathWork_potential` and `pathWork_order_free`; ¬(iii)⇒¬(ii) is `square_failure_path_dependent`. **Not yet proved:** (iii)⇒(i). It is the hypercube statement that squares generate all cycles.
2. NoStig ⇔ Φ is modular (Φ(X) = Σ_{c∈X} ρ(c)) ⇔ case a. So **stigmergy, in this form, is exactly the failure of modularity of the removal potential.**
3. Under Dearer with Pot, the required work of the last δ of gap is at least the average density seen so far times δ. A history that removes the residual in equal-volume steps then needs non-decreasing work per step. This is a discrete step toward c's divergence.
4. **Cycle work (with the ADDED reversible extension below).** The net work around every closed cycle of configurations is zero ⇔ Pot. A non-zero cycle work is a definite, signed quantity per cycle. For an agent whose reference is a cycle (E1, if Will adopts Q1), it is a work-per-period invariant of that agent.

**What it adds:**
- one object that states two retained items, stigmergy and internal motion/endogenous cycles, plus §5's required work, in the theory's own geometry;
- an exact test that splits "stigmergy that only redistributes cost" (potential exists) from "stigmergy that makes history matter" (no potential).

**What it requires:** a (or its configuration-dependent generalization); a resolution for cells, or the continuum form.

**ADDED (no ruling supplies these):**
- (A-b1) the cell partition, or the continuum form;
- (A-b2) the cost rule ρ(X, c);
- (A-b3) for the cycle theorem: regrowing a cell from X∖c to X releases ρ(X, c). This is a *reversibility* assumption. Without it, a round trip can only be bounded, by supplied work ≥ required work (HY2-type, also ADDED).

**Rulings touched:**
- S34/S37: it gives the stigmergy conjecture a formal statement. It is not a proof, and not adopted.
- S30 (distinct quantities): kept, because Φ is not L2 and not the gap.
- S27: no driving law. The candidate is a property of required work, not of what happens.
- S31.
- E5: it supplies E5's missing "form for work" without choosing F or Π.
- S48, if the cycle-work invariant is used for agents.
- The careful wording keeps the input/output axis words out of the dynamics, as E5 already noted.

**Open items served:** stigmergy; internal motion and endogenous cycles; §5 work/energy; governing dynamics (it constrains which laws are conservative without selecting one).

**Theorem precise enough for Lean** (the open direction):
```
theorem potential_of_squares {C} [DecidableEq C] (ρ : Finset C → C → ℝ)
  (hsq : ∀ X a b, a ∈ X → b ∈ X → a ≠ b → ρ X a + ρ (X.erase a) b = ρ X b + ρ (X.erase b) a) :
  ∃ Φ : Finset C → ℝ, ∀ X c, c ∈ X → ρ X c = Φ X - Φ (X.erase c)
```

**Hypothesis it implies (HY-b).** Where stigmergy is independently established, the measured required work of one removal or construction step changes after neighbouring steps (Stig). In self-reinforcing construction it falls (Cheaper).

**Falsifier.** A system where indirect coordination through a shared structure is independently established: collective construction by insects or robots, crystal growth at step edges, river-channel incision. Measure the energy required for a step before and after a neighbouring step. If every measured cost is unchanged (NoStig holds), stigmergy in that system does not act through the residual's cost. The candidate's identification of stigmergy with non-modular required work is then false for that system: coordination would have to act through direction or placement instead.

**Nearest prior work:**
- the gradient theorem and exact differentials;
- Clausius: heat is path-dependent, entropy is a state function;
- Carathéodory's integrability;
- Monderer & Shapley's potential games (1996): an exact potential exists iff every 4-cycle has zero net change. That is the same square condition;
- submodular set functions (Edmonds; Lovász);
- Heylighen's definition of stigmergy (PW23).

**Where it differs:**
- The state graph is the lattice of residual configurations of one A's space, bounded below by the cone.
- The costs are required energies, not payoffs.
- Using modularity, curvature and integrability to *classify stigmergy* and to give cycles a work signature is, as far as I know, new.

**Why it could be a breakthrough:**
- One object, the removal potential, states three open items in a single framework: stigmergy, internal motion and §5 work.
- It gives each of them a sharp yes/no test (modular? integrable? which curvature?) with a Lean-checkable core.
- It needs no driving law, no drawing rule and no normalization.

**Self-score: 8/10.**

---

## L04-work-c. Density as the pressure of the residual: an energy route to H1

**Plain.**
- Read S30's sentence as a function of the gap itself: when the gap is g, reducing it by one unit requires ρ̄(g) energy.
- The energy to bring the gap from g₀ down to g₁ is then the integral of ρ̄ from g₁ to g₀.
- If that integral grows without bound as g₁ → 0, a finite amount of work can bring the gap close to zero but never to zero. That is Will's H1, "the surface is an asymptotic limit" (G25/S50), derived from §5 energy rather than from dynamics.
- The ideal-gas pattern ρ̄ = c/g (pressure inversely proportional to volume) is the boundary case. There each *halving* of the residual costs the same quantum, c·ln 2. That is the form of Szilard's and Landauer's kT ln 2: work proportional to information, when the residual is read as the volume of positions not yet excluded.
- The work over a window is then c·ln(gap_t′ / gap_t). That quantity:
  - is additive across chained windows (L3 through n is not);
  - needs no cutoff (Will's cylinder is a chosen cutoff);
  - is defined at every moment exactly when the gap is never zero, which is H1.

**Formal.**

```
ρ̄ : (0, g_max] → [0, ∞), locally integrable              ADDED: aggregate density at gap g (energy per unit gap reduced, at gap g)
Req(g₀ → g₁) := ∫_{g₁}^{g₀} ρ̄(g) dg,   0 < g₁ ≤ g₀       required work to reduce the gap from g₀ to g₁
W*(g₀) := lim_{ε→0⁺} Req(g₀ → ε) ∈ [0, ∞]                 closure work: the energy to bring the gap to zero
ADDED (bookkeeping, HY2-type): supplied work over a stretch ≥ required work of its net reduction
                                                          what is supplied covers what is required (a candidate, not a law)
Theorem (energy floor): W*(g₀) = ∞ ⇒ ∀ B < ∞, ∃ δ > 0, every history from g₀ with supplied work ≤ B keeps gap ≥ δ
                                                          finite work, positive floor: H1 on every finite-work history
Converse: W*(g₀) < ∞ ⇒ energy alone does not exclude closure  H1 would then need another reason (e.g. E4's dynamics)
Example: ρ̄(g) = c/g ⇒ Req = c·ln(g₀/g₁) and gap ≥ g₀·e^(−B/c)   inverse-gap density: each halving costs c·ln 2
Power law: ρ̄(g) ~ g^(−α) ⇒ (W* = ∞ ⇔ α ≥ 1)               the boundary between attainable and unattainable closure
```

**Theorems it enables:**
- `work_inverse_density`: under ρ̄ = c/g, the work from g₀ to g₁ is c·ln(g₀/g₁).
- `gap_floor_of_budget`: the explicit floor g₀·e^(−B/c).
- `gap_floor_of_divergent`: the general energy floor from divergence.
- All three are in `L04Work.lean`.
- Together with E4 (`H1_of_lipschitz`), H1 then has two independent sufficient conditions:
  - a *dynamics* route: a Lipschitz rate law;
  - an *energy* route: divergent closure work under finite supply.
- Both give the same exponential floor shape, g₀·e^(−const). That points to a candidate *correspondence*, not a law: rate constant L ↔ supply rate / c.

**What it adds:**
- a bridge between §5 (density) and §2 (H1), two parts the theory keeps separate, made without identifying their quantities;
- a measurable criterion: does required work per unit gap diverge as the gap closes?
- an information reading of the residual that holds for any system: log-gap ratios as work quanta.

**What it requires:**
- a's density, aggregated, or a lower envelope ρ̄(g) ≤ ρ(σ) over all state spaces with gap g;
- a declared work measure (§8; S28 item 3).

**ADDED (no ruling supplies these):**
- (A-c1) density depends on the state only through the gap, or is bounded below by such a function;
- (A-c2) the supply-covers-requirement bookkeeping (HY2-type);
- (A-c3) for the information reading: ρ̄ = c/g, a pattern from the ideal gas that the theory does not select (§7).

**Rulings touched:**
- G25/S50: H1 stays Will's hypothesis. The candidate gives a sufficient condition and does not assert it.
- S30: density stays a distinct quantity. The bookkeeping is a link between supplied work and Δgap that S30 does not select, so it must stay a hypothesis.
- S45/G11: the log-ratio is *not* an admissible n, because n must be a function of rawChange alone and the log-ratio depends on both gaps. It is a companion quantity, never L3. The tanh-of-half-log form, (g′ − g)/(g′ + g), lies in [−1, 1] but fails S45 for the same reason. That is worth knowing: the theory's L3 is absolute, not relative.
- §7, S31: the physics (Landauer, Nernst) is prior work, not theory.

**Open items served:** H1 (Will's hypothesis); §5 work/energy; normalization (it explains why a scale-free companion cannot be an n); measurement.

**Theorem precise enough for Lean:** `gap_floor_of_divergent` (stated and proved), and in integral form:
```
(∀ ε > 0, IntervalIntegrable ρ̄ volume ε g₀) → 0 ≤ ρ̄ on (0, g₀] →
Tendsto (fun ε => ∫ x in ε..g₀, ρ̄ x) (𝓝[>] 0) atTop →
∀ B, ∃ δ > 0, ∀ g₁ ∈ Ioo 0 δ, B < ∫ x in g₁..g₀, ρ̄ x
```

**Hypothesis it implies (HY-c).** In systems whose gap is observed to approach zero without reaching it, the measured required work per unit gap reduced rises without bound as the gap falls, at least like 1/gap.

**Falsifier.**
- Observation: a system observed approaching its reference asymptotically (HY1's signature) while the measured required work per unit gap stays bounded as the gap falls. Its asymptote is then not energetic and must be dynamical (E4's route), so the energy route fails for that system.
- Or the gap closes, to and below resolution and staying there, with finite recorded supplied work while measured density diverged. That contradicts A-c2.
- Where to look:
  - compression of a gas against a fixed reference volume;
  - cooling toward a ground state (Nernst unattainability);
  - bit-reset experiments approaching perfect erasure (Bérut et al.);
  - annealing toward a perfect lattice, with defect volume as the residual.

**Nearest prior work:**
- the third law's unattainability (Nernst; Masanes & Oppenheim 2017);
- Landauer and Szilard (kT ln 2);
- isothermal ideal-gas work nRT ln(V₁/V₂);
- finite-time stability and non-Lipschitz arrival (Bhat & Bernstein; PW25).

**Where it differs:**
- The "volume" is the residual between a state space and a fixed 45° reference cone, not a container.
- The theorem is an if-and-only-if about *closure work* in any system with a declared work measure.
- It is set beside E4's dynamics route as a second, independent sufficient condition for H1.

**Why it could be a breakthrough:**
- It gives Will's own hypothesis (H1) an energetic meaning that holds for any system: the surface is an asymptotic limit wherever reaching it costs unbounded energy.
- It turns "approached, never reached" into a measurable property of the density near zero gap, with a sharp boundary (exponent 1).
- It also shows why the information-natural measure (log-gap ratio) cannot be an n under S45.

**Self-score: 7.5/10.**

---

## Lean status

File: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L04Work.lean` (namespace `Obelisk.Deep.L04`). It imports `Obelisk.Research` and edits no existing file. The check result is appended below.

**Check result (2026-10-11, `leancheck.sh Obelisk/Deep/L04Work.lean`): EXIT_STATUS=0, no `sorry`, no warnings.** Every key theorem uses only `propext`, `Classical.choice` and `Quot.sound`.

| Theorem | Candidate | Statement |
|---|---|---|
| `uniform_density_same_sign` | a | uniform density ⇒ the work gap falls iff the gap falls |
| `nonuniform_opposite_signs` | a | two cells of different density ⇒ a window can lower the work gap while raising the gap |
| `pathWork_potential`, `pathWork_order_free` | b | cost from a potential ⇒ total work = Φ(start) − Φ(end), independent of order |
| `square_failure_path_dependent` | b | a square that fails to close ⇒ two orders need different work |
| `work_inverse_density`, `gap_floor_of_budget` | c | density c/g ⇒ work c·ln(g₀/g₁); budget B ⇒ gap ≥ g₀·e^(−B/c) |
| `gap_floor_of_divergent` | c | closure work diverging ⇒ every finite budget leaves a positive gap floor |

**Not yet proved:**
- `potential_of_squares`: the direction of b's equivalence from squares to a potential;
- a's continuum characterization: equal removed volume needs equal work iff the density is uniform a.e.
