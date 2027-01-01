# 16 · How much state does exchange require?

[Illustrated report · 10 pages](Notes.pdf) · [Grade 1 plate](Fold.svg) · [Print source](print.py)

[Interactive laboratory](Lab.html) · [A · All-size and stable laws](Size.md) · [B · The original grades](Grades.md) · [C · Hard prescriptions](Hard.md) · [Checkpoint 15](../15/README.md) · [Peer snapshot](heads.txt)

## 1 · What is forced

**Two mutable index bits suffice forever for pair targets.** This closes the unrestricted all-minus question from [15](../15/Closure.md). One bit tracks which endpoint is moving. The other carries the sign interaction. The sharp signed-permutation minimum is four indices from eight letters on. In the translation-only class the bit cost grows at least linearly. The separation is caused by the dependence of the update on the incoming index.

**One optimal table also works across all six actual pair panels.** Grade 216 makes a shared endpoint labelling impossible. A two-sheet construction with modified triangle periods repairs the failure. It uses no chart selector. In a separate all-target result each chart handles every ambient grade, including the U8 complement identification.

![Three shared transitions disagree on endpoint labels](Junction.svg)

| Ledger | Derivation | Verification |
|---|---|---|
| P16.1 | [Two endpoints at every size](Size.md) and all occupancies through nine | Inherited [two-index exclusion](../15/state.py), new update and [grade replay](mount.py) |
| P16.2 | [Stable law for fixed k](Size.md). Eventually $2^k$ indices except $k=4$, where eight suffice and are necessary | [Permutation and orbit tests](many.py), [data](many.json), [Lean statements](Exchange.lean), [kernel report](formal.log) |
| P16.3 | [Exact descent on actual grades](Grades.md) | [1,078,080 signed inputs and the uncorrected counterexample](mount.json) |
| P16.4 | [One controller for all pair panels](Grades.md) | [Elimination and exhaustive tests](joint.py), [810 edges, 1,545 boundaries and full settings](joint.json) |
| P16.5 | [Exactly priced hard tables](Hard.md). Quadratic worst-case bits even for arbitrary signed permutations | Ordered schedule verified through 44 letters in [many.py](many.py). Direct upper construction and general trace lower bound |
| Native | [Compiled read circuits](native.py) on [six](6/Track6.obl) and [eight](8/Track8.obl) | [Six receipts](6/native.json), [eight receipts](8/native.json), [independent interpreter](independent.log) |

These are written derivations, with the listed computer-assisted steps. Searches included the Sergeev algebra, spin representations, monomial Clifford representations and graph configuration spaces. See the references in [Part A](Size.md). No global priority claim is made.

## 2 · What is supplied

