# What survives the delay?

Obelisk · Acquisition studies V · 12 December 2026

Open [Delay.html](Delay.html) for the offline 3D reader, 15 named theorems and a linked index. The mathematical results concern the comparison of independently sampled pairs with calibrated late parity answers. The decision is zero matches versus a match probability of at least 2/D at 95% worst-case confidence.

## Two different experiments

**Fixed writers, all memory billed.** Remove the earlier free common setting. The source charge is entanglement of formation and the memory charge is logarithmic in reserved dimensions. At eight generators, the optimal one-pair implementation uses six ordinary binary coordinates and one qubit per station. Its entropy requirement at the clean count rises by just over 6.02936 × 10⁻¹² bits per row. To recover the former smaller entropy charge at this same width, an unbilled common setting would need at least 85 distinguishable values. The optimal architectures and the property that all optimal dimensions are powers of two persist.

**Public clock.** Now the encoder can change across trials using a schedule known to both writers and to the questioner. The final question still arrives after storage. The bill counts total reserved binary storage and grants the clock and writing source for free. With 256 profiles and 175,927 trials, uniformly unpredictable questions need 16 classical bits, 16 qubits with a separable source or 8 qubits with entanglement permitted, summed across the two stations. At the three-question probability cap these become 9, 5 and 5. Positive probability for every other question is allowed. The small strengths used outside a menu make this conclusion sensitive to a minimum signal requirement. The table proves seven caps and specified intervals, without asserting a complete continuous curve.

These comparisons use different accounting boundaries. A bit of entanglement of formation, a classical storage bit, a stored qubit and a probability are distinct physical or mathematical quantities. No conversion to heat or joules is supplied.

## Proof map

| Chapter | Role |
|---|---|
| [Reader](Reader.md) | Definitions, the statistical reduction, exact price at one saved unit and a fixed implementation |
| [Two coordinates](Tail.md) | Entropy curvature controls leakage to other Schmidt directions |
| [Fixed quarter](Quarter.md) | An auxiliary Bell measurement transfers the input estimate to a reader-only commutator test |
| [Exact price](Lock.md) | The two arms share a usable quarter, then a reciprocal tangent proves the lower bound |
| [Settings](Labels.md) | Sharp label count, a partition into triples and certified price switches |
| [Clock](Clock.md) | Rank feasibility, unequal trials and public schedules |
| [Probability caps](Ladder.md) | Exact 256-profile storage comparisons under seven unpredictability constraints |

The earlier [acquisition proof](previous/Frontier.md), [entropy proof](previous/Entropy.md), [single-pair selection](previous/Single.md) and [arbitrary dimensions](previous/Levels.md) are included for the lower-bound dependencies. Their earlier attainment proofs allow free settings. The new proof uses their exclusions against common feasible endpoints and replaces the affected attainment and lower bound. The other previous chapters and numerical sources are included for local references.

## Diagrams

| Experiment | Vector export | PNG export |
|---|---|---|
| Memory versus question probability | [SVG](plates/View0.svg) | [8K](plates/View0-8K.png) |
| Schedule balancing | [SVG](plates/View1.svg) | [8K](plates/View1-8K.png) |
| Common setting and error triples | [SVG](plates/View2.svg) | [8K](plates/View2-8K.png) |
| Perfect and weakened answers | [SVG](plates/View3.svg) | [8K](plates/View3-8K.png) |
| Optimal savings and source price | [SVG](plates/View4.svg) | [8K](plates/View4-8K.png) |

[Full 8K overview](plates/Overview-8K.png). The reader rotates and exports the current projection. Hover or tap points for their coordinates. Positions in the field views display binary indices and incidence. No Euclidean distance between errors is asserted. Weight transfers, dots and lines use the checked schedule data. Display values are rounded. Use the directed bounds in the logs for decisions near a switch.

## Reproduction and evidence

- Run `bash replay.sh` with Python 3.9+ and NumPy for all numerical checks, including the earlier circuit simulations. Run `bash replay.sh /absolute/path/to/mathlib-project` for the Lean checks too. [Replay log](replay.log). The original environment used Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
- [Lock.lean](Lock.lean) and [Lock.log](Lock.log) check five finite-sum and scalar statements, including the entropy margin conditional on the operator bounds. The remaining 17 inspected Lean declarations are from the previous study. The operator estimates, the complete entropy result, the settings count and the clock theorems are written mathematics. No end-to-end Lean proof is claimed.
- [Window.py](Window.py) and [Window.log](Window.log) use directed integer and rational calculations to bracket the vote threshold, entropy prices and switches. [Clock.py](Clock.py) and [Clock.log](Clock.log) check the small cases, balanced two-choice schedules, and obstruction at four generators. [Ladder.py](Ladder.py) and [Ladder.log](Ladder.log) verify the finite field, all 85 triples, all 255 columns in each schedule and all 60 smaller-width inequalities. Menus.json contains data rounded only for visualization.
- To rebuild use `node build.cjs` with marked 15.0.12 and KaTeX 0.16.22 on NODE_PATH and KATEX_ROOT pointing to the KaTeX package. The reader is self-contained after building. Local proofs, citations and reproduction links can be opened from the extracted folder. Run `node test.cjs` and `node poster.cjs` with Playwright and Chromium. PW_PATH and CHROMIUM can specify the local package and browser executable. Set SNAP and EXPORT to directories for dashboard snapshots and high-resolution exports. [Browser checks](screen.log) and [plate checks](export.log).
- From the unpacked folder, `shasum -a 256 -c SHA256SUMS` verifies the archive contents.

