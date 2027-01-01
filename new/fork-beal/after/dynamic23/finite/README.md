# 23.1 · The fifth offer reveals the missing distinction

[Old service](../../controller22/REPORT.md) · [All prefixes and transitions](data.json) · [Rank and synthesis](verify.py) · [Native acquisition](Acquisition.obl) · [Native machine](Repair.obl) · [Judgments](native.json) · [Replay](verify.log)

## Contract and result

Use the complete [Report 22 grammar](../../controller22/model.py) under the [quota law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/NATIVE-QUOTA-SPAN-20270101.md). State F retains the 85 signed derivatives. Keep the same acceptance, terminal service, offers, comparisons and quotas. On every successful paid letter, take the *post*-hit grade x as a moving actor in a second contact, `produce(A,x)`. It contributes the profile

$$h=B(A,x)(A+x)$$

read by comparisons with all eight original roots. The original comparison matrix is nonsingular, so these readings preserve all linear dependencies. E and refusals contribute zero. Keep no starting column. In addition to the signed service, emit one bit on every offer, one exactly when h raises the rank of the earlier receipts. All successful paid events count, with no subset selector. This is an explicitly declared question using existing words. It does not follow from the old demand alone. Static actors or all visited profiles including the root still obey the quota law.

**New collision.** Rows 4 and 119 in first-appearance order, AACB and CBAA, have old state 4, grade 163 and the same legal future. Earlier receipt spans W are respectively

* {0, 7, 35, 36, 128, 135, 163, 164}
* {0, 36, 135, 163}.

The last receipt on EBDDC is 164. The first prefix already spans it, and the second cannot form it even after the preceding EBDD. Its novelty bit is Both given old state 4, forced zero on repaired state 4 and forced one on repaired state 63. No shorter offer string separates the two. The checker finds no collision at any shorter prefix depth, and this pair is lexicographically first in raw row indices. The same five-offer delay is necessary for three more pairs. Refusing an action cannot shorten a distinguishing sequence because both sides hold.

**Least repair.** Start from F together with all five immediate answers and refine by all five actual successors. Class counts run 99, 109, 113, 117, 121 and stabilize. At round j, starting at one, equivalence means equality of F and of every answer through j offers, by induction. F itself is required by the signed service. The final partition is the coarsest reusable repair. 204 pairs in old fibres split. Of 85 old states, 53 remain single, 28 split in two, four split in three. Hence the supplement with F held needs three values, achievable by numbering children locally. With binary wires that is two bits. If private bits may be renamed within grade, **four bits still suffice and are necessary**. The largest grade contains fifteen new states, and [Z](data.json) is the zero-based ordinal of the new state within its grade, ordered by first appearance.

## Exact intersection, with restricted continuations

Write T for the span of the union of columns attainable on any future path from the current old state. It includes no independently chosen columns. T is determined by F since future grades and legal actions depend on F. The future-aware span $L=W\cap T$ suffices. For emitted h, the new bit is $[h\notin L]$ and $L'=(L+\langle h\rangle)\cap T'$. Indeed $h\in T$ and $T'\subseteq T$, including a refusal. The [general intersection theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/CONTINUATION-MATROID-PRICE-20270101.md) derives necessity for all subset queries. Here those queries are unavailable. Instead the actual 121-class closure agrees on all 231 rows with (F,L). Keeping (F,W) wastes 36 classes, requiring 157. The checker verifies every next-intersection identity.

For one fixed probe p on any binary alternating profile bank, $h_p(x)=B(p,x)T_p(x)$, with $T_p$ the invertible transvection by p. Consequently two probes inducing the same functional on the attained grade span give identical dependency and rank-increment answers. Applying the inverse transvection removes the common invertible factor for each history. This reduction uses one p throughout. It does not apply to separately changing p between steps. [All 256 probes](profiles.py), including zero as a mathematical negative control, induce 32 functionals on the five-dimensional span, eight probes each. The restricted (F,L) criterion is exact in every one of these finite cases, with 85 through 123 classes, only the sizes in the [log](profiles.log). [Data](profiles.json) gives one representative stream and partition per functional. No necessity claim is made on arbitrary restricted grammars.

**Native minimum test.** Test the six membership bits $[h\in L]$ at the actually occurring nonzero profiles 128,132,135,160,163,164. Among their 64 subsets, only 128 and 164 together attain a two-test repair. At old state 24, ABBDECC, CBADEBC and CBBCEAD give three different patterns. These are sufficient semantic probes. Their availability is not free at runtime. [Historical Swift](original.py) builds the pinned [original Finite.swift](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922558bfaf4bf1c8ac11f0aa12c6337d578/3-studies/apps-and-tools/earlier/obelisk-core/Sources/Finite.swift), with the Linux import adaptation in Wire inherited from Report 22. It independently finds the collision, the unique probe pair, and the 121-state closure, then executes 21 returned decision graphs twice. [Requests and answers](swift.json) · [receipt](original.log).

