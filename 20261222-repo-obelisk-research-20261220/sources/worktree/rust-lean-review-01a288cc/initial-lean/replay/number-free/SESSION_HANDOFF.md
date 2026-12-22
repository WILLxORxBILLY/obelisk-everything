# SESSION_HANDOFF — Obelisk number-free core

Date of record: 2026-12-09 (UTC). Toolchain: Lean 4.36.0 (`leanprover/lean4:v4.36.0`), core only. No Mathlib anywhere in this archive.

This file is the complete technical record of one working session. It is written so that another Lean 4.36.0 agent can continue from the exact state. Every claim below carries one of four marks:

- **[checked]** a theorem in this archive, named, that the Lean kernel accepts. Re-run `sh VERIFY.sh` to confirm.
- **[v6]** a theorem of the owner's `obelisk-v6` repository that I read but did not recompile (it needs Mathlib, which was not in the workspace). Four `obelisk-v6` core files were recompiled; they are named where used.
- **[choice]** a definition or hypothesis chosen in this session. It is not a result.
- **[hand]** algebra done by hand or a reading. Not checked by any kernel.

> **Read first (added at the pin, 2026-12-09).** Sections 0–11 are the record of the original session, kept as written. They describe the archive as it was first packaged: a core with 105 theorem declarations, a `deps/` folder, `logs/`, and `lean/Substrate_FourState_Tests.lean`. This folder is the later state:
>
> | File here | `theorem` declarations | Kernel theorem constants (audit) |
> |---|---|---|
> | `lean/ObeliskCore_NumberFree.lean` | 144 | 258 of 754 constants; 230 axiom-free, 28 `propext` only |
> | `lean/CoreInvariants_v2_candidate.lean` | 85 | — |
> | `lean/CoreInvariants_RefereeWitnesses.lean` | 57 | — |
> | `lean/NumberFree_BreakTests.lean` | 27 | — |
> | `lean/FourState_Tests.lean` | 9 | — |
>
> - The two columns count different things. "Kernel theorem constants" includes lemmas the compiler generates (`injEq`, `sizeOf_spec`, equation lemmas). The original §0 made the same distinction ("105 … 158 theorems counting generated ones"). Later summaries that say "258 theorems" mean the right-hand column.
> - History of the core: 105 declarations / 158 constants as first delivered; 244 constants after Waves 1 and 2 (§12); 258 constants after the trace construction was replaced by `TracedDiagram` (§12). The first version is kept in `context/03-research/sources/number-free-handoff-original/`.
> - `Substrate_FourState_Tests.lean` and its four `obelisk-v6` dependencies are not in this folder. They are in `context/03-research/verification/v6-link/` and are checked by the `VERIFY.sh` there, so that this floor keeps zero upstream imports. `deps/obelisk-v4-v1/CoreInvariants.lean` is `../CoreInvariants.lean`. `logs/` and `scratch/` were not carried over.
> - Whether this core replaces v1, whether sectors can trade, and whether `birth` and `Monotone` stay as chosen are open; see §8.2, §10.2 and `context/04-ledger/status-and-open-horizon.md` (Parked; Column A item 8).

---

## 0. How to verify

```
sh VERIFY.sh                 # uses `lean` on PATH; elan reads ./lean-toolchain
LEAN="lean +leanprover/lean4:v4.36.0" sh VERIFY.sh     # explicit toolchain
```

Last run, from inside this archive, before packaging (logs in `logs/verify/`):

| File | exit | errors | `sorryAx` | theorems declared | axiom lines printed |
|---|---|---|---|---|---|
| `lean/ObeliskCore_NumberFree.lean` | 0 | 0 | 0 | 105 | 19 (18 axiom-free, 1 `propext`) |
| `lean/Substrate_FourState_Tests.lean` | 0 | 0 | 0 | 60 | 22 |
| `lean/FourState_Tests.lean` | 0 | 0 | 0 | 9 | 9 |
| `lean/NumberFree_BreakTests.lean` | 0 | 0 | 0 | 27 (19 headline) | 19 |
| `lean/CoreInvariants_v2_candidate.lean` | 0 | 0 | 0 | 85 (45 of v1 + 40 new; 37 headline) | 72 |
| `lean/CoreInvariants_RefereeWitnesses.lean` | 0 | 0 | 0 | 57 (45 of v1 + 12, plus 1 `def`) | 48 |
| `deps/obelisk-v4-v1/CoreInvariants.lean` | 0 | 0 | 0 | 45 | 35 |

Axiom audit of `ObeliskCore_NumberFree.lean` over every declaration in namespace `ObeliskCore` (418 constants, 158 theorems counting generated ones): no `sorryAx`, no `Classical.choice`; the only axiom used anywhere is `propext`; 146 theorems are axiom-free.

Axiom notes for the other files:
- `Substrate_FourState_Tests.lean`: Parts 2 and 7(b) use `grind` on the obelisk-v6 primitives, so those theorems depend on `propext`, `Classical.choice`, `Quot.sound`. That is obelisk-v6's own standard (`AGENTS.md`). One theorem of Part 6, `off_boundary_unchanged`, also depends on `Classical.choice` (through `simp only` + `omega`). The 10 printed theorems with `Classical.choice` are: `swap_is_mirror`, `interface_iff_mirror_fixed`, `swap_axis_in_neither`, `conf_interior_iff`, `conf_cell_of_lt`, `conf_wall_not_cell`, `conf_rim_is_apex`, `off_boundary_unchanged`, `swap_cell_iff`, `boundary_in_cells_not_interior`. Not every theorem of that file has its axioms printed. Parts 1, 3, 4 printed results are axiom-free.
- `CoreInvariants_v2_candidate.lean`, `CoreInvariants_RefereeWitnesses.lean`, `NumberFree_BreakTests.lean`, `FourState_Tests.lean`: no `Classical.choice`, no `sorry` (grep the logs).

A count correction: `Substrate_FourState_Tests.lean` has **60** theorems, not 55. Five were added in its Part 7 after the count of 55 was reported.

---

## 1. Manifest

