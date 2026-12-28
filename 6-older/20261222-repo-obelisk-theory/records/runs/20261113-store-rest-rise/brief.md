# Brief: how little the rest curve can rise under C-045 item 2 (tracker #200)

Agent-written 2026-11-13 (UTC) by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's pasted direction (ledger `dec-20261113-measurement-proposals-go-ahead-pasted`, a paste recorded as a paste): prove or refute in Lean whether a store law under C-045 item 2, with the share sent back staying low until the store is nearly full and then climbing steeply, can give an arbitrarily small rise in the rate taken in at rest as the arrival rate steps up. Nothing here is adopted; no law is chosen; no meaning is given to anything Will is holding.

## Question

C-045 item 1 (the plain law, share sent back equal to the store's level) predicts that a place under a steady arrival rate I settles taking in I/(1 + I/m): more and more as I grows, levelling at m. A worker session tested that curve on a public record of rain applied to plots and found the rise far smaller than the plain law's (tracker #197; `records/runs/20261112-measurement-handover-intake/RESULTS.md`). C-045 item 2 is wider: any share sent back that never falls as the store grows. Does item 2's family contain members whose rest curve rises as little as one likes? Is a rise of exactly zero inside the family, or only its limit?

## Picture

A bucket with a lid that closes as it fills. Under the plain law the lid closes in proportion to the level, so harder rain always finds the bucket at a higher level, taking in more. Now make the lid stay wide open until the bucket is nearly full and then shut over the last little stretch. Whatever the rain rate above the bucket's capacity, the level settles somewhere inside that last stretch. What the bucket takes in at rest is what leaks out, and the leak is set by the level, so it can differ between two rain rates by no more than the leak across that stretch. Make the stretch thin and the rise is as small as one likes. It is never nothing: harder rain always settles a little higher. A lid that snaps shut at one level has no resting level at all.

## What has been checked (cheapest test first)

`numerics/before_brief.py`, `before_brief.log` (this session; exact fractions): for the share that is 0 up to a level s0, rises in a straight line to 1 over a width w and is 1 after, with k = lam = 1 and s0 = 35, the rests at arrival rates 65, 100 and 180 are inside the climb, the rise from 65 to 180 is positive and below lam·w/k, and it is 13.1, 3.6, 0.35, 0.034, 0.0034 for w = 35, 10, 1, 1/10, 1/100; as a share of the plain law's rise from the same base, 0.36, 0.15, 0.018, 0.0019, 0.0002.

## Statements to settle (prove, or disprove and correct)

Setting: `Obelisk/InteriorStore.lean`, `storeRate k I lam r s = k * (1 - r s) * I - lam * s`; k > 0, lam > 0, I ≥ 0; r never falls as s grows and has values between 0 and 1 (the hypotheses of `storeRest_mono_light` and `storeRest_strictMono_light`). A rest at rate I is an s with `storeRate k I lam r s = 0`. The rate taken in at a rest is (1 − r s)·I.

1. **At rest, what is taken in is what leaks.** At a rest, (1 − r s)·I = lam·s/k.
2. **The rest curve never falls, and rises by no more than the extra arrivals times the share taken in.** For rests s at I and s′ at I′ with I < I′: the rate taken in at s′ is at least that at s; it is strictly more whenever r s < 1 (use `storeRest_strictMono_light`); and it exceeds it by at most (1 − r s)·(I′ − I).
3. **The band.** If r is 0 at every level up to s0 and 1 at every level from s1 on (s0 ≤ s1), then at every rate I with k·I ≥ lam·s0 every rest lies between s0 and s1, so the rates taken in at rest at any two such rates differ by at most lam·(s1 − s0)/k. State the cleanest general form you can (for example with r ≤ a up to s0 and r ≥ b from s1 on) only if it is cheap.
4. **As small as one likes.** For the ramp (0 up to s0, a straight line to 1 at s0 + w, 1 after; s0 > 0, w > 0): it is continuous, never falls, has values between 0 and 1; for k·I > lam·s0 its rest is s = k·I·(1 + s0/w)/(lam + k·I/w), strictly inside the climb; and so for every ε > 0 and every two rates I < I′ above lam·s0/k there is a member of item 2's family whose rate taken in at rest rises from I to I′ by a positive amount below ε. (Existence and uniqueness of the rest also follow from `storeRest_exists` and `storeRest_unique`.)
5. **Never nothing.** In item 2's family, if the rate taken in at a rest at I is positive, the rate taken in at any rest at a larger I′ is strictly larger. So no member takes in the same positive amount at rest at two different rates: a fixed capacity is not in the family. And the share that jumps from 0 to 1 at one level s0 has no rest at any rate with k·I > lam·s0.
6. **Against the plain law, from the same base.** For the plain member (r s = s on levels between 0 and 1; `plainRate`, `plain_rest_iff`), the rate taken in at rest is lam·I/(k·I + lam). Given a base rate I0 and a top rate I1 > I0, and a rate taken in at the base strictly between 0 and I0, the plain law fitted to that base predicts a definite positive rise; for every ε > 0 there is a ramp member with the same rate taken in at the base, to within ε, whose rise is below ε times the plain law's. Do this only if cheap; statement 4 is the substance.
7. **Same rate, same rest.** Restate from `storeRest_unique` in this record's words: for a continuous member, two rests at the same rate are equal, so their rates taken in are equal. (It is what makes a gap between two runs at the same rate fall outside the family when both runs are at rest.)
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/StoreRestRise.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `Obelisk.InteriorStore` and changing nothing in it. Axiom report `theory/proofs/lean/check/StoreRestRiseAxioms.lean` in the form of `check/OutAndBackAxioms.lean` (every declaration the module adds, by environment scan). Name every instance you declare.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms, no `native_decide`; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.StoreRestRise`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Other sessions may be building in the same folder: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261113-store-rest-rise/`, plus the module and its axiom report. Do not touch anything under `.claude/worktrees/`. Other sessions have uncommitted files in this checkout (`research/history/`, `records/runs/20261112-boundary-cone-intake/`, `records/runs/20261112-margin-bridge/`, `research/handoffs/`, `research/proposals/`): leave them alone.
- These are statements about a family of store laws, each an encoding. Nothing here says which law a place follows, and nothing is said about soil, rain or any real record: the rain test is why the question is asked, not something the module proves anything about. Nothing is read as, or measures, activation. No experiments on data: numerics are exact small cases only.
- Priority if time is short: 1, 2, 3, 4, 5, then 7, then 6.

## Deliverable

`records/runs/20261113-store-rest-rise/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #200. End with one status line.