## Repacking obstruction

Even granting those two bits, getting *any* four-bit private code for the new service needs **at least three** `change` operations from grade, a base 22 chart and those bits, with affine wiring and unit. This covers all three displayed unshifted base charts and their free affine equivalents. It does not cover every nonlinear grade shift.

[Enumeration](repack.py) · [Two-gate elimination](two.cpp) · [Evidence](repack.log). Write X for six bits of old chart and taps followed by four independent grade coordinates. With two gates, a change of output basis leaves at least two linear outputs modulo constants. Their six-bit restrictions must be independent, since a dependency would leave only three bits in one grade. For k linear outputs no joint grade fibre may exceed $2^{4-k}$. All 1,395 three-spaces fail, ruling out one paid direction. Among 651 two-spaces just one, one and two pass in the respective charts. Consequently the two paid directions must be independent and the remaining outputs can be put in triangular form by output elimination.

In each surviving case take first nonlinear output $g=[a][b]+[c]$, brackets denoting parities of X. Enumerate independent operand pairs up to their binary plane, since a basis change or affine constant changes a product by free linear terms and constants. Reduce c modulo the two fixed outputs and grade. Any such adjustment can also be absorbed into the second gate's linear operands. This leaves 2,788,016 candidates per case. Reject any triple of coincident rows at this stage. For the remaining 64, 0, 8 and 0 choices respectively, enumerate all second operand planes on X and g. Each unresolved pair requires opposite final bits. Gaussian elimination tests the complete remaining linear correction to each product. Constants and g vanish on those pairs. No solution exists. The proof prices a repack from supplied taps, not the cost of obtaining them.

## Four-bit executable with no rank oracle

`Repair.obl` takes only current grade x0–7, Z in x8–11, and the one-hot offer A–E in x12–16. The root is 128 with Z zero. The next register is y0–11. y12 is admission, y13–14 current completion and negative bit, y15–16 the new pair, y17 novelty, y18 refusal. Partial signs are padded zero. Test columns follow the final circuit binding. [Masks](net.json) number input bits first and then successive products. Feedback is checked on all 1,155 prefix offers using the gate expressions themselves. The acquisition file constructs each paid edge in the trie once by native `turn` and `produce` and reads the comparison columns. Its membership probes and tail test are specification columns. They are absent from the executable repair.

**99 products** are necessary and sufficient for this naming, a compulsory 45-dimensional state bank and separated final offer products. The bank contains the nine free dimensions including unit, 27 independent quadratic products and the next nine products chosen by the deterministic pair order in `design`. These generators are the first 36 gates in the netlist. Every fixed-offer output must lie in a separated circuit's state span. Adding all of them to the compulsory bank has rank 79, requiring at least 70 paid state gates. For each tested left factor x from the bank the compiler eliminates $xy$ modulo that 79-space as y ranges over the bank. Every kernel element yields an allowed product. Trial 90 finishes the missing 34 independent directions. No successful termination is assumed on other inputs.

For the mixed tail subtract the E response from each A–D response and then subtract the resulting matrix at the root. The 121 binary matrices have span dimension 29. Each product of a state bit and an offer bit with arbitrary linear fanout adds at most one matrix direction. The compiler intersects this span with each subspace of simple matrices having a common fixed offer mask. It finds a basis of 29 such matrices. Each coefficient is available from the state bank because it is a linear functional on the response differences, with a possible constant offset. Restoring the reference offer and root terms costs only XOR. Thus 70 + 29 is sharp for this architecture. Dropping the bank or mixing earlier leaves 99 an upper bound. This is a whole-service price, not an increment to add to 44.

The fixed circuit runs in constant work and memory per supplied offer, including refusal. For t offers encoded as 5t one-hot bits, a streaming evaluator emits 19t bits, performs 99t products, and uses a fixed wire array plus the 12-bit register. Input validation and writing are linear in t. The acquisition trie, compiler and proof search are finite precomputation. Neither the computation nor a matching proof establishes physical provenance.

## Replay

From this folder with Report 22 environment paths, Python 3.12 and g++ with 128-bit unsigned integers, run

```bash
set -eo pipefail
python3 -IB verify.py "$BIN" | diff -u verify.log -
python3 -IB original.py "$REPO" "$SWIFTC" | diff -u original.log -
python3 -IB repack.py | diff -u repack.log -
python3 -IB profiles.py | diff -u profiles.log -
```

The two native files have 42 original judgments and 42 failed opposite controls with unchanged evidence. The computational proofs here use the displayed finite programs and written arguments. There is no separate Lean claim in this directory.
