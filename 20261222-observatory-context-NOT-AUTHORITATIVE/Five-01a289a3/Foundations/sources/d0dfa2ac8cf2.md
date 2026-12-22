# K₁₁ after the cross-session review

**Decision.** Keep the five-chart equivalence. Test products of the missing bits on common fibres and use smaller cuts immediately. The fixed record now has a second, independent obstruction even after setting aside both empty kernels. The unrestricted decision remains open.

[Interactive incidence plot](index.html) · [Balanced certificate](matrix.svg) · [Mixed certificate](mixed.svg) · [Lean](Probe.lean) · [Axiom output](lean.log)

## Review scope

[scan.py](scan.py) screened local rollout timestamps in the half-open UTC window 2026-12-17 07:13:04 to 2026-12-18 07:13:04. This corresponds to 01:13:04 on consecutive days in Chicago. [scan.txt](scan.txt) and [reconcile.txt](reconcile.txt) show 700 files including 330 compressed and 30 archived, matching the 700 thread identifiers in the local history projection. One non-event metadata line in an older file lacked a timestamp. 64 files had events and 62 had finals, giving 792 final records and 700 distinct final texts by exact content. No compressed or archived file contributed a timestamp in this interval. The scan included continuations, agent work and other projects. The direct and adjacent topic filters are in the script. This was screening with selective verification. A separate immutable SQLite item-time query failed, so dates come from the rollout logs. No conclusion about remote-only or deleted sessions follows.

