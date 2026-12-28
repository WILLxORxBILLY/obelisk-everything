# Brief: out and back as a product (tracker #190)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's typed direction to promote the thought-experiment session's results into formal records (ledger `dec-20261112-promote-2am-results-to-formal-records`); seventh and last record of the sequence in `records/runs/20261112-twoam-promotion/MAPPING.md` (tracker #182). Nothing here is adopted; no reply is chosen.

## Question

C-069: a landing with the two arms told apart registers a pattern's two readings and loses exactly the unit squares. So many patterns share the same readings. Is there one among them that the readings single out, and what is the map that sends a pattern to it?

## Picture

A pattern over the places has a down reading at each cell and an across reading at each cell. Among all the patterns with those readings, look for one that is a product: a number for the down cell times a number for the across cell, the two arms independent. On the cone's staircase of places there is exactly one, and it can be built by hand. Start at the far corner: the place whose down cell is the last and whose strip is the whole surface. The last down cell's row holds every across cell, so its number is that row's whole reading. The last across cell is reached only by that row, so its number follows. Then the row before, then its across cell, and so on inward: each step uses only numbers already found. Sending a pattern to this product is "out and back": out to the readings, back to the one product that has them. Do it twice and nothing more happens. In amounts, it shares each patch's reading out among its places in proportion to the other arm's number.

## What has been checked (cheapest test first)

- `numerics/before_brief.py`, `before_brief.log` (this session; exact fractions): on 1, 2, 3, 6 and 12 cells, for 40 random positive patterns each, the product built from the far corner inward has exactly the same two readings, positive factors, and building again from its readings changes nothing. For readings that are not those of any positive pattern (three cells, every reading one) the construction divides by zero.
- The thought-experiment session's `log_check.py` part H (pinned in `records/runs/20261112-twoam-promotion/input/`, rerun, output identical): by alternate scaling to convergence on 12 cells, a product comes back as itself (4.9e-16), every patch's two readings are handed back (1.8e-15), twice is once (4.4e-16), and what comes back has no squares in its logarithm (2.2e-16). Its hand-off brief (`git show 05d82a34:records/runs/20261112-thought-experiments/HANDOFF.md`, item B7) gives the statements; read it, and do not check that branch out or merge it. It expected existence to be the costly part and to need the classical fitting theorem; the check above says that on this region it does not.

## Statements to settle (prove, or disprove and correct)

Setting: C-057's places `ConeSwitch.Place n` (down cell i, across cell j, j ≤ i); readings `LandingKernel.dnL`, `acL`. A product pattern is f(i, j) = α(i)·β(j).

1. **Uniqueness.** Two product patterns with positive factors and the same two readings are equal as patterns. (The factors are determined up to one common scale: say exactly how.)
2. **Existence, by construction.** For a pattern e that is positive at every place, with n ≥ 1: define α and β from the far corner inward by the recursion of the check script (normalising the β's to add to one, or any normalisation that is convenient); prove that every denominator met is positive, that α and β are positive, and that the product has the same down reading and the same across reading as e at every cell. State also what is needed of the readings alone (not of e) for the construction to go through, if that has a clean form.
3. **The map Π.** With Π(e) the product of item 2: Π(e) has e's readings; Π(Π(e)) = Π(e); Π(f) = f for every product pattern with positive factors; Π(e) depends on e only through its readings; e − Π(e) has both readings zero, so by C-069 item 3 it is a combination of unit squares.
4. **No squares in the logarithm.** Π(e) has every unit-square minor zero (use C-055 item 24, `CheckWavesInsideCone.slice_minors_iff_log_split`, through the change of coordinates in `LandingKernel` if it applies; otherwise prove the direct statement for a product).
5. **Shared out in amounts.** Π(e)(i, j) = (down reading of e at i) × β(j) / (sum of β over the across cells of row i), and the mirror form with the across reading: each patch's reading is divided among its places in proportion to the other arm's factor, and the shares add to one. (This is the exact sense of the notes' "heard in full in the logarithm is shared out in amounts".)
6. **The explicit form.** If the recursion has a closed form in terms of partial totals of the readings, give it; if not, give the recursion as the statement.
7. **A product reply that conserves** (the notes' column C), only if cheap: let a round send a pattern to Π of it with each patch's two readings first multiplied by a share. For a uniform share σ the readings of the result are σ times the readings of the pattern, so the readings' size falls by exactly σ per round and no pattern grows. Do not go further (the notes' numerics for an uneven surface are not for proof).
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/OutAndBack.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `LandingKernel`, `RectangleSplit`, `CheckWavesInsideCone`, `ConeSwitch` as needed and changing none. Axiom report `theory/proofs/lean/check/OutAndBackAxioms.lean` in the form of `check/RectangleSplitAxioms.lean`. Name every instance you declare.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms, no `native_decide`; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.OutAndBack`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent may still be building `TheWall` in the same folder and a reviewer may be rebuilding existing modules: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-out-and-back/`, plus the module and its axiom report. Do not touch anything under `.claude/worktrees/`.
- Π is a map on patterns, stated for what it is; it is not put forward as how the cone replies. Nothing is read as, or measures, activation; no meaning is proposed for any held item. Whether arrivals add is an open item of the theory's owner; this record is about the case in which the two arms are told apart and says so. No experiments on data: numerics are exact small cases only.
- Priority if time is short: 1, 2, 3, then 5, 4, then 6, 7.

## Deliverable

`records/runs/20261112-out-and-back/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #190. End with one status line.
