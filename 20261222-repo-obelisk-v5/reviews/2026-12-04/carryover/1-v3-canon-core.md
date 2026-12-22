# v3 canon and core-only Lean, audited against v5

Read-only audit. Nothing was built, run or changed. The v3 `canon/` and `lean/Canon/` trees are clean in the working copy.

Path shorthand, all under `/Users/will/Developer/obelisk-v3/`:
- **G** = `canon/geometry.md`
- **F** = `canon/fields_and_state.md`
- **M** = `canon/measurement.md`
- **R:n** = `canon/rulings.jsonl` line n (line n is ruling R-00n)
- **LC** = `lean/Canon/Obelisk/`

v5 paths are under `/Users/will/Developer/obelisk-v5/`.

## 1. What this body is and how much v5 holds

The canon is three documents (geometry, fields and state, measurement) built on 49 verbatim founder rulings. Beside it sit 148 Lean-core theorems in six files, with no Mathlib and no `sorry`. v5 already holds nearly all of `Geometry.lean` and `Swap.lean` (its README says they were selected from there), and the pairing half of `Fields.lean` restated in depth coordinates.

v5 holds almost none of four things:
- `Contraction.lean`: one definition and one lemma survive out of 23 theorems.
- The adjacency and separation half of `Fields.lean`.
- Everything in F §1 (measure-first framing), F §2.10 (cell density peaks) and F §4 (configuration, trace, complete state).
- Everything in M: L1, L2, L3, D, the one-bit ledger and the acquisition bounds.

Of the 49 rulings, about 12 are process and do not belong in v5. About 8 are already embodied. About 10 are founder statements on exactly the items v5 lists as open (what a cell reads, how the fields touch, the profile, the clock), and v5 cites them only inside arena notes or not at all.

The canon Lean files' header comments cite a superseded canon layout (`canon/reference.md`, `canon/state.md`, measurement 8.x–10.x). The statements are still true; the section numbers are stale.

`State.lean` and `Measurement.lean` are mostly bookkeeping about toy records and candidates since retired; v5's own witnesses are stronger.

## 2. Table

Codes: P primitive-level, L Lean core port, M needs Mathlib, A arena replay, C candidate, O obstruction, R research-map lead, X leave.