* The [other K₁₁ session](codex://threads/01a2673d-bbc7-7640-b742-a53d189e8783) reached the [five charts](../../global/Results.md). Its later binary exchange result concerns additive corrections. Those correction variables lack the joint distribution requirements here.
* [This session](codex://threads/01a26807-ce67-7143-9df8-4f5d800c5507) had the [886-cut example](../Results.md) and a [fixed-record obstruction](../nonlinear/projectors/Results.md). The older report already uses pair filters for released columns and smaller cuts. The new calculation below isolates the entire pair problem on the repaired 49 columns and optimizes its test menu.
* The [circuit session](codex://threads/01a2847e-4bd6-7a20-bce1-170c1d8df63d) tested joint kernels, then fourth moments on 36 exceptional pairs. [cross.sh](cross.sh) copied the relevant inputs into this folder. [cross.log](cross.log) reproduces the pair calculation from the saved small-direction list, all 36 witnesses and 11 native receipts. The initial direction census was taken as input. The transferable idea is to test shared constraints after individual tests. No circuit lower bound is assumed here.

## 1. What the record forced

### The Four Incompatible Edges Theorem

Use the first 49 columns of [blocked.json](../blocked.json) in lexicographic edge order with column (0,2) replaced by 912550324. Rows are the 30-bit strings. A column mask reads its binary dot product with the row. The six unassigned edges form the complete graph on 7,8,9,10. An individually admissible sign for balanced cuts must split every visible fibre in half on every balanced cut crossing its edge. Two signs must give four equally frequent pairs on each fibre where both cross. This follows by marginalizing a hypothetical bijection on 30 crossing bits.

[replay.sh](replay.sh) and [replay.log](replay.log) reproduce the visible tests, the projectors, the 237/238 prefix controls and the small negative fixture. [joint.py](joint.py) checks the bases directly against all 462 balanced masks. For this record a fibre is a coset of a binary kernel. A character has zero sum there exactly when its mask is nonorthogonal to at least one kernel generator. Distinct characters surviving averaging remain linearly independent as functions on rows. The exhaustive [spectrum](check/spectrum.txt) leaves at most two frequencies per edge. A Boolean sign supported on two characters is ±one of them, since squaring gives a nonconstant coefficient twice the product of its two real coefficients, which must vanish. This includes arbitrary nonlinear choices of the missing signs.

| Edge | Options modulo global flips | Smaller cuts failed per option |
|---|---:|---|
| 7–8 | 2 | 6, 2 |
| 7–9 | 2 | 3, 2 |
| 7–10 | 0 | — |
| 8–9 | 0 | — |
| 8–10 | 2 | 2, 2 |
| 9–10 | 1 | 4 |

For any pair of the four surviving edges, the product has the XOR mask. If it annihilates the visible kernel at a shared cut, then the product is fixed by the visible record. This rules out half of the pair labels there. Flipping either output preserves the failure. [joint.txt](joint.txt) gives 9 to 19 failing balanced cuts per candidate pair, 230 incidents on 174 distinct cuts. All 18 choices fail. The maximum number of these edges that can be added while keeping uniform balanced projections is exactly **one**, attained for example by 7–8 with mask 166279529. When all smaller projections are required too, the maximum is **zero**.

## 2. What it did not force

No proof here quantifies over all retained records. In particular a nonlinear record need not have coset fibres. Also the pair test alone cannot ensure joint coverage. On eight rows indexed by independent bits a,b,c, both triples (a,b,c) and (a,b,a XOR b) have identical individual and pair histograms. Only the first covers all eight words. One triple parity check distinguishes this pair. This is a local control, with no asserted K₁₁ embedding.

## 3. Exact minimum repair

### The Seven and Four Cut Theorem

Fix the 18 candidate pairs **after** the individual balanced classifications. One test chooses one cut and rejects the candidates whose crossing columns together with the retained columns lose rank. For each candidate only the two indicated added edges are present. Full rank is equivalent to surjectivity on this projected linear problem. The optimization charges one per chosen cut, independently of how many candidates it excludes. The goal is to reject every candidate. This does not measure the cost of deriving the individual classifications or changing the retained columns.

| Tests available | Maximum candidates rejected with successive budgets starting at 1 | One optimal set of six-site or other even-side masks |
|---|---|---|
| Balanced only | 5, 8, 10, 12, 14, 16, 18 | 1254, 693, 839, 1848, 873, 1244, 884 |
| All sizes | 10, 14, 17, 18 | 1206, 873, 960, 1218 |

Masks encode site i by bit i. [cover.py](cover.py) and [cover.txt](cover.txt) use exact branching and union enumeration. [mixed.py](mixed.py) and [mixed.txt](mixed.txt) independently rebuild the rank tests on all 1,023 cuts. For each cut store the subset rejected. Discard subsets contained in another because replacement can only increase coverage at identical cost. Starting at the empty set, take all unions with one retained subset per step. Induction gives the optimum coverage at every budget. Repetitions are harmless. Even the smaller-cut single-edge failures alone suffice to eliminate all pairs with four tests. The stronger, different goal of rejecting all seven individual options using the smaller cuts requires six tests.

[native.py](native.py) models a reference with no rejection and 18 alternatives with opposite target. The decoder is the OR of the test outcomes. Without a hit on some alternative its record equals the reference. The checked [seven](checked.json) and [four](mixed-checked.json) requests and [native.log](native.log) verify the two attaining submenus with both engines. Global lower bounds use the exhaustive Python calculations. An unconstrained target bit costs one bit.

### The Eighteen-Bit Continuation Theorem

With future balanced checks allowed, the current set of rejected candidates is sufficient because updates take unions. Each of the 18 candidates has a private cut rejecting it alone, listed in [cover.txt](cover.txt). Hence every subset is reachable. Two different subsets are distinguished by appending private cuts for all indices except one where they differ. There are exactly 262,144 different future response profiles, requiring and admitting 18 bits. [Probe.lean](Probe.lean) checks the general product collision, the attained decoder, the continuation equivalence and realization of all subsets under private probes. The small and large enumerations and the translation to this instance are outside Lean.

## 4. Next foundational reduction

### The Forty Product Theorem

Let the retained 49 functions now be arbitrary on 2³⁰ rows. For each balanced cut C let H(C) be its missing crossing edges. Require every possible visible word to have exactly 2^|H(C)| rows. On every such fibre require the sum of the product of the signs indexed by U to vanish for every nonempty subset U of H(C). This is necessary and sufficient for balanced completion **using the same six functions throughout**. For a desired label y, expand the indicator product of (1 + y_e f_e)/2 over crossing hidden edges. Only the empty term survives summation, so the count is exactly one. The reverse direction follows by summing over all labels.

There are 28 cuts without hidden edges, four stars of 56 cuts each and three four-cycles of 70 cuts each. Their nonempty subsets give 6 individual, 15 pair, 16 triple and 3 four-edge products, 40 distinct products and 4,718 cut/subset incidences. [joint.txt](joint.txt) verifies these counts. For the other 561 cuts every visible fibre must contain all hidden words at least once. Requiring equally many would introduce an unjustified assumption.

For arbitrary retained functions, write K_U for the common zero-sum space on cuts crossing U. For any pair e,f test whether the span of pointwise products from K_e and K_f has zero intersection with K_{e,f}. A zero intersection excludes a completion since a product of signs cannot vanish. A nonzero intersection can still lack a factorizable Boolean product. The strategic target is to force failure of a joint condition for every admissible retained record, or produce six consistent signs passing the full menu. Neither the universal obstruction nor a five-step return is established.

## Replay

From this folder with bytecode generation disabled, run bash replay.sh, python3 joint.py, python3 cover.py, python3 mixed.py, python3 native.py, bash lean.sh, python3 atlas.py and node test.js. The optional cross-study replay is bash cross.sh. The session scan reflects a dated local snapshot. All study writes are local and no Lake build is used.
