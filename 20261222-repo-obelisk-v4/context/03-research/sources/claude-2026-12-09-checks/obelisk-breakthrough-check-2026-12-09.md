# Obelisk: the Dec 9 breakthrough, checked (2026-12-09, 17:55 UTC)

Read only. I wrote nothing to any repo. Scope: everything new in Antigravity, Downloads and git since pack v2 (06:35 UTC). I re-ran every Lean file myself on Lean 4.36.0.

## 1. Short answer

The breakthrough is real, and it is checked. In a separate Claude chat with no repo, the v4 floor was rebuilt **without numbers**, on one small object. Grok then extended it. The result is `ObeliskCore_NumberFree.lean`.

I re-ran the archive's `VERIFY.sh`:
- **ALL CHECKS PASSED.** All 36 SHA-256s match.
- **The core file:** 2,221 lines, 141 named theorems (the audit counts 244 theorem constants), 0 `sorry`, 0 `Classical.choice`. The only axiom it uses is `propext`.
- **The other 5 files** compile with 0 errors. The substrate test file imports four unchanged v6 files, and those use `Classical.choice`.

The Gemini "operad / SymTFT / capsule" thread is a second, weaker line. Its main Lean file compiles, but the math is a small fact about 4-bit Boolean vectors with physics names on it. One file it cites does not compile.

No fork (1–4) is closed by this work. It is theory, not storage or sandbox evidence.

## 2. What happened since 06:35 UTC (timeline)

1. **01:16–01:24 local:** Antigravity applied the triage ledger to `obelisk-v4`:
   - `0062484` added all 7 proposed files, the errata and the upstream pointers, and fixed the 17 errors. I spot-checked: "three disjoint regions", the apex wording and the Python-only `classify_trace` are now correct.
   - `98ffb9f` added a root landing guide.
   - **v4 now has a private GitHub remote and is in sync.** The backup gap from pack v2 is closed.
2. **Before 04:14 local (archive time stamp):** Billy opened a pure-theory track in a Claude chat: no repo, no implementation, only definitions, theorems and counterexamples. It produced the handoff archive `~/Downloads/obelisk-numberfree-core-handoff/`.
3. **Two blind Gemini chats** (`~/Downloads/_Google Gemini*.md`) were given only the bare four-state idea. They went from "is / is not / both / neither" to "capsules", "seals" and a "Swiss-cheese operad / SymTFT" picture, with Lean and Rust code.
4. **Grok Build** extended the number-free core in two waves (in `/tmp/obelisk-nf-work`, same files as in Downloads). Antigravity refereed it (conversation `b7f4605b`).
5. **Antigravity forks:** `58ff61e6` (trunk) split into `f091271c`, `a69e3452` (Gemini line) and `b7f4605b` (number-free line). All three were active at 17:49 UTC.
6. **obelisk-v6** got three more Substrate commits (`9b5d499`, `0d0b176`, `2adb782`; CI green per Antigravity). That is the separate v6 lane.

## 3. The breakthrough: the number-free core

**One object.** `Cell4` has four values: `neither`, `is`, `isNot`, `both`. Merging is "or" (`is` + `isNot` = `both`). Multiplying by `isNot` flips. In algebra terms it is the group ring of the two-element group over the Booleans. Counting is only a readout at the end (§8 of the file); nothing depends on it.

