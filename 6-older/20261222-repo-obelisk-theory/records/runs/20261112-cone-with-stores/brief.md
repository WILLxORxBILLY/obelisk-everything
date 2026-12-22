# Brief: the cone with its stores (tracker #172)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

C-057 (`Obelisk/ConeSwitch.lean`) computes the loop's round trip for the cone's own geometry with every patch sending back the same share. C-052 (`Obelisk/WholeSystem.lean`) lets each patch's store set its share, for abstract tables. C-049 and C-051 item 7 give the one-patch, one-place memory family with its fold. What does the whole cone do when its patches have stores: are there resting states that are level along the surface, and are they the memory family's?

## Picture and the derivation to check

One flat slice, the lattice of `ConeSwitch` (n surface cells; places weighted by `coneA`; sharp casting `coneK p`). Give every patch a hardening store of C-045's family with the same constants, and every place the same answer. Suppose every place sends the same amount e. With an even split, what arrives at every patch is the same (C-054 item 1: the arrival line is flat; `ConeSwitch.lattice_arrival`), so every store rests at the same level, so every patch sends back the same share; and since each place's cast has total weight one, what returns to every place is the same. A level sending is therefore returned as a level sending, and the whole cone's fixed-point equation on level sendings is a single equation in one number: the memory family's, with constants read off the lattice. With an uneven split the arrival line is not flat, stores differ along the surface, and a level sending is not returned level. (Checked by hand by this session; treat as a claim to verify.)

## Statements to settle (prove, or disprove and correct). Exact small cases first.

1. **The cone as a `WholeSystem.System`.** Build it explicitly: places `ConeSwitch.Place n`, patches `Fin n`, the cast table and the return table that make `sendMap` agree with `ConeSwitch`'s weighted round trip when shares are uniform, identical patches, identical answers. State exactly which tables and weights, and prove the agreement with `placeT` at a uniform share.
2. **Level in, level out, at an even split.** For p = 1/2, `sendMap` of a level sending is level, with value given by an explicit function of one number. Give that function.
3. **The level resting states are the memory family's.** With C-049's answer law and C-045 item 1's store law, the level fixed points of the whole cone correspond exactly to the resting states of the one-patch, one-place family with explicit effective constants (state them: how n, the weights and the factor 1/2 enter). So, by C-051 item 7 (`RecordSharpenings.fold_below`, `fold_at`, `fold_above`): below an explicit gain only silence is a level resting state; above it there are exactly two more level resting states.
4. **Where they sit.** With no drive, C-052's least resting state is silence. Prove that the upper level state is C-052's greatest resting state (`System.greatest`), or say exactly what is and is not proved (it is the greatest among level states; whether a non-level resting state can exceed it is the question: by symmetry and order the greatest fixed point of an order-preserving map that commutes with the lattice's symmetries need not be level unless every place is equivalent, which it is not here; prove what is true).
5. **Uneven split.** For p ≠ 1/2 (0 < p < 1), a level non-zero sending is not returned level: prove it for the lattice (n ≥ 2), given stores that harden strictly on the relevant range, or state the exact condition. So away from an even split the cone has no level resting state other than silence.
6. **Runs, through C-056.** Under `WholeSystemRuns.StepBound` for this system: a level start stays level at an even split, and its run is the memory family's run (`fam_upper_quarter`, `fam_lower_quarter` apply to level starts). Prove the reduction.
7. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ConeWithStores.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeSwitch`, `WholeSystem`, `WholeSystemRuns`, `RecordSharpenings` as needed and changing none. Axiom report `theory/proofs/lean/check/ConeWithStoresAxioms.lean` in the form of `check/ConeSwitchAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ConeWithStores`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building another module in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- A flat slice, sharp casting, identical patches and places are examples that isolate the geometry. Nothing is read as, or measures, activation; no meaning is proposed for any held item or for the 45° angle; no law is chosen.
- Priority if time is short: 1, 2, 3, 5, then 4, 6.

## Deliverable

`records/runs/20261112-cone-with-stores/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #172. End with one status line.