| # | Item | Source | What it states | Evidence | In v5? | Code | Why it bears load, or not |
|---|---|---|---|---|---|---|---|
| 1 | A is external | G:15; R:1; R:38 | Nothing inside the space selects, evaluates or alters A. | Assertion | Partly: `README.md:9` says "independently given", no non-selection clause | P | Forbids any law or optimizer that fits A. R-038 repeats it: "Observing A's consequences does not authorize the optimizer to select A." |
| 2 | Polarity | G:27; R:7; R:20 | The angle has no pole label; the only primitive angular structure is polarity, which reads and sets the environment. | Assertion | Half: `Obelisk/Obstructions.lean` (`no_marker_survives`, `angle_is_inert`) proves no label; the positive half is absent | P | v5 proves the geometry cannot supply an orientation, so any law using handedness or winding needs it given. |
| 3 | Fixed cells, no content | F:30; R:4; R:9 | A cell is a fixed place; what is expressed there changes; cells hold no content. | Assertion | Partly: `README.md:11` "fixed admissible sites" | P | Limits what a candidate law may move (see §5c). |
| 4 | Measure-first joint law | F:7–11; R:11; R:36 | The state is a joint law μ over configurations; spatial marginals are push-forwards and discard joint structure. | Assertion plus type-correct definition | Instance only: `Obelisk/Pairs.lean` `table_same_totals` | P | v5's headline result (totals lose the pairing) is this stipulation made exact. It also gives "mass" a declared meaning. |
| 5 | Asymmetries are signals | F:16; R:12 | Symmetry is the substrate; departures from it carry signal. | Assertion | No (embodied by `ring_partner_weights_differ`) | P | States why the arena compares against mirror-symmetric hosts. |
| 6 | One-distinction bootstrap | F:13; R:16 | A probabilistic description may begin from one distinction. | Assertion | No | C | Only the one-bit ledger (row 26) rests on it. |
| 7 | Scale theorem for T_c | G:90–101; LC/Contraction.lean:37–204 | Scaling about A is a semigroup, fixes A, maps C, I, Γ and E into themselves, sends d to c·d, and T_c(E) ⊊ E. | Lean core (log clauses by hand) | Partly: `Obelisk/Obstructions.lean:266–271` | L, verbatim port (same `Pt`, same `grind`) | The only continuous symmetry besides rotation. v5's contraction obstruction currently rests on one lemma. |
| 8 | T_c is not two-sided on E | F:50; LC/Contraction.lean:209–232 | A site lands in E iff c·r ≤ 1, so non-cells with 1 < r ≤ 1/c become cells. | Lean core | No | L, trivial | The derived wall r = 1 is the one thing that breaks scale invariance. |
| 9 | Scale and relational coordinates | G:87, 95–98; `lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean:254–292` | s = −log(1−h) shifts under T_c; ℓ = log(r/(1−h)) is T_c-invariant and Φ-odd; ΦT_c = T_cΦ. | Lean with Mathlib (the commutation proof is `ring` only) | No | L for the commutation and "x/y unchanged by T_c"; s as prose | A core-only version loses only monotonicity and s→∞. Shows v5's ring factor x/y is the scale invariant. |
| 10 | Axle midpoint and reflection formula | G:123–130; LC/Swap.lean:104–113 | Φ(P) = P − d·(1,1); the diagonals of the square share a midpoint M on Γ₀. | Lean core | Partly: `Obelisk/Geometry.lean:79, 91` | L, trivial | R-034 uses M and the inward length d/√2 to set the profile's inward extent. |
| 11 | Φ at the axis | G:111–112; LC/Swap.lean:201–208 | Axis points map to height 1 at radius 1−h, outside both domains; no continuous extension. | Lean core (algebra); non-extension by hand | No (README says only "off-axis") | L, trivial | The axis is the one part of the interior with no exterior partner; a mirror coupling must say what happens there. |
| 12 | Where the domains meet | F:39–45; LC/Fields.lean:127–194 | C = I ⊔ Γ; E∩C = Γ₀; an off-interface cell keeps margin d from I; an interior point keeps margin 1−h−r from E; both approach A. | Lean core, ε-forms | Partly: `Obelisk/Geometry.lean:197–210`. `README.md:11` "limit point of both" and the docstring at `Geometry.lean:167` are unproved | L, about 12 short theorems | Speaks to "how the fields touch": only Γ₀ is shared, so off-interface contact is nonlocal or via setpoints. |
| 13 | Edge cases | G:132–137; LC/Geometry.lean:187–252; LC/Fields.lean:219–246 | Base rim; r = 1 gives the largest d = h; both setpoints lie on Γ₀ and never reach A. | Lean core | Partly (implied by `isCell_iff_inCellDomain`) | L, low priority | "No setpoint reaches A" is the only one that says something about primitive 1. |
| 14 | Pairing (a,b) | F:62–73; LC/Fields.lean:63–94, 198–246 | Cells ↔ ordered pairs of setpoint heights; d = a−b. | Lean core | Yes: `Obelisk/Pairs.lean:36–85` | X (held) | — |
| 15 | Volumes and Jacobian | G:114; M:28 | vol(C) = π/3, vol(E) = 2π/3, J = (1−h)/r. | Hand; Jacobian in Lean with Mathlib | Yes: `README.md:40`; bounds in Lean | X (held) | — |
| 16 | Density peaks at the setpoints | G:117; F:53–58; R:33; R:34 | Each cell has a native interior density with its two maxima at P_v and P_r; Φ(P) sets inward direction and extent; amplitude continuous with finite gradient energy; shape is a model choice. | Assertion, precisely worded | Partly: used as "v3's profile assumptions" in `arena/shared_setpoint/README.md:24`; not stated at root | C now; P if Will signs | The only founder statement tying a cell to the interior field. Fixes where the fields touch and leaves only the shape open. |
| 17 | Cast-footprint feedback | R:25 | Each cell continuously updates the interior area bounded by its setpoints. | Assertion | Partly: `arena/write_reset/emittance.md:3` | C | Founder's answer to the contact question. |
| 18 | Activation gates writing | F:33; R:26; R:37 | Unactivated cells do no work on the interior; activation comes from the state, not an external gate. | Assertion | No (`OPEN.md` says "activated cell" undefined) | C | Depends on a coupling v5 keeps open. |
| 19 | Zero departure | R:8 (superseded as L3); R:34 last paragraph; G:137 | "if that departure is zero there is no state"; coalescence must be handled explicitly. | Assertion | Partly: the diagonal weight is a host convention in `WALL.md` | C, needs Will | v5's tie-versus-separation verdict flips with the diagonal weight (`OrderedTable` vs `OrderedTableHalfDiagonal`). |
| 20 | No law of motion imposed | F:77; R:6; R:19; R:21; R:29 | Moments are ordered; the geometry is the invariant; simulations test rules; not a timespace. | Assertion | Embodied; `inside_stays_inside` and `swap_breaks_time_order` give R-019 a proof | X (held; cite) | Already v5's stance. |
| 21 | Classical-time indexing | F:77; R:31; R:32 | With the polar bridge, moments may be indexed to classical time. | Conditional on a candidate law | No | C | Depends on the bridge, which v5 has not adopted. |
| 22 | Configuration, trace, complete state | F:80–90; LC/State.lean:36–100 | State = whatever later transitions depend on; configuration alone need not suffice. | Definitions; Lean core on a two-bit toy | Partly: `Obelisk/Obstructions.lean:228, 252` prove it on real tables | C for the three definitions; X for the toy theorems | Names the reading-versus-state split v5 already relies on. |
| 23 | Stochastic indivisibility | F:95; `theory/dynamics/coherent-polar-bridge.md:97–111` | For overlap Gram [[1,½],[½,1]] the reading's transition matrix has rank 1 at τ* and rank 2 at 2τ*, so no Markov map on readings exists. | Exact hand computation inside a candidate law | Partly: cited in `first-open-question.md` §2 | A | Cleanest worked case that the fields must carry phase. Depends on the bridge. |
| 24 | Four objects of measurement | M:7–12; R:13 | Structure, observation, temporal comparison and reliability are kept apart. | Assertion | Partly (three evidence grades; `OPEN.md` proof boundaries) | C | Stops a static fact being read as a dynamics claim. |
| 25 | L1 | M:42–46, 89–94; R:40; LC/Measurement.lean:152–377 | L1 ∈ {0,1}; A fixes the apex condition that defines states; L1 = 0 means no state, which is not the number 0. | Assertion; Lean core for the record logic | No | C for the role; X for the record theorems | The only statement of what A does beyond being a location. |
| 26 | One-bit setpoint ledger | M:70; R:22; `theory/lenses/setpoint-coherence-ledger.md:24–40` | Returned + lost + mixedness = 1 bit at a cell's two setpoints. | Hand (telescoping; nonnegativity needs monotone entropy) | No | C; M for nonnegativity | R-022 is the founder's own answer to "what a cell reads". Depends on the qubit chart. |
| 27 | L2 | M:48–53; R:39–41; R:46 | L2 = excitation used over declared capacity, Tr(R)/Q⋆. | Definition | No | C | Needs the activation matrix of a chosen law. |
| 28 | L3 | M:55–65; R:42; R:45; R:46 | 1 − L3 = motion × purity × connectivity. | Definition; ranges by hand; engine numerical | No | C | Needs a running generator and density. |
| 29 | Pair (L2, L3) and headline D | M:67; R:42 | D = L2·(1−L3): "one single number" the system reads as its dynamism. | Assertion | No | P for the goal sentence; C for the formula | Nothing in v5 says what a reading is for. |
| 30 | Two-port acquisition bounds | M:81–82; R:43; R:44; R:47; R:48 | Keeping both contrast and total costs at most 1+η² up to η = 2√2; additive limit 2; onsets δ²/384 and δ²/784; damping wall 5(1+η²). | Hand proofs, rational certificates, partial Lean with Mathlib | No | R (A or M if a v5 law supplies the generator) | Bears on "one arm, both, mean or difference" but presupposes a Hamiltonian and ports. |
| 31 | Geometric gap G | M:16–38; LC/Measurement.lean:47–82 | G = vol(S) − π/3 ≥ 0 for an enclosing region S. | Lean core, trivial | No | X | The drawing rule was never declared; retired as L3 by R-042. |
| 32 | Retired candidates | LC/Measurement.lean:55–144 | D_G, R_G, V_product, L2_ext algebra. | Lean core | No | X | Moved out of canon by R-030. |
| 33 | Agent | F:92; R:2 | Whatever drives expression to a target and restores it; distinct from cells and from A. | Definition | No | R | No theorem uses it. |
| 34 | Interior ontology, exterior epistemology | R:18; R:23 | Interior falsifiable, exterior not. | Assertion (lens) | No | R | v5's "perfect outside readings leave the inside unknown" is its formal shadow. |
| 35 | Cone angular closure; polar bridge | R:31; R:33 | Periodicity of the cone gives the exact Fourier structure; B = Q√G. | Proofs live in `theory/dynamics/` | Partly: `arena/shared_setpoint/README.md` uses Q = BG^(−1/2) | C | Belongs to the reader of `theory/dynamics/`. |
| 36 | Apex-α realization of A | R:38; G scope table | A realized as a fixed apex boundary parameter. | Engine choice | Yes, shelved with its obstruction: `first-open-question.md` §2 | O (held) | — |
| 37 | Cells "are cones" | R:5 | "points in expressionspace are cones which must cast a 90 degree angle". | Assertion | Projections yes; "are cones" no | L one-liner, needs Will | The triangle (Φ(P), P_r, P_v) is the cone's half-section (axis foot, A, rim) scaled by d, with P_r in A's place. This reading is mine, hand-checked from `meridian_square`. |
| 38 | Axiom audit | LC/Axioms.lean:18–38 | Build fails on a non-standard axiom. | Lean meta | Yes: `Obelisk/Meta/Compass.lean` | X (held) | — |
| 39 | Process rulings | R:10, 14, 15, 17, 24, 27, 28, 30, 35, 49 | Repo governance, tooling, replay mandate, ML mapping. | — | — | X | Process, not mathematics. |