```
SESSION_HANDOFF.md            this file
SHA256SUMS                    sha256 of every other file in the archive
VERIFY.sh                     re-checks everything; written for this archive
lean-toolchain                leanprover/lean4:v4.36.0
lean/
  ObeliskCore_NumberFree.lean          the unified number-free core (105 theorems)
  Substrate_FourState_Tests.lean       four-state cell against obelisk-v6 (60 theorems); needs deps/obelisk-v6
  FourState_Tests.lean                 the shared-chat Val4 block run as written, plus rails of a pair (9)
  NumberFree_BreakTests.lean           break tests of the number-free reduction (19 headline)
  CoreInvariants_v2_candidate.lean     v1 unmodified + namespace ObeliskV2 (37 headline)
  CoreInvariants_RefereeWitnesses.lean v1 unmodified + namespace Referee (13 witnesses)
deps/
  obelisk-v4-v1/CoreInvariants.lean    the owner's v1 floor, unmodified. SHA-256 10a649d7…cf561 (matches the obelisk-v4 manifest)
  obelisk-v6/Obelisk/{Primitives,Geometry,ThreeOrders,Apex}.lean
                                       four obelisk-v6 core files, unmodified. Primitives.lean SHA-256 8a2bfb28… (matches the v6 hash lock)
scratch/
  Witness.part                         the text appended to v1 to make the witnesses file
  V2.part                              the text appended to v1 to make the v2 candidate
  _audit.lean                          generated audit copy of the core (import Lean + audit command)
  Substrate_FourState_Tests.draft1.lean  first draft (46 theorems). SUPERSEDED: it labels three results as "breaks"; they are not (see §7.3)
scripts/audit_tail.lean                the audit command appended by VERIFY.sh
logs/original/                         run logs kept from the session (out.txt, v2out.txt, bt.txt, fs.txt, fs2.txt)
logs/verify/                           logs of the final run of VERIFY.sh
```

Not in the archive, on purpose:
- `Referee.lean` and `V2.lean`: byte-identical to `CoreInvariants_RefereeWitnesses.lean` and `CoreInvariants_v2_candidate.lean`.
- `elan-init.sh`: the third-party elan installer downloaded from `raw.githubusercontent.com/leanprover/elan`. Not session work.
- `substrate_dump.txt`: a text dump of eleven obelisk-v6 Substrate modules read during the session. The owner's repository has the originals.
- Earlier intermediate versions of `Substrate_FourState_Tests.lean` (51 and 55 theorems) were overwritten in place. The 60-theorem file contains all of their theorems, with three docstrings relabelled.

Nothing was written to `obelisk-v4` or `obelisk-v6` at any time.

---

## 2. Chronology

1. Brief: a "locked formal floor" (`CoreInvariants.lean`, 1143 lines, v4 lane) and five open seams. Request: diagnose Seam 1 (link `Lens` and rewrites to the `(M, J, C, S)` ledger).
2. The owner redirected: the invariants are constraints, not the system; the system simulates game-theoretically; read the whole `obelisk-v4` repository (36 files, all read).
3. Referee audit of `CoreInvariants.lean` itself → 13 witnesses + 3 reading gaps (§3).
4. `CoreInvariants v2` candidate closing them (§4).
5. Reduction to "the most irreducible things", then a number-free reduction proposed by the owner, break-tested before any build (§5).
6. A shared Gemini chat gave the target fundamentals: metric-less bedrock, Markovian "the marginal computation is the merge", the four-state ontology, two symmetric fields, boundary as fusion 2 or 3 (§6).
7. `obelisk-v6` named as the substrate. Tests of the four-state cell against it (§7).
8. The unified number-free core built on the one cell (§8).

---

## 3. Referee audit of `CoreInvariants.lean` (v1)

Finding: **no theorem in v1 is false.** Several say less than their names. The witnesses live in `namespace Referee` of `lean/CoreInvariants_RefereeWitnesses.lean`, appended to an unmodified copy of v1. All pass with no new axioms. [checked]

### 3.1 The 13 kernel-checked witnesses (W1–W10)

| Id | Witness (in `Referee`) | What it shows | Closed in v2 by (`ObeliskV2`) | State in the number-free core |
|---|---|---|---|---|
| W1 | `wireK_statement_needs_no_hypotheses` | `preservesScreen_wireK` holds for ANY two lenses: the invariant `fun _ => False` satisfies an existential invariant | `Certified` (invariant must hold at a named state), `certified_safe`, `certified_seq`, `certified_wireK`, `decLens_not_certified` | `Certified`, `certified_seq`, `certified_par`, `latch_certified`, `latch_not_certified`. `SafeFor` and `certified_wireK` not ported |
| W1b | `every_lens_preserves_everything` | every lens "preserves" every pair of domains under the empty invariant | same as W1 | same as W1 |
| W2 | `isolation_from_itself` | `polycausal_sector_isolation` applies with `q₁ = q₂` and never uses the other sector's surplus | `Run2.isolation` (no coupling: the right sector is bounded by its OWN start and failures), `coupled_run_exceeds_isolated_bound` (with a declared coupling the left surplus IS used) | sectors are not in the core. `mismatch_buys_nothing` says the number-free ledger has no transfer into C at all (see §5.2 item 1 and §10.2) |
| W3 | `cycle_M_to_C`, `cycle_C_to_M` (2 theorems) | lossless perpetual cycling M ↔ C is admissible with zero inflow | `Move.quiet_lowers_phi`, `Quiet.bounded` (at most `2M + J + C` quiet moves), `dead_cell_cannot_move` | `quiet_wellFounded`, `finite_ledger_wellFounded` (finite ledger only) |
| W4 | `step_invariant_under_label_swap` | the laws cannot tell M from C (any permutation of M, J, C) | six named moves; `Move.M_rises_only_by_fail`, `Move.J_rises_only_by_engage`, `Move.C_rises_only_by_lock`, `Move.free_bound` | the one-way graph `Quiet`/`OStep`; `constraint_only_from_fresh`, `mismatch_future`, `constraint_future` |
| W4b | `first_law_free_with_trans` | with `trans` free the First Law forbids nothing | no free transfer term; a transfer exists only as a declared `Move2` (`Move2.xfer_conserves`); `Move.first_law`, `Run.first_law` | `arrived_stays_arrived` |
| W5 | `unification3_is_integer_arithmetic` | "Unification 3" uses no lens, path or geometry: it holds for five integers | honest form: `agreement_says_nothing_about_the_gap`, `agreement_is_compatible_with_any_bias` | `shared_flip_blind`, `probe_blind_to_shared_flip` (common-mode blindness in the cell) |
| W6 | `succ_coherent_and_divergent` | one map is both Coherent (free invariant) and Divergent | first fix fails: `nontrivial_invariant_still_overlaps`. Real fix: `IsCoherentAt` requires return; `coherentAt_excludes_other_regimes`, `inhabited_coherentAt` | `Returns`/`Circulates`/`Settles`/`Escapes`; `circulate_and_settle_force_agreement`, `settle_not_escape`, `circulate_not_escape` |
| W7 | `crossing_is_antisymmetry` | "must cross Γ₀" is antisymmetry of ≤ on integers; no lens, no loop | `ScaleCell`, `ScalePath` (paths of UNITS), `scale_loop_needs_interior_cell`, `up_only_path_still_replies` | NOT in the core. `return_is_interior` is in `NumberFree_BreakTests.lean` only (§9.4) |
| W8 | `every_axis_point_is_an_apex` | every point of the axis `y = 0` is in none of the three regions; the apex is not singled out | `InCone`, `InInterior`, `apex_unique` (over `Int`) | NOT in the core. Number-free `apex_unique` is in `NumberFree_BreakTests.lean` (§9.4) |
| W9 | `relaxation_can_go_negative` | free relaxation can drive C below zero | `Cell` with `Nat` fields | statuses on obligations; nothing can go negative |
| W10 | `two_is_iso_to_one` (a `def`) | under the floor's own `Iso`, a composite of two is one lens: two-ness is not preserved | `Diagram` (syntax) vs `compile` (semantics); `two_stay_two`, `Rewrite.atoms_eq`, `Rewrite.compile_iso` | `Diagram`, `atoms` as a `List Atom` (no counting), `two_stay_two`, `Rewrite.atoms_eq`. `Iso`, `compile_iso`, interchange NOT ported (§9.1, §9.2) |