**What it rebuilds, checked:**
- **Lenses and diagrams.** The core separates diagrams (syntax) from the compiled lens (meaning). Two stay two because units are kept as a list. It has `Iso`, the interchange law (`Rewrite.atoms_perm`, `compile_iso`) and certificates that must hold at a named state (this closes v1's vacuity).
- **The ledger.** M/J/C/S become statuses on arrived obligations, with one-way moves: Fresh → C → S, and Fresh → M → J → S. There is no arrow from M or J into C (`mismatch_buys_nothing`). Runs end on a finite ledger.
- **The geometry.** The cone is built from a pointed order, with no grid. `apex_unique` holds: only the apex is in neither field. It matches v6 `Apex.cone_outside_fields_iff`. `scale_loop_needs_interior_cell` holds over units, not integers.
- **Potentials.** `potential_iff_flat` on `Cell4` (no loop defect iff a potential exists). A shared flip is invisible to every comparison (`shared_flip_blind`): common-mode blindness.
- **Feedback (Grok wave 2).** A Moore-guarded loop `Tr_K`. It recovers the setpoint coupled tick by `rfl`. It also has the Markov-blanket screen result over reachability with no `Nat`, and the trace laws (yanking, vanishing, superposing, loop-closing order). Break test: forward-monotone maps settle, but the backward reply rail can oscillate, so a real guard is needed.

**What it found wrong in v1** (`CoreInvariants_RefereeWitnesses.lean`, all checked). No v1 theorem is false, but several say less than their names:

| Id | Finding |
|---|---|
| W1 | `preservesScreen_wireK` holds for any lenses, with the empty invariant. It is vacuous. |
| W3 | Lossless cycling M ↔ C forever is allowed with zero input. This weakens v1's "no perpetual motion" story. |
| W4 | The v1 laws cannot tell M from C (any relabelling passes). |
| W5 | "Unification 3" is integer arithmetic. It uses no lens or geometry. |
| W6 | One map is both Coherent and Divergent. |
| W7 | "Must cross Γ0" is only antisymmetry of ≤. |
| W8 | Every axis point is "in no region". |
| W9 | C can go negative. |
| W10 | Two-ness is not kept under v1's own `Iso`. |

The triage ledger found W5, W7 and W8 independently by reading (corrections 7, 11). Now they are kernel-checked.

**What is a choice, not a result** (the handoff marks these honestly):
- `birth`: "tension is mismatch" holds by definition.
- `Monotone`: the cut reading only rises. It is assumed, not derived.
- The finite ledger is assumed.
- `Sizes`.
- `Levels`.
- The link to v6's product of the plane is a hand calculation.

**Open, not proved:**
- Polycausal selection dynamics: how expressions are graded and selected.
- What an obligation is about.
- Whether sectors can trade. This is a design tension: v2's `coupled_run_exceeds_isolated_bound` against the number-free `mismatch_buys_nothing`.

## 4. The Gemini line, checked

| Item | My check | Verdict |
|---|---|---|
| `operadic_symtft.lean` (170 lines; "Symplectic Horizon Bound", Gauss law, Stokes jump) | Compiles, 0 errors, no `sorry` | The math is true but small. It is about 4-bit XOR vectors with a chosen pairing: a seal whose kernel is isotropic cannot contain a 3-dimensional subspace, so rank ≥ 2. That is a standard linear-algebra fact. "SymTFT", "Gauss", "Stokes", "horizon", "Markovian" are labels. **Analogy tier.** |
| `gemini_turn6.lean` (`seal_gauss_law`, cited by Antigravity) | **Does not compile** (unsolved goals, line 37) | Not checked. Do not cite it as checked. |
| `GeminiTurn7Check.lean` | 7 errors as written. The `_fixed` copy compiles after Antigravity renamed 3 clashes. | The fixed copy is checked: `both_is_fermionic`, `no_both_evaporation`, `dualityMarkovSeal` and others. The physics names are analogy. |
| Rust `Capsule` / `operadic_capsule.rs` | Not compiled by me | Antigravity found 3 bugs: one disagreement saturates both capsules to `both` in one tick; a spawned mediator is an inert plug; capsules have no boundary ports. |
| "Single-output symmetric gates can never unpack `both`; multi-port split is needed" | Argued in chat; not in any Lean file | Plausible and easy to state. **Not checked.** |
| "Fusion 2 not 3", Kramers–Wannier, Swiss-cheese operad | No Lean object exists | Analogy tier. The handoff itself says so. |

## 5. Against our earlier checks

- **Triage ledger.** It is now applied in v4. The number-free core agrees with the ledger's math corrections and makes them kernel facts.
- **85-claim citation audit.** The number-free work cites no thinkers and marks evidence tiers, so it avoids the audit's failure mode. The Gemini line brings back physics names (SymTFT, fusion categories, Kramers–Wannier) without sources. Treat them like the audit's ANALOGY rows.
- **CoreInvariants.lean (v1) vs the number-free core.** v4 still documents v1 as "the locked floor". The number-free core keeps v1's intent but changes three things:
  1. It removes the M → C transducer.
  2. It replaces counts with statuses.
  3. It makes several v1 statements honest or stronger.

  Billy has not decided whether the number-free core supersedes v1.
- **Retired words.** The handoff uses "Proved [checked]" as a section heading (§8.1). Minor.

## 6. Forks 1–4

None is closed.
- **Fork 1 (substrate).** The number-free ledger (finite list of one-way statuses) and `Cell4` states are a concrete candidate for what a slot store would hold. This is a hypothesis, not a measurement.
- **Fork 2 (wall).** Untouched. The Markov-blanket result over reachability is the formal reason for the wall, not a sandbox measurement.
- **Forks 3 and 4.** Untouched. The Gemini Rust code is a sketch with known bugs, not a host-language decision.

## 7. Risks and loose ends

1. **The number-free archive is in no repo.** It exists in `~/Downloads/obelisk-numberfree-core-handoff/` and `/tmp/obelisk-nf-work/` (identical). `/tmp` can be cleared at reboot.
2. **Two floors now exist:** v1 in v4, and the number-free core in Downloads. v4 does not mention the number-free core.
3. **Three live Antigravity forks share one trunk.** Antigravity warned not to let one fork edit the handoff folder while Grok works on it.
4. **`seal_gauss_law` is cited as if checked, but its file does not compile.**

## 8. Decisions for Billy

1. Does the number-free core replace `CoreInvariants.lean` v1 as the floor, or sit beside it as v2?
2. Can sectors trade (the M → C transducer), or is the one-way graph final?
3. Keep `birth` ("tension is mismatch") and `Monotone` as chosen axioms, or try to derive them?
4. Where should the number-free archive live, so it is backed up?

## Sources

- `~/Downloads/obelisk-numberfree-core-handoff/`: SESSION_HANDOFF.md, VERIFY.sh, lean/*.lean.
- `~/Downloads/_Google Gemini.md`, `(1)`, `(2)`.
- Antigravity conversations 58ff61e6, f091271c, a69e3452, b7f4605b, 8fc7aef0; brain `scratch/` Lean and Rust files.
- `obelisk-v4` commits `0062484`, `98ffb9f`.
- My re-runs: Lean 4.36.0 on copies in my scratch folder.