## 3. Carry first

1. **Density peaks at the setpoints (row 16).** Without it v5 has no statement connecting a cell to the interior field, and three arena experiments borrow their profile assumptions from v3 by link.
2. **Measure-first joint law (row 4).** Without it "mass" and "amount" in `Pairs.lean` and the transport law have no declared meaning, and the headline result has no principle behind it.
3. **Contraction, with ΦT_c = T_cΦ and the 1/c wall (rows 7–9).** Without it v5 cannot state self-similarity about A or say which quantity (x/y) is scale-free. It is a verbatim core port.
4. **Adjacency and separation lemmas (row 12).** The README's "limit point of both domains" is unproved in v5, and the contact question cannot be posed sharply without the margins.
5. **Polarity (row 2).** v5 proves the geometry gives no orientation and then says nothing about whether one is given, which leaves the winding and phase leads without footing.
6. **The D goal and the L1/L2/L3 roles (rows 25, 27–29).** Without them v5 never says what the system is supposed to read; the forms can stay candidates.
7. **Zero-departure status (row 19).** v5's own verdicts depend on a diagonal weight nobody has ruled on.
8. **R-022 and the one-bit ledger (row 26).** The founder's answer to "what a cell reads" is absent from the open-question page.
9. **Configuration, trace, complete state, plus the indivisibility replay (rows 22–23).** They give the reading-versus-state split a name and one exact example.
10. **Axis exclusion and midpoint (rows 10–11).** Two short Lean gaps under the mirror.