Count: W1, W1b, W2, W3 (two), W4, W4b, W5, W6, W7, W8, W9, W10 = 13 declarations.

Also noted in the audit, without a witness: "two stay two" in v1 (`two_stay_two_factorization`) is true by the definition of `comp`; the proof is one unfolding.

### 3.2 The three reading gaps (R1–R3)

These were found by reading, not by a witness. The numbering R1–R3 follows the order in which the audit listed them.

| Id | Gap | Closed in v2 by | State in the number-free core |
|---|---|---|---|
| R1 | The path-sum block proves "a gradient has no loop defect". The converse is missing, and no second-level map is defined | `flat_implies_potential`, `potential_iff_flat` (over `Int`). No second-level map was added | NOT in the core. A group-valued version is in `NumberFree_BreakTests.lean` (§9.3) |
| R2 | Nothing shows that sameness (`Iso`) respects composition | `isoSeq`, `isoPar` | NOT in the core (§9.1) |
| R3 | The ledger, the trace regimes and the grid are joined to the units by no theorem | PARTLY: `verdict`, `true_unit_always_passes`, `masked_unit_fails_every_fresh_probe` ground the ledger in probes; `ScalePath` is built from units | PARTLY: `birth` joins the cell to the ledger **[choice]**; `Monotone` joins the cut reading to motion **[choice]** |

---

## 4. `CoreInvariants v2` candidate

File: `lean/CoreInvariants_v2_candidate.lean` = v1 unmodified + `namespace ObeliskV2`. 37 headline results, 0 `Classical.choice`, 0 `sorry`. [checked]

Design, in three blocks:

- **A. Syntax vs semantics.** `Diagram` (atom, idn, seq, par), `Diagram.compile`, `Diagram.atoms : Nat`, `Rewrite` (unitR, unitL, assoc, interchange), `Rewrite.atoms_eq`, `Rewrite.compile_iso`, `isoSeq`, `isoPar`, `Certified`, `SafeFor`, `certified_safe`, `certified_seq`, `certified_wireK`, `decLens_not_certified`.
- **B. The ledger as a move system.** `Cell` (four `Nat`s), six events `fail | pass | engage | lock | abandon | relax`, `Move`, potential `phi = 2M + J + C`, `Quiet.bounded`, `Run`, `Move2`/`Run2` (two sectors with a declared coupling), the masking pair under burn-on-use.
- **C. Regimes, cone, cochains, scale loops.** `IsCoherentAt`, `apex_unique`, `flat_implies_potential`, `potential_iff_flat`, `ScaleCell`, `ScalePath`, `scale_loop_needs_interior_cell`.

**[choice]** Two choices of mine in v2, both flagged at the time:
1. A lock costs one fresh probe.
2. A pass with no pending work earns nothing. The owner's later number-free graph REPLACED this one: `Fresh → C` directly (§5).

Still open in v2 (not closed anywhere in this archive):
- "fresh" is not in the types;
- the path-sum block is not built from units;
- the coupled tick is not stated as an exterior cell joined to an interior cell;
- monoidal coherence is not proved;
- whether a transfer between sectors moves flux or mismatch.

---

## 5. The number-free reduction and its break tests

### 5.1 The reduction

My list of the seven most irreducible ideas under the five invariants: (1) a cut; (2) two directions across the cut; (3) touching; (4) before/after with a mirror; (5) same or not same; (6) next; (7) a one-way street. Position at the time: 1, 2, 4 are bedrock; 3 and 5 come from 1; 7 may come from 4; 6 was unplaced; counting is not on the list.

The owner's reduction (no `Int`, no `Nat` in the primitives): Cuts + Polarized Boundaries + Diagram Composition + Pointed Poset with Mirror + Directed One-Way Partition Transitions. The ledger becomes a 4-tag status on arrived obligations with the one-way graph `Fresh → C → S` and `Fresh → M → J → S`; there is NO arrow from M or J to C. Cardinality is a readout, never a primitive.

### 5.2 Break tests — `lean/NumberFree_BreakTests.lean` (`namespace BreakTests`)

`Nat` appears only as an infinite index set in one counterexample.

**HOLDS [checked]:** `quiet_wellFounded`, `finite_ledger_wellFounded`, `slack_is_a_trap`, `arrived_stays_arrived`, `constraint_only_from_fresh`, `circulate_and_settle_force_agreement`, `settle_not_escape`, `circulate_not_escape`, `descent_settles`, `apex_unique` (needs `DecidableEq` on levels), `return_is_interior`, `flat_implies_potential`, `potential_implies_flat`, `defect_pasting`.

**The six findings:**

