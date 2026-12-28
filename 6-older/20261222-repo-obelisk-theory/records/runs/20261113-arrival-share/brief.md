# Brief: a share sent back that depends on the arrival as well as the store (tracker #202)

Agent-written 2026-11-13 (UTC) by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's pasted direction (ledger `dec-20261113-open-arrival-share-merge-and-push-pasted`; a paste, recorded as a paste): open the second draft proposal of tracker #201 as a candidate record. Nothing here is adopted; no law is chosen; no meaning is given to anything Will is holding.

## Question

Every store law in C-045 and C-076 makes the share a patch sends back a function of its store alone. What changes, and what does not, if the share also depends on the arrival: on how fast arrivals come (B1), or on what kind they are (B2)? The draft and its review are `records/runs/20261113-surface-store-hooks/PROPOSALS.md` (proposal B) and `review.md` there (findings P6, P7, P12 to P15); the statements below are the reviewed ones.

## Picture

A doorway with a queue behind it. How many get through each minute depends on how full the room is; that is the store. It may also depend on how fast people arrive (a doorway passes only so many a minute, however empty the room), and on who they are (members walk in, strangers are turned away more often). If the door's answer depends only on the room and changes smoothly with it, then the moment a crowd arrives the share turned away is what it was a moment before, and changes only as the room fills. If it depends on the crowd as well, the share turned away can jump the instant the crowd arrives. And if strangers and members are counted together, a room that is turning away more of each can look as if it is turning away fewer, because the mix changed.

## What has been checked (cheapest test first)

`numerics/before_brief.py`, `before_brief.log` (this session; exact fractions): with what is kept equal to the smaller of I and 60 − s/2 and k = λ = 1, the rate kept at rest is the smaller of I and 40 at every rate tried. With two kinds sent back 1/20 + s/100 and 1/2 + s/100, k = 1, λ = 49/10: the store 10 under rates (20, 80) and the store 20 under rates (5880/47, 1960/141) are both rests of the one patch; each kind is sent back more at the fuller rest (3/20 to 1/4, 3/5 to 7/10) and the pooled share is lower (51/100 to 59/200). With k = λ = 1 and total rate 2: under a kind whose share is the store's level (cut off at none and all) the only rest among the candidates is 2/3; under a kind whose share is one minus the square of the level, 0, 1/2 and 2 are all rests.

## Statements to settle (prove, or disprove and correct)

Setting: `Obelisk/InteriorStore.lean`, `storeRate k I lam r s = k * (1 - r s) * I - lam * s`, and `Obelisk/StoreRestRise.lean` (`takenIn`, `takenIn_eq_leak`, `same_rate_same_rest`). k > 0, λ > 0.

**B1, the rate.** A share r : store → rate → ℝ. At a fixed rate I the law is `storeRate k I lam (fun s => r s I) s`.

1. **The jump.** (a) If a share depends on the store alone and is continuous, and the store's path in time is continuous at a moment, then the share sent back along the path is continuous at that moment, whatever the arrival rate does there. (b) For a share r(s, I) continuous in the store at each rate, a store path continuous at a moment t0, and an arrival rate that is I before t0 and I′ from t0 on: the share sent back along the path tends to r(s(t0), I) from before and to r(s(t0), I′) from after; so it has a jump there exactly when the two differ. State it in whatever form Lean makes natural (one-sided limits).
2. **A fixed capacity is a member, and no store-only share is one.** (a) For any share that depends on the store alone (no other hypothesis), if a level is a rest at two different arrival rates then nothing is taken in there; hence two rests at two different rates with the same rate taken in take in nothing. (b) The capacity member: c continuous, never rising, positive at the empty store; what is kept is the smaller of I and c(s), that is r(s, I) = 0 when I ≤ c(s) and 1 − c(s)/I otherwise. There is exactly one level s_c with k·c(s_c) = λ·s_c, it is positive, and with C = λ·s_c/k: at every arrival rate I ≥ 0 there is exactly one rest, and the rate kept there is the smaller of I and C. So above C the rate kept at rest does not change with the arrival rate, and is positive. If existence of s_c needs a further hypothesis on c, find the cleanest one and say so.
3. **Never two rests at one rate.** If r(s, I) never falls as the store grows, each arrival rate ≥ 0 has at most one rest; exactly one if also r is continuous in the store with values between none and all. (From `same_rate_same_rest`, `storeRest_exists`.)

**B2, the kind.** Finitely many kinds i with rates Iᵢ ≥ 0 and shares rᵢ(s), one store, one uptake constant: ds/dt = k·Σᵢ (1 − rᵢ(s))·Iᵢ − λs.

4. **The mix is the law.** With total rate T = Σ Iᵢ > 0 and pooled share r̄(s) = Σ Iᵢ·rᵢ(s)/T: the law is `storeRate k T lam r̄ s`. The pooled share is the share of all arrivals sent back. It never falls, is continuous, and lies between none and all, when every kind's share does; so C-045 item 2 and C-076 apply to it (at most one rest; exactly one under continuity). State also the general weights when kinds have their own uptake constants, if cheap.
5. **Pooled counts can read hardening as softening.** There is one patch (one k, one λ, two kinds whose shares each strictly rise with the store) with two rests, under two mixes, such that each kind is sent back strictly more at the fuller rest and the pooled share is strictly lower there. Use the exact case above or a cleaner one.
6. **Whether a place can remember can depend on what arrives.** There is one patch (one k, one λ) and one total arrival rate such that under one kind alone there is exactly one rest, and under another kind alone there are at least three. Use the exact case above (shares cut off at none and all so that both are continuous with values between none and all; the first never falls, the second never rises) or a cleaner one. If cheap, add a mixed case: the number of rests at a fixed total rate as the mix moves from one kind to the other.
7. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ArrivalShare.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `Obelisk.StoreRestRise` (which imports `Obelisk.InteriorStore`) and changing nothing in either. Axiom report `theory/proofs/lean/check/ArrivalShareAxioms.lean` in the form of `check/StoreRestRiseAxioms.lean` (every declaration the module adds, by environment scan). Name every instance you declare.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms, no `native_decide`; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ArrivalShare`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another session is building `Obelisk.MarginFacts` in the same folder: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261113-arrival-share/`, plus the module and its axiom report. Another session has uncommitted changes in this checkout (`.github/scripts/check_proofs.py`, `theory/proofs/claim-map.json`, `theory/proofs/reproduce.sh`, `theory/proofs/CLAIM-MAP.md`, `theory/formalization/LEAN.md`, `Obelisk/MarginFacts.lean`, `check/MarginFactsAxioms.lean`, and folders under `records/runs/` and `research/`): do not touch, stage, revert or build any of them. Touch nothing under `.claude/worktrees/`.
- These are statements about encodings. Nothing here says the share does depend on the arrival in any system, nothing is said about rain, soil, an encyclopedia or any real record, and no law is chosen. A "kind" is any partition of arrivals; it is given no meaning. Nothing is read as, or measures, activation. No experiments on data: numerics are exact small cases only.
- Priority if time is short: 2, 3, 4, 5, then 1, then 6.

## Deliverable

`records/runs/20261113-arrival-share/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #202. End with one status line.
