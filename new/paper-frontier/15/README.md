# 15 · The cost of a signed comparison

[19-page report](Notes.pdf) · [Print source](print.py) · [Interactive atlas](atlas.html) · [Proof map](map.svg) · [Discovery trace](find.json) · [Replay](verify.sh) · [Source pins](upstream.txt) · [Previous](../14/README.md) · [Index](../README.md)

**Rank prices the number of independent binary comparisons. It does not determine their lengths.** A tree of exchange actors admits an exact formula for every budget, using overlapping cycle spaces near forks. Among branching trees in even comparison dimension $d\ge4$, the last necessary basis word costs at most $4d-4$ calls, attained by a broom. All directions on a star cost eight each. A uniform minus can cost quadratically many. These are algebraic total-call results. A sign erased at the read boundary is unavailable at every price.

![Dependencies](map.svg)

## Claims and dependencies

* [Tree proof](Tree.md) extends the [joint star reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md#L3-L35) and [composition law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/GUARDED-WORD-NORMAL-FORM-20270101.md#L3-L22). The tree filtration, its lower bound by localizing token crossings, constructive converse and extremal law are derivations here. [Carrier](tree.svg) · [Scaling](scale.svg) · [Word construction](trees.py) · [Results](trees.json).
* [Incidence proof](Incidence.md) treats every alternating graph with independent actors. It gives an exact maximality test under hidden dependencies in the stated binary category and a minimal four-actor obstruction. [Signed stabilizer chain](group.py) · [1,098 checks and examples](group.json). The chain may use exponentially many live rows. No enumeration of the signed or grade group is required for its order or kernel computation.
* [Prices](Prices.md) proves the two-alternative law, optimal row criterion, uniform sign bounds and exact odd-cycle spectrum. [Uniform](scalar.svg) · [Windings](ring.svg) · [Controls](extra.py) · [Results](extra.json). The algorithmic ingredients include classical stabilizer chains, the matrix-tree theorem and vector matroid greedy. No publication-priority claim.
* [Discovery and access](Discovery.md) answers the [coordinated assignment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/NEXT-STRUCTURAL-REDUCTIONS-20270101.md#L13-L15) in the two [Hinge openings](https://github.com/WILLxORxBILLY/obelisk-everything/blob/347f9d2ee272213deb9ced37c97aefb6d76c49f2/new/entropy-geometric-frontier-20261228/centre/hinge/Hinge.md#L3-L18). [Finite search](find.py) · [Core adapter](main.swift) · [Dual plate](probe.svg) · [Native generation](emit.py) · [Program](Search.obl) · [Output](native.json). The hosted search used the original finite solver and native comparisons and witnesses. The interpreter does not schedule the physical experiment.

## Exact small cases

At layer two, the last column is the sum for a minimum independent basis. Each word starts from a fresh baseline. Words of equal grade map may be compared as two alternatives at half the depth when length is even.

| Carrier | Rank | Longest necessary | Total calls |
|---|---:|---:|---:|
| Path 6 | 0 | none | 0 |
| Star 5 | 5 | 8 | 40 |
| Broom 5 | 5 | 12 | 48 |
| Star 8 | 20 | 8 | 160 |
| Two forks 8 | 20 | 16 | 230 |
| Broom 8 | 20 | 24 | 300 |
| Broom 10 | 35 | 32 | 658 |

[Independent shortest-path validation](check.py) compares all 22 unlabeled trees on four through seven vertices on interior layers through complement and tests both odd-cycle outcomes for three and five actors. [Data](check.json). This validation deliberately enumerates small grade groups. The proof and tree construction do not. Direct signed searches also check the small stars and broom through five.

## Verification

From a checkout with the pinned objects, set LEAN36 to the absolute Lean 4.36.0 executable. Run **bash verify.sh** in this folder with CPython 3.12.14, Cargo 1.88.0, Swift 6.0.3, Playwright, system Chromium and [shared prerequisites](../README.md#reproduction-and-proof-scope). The archive omits toolchains and Git objects. The [Swift build](core.sh) uses pinned source, with Linux import and namespace substitution only. [Native replay](native.py) uses [the inherited locked build](../replay.py) with the comparison stand-in and removal of the unused unavailable StandardComplexity import. [Lean controls](Law.lean) · [axioms](law.log) · [restricted certificate](Search.cert.lean) · [axioms](cert.log).

The full command exited zero. All 56 native judgments and their separate inverted controls passed. Lean checked 20 imports, 196 certificate statements and five standalone controls. No sorryAx or error appeared. The general structural arguments are written proofs. [Browser checks](plates.py) passed 704 controls on the [offline source](template.html) plus narrow layout and six vector downloads.

## Ranked open tests

1. Obtain a sharp universal length bound for independent guarded calls beyond the tree and cycle classes. The exact general shortest algorithm here uses grade traversal.
2. Decide equality in the complete-star uniform lower bound beyond the two resolved sizes. This differs from generating a basis.
3. Price acquisition under shared prefixes, finite quotas and authenticated source-bound reads. Neither the sign algebra nor the total-call quotient supplies these experimental permissions.

Rebuild the 19-page report with **python3 -I print.py /tmp/Frontier15.pdf** using Pandoc, Inkscape, XeLaTeX, Liberation fonts and DejaVu Sans Mono. PDF links target proof commit ab14e74511f06c8acac1513e7182758560855717.