| # | Finding | Evidence | Lesson |
|---|---|---|---|
| 1 | Mismatch buys nothing | `mismatch_buys_nothing` [checked] | The v1 transducer theorem ("mismatch in one sector can pay for constraint in another", `coupled_transducer_conservation`) has no counterpart in the one-way graph |
| 2 | Termination needs finiteness | `perpetual_quiet_run` [checked] | With infinitely many open obligations a run with no fresh arrival goes on for ever. The ledger must be finite (a list) |
| 3 | Unit states can return | `unit_states_can_return` [checked] | "Transitions have no way back" is false for a unit's inner state. Only ledger statuses are one-way |
| 4 | Two fields cover everything only for a chain | `forked_pair_in_neither_field` [checked] | If levels fork, a pair lies in neither field without being the apex. LATER READING: this is not a defect; it is the fourth state, "neither" (`FourState_Tests.lean`, `forked_pair_is_neither`) |
| 5 | The 2×2 charge dies with torsion | `two_by_two_charge_dies_with_torsion` [checked] | In the two-element group the alternating 2×2 table has trivial charge. The v1 "charge is not zero" needs a group with no element of order 2 or 4 |
| 6 | A shared shift conjugates a defect in a non-commuting group | **[hand]**, NOT in Lean | Common-mode invariance of a defect is exact only in a commutative group |

Also lost: every numeric step bound (`Quiet.bounded`, `phi`). In the core this is replaced by `Cell4.no_four_chain` and `cut_changes_at_most_twice`.

What the five primitives lacked, as reported then, and where it stands now:
- a yes/no sameness test (`apex_unique` needs `DecidableEq`, `descent_settles` needs `DecidablePred`) → the four-valued test is the product of the cell (§8, and §9.4 for `apex_unique`);
- ways back (a group, or the mirror) → the unit subgroup `{is, isNot}` with `pure_self_inverse` and `mirror_mirror` [checked]. This covers the two-element group only;
- what an obligation is about (a law rewrite is not noticed by the ledger) → still open.

---

## 6. The four-state cell and the shared chat

`lean/FourState_Tests.lean` [checked]:
- §A runs the chat's `Val4` block as written (`klein_comm`, `negT_monotonic`) and adds `join_idempotent`, `conflate_reverses`, `both_is_top`. One marked repair was needed: the chat's `negT_monotonic` does not compile without `instance (x y : Val4) : Decidable (RefinesK x y)`.
- §B (`namespace PairsAreFourState`): rails of a pair of levels are "first ≤ second" and "second ≤ first". `mirror_flips_rails`, `both_iff_interface`, `mirror_fixes_both`, `forked_pair_is_neither`.

The chat's fundamentals (interaction combinators, CALM join-semilattice vs linear rewriting, Belnap–Dunn FOUR, two symmetric fields, SymTFT sandwich, fusion 2- vs 3-category, Kramers–Wannier defect) are **analogy tier**. Nothing in this archive proves a SymTFT or fusion-category statement. Both shared links (`share.gemini.google/7GIVWS1bzuhr` and `…/I39BabvjDfGM`) show the same five turns; the second has no later turn.

Three readings of "four states" appeared. They are consistent, and they are different maps:
1. **Rails reading**: the state of a pair of levels is how the two compare (`FourState_Tests` §B; core §3 `Levels.rails`).
2. **Pairs reading**: the pair of levels IS the value; the four states are the two-level case (`Substrate_FourState_Tests` Part 1, `val4_is_two_level_pairs`). The rails reading is "compare a pair with its own mirror" (`Lat.below_own_mirror_iff`).
3. **Support reading**: keep only "zero or not zero" of each of two sizes (`Substrate_FourState_Tests` Part 5; core §2 `Sizes.supp`).

---

## 7. obelisk-v6 as the substrate

### 7.1 What was read