## 4. Needs Will

- Is polarity a primitive of v5, or dropped?
- Do the two density peaks at P_r and P_v enter v5 as fact, or as a candidate definition?
- Does "there is no more content" forbid laws that move amounts, or are amounts probability mass under R-011?
- At d = 0, does a cell carry a state (weight zero, half or full)?
- Is the exterior field's domain the cells E, or all candidate exterior sites?
- Do the D goal and the L1/L2/L3 roles carry into v5 before any law is chosen?
- Does R-032 (classical-time indexing) stand in v5, which has not adopted the bridge it depends on?
- Did "points in expressionspace are cones" mean something beyond the two projections?

## 5. Conflicts with what v5 states

No v5 theorem is contradicted by the canon. There are five wording or stance conflicts.

a. **Exterior field domain.**
- v5 `Obelisk/Primitives.lean:8–9`: "Two distinct field domains: strict interior `I` … and candidate exterior sites (`r ≥ 1 - h`, `0 ≤ h < 1`)".
- Canon F:28: "Neither field is associated with non-cell exterior sites (`r > 1`)."
- v5's README sides with the canon ("fixed admissible sites"), so the hash-locked header disagrees with both.

b. **Clock.**
- v5 `OPEN.md:3`: "The clock, contact and cell instrument are still choices."
- Canon F:78: "With the coherent polar bridge … moments `t` may be indexed directly to classical time".
- R-032: "with the new breakthrough we can now index to classical time".

c. **Content.**
- v5 `Obelisk/Laws/FiniteTransport.lean:6–7`: "computes the rate of change of site **amounts** from differences of **densities**".
- R-009: "there is no more \"content\". Content is newtonian physics thinking."
- Canon F:8: "The geometry is not defined as a container of moving particles."
- v5 labels this a candidate law, so it is a tension, not an error.

d. **Profile.**
- v5 `arena/shared_setpoint/README.md:24`: "The v5 primitives alone specify neither the profiles nor the instrument."
- R-034: "Place the two designated peaks of each native cell-associated interior density profile at \(P_r\) and \(P_v\), at the cell's azimuth."
- The shape is open in both; v5 treats the peak locations as open too.

e. **Diagonal.**
- v5 `first-open-question.md` preparation II gives pair (2, 2) half the mass ("Mass with coincident endpoints … ½").
- R-008: "if that departure is zero there is no state".
- R-008 is superseded as L3's definition, but R-034 keeps this clause alive: "reconcile the bulk footprint with the full R-008 wording".
- A bin diagonal is not exactly d = 0, so this is a question for Will, not a refutation.
