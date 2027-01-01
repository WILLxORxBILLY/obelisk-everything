# 14 · The length of a hidden sign

[23-page report](Notes.pdf) · [Print source](print.py) · [Interactive atlas](atlas.html) · [Dependencies](map.svg) · [Reproduction](verify.sh) · [Sources](upstream.txt) · [Previous checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2897ceb24b1e52a15bebc1cf2aa8135db8b0d153/new/paper-frontier/13/README.md#L1-L9) · [Research index](../README.md)

**One positive encounter suffices to seed the CP13 comparison under signed right multiplication and a matched closed read.** The sign cannot be observed with binary continuation alone, or through a black-box route acting only by conjugation, even on signed ancillary objects. In a second family every proper subset of the blocks can be silent about the sign. One joint closed product spanning all blocks is sufficient and necessary in that access model.

**Exact law.** In dimension $d$ the worst finite shortest word with even letter counts and literal value $-1$ has length 8, 12, 20, 20 at dimensions 2, 4, 6, 8 respectively. From dimension ten onward it is $8\lfloor(d+2)/4\rfloor$. The alphabet consists of arbitrary fixed normalized positive-parent contacts, including noncommuting grade actions. Charging indivisible five-turn roles is a different problem.

![Dependency map](map.svg)

## Proof ledger

| Question | Proof and falsification controls |
|---|---|
| Is there a scalar relation? How long can it hide? | [Exact theorem](Length.md), [local reduction](triangle.py), [150 orbits](triangle.json), [integer lower tests](sharp.py), [counts](sharp.json), [extrema](law.svg), [signed multiplication](local.svg). |
| Is a common signed reference forced? | [Countermodels and construction](Reference.md), [child trace](child.svg), [joint arity](sectors.svg). [Native file](Child.obl), [generator](emit.py), [results](native.json), [certificate](Child.cert.lean), [axioms](cert.log). |
| Which occupied recipient can execute opposite orders? | [Fixed-start theorem](Hits.md), [search](cycle.py), [counts](cycle.json), [orientation](ring.svg). Extends the [odd-girth result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a1bac9a874e4aaba57a8928bf92877b4287f28d0/new/joint-acquisition-frontier/ODD-GIRTH-NATIVE-RETURN-20270101.md#L4-L18). |
| How much does grouping matter? | [Single-class proof and literature](Roles.md), [all CP13 classes](Permutation.md), [controls](groups.py), [results](groups.json). The polynomial bound for role calls has no optimality claim. |

## Scope of verification

[Law.lean](Law.lean) checks the general circuit arithmetic, accumulated-sign cancellation, blind decoder obstruction, the winding contradiction under its recurrence, and the full 20-call product. [Axiom output](law.log). [Local.lean](Local.lean) independently reduces 141 representative short words in the ordered monomial basis. [Emitter](certify.py) · [axioms](local.log). The coverage and minimality census is Python. The structural reductions, lower families, access and group arguments are written proofs. The monomial graph is an algebraic model. Supplying signed word data to the interpreter does not bind it to a physical source or implement an unknown coherent route.

[Native verification](native.py) reuses [the locked build](../replay.py) with the documented comparison stand-in and removes only the unused unavailable StandardComplexity import. No proof rewrites were needed for this checkpoint. The negative battery inverts each of the 75 judgments separately and requires exactly one failure. The [algorithm source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#L1283-L1321) motivates the collision, minimum repair, synthesis and continuation tests. See [the shared joint index](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a1bac9a874e4aaba57a8928bf92877b4287f28d0/new/joint-acquisition-frontier/ALGORITHM-FIRST-NEXT-WAVE-20270101.md#L1-L9). No shared files or historical sources are edited.

In a repository with the pinned commits and prior checkpoints, set LEAN36 to the absolute Lean 4.36.0 executable and run **bash verify.sh** in this directory. Use CPython 3.12, Cargo 1.88 and the [shared prerequisites](../README.md#reproduction-and-proof-scope). [Visual replay](plates.py) uses Playwright with system Chromium to check the [offline source](template.html), live calculations, narrow layout and six SVG downloads. The archive omits Git objects and toolchains.

## Verification record

On the isolated continuation of 2897ceb24, **bash verify.sh** passed with Lean 4.36.0, Python 3.12.14 and Cargo 1.88.0. Five standalone axiom reports, 141 kernel witness reports and 127 restricted certificate reports contain no sorryAx or error. All 75 native judgments and their individual negative controls passed. The atlas checks covered 21 dimensions, 1,280 word prefixes, 70 sector restrictions, eight reference settings and 680 hit masks. The extra cyclic-cut test in [triangle.py](triangle.py) also passed without changing the data. Rebuild the PDF with **python3 -I print.py /tmp/Frontier14.pdf** using Pandoc, Inkscape, XeLaTeX, Liberation fonts and DejaVu Sans Mono. The PDF links to proof commit fbc18bfffa2845d72262fab22e9ac8a419f4927d.

The remaining priorities are sharp depth for whole roles, fixed starts on overlapping cycles, and source-bound acquisition of a common read. See [open tests](Roles.md) and [the group bound](Permutation.md).