`AGENTS.md`, `README.md`, `SCAFFOLD.md`; `Obelisk/Primitives.lean` (locked), `ThreeOrders.lean`, `Apex.lean`, `Geometry.lean`; `ObeliskV6/Bridges/Exchange.lean`, `IsingExchange.lean`, headers of `Meridian.lean`, `Forms/Orthogonal.lean`, `Cocycles/Z2xZ2.lean`; `Obelisk/Readings/MeridianSymmetry.lean` (header and statements); `OPEN.md` (the sections on bridges, the Substrate, symmetry and fusion, the owner's choices); the 13 modules of `ObeliskV6/Analysis/Substrate/` (`Quadratic`, `Polarity`, `Setpoints`, `PrimitivesBridge` in full; statements of the other nine).

NOT read: `WALL.md`, most of `Obelisk/Readings/`, `ObeliskV6/Analysis/V1/` and `V3/`, `engine/`, `research/`.

### 7.2 obelisk-v6 facts used [v6]

- `ThreeOrders`: with setpoints `x = 1 − h`, `y = r`: cell ⇔ `0 < x ≤ y ≤ 1`; boundary ⇔ `0 < x = y ≤ 1`; interior ⇔ `0 ≤ y < x ≤ 1`. (Recompiled here.)
- `Geometry`: `swap (r, θ, h) = (1 − h, θ, 1 − r)`; `swap_exchanges_strict_domains`; `axis_in_interior`; `apex_in_neither_domain`. (Recompiled here.)
- `Apex`: `cone_outside_fields_iff`: in the closed cone, exactly `r = 0, h = 1` is in neither field. (Recompiled here.)
- `PrimitivesBridge`: `meridianField J μ p = (1 − h)·e + r·μ(θ)`; `meridianField_swap_eq_mul` (the swap is multiplication by `μ(θ)`); `norm_meridianField` (norm `= (1 − h)² − r²`); `onLateralInterface_spectral` (norm zero on the boundary); `inInterior_norm_pos`, `isCell_norm_nonpos`, `inStrictExterior_to_substrate_exterior`; `no_bilinear_mul_for_l1PlanewiseSquare`.
- `AutDimension`: `finrank_eq_three_of_autOne_nontrivial_abelian`, `autOneEquivSpecialOrth`, `SubspaceQuadraticLaw.toQuadraticLaw`.
- `Bridges/Exchange`: under the labelling by `ℤ/n ⊕ ℤ/n` with `q(a,b) = ab/n`: `exch_is_swap`, `boundary_is_diagonal`, `diagonal_not_isotropic` (every `n ≥ 2`), `boundary_is_spin_lagrangian` (`n = 2`: the diagonal is the one spin Lagrangian, `q(1,1) = 1/2`). The file states that the labelling is a choice and that the primitives give order only.
- `Bridges/IsingExchange`: `N_sits_at_exchange` under the cited hypothesis `Cited.ENO.GradeOneClass`. Its "Limit of the reading" says it does not follow that `N` is a defect between the two fields.
- `Readings/MeridianSymmetry`: the order-8 group of the signed meridian; the normalizer of `⟨sy⟩` is the Klein group `{e, sx, sy, c}` (sign flips; it does not contain the swap `s1`). Scope note: only `e` and `sy` map the declared body to itself.
- `Cocycles/Z2xZ2`: `pi_not_coboundary_Q`. The remark that a product of two groups is the first place a non-trivial class can live is marked there "from memory, not checked".

### 7.3 `lean/Substrate_FourState_Tests.lean` (`namespace SubstrateTests`) [checked]

Imports the four v6 core files unchanged.

- **Part 1 — pairs of levels (no numbers).** `Lat` (two operations, six laws). `neg`, `joinK`, `meetK`, `orT`, `andT`. `neg_neg`, `neg_joinK`, `neg_meetK`, `neg_orT`, `neg_andT` (De Morgan), `joinK_idem/comm/assoc`, `orT_idem`, `neg_preserves_leK`, `neg_reverses_leT`, `neg_fixed_iff`, `below_own_mirror_iff`, `val4_is_two_level_pairs`.
- **Part 2 — on the locked primitives.** `swap_is_mirror`, `cell_iff_below_own_mirror`, `interface_iff_mirror_fixed`, `swap_axis_in_neither`, and facts about the map `conf (r, θ, h) = (h, θ, r)`: `conf_involutive`, `conf_swap_comm`, `conf_levels`, `conf_departure`, `conf_interior_iff`, `conf_cell_of_lt`, `conf_wall_not_cell`, `wall_cell_exists`, `conf_rim_is_apex`.
- **Part 3 — three products on the four states.** `idempotent_group_is_trivial`, `join_idem`, `xor_not_idem`, `join_eq_xor_iff`, `same_assoc`, `same_comm`, `same_unit`, `same_isNot`, `same_join`, `same_both_neither`, `both_not_invertible`.
- **Part 4 — two quadratic forms at `n = 2`.** `diagonal_null`, `diagonal_is_lagrangian_diff`, `diff_nondegenerate`, `swap_iso_or_anti`, `forms_differ`, `odd_same_form`.
- **Part 5 — the support map on pairs of whole numbers.** `swap_is_mul_by_mu`, `mu_sq`, `supp_add`, `supp_mul`, `supp_dictionary`.
- **Part 6 — both/neither is closed or open fields.** `conflate_is_strictness`, `mirror_on_rails`, `boundary_both_or_neither`, `off_boundary_unchanged`.
- **Part 7 — two statements first made with no check.** `Lat.joinK_above`; `boundary_in_cells_not_interior`, `boundary_in_neither_strict`, `boundary_in_both_closed`, `swap_cell_iff`.

**Corrections on record. Do not repeat these errors.**
1. I called three true theorems "breaks". They are not breaks.
   - `swap_axis_in_neither`: the mirror image of an axis point has `h = 1`, where the locked file declares no sites. It is the edge of the declared body.
   - The `conf_*` results are about one map of points that I picked. The both/neither duality is not a map of points (Part 6).
   - "Merge is not fusion": `both` being the element without an inverse agrees with the chat's "non-invertible fusion is the merge".
2. I wrote that the pairs reading "replaces" the rails reading. It does not. Boundary = both and apex = neither stand.
3. I wrote "keep the Substrate's form over the Exchange form". Withdrawn. See 7.4.
4. I wrote "one object at two resolutions" and "the four states are also the four things a cut can be". Phrases with nothing behind them. Withdrawn.
5. I stated that five items were "kernel-checked and need no numbers". Only Parts 1 and 3 use no numbers.

### 7.4 Status of the two forms

- [v6] Under `Exchange`'s labelling and `q = ab/n`, the boundary is the diagonal and `(1,1)` is not isotropic; at `n = 2` it is the spin Lagrangian.
- [v6] The Substrate norm on a meridian is `x² − y²` and vanishes on the boundary.
- [checked] Part 4: on `ℤ/2 ⊕ ℤ/2` with `q = (a² − b²)/4` the diagonal is its own orthogonal, the swap negates the form, and the two forms differ (`forms_differ`). At three levels the difference form is the product form in the labels `(a + b, a − b)` (`odd_same_form`).
- **[choice]** The finite form `(a² − b²)/4` and the choice of setpoint coordinates as the two rails are mine.
- **[hand]** `(x·e + y·μ)² = (x² + y²)·e + 2xy·μ`, so the Exchange form `xy` is the meridian part of the Substrate's square. Both forms are present in the Substrate. I have no result that prefers one.
- **[hand]** The swap negates the norm; the mirror image of an axis point is `Substrate.Exterior`.
- **[hand]** The Gemini `DoubledSector` model has rails = charges of two copies (the pair is a boson there); `Exchange` has rails = the two summands of one `ℤ/n ⊕ ℤ/n` (the pair is the fermion at `n = 2`). Two different models; my reading.

Position recorded, analogy tier: fusion 2 rather than 3, because the Substrate forces three dimensions (under its automorphism hypothesis) and the boundary is then a surface. obelisk-v6 has no 2-category object in Lean.

---

## 8. `lean/ObeliskCore_NumberFree.lean` (`namespace ObeliskCore`)

One object: `Cell4`, the Boolean group rig on two elements (`0 = neither`, `1 = is`, `u = isNot`, `u·u = 1`, `1 + u = both`). 105 theorems. No `Int`/`Nat` before §8 of the file. Only axiom: `propext`.

### 8.1 Proved [checked]

- **§1 the cell.** Rig laws: `add_assoc`, `add_comm`, `add_idem`, `zero_add`, `mul_assoc`, `mul_comm`, `one_mul`, `zero_mul`, `mul_add`, `both_eq`, `add_eq_zero_iff`, `mul_eq_zero_iff`. Units and absorber: `u_mul_u`, `mirror_mirror`, `mirror_rails`, `invertible_iff`, `pure_self_inverse`, `pure_mul`, `pure_mul_cancel`, `both_absorbs`, `both_not_invertible`, `pure_mul_both_iff`, `pure_mul_pure_iff`. Order of merge: `le_refl`, `le_trans`, `le_antisymm`, `le_add_left`, `le_add`, `le_mul_mono`, `both_top`, `both_add`, `no_four_chain`. Merges: `tension`, `pure_merge`, `pure_merge_arrives`, `flip_through`, `one_sided`.
- **§2 forget sizes.** For any `Sizes`: `supp_add`, `supp_mul`, `supp_consts`, `supp_onto`, `swap_is_mul`, `supp_swap`. Model: `boolSizes`.
- **§3 a cut read through an order.** `rails_swap`, `rails_diag`, `rails_neither_iff`, `fork_reads_all_four`.
- **§4 units and diagrams.** `preserves_comp`, `preserves_tensor`, `certified_seq`, `certified_par`, `two_stay_two`, `Rewrite.atoms_eq`.
- **§5 the cell on the wires.** `gate_certified`, `latch_certified`, `latch_not_certified`, `mirror_then_latch_certified`, `path_act`, `path_atoms`, `hol_pure`, `compare_is_par`, `compare_agree_iff`, `compare_conflict_iff`, `compare_flip`, `shared_flip_blind`, `one_sided_flip_is_tension`.
- **§6 the ledger.** `quiet_wellFounded`, `acc_cons`, `finite_ledger_wellFounded`, `ostep_inv`, `slack_is_a_trap`, `arrived_stays_arrived`, `constraint_only_from_fresh`, `mismatch_buys_nothing`, `mismatch_future`, `constraint_future`, `all_reach_slack`, `birth_M_iff`, `birth_C_iff`, `birth_none_iff`, `birth_is_arrival`, `birth_blind`, `probe_conflict_iff`, `probe_agree_iff`, `probe_arrives`, `probe_blind_to_shared_flip`, `tension_never_becomes_constraint`.
- **§7 motion.** `reach_trans`, `reach_tail`, `reach_cases`, `returns_next`, `reach_back`, `circulate_and_settle_force_agreement`, `settle_not_escape`, `circulate_not_escape`, `agree_spreads`, `descent_settles`, `unit_states_can_return`, `cut_rises`, `tension_persists`, `tension_blocks_agreement`, `circulate_keeps_cut`, `cut_changes_at_most_twice`, `riser_example`, `circulate_example`.
- **§8 readout.** `natSizes`: whole numbers are a model of `Sizes`. Nothing depends on it.

### 8.2 Chosen definitions and hypotheses — NOT results

| Item | Kind | What it fixes |
|---|---|---|
| `birth : Cell4 → Option Status` | **[choice]** definition | `neither ↦` nothing arrives; a unit `↦ C`; `both ↦ M`. So "tension is mismatch" holds BY THIS DEFINITION. `probe_conflict_iff` = `compare_conflict_iff` + this definition |
| `Monotone T cut` | **[choice]** hypothesis | "the cell read at the cut only rises along a step". `tension_persists`, `circulate_keeps_cut`, `cut_changes_at_most_twice`, `tension_blocks_agreement` all assume it. It is not derived from any unit |
| finite ledger | explicit hypothesis | `finite_ledger_wellFounded` is for a `List Status`. Without finiteness termination fails (`BreakTests.perpetual_quiet_run`) |
| `descent_settles` | explicit hypotheses | agreement decidable and stable; disagreeing steps well-founded |
| `gate`, `latch`, `below` | **[choice]** constructions | the two example units and the domain "nothing above `c`" |
| `Sizes` | **[choice]** structure | a sum is zero only when both parts are zero; a product is zero only when a factor is zero. Models checked: `boolSizes`, `natSizes`. NOT proved for a general ordered ring |
| product of the plane `(a,b)·(c,d) = (ac+bd, ad+bc)` | **[hand]** link to v6 | read off `PrimitivesBridge` (`μ∘μ = e`); not compiled against obelisk-v6 |
| `Levels` in §3 | **[choice]** structure | a Bool-valued comparison with reflexivity only. No transitivity, no antisymmetry, no marked point yet |
| `Rewrite` | scope | unit laws and associativity only |

---

## 9. What remains to fold into `ObeliskCore_NumberFree.lean`

Each item names its source in this archive and the target statement. Keep the standard: core only, no `Int`/`Nat` in primitives, no `sorry`, no `Classical.choice`. Run the audit after each item.

### 9.1 `Lens.Iso` and congruence (`isoSeq`, `isoPar`) — closes R2

Source: `deps/obelisk-v4-v1/CoreInvariants.lean` lines 130–225 (`Iso`, `Iso.refl`, `Iso.symm`, `Iso.trans`, `comp_id_right`, `comp_id_left`, `comp_assoc`, `interchange_law`); `lean/CoreInvariants_v2_candidate.lean` lines 1205–1255 (`isoSeq`, `isoPar`).

Target:
- `structure Lens.Iso (e₁ e₂ : Lens X Y)` as in v1 (a bijection of states that commutes with `act` and `upd`).
- `isoSeq : Iso e₁ e₁' → Iso e₂ e₂' → Iso (comp e₂ e₁) (comp e₂' e₁')` and `isoPar` for `tensor`.
- Note: the core's `Lens.comp` is written without `let`; it is definitionally the v1 one. v1 proofs should port with small changes.
- Keep the W10 remark as a theorem pair: `Iso (comp e (id X)) e` exists, yet `atoms` differ.

### 9.2 Interchange law and semantic soundness of `Rewrite`

Source: v1 line 213 (`interchange_law`); v2 lines 1181–1203 (`Rewrite` with `interchange`, `Rewrite.compile_iso`).

Target:
- add `Rewrite.interchange : Rewrite (.par (.seq f₂ f₁) (.seq g₂ g₁)) (.seq (.par f₂ g₂) (.par f₁ g₁))`;
- `Rewrite.compile_iso : Rewrite d d' → Nonempty (Lens.Iso d.compile d'.compile)` for all four rewrites;
- `atoms` is now a list. Under interchange the two sides list the same units in a different order (`f₁ ++ f₂ ++ g₁ ++ g₂` against `(f₁ ++ g₁) ++ (f₂ ++ g₂)`). So `Rewrite.atoms_eq` must become `Rewrite.atoms_perm : d.atoms.Perm d'.atoms` (`List.Perm` is in core; check its lemmas for `Classical.choice`), or the unit laws/associativity and interchange must be stated separately.
- Not yet attempted: closure of `Rewrite` under contexts (rewriting inside `seq`/`par`); it needs 9.1.

### 9.3 `Cell4`-valued graph potentials — closes R1 in the cell

Source: `lean/NumberFree_BreakTests.lean` lines 329–360 (`Grp`, `flat_implies_potential`, `potential_implies_flat`, `defect_pasting`); v2 lines 1631–1645 (`potential_iff_flat` over `Int`).

Target, with no group structure brought in: for `α : V → V → Cell4` with `∀ x y, Pure (α x y)`,
- `flat := ∀ x k y, mul (α x k) (α k y) = α x y`;
- `flat_implies_potential : flat → ∃ φ, (∀ v, Pure (φ v)) ∧ ∀ x y, α x y = mul (φ x) (φ y)`. Proof sketch: `φ v := α v₀ v`; from `flat v₀ x y`, multiply by `α v₀ x` and use `pure_mul_cancel`. The inverse is the element itself (`pure_self_inverse`);
- `potential_implies_flat`, then `potential_iff_flat`;
- gauge: `φ ↦ mul g φ` for a pure `g` leaves `α` unchanged (this is `shared_flip_blind` at the level of potentials);
- the join to §5/§6 of the core: flat ⇔ no pair of pure paths between the same ends compares to `both` ⇔ no probe is born `M`. This statement is a TARGET, not yet proved.
- Lesson to keep: `two_by_two_charge_dies_with_torsion`. The unit group here has two elements, so the v1 "2×2 charge is not zero" must NOT be ported. Finding 6 of §5.2 does not bite, because this group commutes.

### 9.4 Pointed-poset cone, `apex_unique`, `scale_loop_needs_interior_cell` — closes W7, W8 in the core

Source: `lean/NumberFree_BreakTests.lean` lines 258–327 (`Levels` with `le : P → P → Prop`, `refl`, `trans`, `antisymm`, `pt`; `Ext`, `Interior`, `Cone`; `apex_unique`; `return_is_interior`; `forkLevels`; `forked_pair_in_neither_field`); v2 lines 1671–1740 (`ScaleCell`, `ScalePath`, `ScalePath.compile`, `scale_loop_needs_interior_cell`, `up_only_path_still_replies`).

Target:
- extend the core's `Levels` (Bool-valued `le`, `refl`) with `trans`, `antisymm` and a marked point `pt`. With a Bool-valued `le` and antisymmetry, sameness of levels is decidable (`x = y ↔ le x y ∧ le y x`), so the `DecidableEq` hypothesis of the break-test `apex_unique` should become a derived instance. Check this; it is expected, not done;
- `Ext`, `Interior`, `Cone` in terms of `rails` (exterior: rail one holds and first level is not `pt`; interior: rail two holds and the levels differ);
- `apex_unique`: on the cone, `(pt, pt)` is the only pair in neither field;
- `ScaleCell` over `Levels` (no `Int`): an `up` cell `x → k` needs `le x k`; a `down` cell needs strict interior. Replace v2's `downs : Nat` by a predicate `HasDown`. Target: a closed path that climbs has a down cell (`scale_loop_needs_interior_cell`), by antisymmetry along an up-only path; and `up_only_path_still_replies`.

### 9.5 Other v2 results not yet ported (smaller)

- `SafeFor`, `certified_safe` (what a certificate means along a run); `certified_wireK` (needs `assocR`, `wireK`: v1 lines 116–128).
- The masking pair under burn-on-use (`verdict`, `true_unit_always_passes`, `masked_unit_fails_every_fresh_probe`; v2 lines 1518–1540). These use `Int` arithmetic; a number-free form has not been designed.
- Sectors and coupling (`Move2`, `Run2.isolation`, `coupled_run_exceeds_isolated_bound`). See §10.2 before porting.
- `coupledTick` / Moore lenses / `markov_blanket_screen_factorization` (v1 lines 331–413): belongs to §10.1.
- `quantum_babbling_noncommutative_memory`, `shreesha_levin_masking_and_unmasking` (v1 lines 699, 743): not examined for a number-free form.

---

## 10. Open frontier

Nothing in this section is proved. No claim is made.

### 10.1 Moore-guarded cyclic feedback trace `Tr_K`

What exists: `Lens.comp` closes the reply channel of the shared cut on the outside (a handshake, not a loop of units). v1 has `coupledTick`, `exteriorMooreLens`, `interiorMooreLens`, `lens_comp_eq_setpointCoupledTick`, `runClosed` (indexed by `Nat`), `markov_blanket_screen_factorization`.

What is needed:
1. a trace on diagrams: a constructor that feeds a forward output on a cut `K` back to a forward input on `K` of the same diagram;
2. a guard that makes the loop well defined. Moore condition: the unit's forward output on `K` at a tick does not depend on its `K` input at that tick;
3. loop-closing order invariance (Bekić): tracing `K₁ ⊗ₛ K₂` at once is `Iso` to tracing `K₂` then `K₁`, and in the other order. This is a `Rewrite` soundness statement, so it needs §9.1 and §9.2;
4. the other trace laws as rewrites up to `Iso` (sliding, yanking, vanishing, superposing).

One idea, untested: on cuts that carry `Cell4`, with units monotone for `le`, a loop might be closed without a guard by iterating to a fixed point, because `no_four_chain` bounds the number of rises. This is a guess. Break-test it before building.

### 10.2 Polycausal selection dynamics

What exists: nothing formal. `obelisk-v4` parks the selection rule on purpose; the game is meant to answer it. Its notes name two bad ends: one winner takes all (grading only against an outside target), and undetected shared drift (grading on peers).

Facts in this archive that bear on it:
- common-mode blindness (`shared_flip_blind`, `probe_blind_to_shared_flip`): a flip shared by both parties is invisible to their comparison and to the ledger. This is the formal face of "peers cannot see a shared error";
- an OPEN DESIGN TENSION between two checked results: v2 `coupled_run_exceeds_isolated_bound` (with a declared coupling, one sector's mismatch becomes another's constraint) against number-free `mismatch_buys_nothing` (no arrow into C from M or J, with or without coupling). The owner's one-way graph removed the transducer. Whether sectors can trade, and what they trade, is not decided;
- how a graded whole pays its parts is not decided.

Do not choose a governing law on the owner's behalf.

---

## 11. Standing rules for the next agent

From the owner's stated preferences and the repositories' own instructions:

- Write in plain English (ASD-STE100 style): short sentences, no filler, no jargon. The owner reasons conceptually; explain in words, not symbols.
- No interviews. Give positions and assessments. Do not hand over lists of questions.
- Be a constructive partner: build on what holds and join results. A true problem is welcome. An unverified claim presented as a result is not.
- State a thing as checked only when you can name the theorem. Mark everything else as a choice, a hand calculation, or a guess.
- Material progress over planning. Test a reduction and try to break it before writing the Lean for it. Examine existing invariants first; do not jump ahead.
- Antirule (both repositories): no statement carries authority by who said it. Only kernel checks, exact verification against rival controls, or verified primary sources count. Do not put the owner's words into lemmas and do not attribute wording to him.
- Tag claims as established literature, formal candidate bridge, or analogy.
- obelisk-v6 hard fence: do not edit `Obelisk/Primitives.lean` (hash-locked) without the owner's sign-off. Impose no angle. Do not revive the listed dead ends (`AGENTS.md`). Before writing Lean for any dynamical, observability, memory or holonomy claim in that repository, run it against matched rivals and null controls in `engine/`. `obelisk-v4` and `obelisk-v6` are separate lanes.
- No pull requests unless asked. This session wrote nothing to either repository.

---

## 12. Wave 1 + Wave 2 Completion Update (2026-12-09)

Wave 1 (§9.1–§9.5) and Wave 2 (§10.1) are now folded into `lean/ObeliskCore_NumberFree.lean` and kernel-checked on pinned `leanprover/lean4:v4.36.0` (`Init` core only).

- **Kernel & axiom audit (`scripts/audit_tail.lean`):** `754` constants, **`258` kernel theorem constants** (this count includes compiler-generated lemmas; the source has `144` `theorem` declarations; `230` constants completely axiom-free, `28` using only `[propext]`), `0` `sorry`, `0` `Classical.choice`, `0` `Quot.sound`, `0` `native_decide`, zero `Nat`/`Int` in code before `§8. Readout`.
- **Wave 1 closed in `ObeliskCore_NumberFree.lean`:**
  - `Lens.Iso` (`refl`, `symm`, `trans`, `braid`, `assocR`, `wireK`, `interchange_law`, `isoSeq`, `isoPar`), `SafeFor`, `certified_safe`, `certified_wireK`.
  - Constructive `AtomPerm`, `Rewrite` with `interchange` + context rules (`seqL`, `seqR`, `parL`, `parR`), `Rewrite.atoms_perm`, `Rewrite.compile_iso`, and `w10_contrast`.
  - External-group-free `Cell4` graph potentials: `potential_iff_flat`, `pure_gauge_invariant`, and `flat_compare_birth` joining flat edge labels directly to §5 `compare` and §6 `birth`.
  - Pointed-order `ConeLevels` with rail-derived `DecidableEq`, `apex_unique`, `fork_pair_off_the_cone`, `ScaleCell`/`ScalePath` with `HasDown` (`Prop`, no `Nat`), `scale_loop_needs_interior_cell`, and `up_only_path_still_replies`.
- **Wave 2 closed in `ObeliskCore_NumberFree.lean`:**
  - Break-test of §10.1's unguarded `Cell4` fixed-point guess: `forward_monotone_settles` (3-step least fixed point from `neither`) vs `backward_rail_misses_fixed_point` (`openLoop` with `oscillate` counterexample proving forward monotonicity does not close the backward reply rail).
  - Constructive two-way Moore guard `GuardedOn K e` + `Lens.traceK`, inhabited by arbitrary juxtaposition `juxtaposeGuard`, recovering `trace_moore_is_setpoint` (`rfl`), `markov_blanket_screen_factorization` over `Reach` (no `Nat`), `certified_traceK` (with inhabited port domains), `yanking`, `vanishing_unit`, `superposing`, and `loop_closing_order` (Bekić under simultaneous `PairGuard`, where both `out₁` and `out₂` depend only on `(s, x)`).
  - `GuardedOn.transport`, `Lens.isoTraceK`, and `TracedDiagram` indexed by compiled `Lens`, proving `two_stay_two_under_trace` (closing a cyclic feedback loop keeps both units distinct in `.atoms`) and `trace_rewrite_sound` (rewrites under a trace preserve `.atoms` up to `AtomPerm` and compiled behavior up to `Lens.Iso`).
- **Still open:** §10.2 (polycausal selection dynamics / whether sectors trade across couplings), cascaded (non-simultaneous) `PairGuard` Bekić, and any future live bridge to `obelisk-v6` Mathlib modules.

---

## 13. Clean Baseline Separation: Active v2 Number-Free Floor vs. Tier 3 Capsule Suites (2026-12-09)

To keep the Tier 1 mathematical invariants floor cleanly separated from Tier 3 post-cutoff capsule runtime hypotheses:

- **Active v2 Invariants Floor (`context/01-invariants/verification/number-free/`):** `lean/ObeliskCore_NumberFree.lean` (`144` theorem declarations; `258` kernel theorem constants across `754` constants, `[propext]`-only, zero `Nat`/`Int` before `§8. Readout`) serves as the active v2 number-free invariants floor, sitting beside the preserved verbatim pre-cutoff v1 snapshot (`../CoreInvariants.lean` + `../core_invariants_verify.py`). `VERIFY.sh` and `SHA256SUMS` in this folder verify strictly the number-free core and its referee/break-test files.
- **Tier 3 Post-Cutoff Capsule Suites (`context/03-research/verification/`):** `OperadicSymTFT_Tests.lean` (`41` theorem declarations, `67` kernel theorem constants) and `CapsuleRuntime_Consolidation.lean` (`46` theorem declarations, `118` kernel theorem constants: 2-port counterfactual diamond & rendezvous interferometer, within-epoch `<=_K` sweep vs. across-epoch Moore-guarded `Tr_K`, and `D₄` atomic combinator synthesis + number-free seam credit under `mismatch_buys_nothing`) live under `context/03-research/verification/` with their own `VERIFY.sh` and `SHA256SUMS`, supporting `context/03-research/operadic-symtft-capsule-hypothesis.md`.
