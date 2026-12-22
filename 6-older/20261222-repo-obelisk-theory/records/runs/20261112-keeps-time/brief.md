# Brief: a surface that keeps time (tracker #189)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's typed direction to promote the thought-experiment session's results into formal records (ledger `dec-20261112-promote-2am-results-to-formal-records`); eighth record of the sequence in `records/runs/20261112-twoam-promotion/MAPPING.md` (tracker #182). Nothing here is adopted. **Whether a patch of surface keeps time in any sense the theory has not said; this states what it would buy.**

## Question

C-069: at one landing, with everything that arrives at a patch added up, the surface registers at most 2n − 1 things of a pattern over n(n + 1)/2 places, or n if the two arms' arrivals add. C-042 item 1: under the medium's walk, everything a place casts arrives after exactly as many steps as the place's departure, and lands within the place's strip of surface. If the surface registered what arrives at each patch at each step, how much of the pattern would it recover?

## Picture

The places at departure d are the stretches of surface d cells long. Under the walk, what such a place sends lands, d steps later, spread over its own stretch in a fixed way that depends only on d (and on the switching chance and the split), not on where the stretch is. So what arrives at step d is one fixed spread, slid along the surface and weighted by the amounts at the places of departure d. A fixed spread slid along a line never sends two different sets of weights to the same result: it is multiplication of polynomials by a polynomial that is not zero. So the arrivals at step d give back the amounts at every place of departure d, and all the steps together give back every place. The little squares that one summed landing cannot see have their four corners at three different departures, and so arrive at three different steps.

## What has been checked (cheapest test first)

The thought-experiment session's `mix_check.py` part A (pinned in `records/runs/20261112-twoam-promotion/input/`, rerun by this session, output identical): exact fractions, 10 cells, switching chance 0, 1/4, 1/2, 3/4, 1 and share down 1/2, 1/3: all 55 places recovered in every one of the ten cases; summed over steps the surface sees 12 things of 78 at 12 cells at every setting. Part F: a unit-square pattern turning by an angle each step is received with size 2·sin(θ/2) at seven angles. Its hand-off brief (`git show 05d82a34:records/runs/20261112-thought-experiments/HANDOFF.md`, items A5, A6) gives the statements and routes; read it, and read the pinned script for the exact conventions; do not check that branch out or merge it.

## Statements to settle (prove, or disprove and correct)

Setting: `MediumWalk.walk a pD pX` (C-042's walk: position along the strip, amounts on the two headings; switching chance a; shares pD and pX started on the two headings); C-057's places. State exactly how a place of departure d and across cell j maps to the walk (which end of its strip is position 0, and at which step it has all arrived: the hand-off says "everything from departure d arriving at tick d"; C-042 item 1 says after exactly d steps; a surface place has departure 0: say what is done with it).

1. **The spread of one departure.** For each d, the landing of a place of departure d is a fixed profile κ_d on d + 1 cells (or as the convention gives), the same for every place of that departure up to a slide; it is non-negative and its total is pD + pX (cite `MediumWalk` for the total and the strip). If pD + pX > 0 it is not zero.
2. **Sliding a spread that is not zero loses nothing.** For a profile κ on finitely many offsets that is not identically zero: the map taking weights x on positions to the arrivals Σ_j κ(k − j)·x(j) is one-to-one. (Polynomial multiplication in a ring with no zero divisors, or a direct argument from the first non-zero offset.)
3. **A surface that keeps time recovers every place.** With pD + pX > 0, for every switching chance in [0, 1]: the map from patterns over the places to the arrivals indexed by (cell, step) is one-to-one. State it as injectivity of a linear map, and as: two patterns with the same arrivals at every cell and step are equal.
4. **Summed over steps it is one landing.** The arrivals summed over all steps are a landing in the sense of `LandingKernel.landing` for the medium whose shares are the κ's; for switching chance zero it is sharp casting with shares pD and pX, and the count registered is n (C-069 item 5). For other switching chances say what is proved about the count (the scripts find n at every setting; `LandingKernel.landing_finrank` needs each surface place to land whole on its own cell: say whether that holds here).
5. **A turning square.** Sharp casting (switching chance zero), an even split, a unit square none of whose corners is a surface place, its pattern multiplied by a complex phase that advances by θ for each unit of departure (hand-off A6: weight each corner c by z^(−departure of c), z = e^{iθ}): the vector of arrivals has four non-zero entries, each of modulus sin(θ/2), so its length is 2·sin(θ/2). For a square with a corner on the surface (whole-cell surface places) two of the cells coincide and the length is √6·sin(θ/2). State the encoding exactly; if complex numbers make it heavy, prove the real statement it comes from (each of the four cells hears two corners of opposite sign one step apart).
6. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/KeepsTime.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `MediumWalk`, `LandingKernel`, `ConeSwitch` as needed and changing none. Axiom report `theory/proofs/lean/check/KeepsTimeAxioms.lean` in the form of `check/RectangleSplitAxioms.lean`. Name every instance you declare.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms, no `native_decide`; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.KeepsTime`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building `TheWall` in the same folder and a reviewer may be rebuilding existing modules: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-keeps-time/`, plus the module and its axiom report. Do not touch anything under `.claude/worktrees/`.
- A surface that records arrival times is an encoding stated for its consequences; do not say the surface keeps time. Nothing is read as, or measures, activation; no meaning is proposed for any held item. The conditioning numbers in the notes (how faintly a pattern arrives) are numerical and are not to be stated as theorems. No experiments on data: numerics are exact small cases only.
- Priority if time is short: 2, 1, 3, then 4, 5.

## Deliverable

`records/runs/20261112-keeps-time/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #189. End with one status line.