The Ground in Obelisk research lane continues 4ffec6012. Use the [original algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md#L1283-L1333), [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L65-L88), and the [shared grounding requirements](https://github.com/WILLxORxBILLY/obelisk-everything/blob/562874d68ebe1188b66bd3533fd4e9915302ef62/new/joint-acquisition-frontier/FIRST-PRINCIPLES-AUDIT-20270101.md#L1-L10). The [peer continuation comparison](Hard.md) identifies the exact test that differs. No new language keyword is introduced.

**F12.** Cases are chart, starting grade, ordered disjoint hitting actors and each signed input. On the abstract panels use subsets in increasing order. The record for the common controller is the ordered pair of actual transition grades and the carried state. The target is the resulting index and relative sign constraint on every square. Constructions are invertible local updates with inverse custody and arbitrary configuration, implemented by bit reads, XOR and AND in the fixtures. Prices count the mutable index, separate sign and static settings separately. A finite, error-free transition address is part of the interface. In a physical experiment those reads are a further obligation.

**F14 and stripping.** The unsigned terminal grades agree. In the stipulated sign benchmark the two orders must differ by a central flip as maps. The constant-zero internal rule passes the unsigned equality and fails the relative one. Merely following an endpoint fails the three-chart test at 216. Normalizing the U8 mask alone fails at grade 1. Permitting the incoming state to select the update removes the translation-only obstruction. The arbitrary-prescription converse relies on the all-input requirement. The stable proof requires sufficient letters and square availability. For instance four occupied on nine letters need four indices even though the eventual value is eight.

**Native boundary.** Both fixtures rebuild the E/U grade records, check all named edges of the inherited completed chart and both routes on nine grade squares. In a separate circuit the program supplies transition triples, switch bits, direction and the initial state. The target sign is calculated by the circuit. Track6 covers all 45 faces with two index starts and selected signs, 90 rows. Track8 uses 120 rows over all six panels including the shared-grade conflict. At [six lines 238–243](6/Track6.obl#L238-L243) and [eight lines 326–331](8/Track8.obl#L326-L331), the returned sheet and index differences are forced zero and sign difference forced one. Deleting central corrections gives both outcomes, with least false and true witnesses 0 and 60 at six, 0 and 16 at eight. The returned index bit derives its initial bit for zero change cost. It loses the initial sign on least twins 0 and 2, or 0 and 4. No native result here measures an actual phase. Exhaustive all-chart checks are in Python. The controller has 7 static bits per edge across 810 unordered edges. The four-step read circuit as written uses six change nodes per move including lookup and inverse handling, before simplification, apart from the grade tests.

## 3 · Minimum repair

[Part B](Grades.md) repairs the failed local labels with two mutable bits in addition to sign. It uses 5,670 static table bits, with no optimality claim about program size or temporary storage. The sharpness claim is about mutable indices, even for rivals using different tables. On any continuation a legal square substitution preserves index and reverses sign through the suffix. In the larger abstract family [Part C](Hard.md) exhibits the exact controller-bit price $\lceil\lfloor(n-4)^2/4\rfloor/2\rceil$ for one nonuniform sign prescription per size. The uniform negative comparison is unusually cheap.

![Exact lower-bound witness for a chosen table](Triangles.svg)

## 4 · Next irreducible reduction

The remaining physical question is still the [two independent invariances of 14](../14/Boundary.md). A grade-preserving copy and a central arm reversal invisible to conjugation cannot be tested by computing further predicted returns. A physical law must supply an operation that breaks the relevant invariance on actual inputs. The mathematics here gives a reusable reversible specification. It does not supply such an operation.

Three mathematical boundaries remain. The sharp first stabilization size for general $k$ is open here. The worst unrestricted leading constant lies between $1/8$ and $1/4$. One table for the six pair panels and six separate controllers on all targets do not yet imply one all-target table for every chart.

### Reproduction

Open [Lab.html](Lab.html) offline. It includes [the earlier lab](../15/Lab.html) and the [3D atlas](../14/Atlas.html) with its [Three.js licence](../14/THREE-LICENSE.txt). The four exhibits replay the grade controller, the [four-endpoint exception](Routes.svg) and the ordered lower bound, plus the [complement calculation](fold.js) on 53,760 input rows. [Browser tests](viewer.py) include every face and index of all six panels, adverse settings, narrow width, downloads and the nested lab.

With the [parent toolchain](../README.md) and required Git commits fetched, run **bash verify.sh** in this directory. Put Lean 4.15.0 on PATH and set LEAN36 to the absolute Lean 4.36.0 binary. Python 3.12, Chromium, Playwright and the Rust build tools are required. [Replay](verify.sh) compares deterministic data, verifies [generated Lean](formal.py), runs the independent language evaluator, checks every inverted judgment, rebuilds 20 Lean imports per fixture with the [parent driver](../replay.py), and compares the lab and plates. The published Rust core stand-in is used. The raw certificate generator's unresolved unused StandardComplexity import is removed as in [15](../15/README.md). The original source exists. [Six Lean certificate](6/Track6.cert.lean) · [54 statements](6/cert.log) · [Eight Lean certificate](8/Track8.cert.lean) · [164 statements](8/cert.log). The 28 standalone finite permutation theorems and the incidence contradiction use no axioms. Two bit-vector lemmas use Lean.ofReduceBool. The Ramsey, orbit, descent and trace arguments remain written proofs.

The illustrated reading edition links to the checked proof source at 1a2a2f87b. Regenerate with **python3 -I print.py Notes.pdf** using Inkscape, Pandoc, XeLaTeX and the Liberation and DejaVu fonts. PDF metadata may vary.
