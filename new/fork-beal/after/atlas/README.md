# Finite ambiguity on one-bit formula lists

**[Numbered proof report](REPORT.md)** · [Interactive explorer](atlas.html) · [Exact source data](atlas.json) · [Records](figures/records.png) · [Order](figures/order.png) · [History](figures/history.png) · [Mobile](figures/mobile.png) · [Width](scale/width.png)

The main result concerns real CNFs. Under unary ambiguity, a panel missing a full record has **one output bit** that flips on a pair of opposite answers precisely when the row index is at most the context index. The formula lengths needed to witness this order remain uncontrolled. The finite cap on the CNF promise remains open.

[December 21 evidence](../../PROVENANCE.md) · [Cap](../CAP.md) · [Repeated lists](../LISTS.md) · [Finite width](../WIDTH.md)

## 1. What the controls measure

[Pair controls](native/README.md) give explicit formula families, matrices and record partitions. Every list of four unit signs and four free suffix variables has 16 completions. Its answer is the four signs. All ordered XOR queries leave two opposite words on each attained record. One constant anchor selects one of the two. Prepending one tautology per formula leaves the same solutions and makes every answer occur at the zero record, even with the anchor. The same fixed question is used in each case. Theorem statements in [PairFamily.lean](native/PairFamily.lean) apply at every positive length. A different question can read the final signs on both families.

[The width figure](scale/README.md) tracks the actual bit counts in an explicit binary format. It measures the earlier [finite existence theorem](../WIDTH.md). The 18-sign example with 25 shared products has **64,487,637 bits per formula** in this format. The polynomial-time class measures work against that entire length. The proof permits different bounded-cost panels at different sizes. Its existential chart may depend on size.

![Cost and width by clause count](scale/width.svg)

The formula encoding, diagram coordinates and experiments here are independent work. The historical branch and rule set are unchanged.

## 2–5. Consequences on the actual promise

[Order, cost and proof report](ORDER.md) derives a triangular distinction matrix for any nontrivial minimum finite cap. The comparison must work on actual formula blocks. The proofs allow arbitrary suffix widths and distinguish the cost of emitting the transcript from exposing wires to a free decoder.

Replay with the [pinned Lean and mathlib](../../INDEX.md) and the earlier Local and Protected modules on `LEAN_PATH`. Use a fresh directory `d` on that path and run `lean -j2 -DwarningAsError=true -o "$d/$m.olean" "$m.lean"` in this directory for `Order Independent Bridge Messages` in order. The four [logs](logs) contain 18 standard or empty axiom reports.

## 6. Consistency test on a different promise

[Visible histories](history/README.md) give an explicit synthetic model with **every** finite cap $c\ge2$. The allowed questions include all ordinary polynomial-time questions. Comparing two histories determines the earlier answer, while the longest histories on a list share one unseen color. The construction has no supplied polynomial witness for the next symbol. It tests the logic of the proposed inference. It is not a counterexample for promised CNFs.

## 7–8. Every panel that misses a cube

[One fixed output](SWITCH.md) strengthens the order theorem to a single bit even for panels above the optimal cap. It uses the one-bit ambiguity premise and an independently verified infinite Ramsey lemma.

## 9. Replay and scope

Save [atlas.html](atlas.html) locally and open it in a browser. The data and plot are embedded. No server is required. The source data button saves [atlas.json](atlas.json). The order view shows the proved matrix conditional on the assumptions, and the history view uses a sample prefix. Neither depicts a discovered finite cap for CNFs.

Run from `new/fork-beal/after/atlas` with Python 3.12.14, Lean 4.36.0 and the built mathlib checkout at the commit in [rebuild.log](logs/rebuild.log). `verify.py` uses a new temporary build directory, compares each dependency report to its source log and checks all 21 imports together. The new modules have 41 reports with only standard or empty dependencies. The polynomial-time closure and machine encoding arguments, rank and position counts are by hand.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u logs/rebuild.log -
(cd scale && python3 -IB width.py && python3 -IB render.py)
python3 -IB build.py
python3 -IB render.py | diff -u logs/render.log -
```

The runs exited 0. The [native replay and dependency instructions](native/README.md#evidence-and-replay) detail the two separate checks and expected missing-import failure. The [browser log](logs/render.log) covers 128 record selections, three order sizes, three history cases, all 17 formula sizes, mobile layouts and JSON download. The browser tests used Playwright 1.62.0 and Chromium 156.0.8078.79 at `/usr/bin/chromium`. Pixel comparisons require matching fonts and browser. To capture renders in a different environment use `python3 -IB render.py --write` in a working copy.

| Research increment | Commit |
|---|---|
| Initial cap, list and width study | `18e650f85c92a6f3772ca33c928bc2d7ea1838b5` |
| Formula controls and calibrated finite width | `b9aa9ba16c4c9c64316230e1ca8318b27f7815a5` |
| Arbitrary suffix sizes, optimal order and shared cost | `f6e9594c71b5f72e1257c300db92a2e33929abaa` |
| Synthetic promise with every intermediate cap | `8fce920e83f684dc9240b8a76cbc3252c0292a66` |
| One output bit for any panel missing a cube under unary ambiguity | `5eedd3697831449778f360eebde9d246859c99ae` |
