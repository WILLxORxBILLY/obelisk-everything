# Brief: the cone folds: one profile used twice, and resting states that are not level (tracker #183)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's typed direction to promote the thought-experiment session's results into formal records from C-068 onward (ledger `dec-20261112-promote-2am-results-to-formal-records`); first record of the sequence proposed in `records/runs/20261112-twoam-promotion/MAPPING.md` (tracker #182). Nothing here is adopted; no law is chosen.

## Question

C-058's first limit, repeated in C-061 item 7 and in C-066: "Not proved: whether the cone has resting states that are not level." C-061 item 7 proved only that on two cells a resting state equal at the two corner places is level, and that one that is not level is strictly ordered. Are there resting states of the flat-slice cone with stores, at an even split, that are not level?

## Picture

At an even split a place's return is half of what its down cell sends back plus half of what its across cell sends back: one surface profile, used twice. And a surface place counts as half a cell, so the places that feed a patch through either arm are, taken together, one for every patch of the surface: the triangle of places is a square folded on its diagonal. So a resting state of the whole cone is fixed by one number per patch, B, the amount that patch sends back, and those numbers satisfy one equation in which every patch is treated alike: B at a patch is what a patch sends back when it receives the average, over all patches, of half the answer to the mean of the two patch numbers. A level state is the case where all the numbers are equal. A state that is not level has some patches low and some high, each sustaining itself against the same average.

## The checks run before this brief (cheapest test first)

In `records/runs/20261112-twoam-promotion/numerics/` (pure Python; C-058's system with scale one over the number of cells, family patch with uptake one, answer γb/(1 + b)):

- `nonlevel.py`, `nonlevel.log`: the surface equation agrees with the full place system to rounding. A Newton search from 400 random starts on 2, 3, 4 and 6 cells finds no resting state that is not level at gains 3.5, 4, 5, 6 (and at 10 for losses 0.25 and 1), and finds them at gain 10 (loss 0.05), 30 and 100: one patch above the middle level state and the rest below, all close to it. At gain 1000 the search finds none (the middle state is then below its grid).
- `nonlevel_exact.py`, `nonlevel_scan.py`, `nonlevel_scan.log`: exact fractions. Choosing the low and high patch numbers L and H on a lattice of n cells with m high patches, the gain and the loss that make them a resting state are rational and explicit; where both come out positive the state is verified exactly in the full place system. Example: n = 4, m = 1, L = 1/50, H = 2/25, uptake 1, gain 3649968/89765 (about 40.7), loss 22712751468/1611551045 (about 14.1; the fold is at about 17.0). 34 such states on the grid tried; none with two cells.

So the premise below survived, and the answer to the question is yes.

## Statements to settle (prove, or disprove and correct)

Setting: `ConeWithStores.coneSys n (1/2) sc P g` (C-058's flat-slice cone at an even split, n ≥ 1, scale sc > 0), first for any patch P and answer g, then for the family patch `famPatch` and `answer γ`.

1. **One profile used twice.** For any sending e, what returns to place (i, j) is ((sent back by cell i) + (sent back by cell j))/(2·sc·n). And the arrival at cell k is sc/2 times the sum over all cells l of e at the place whose two cells are k and l (the place (max, min)); the place with l = k is counted once with its half weight. State and prove both exactly.
2. **The surface reduction.** e is a resting state (`sendMap e = e`) if and only if there is a profile B on the cells with e(i, j) = g((B i + B j)/2) for every place and B k = (P.sentBack (sc/2 · Σ_l g((B k + B l)/2)))/(sc·n) for every cell. State the correspondence precisely (which direction constructs which; B is unique given e), and that e is level exactly when B is constant (under what condition on g: for instance strictly increasing).
3. **Resting states that are not level exist.** Exhibit one, with exact rational constants, and prove it is a fixed point of `sendMap` and is not level. The example above is on four cells; use it or a smaller one (smaller numerators, or three cells: `nonlevel_scan.py` lists others). The patch is the family's (`famPatch`, share equal to the store clamped to [0, 1]; `StoresRoundTheAxis.fam_sentBack` and `WholeSystemRuns.famPatch_restStore` give the closed form) and the answer is `answer γ`. Say for the example whether it is above the fold and where its patch numbers sit against the middle and upper level states.
4. **By symmetry there are many.** The surface equation treats every cell alike: if B solves it, so does B composed with any permutation of the cells. So from one resting state that is not level there is one for every arrangement of its patch numbers. Prove the invariance, and count the distinct resting states it gives for the example.
5. **For gain at most four every resting state is level.** Family patch and answer, any n, any sc: if γ ≤ 4 and e is a resting state then e is level (so it is silence, the middle level state or the upper level state, by C-058 item 3). Route: with H the largest and L the smallest patch number, H − L ≤ (slope of what a patch sends back, which is below one) × (γ/4) × (H − L). If a sharper condition than γ ≤ 4 comes out of the same argument (for instance in terms of the slope of the answer at the smallest patch number), state it.
6. **A resting state that is not level straddles the middle level.** Family, above the fold: if e is a resting state that is not level, its smallest patch number is at most the middle level state's and its largest is at least the middle level state's and at most the upper level state's. (Route: the largest patch number H satisfies H ≤ F(H) and the smallest L ≥ F(L), with F the level map, by monotonicity of the answer.) Consequence to state: a resting state every one of whose patch numbers exceeds the middle level's is the upper level state.
7. **The linear part at a level state**, if within reach: the surface equation's derivative at a level state multiplies level patterns by a factor s and patterns of zero sum by s/2. (This is C-057 item 2's one half and one quarter again.) Only if cheap.
8. **Two cells**, if within reach: decide whether the two-cell cone has a resting state that is not level (C-061 item 7 left it open; the exact scan found none, and for small patch numbers the sign of the gain that would be needed comes out negative). Prove non-existence or exhibit one. If neither, say so.
9. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ConeFolds.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeWithStores`, `StoresRoundTheAxis`, `WholeSystemRuns`, `WholeSystem` as needed and changing none. Axiom report `theory/proofs/lean/check/ConeFoldsAxioms.lean` in the form of `check/ConeFlowAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. No `native_decide`. Build with `cd theory/proofs/lean && lake build Obelisk.ConeFolds`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. A reviewer may be rebuilding existing modules in the same folder: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-cone-folds/`, plus the module and its axiom report. Do not touch `.claude/worktrees/`.
- The store law, the answer law and the scale are encoding choices; nothing here chooses one for the theory. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text. No experiments on data: numerics are exact small cases and float checks of the encoding only.
- Priority if time is short: 1, 2, 3, then 5, 6, then 4, 7, 8.

## Deliverable

`records/runs/20261112-cone-folds/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #183. End with one status line.
