# 17 · One controller for every target

[Illustrated report · eight pages](Notes.pdf) · [Interactive laboratory](Lab.html) · [A · Construction](Construction.md) · [B · Divisibility by four](Dimension.md) · [C · Four-index obstruction](Four.md) · [Peer heads](heads.txt)

**Eight indices are necessary and sufficient.** Relative to [checkpoint 16](../16/Grades.md) at e0515154d, one more mutable index bit is forced. All six charts and every ambient target share one transition law. It uses the actor, a grade correction and three index bits plus sign. The actual test on grade 6 is shown below.

![One grade and two orders](Exchange.svg)

## Claim ledger

| Result | Evidence | Scope |
|---|---|---|
| P17.1 · Common table | [Settings](settings.json), [geometry](panels.py), [full test](upper.py), [counts and anchors](upper.json) | 2,150,400 signed comparisons across chart occurrences. All 4,480 edges invert, including seven on no square |
| P17.2 · Four divides the dimension | [29 faces](residue.json), [56 faces](large.json), [independent integer check and longer construction](integral.py), [plate](Witness.svg) | Real orthogonal maps under the square condition. The integer certificate excludes a continuous phase assignment on the indicated link |
| P17.3 · Four indices fail | [Group check](perm.py), [rank reduction](lower.py), [basis](basis.json), [symmetry](palettes.py), [binary exclusion](exclude.py), [transcript](lower.log), [plate](Exclusion.svg) | All reversible signed permutations. No fixed-actor restriction in the lower bound |
| Formal checks | [Lean](Selector.lean), [kernel log](formal.log), [generator](formal.py) | 70 theorems covering the table tests, grouped incidence sums, odd total and two update identities. The latter use Lean.ofReduceBool. The group, geometry and elimination proof is written with executable checks |
| Native controls | [Full.obl](Full.obl), [generator](native.py), [Rust receipt](native.json), [independent log](independent.log), [Lean certificate](Full.cert.lean), [report](cert.log) | Nine judgments, all nine individual inversions rejected, 20 imports and 165 generated statements checked |

## Obelisk audit

The Ground in Obelisk research lane uses the [original algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md#L1283-L1333), [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L65-L88) and [shared proof boundary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/562874d68ebe1188b66bd3533fd4e9915302ef62/new/joint-acquisition-frontier/FIRST-PRINCIPLES-AUDIT-20270101.md#L1-L10).

**F12.** Cases include chart, grade, hitting disjoint actor pair and full initial signed state. Available record at each move is the transition and incoming state. The requirement is the relative return after two routes. The controller has no chart argument. Static configuration, input address, scratch work and physical presentation are distinct from mutable index size. A lookup addressed by actor uses 70 rows of 14 settings bits. This price excludes lookup hardware. No optimality of static size is asserted.

**F14 and stripping.** Supplying a fixed chart or reducing to panel pair targets permits four indices. Suppressing grade correction breaks 1,417,216 full-table comparisons. Erasing all sign data makes unsigned order equality automatic. The witness viewer can delete a square to expose four residual edge coefficients. That deletion breaks this certificate and does not demonstrate feasibility of the remaining system.

**Native boundary.** The fixture preserves the earlier grade preparations and route checks. Separately it takes grade bits, actor bits and actor settings as read columns, uses other and change to calculate the two terms at each move and follows the four sides. It tests one non-pair starting grade per charge per chart, with all eight indices and varying signs, 96 rows. [Lines 363–369](Full.obl#L363-L369) force three unchanged index bits and a sign change. Removing the grade term gives least false and true rows 0 and 16. The returned low bit derives its initial value and fails to derive the initial sign on twins 0 and 4. Addressing and exhaustive enumeration are checked in Python. This supplies no occurrence, authenticated reference, or observed order phase. The [earlier independent invariances](../14/Boundary.md) remain.

These are repository-specific deductions. The prior constructions and background are in [16](../16/Size.md). No claim of global priority is made.

## Replay

After fetching the [pinned repository history](../README.md), run **bash verify.sh** here. Use Python 3.12 with SymPy 1.14, Playwright and Chromium, Lean 4.15 on PATH, LEAN36 pointing at Lean 4.36.0, and the Rust build tools. The [script](verify.sh) regenerates and compares data, Lean, native source and plots and runs the independent evaluator and [parent replay](../replay.py). The interpreter uses the published core stand-in. As in 16, replay removes the unresolved unused StandardComplexity import from raw generated Lean and compares the result byte for byte before checking. The complete lower test needs no SAT solver. Open Lab.html locally for the interactive plates. The chart menu selects questions only. The exclusion bar plot reads the checked log. The browser recomputes the common controller and integer cancellations.

[Print source](print.py) uses the checked proof snapshot e095464c7. Rebuild with **python3 -I print.py Notes.pdf** using Pandoc, XeLaTeX, Inkscape and the Liberation and DejaVu fonts. PDF metadata may vary.
