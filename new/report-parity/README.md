# Can one law make every parity fair?

The three possible opposite-answer gaps for AND are 01, 10 and 11. Each of the two coordinates and their XOR can be balanced **separately**. Balancing all three with the **same** distribution is impossible. Each gap makes exactly two parities odd, so their three probabilities of being odd add to two. Equal mass makes each probability 2/3.

[Integrated research map](MAP.md) · [Study index and sources](INDEX.md) · [Branch comparison](BRANCHES.tsv) · [Run log](logs/replay.txt)

## From the question to the reports

On four cases let $T=pq$. For a record $R$, write $R\vdash T$ if $R(x)=R(y)$ implies $T(x)=T(y)$. In [Four.obl](Four.obl) the record $p\oplus q$ hides 00 versus 11. The nonempty fibre at 1 forces $T=0$. Adding either input recovers the target. This repeats the first session's example as a control.

Pass to **different sites** $W$, one per pair on which the target differs. Each candidate reading $f_i$ gives a row $m_i(x,y)=f_i(x)\oplus f_i(y)$. The column $r(w)=(m_i(w))_i$ is a report. By direct negation of the recovery test, joint recovery is equivalent to every column being nonzero. [Reports.obl](Reports.obl) lists those columns explicitly. Native `perp` on that three-case table concerns distinguishability of the listed cases. Its meaning differs from the nonzero-column predicate `CriticalCover.Covers`. The `force` test of the disjunction checks the latter here.

With affine readings of the input, constants disappear from differences. Each single nonzero linear functional kills one of the three gaps and the zero functional kills all. The two input bits work, so the least affine width is two. Compute the product before transmission instead and one bit suffices. The decoder, its input, and the permitted encoder are separate parameters.

## What the existing exponential says

Assume admissible rows are closed under pointwise XOR, each selected row is valid, any such rows can be used together, and $d$ is the minimum width of a cover. If a nonzero word $v$ were missing, choose $j$ with $v_j=1$. Delete position $j$ after replacing each other coordinate by $x_i\oplus v_i x_j$. The kernel is exactly $\{0,v\}$. Neither occurs. This would give a valid cover with one fewer row. Thus every minimum cover hits all $2^d-1$ nonzero words. This is the archived [saturation theorem](../../3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/Saturation.lean#L87). The proof itself does not need a finite set of sites. The file also gives a lower bound of that many distinct reports at **any** feasible finite width when the same lower bound $d$ holds.

Without closure, two singleton indicators on two sites give a minimum of two but miss 11. Without minimality, repeating one all-ones row gives width two with only 11. Even saturation alone cannot certify optimality. Add an all-ones row to the allowed space on the three sites in Reports, close under XOR, and the same saturated bank now competes with a one-row cover.

## A consequence with one common law

Here the sites and coordinates are finite. Supply weights $p_w$ summing to one, and require $p_w\ge0$ when speaking of probability. For each subset of positions $s$ set

$$\chi_s(v)=(-1)^{\sum_{i\in s}v_i},\qquad a_s=\sum_w p_w\chi_s(r(w)).$$

For every nonzero report, toggling one of its set positions in $s$ pairs opposite signs. Consequently

$$\sum_{s\ne\varnothing}a_s=-1,\qquad
\min_{s\ne\varnothing}a_s\le-\frac{1}{2^d-1}.$$

The empty parity contributes one. The calculation uses only exclusion of the zero report and unit total weight. It even holds for signed weights. In probability language some parity is odd with probability at least $2^{d-1}/(2^d-1)$ and has less than a bit of entropy. See [ReportParity.lean](ReportParity.lean). For $d=1$ that parity is constantly one.

If no nonempty bias drops below this mean, all must equal it. The identity

$$2^d\Pr[r=v]=\sum_s\chi_s(v)a_s$$

follows by multiplying signs and summing over all subsets. For distinct words a differing position cancels the sum. For equal words all signs multiply to one. Substitution forces mass $1/(2^d-1)$ at **each nonzero word**. This is [Sharp.lean](Sharp.lean). The weights inside a repeated fibre can vary. Conversely, in a saturated bank assigning that much mass to a representative of each word attains the bound, by cancellation on the full cube and deletion of zero.

For example, giving 11 mass $1-2\varepsilon$ and each other report mass $\varepsilon$ retains full support for $0<\varepsilon<1/2$ but drives joint entropy to zero as $\varepsilon\to0$. The theorem supplies neither a probability law nor an instruction to optimize. If zero is allowed, the sum becomes $2^d\Pr[r=0]-1$ and the full uniform cube balances every nonempty parity. A report law on required pairs also need not be induced by independent draws of original cases.

## Reproduce

From this directory, with Python 3, Git, Lean 4.36.0, Lake, Cargo and Rust on PATH, supply a built Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The repository must contain the consolidated base object and allow access to its blobs. Cargo needs the locked crates.

```sh
python3 -u verify.py /path/to/mathlib4
```

[verify.py](verify.py) constructs a temporary tree from the pinned archive, recompiles Saturation, the new modules and the dictionary dependencies, builds the locked Rust project with the collection's stand-in, runs every local `.obl`, then re-emits and checks the generated Lean. It compares each recorded JSON, certificate, input digest list and printed dependency log byte for byte. `--record` deliberately replaces those receipts. The execution transcript is captured separately by stdout redirection. Versions and exit statuses are in [the log](logs/replay.txt), input hashes in [sources.sha256](logs/sources.sha256).

[emit.rs](emit.rs) calls the archived compiler API. The only postprocessing is removal of the unused `import StandardComplexity` following [check.py](../../obl-20261223/obl/check.py). The general proofs and checked certificates use warnings as errors. The archive's dictionary dependencies permit warnings. Printed axiom reports for the new mathematical results use only `propext`, `Classical.choice` and `Quot.sound`. No `sorryAx` occurs there. The finite cases do not establish compiler correctness. No negative `encode` certificate is relied on. The [first session's exception](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/first-principles/README.md) concerns that distinct export path.

The Walsh transform is ordinary finite mathematics. This is a new formalization for this study, without a historical priority claim or a change to the Obelisk register.

See also the [five-study replay and exact limitations](FIRST-SESSION.md).

## Follow the law back to the cases

[Which law is being tested?](IDEALS.md) gives the sharp entropy theorem, the exact equality criterion, the independent two-draw test and the seven-ideal calculation. The general Lean proofs and the additional native programs run in the same replay. The Python enumeration is a finite check. A common law on distinctions and a law produced by independent preparations can give different answers even on exactly the same support.

[An execution limit](continuation/README.md) separates reachability of each item from the stronger demand that every allowed path eventually produce it.

[The six-state theorem](six/README.md) solves the independent preparation question for the seven-state experiment.

[Recovering a maker](makers/README.md) asks when the existing operation can itself do the decoding.

[Preservation of distinguishable futures](futures/README.md) tests interchangeability on the minimum signed readings and gives an optimal one-bit experiment.

## Do crossed histories have equal futures?

[The crossing study](crossed/README.md) distinguishes the profile, the charged sign reading, the retained state and arbitrary trace answers. [The latest source comparison](crossed/live/README.md) covers the bare pair and larger starts. [Two optimal return tests](crossed/RETURNS-LOWER.md) characterize when a crossing-invariant observation on the six sites sees just the final edge.

## Does the turn carry firing from the bare pair?

[The bare-pair study](bare/README.md) separates the profile law from equality of ordered readings. It gives an earliest two-firing counterexample, the exact [limits on readings that carry](bare/UNIVERSAL.md), and the [two-seed criterion](bare/SEED-BOUND.md). [Sources, proofs and replay](bare/INDEX.md).

[The two direct-product tests](direct/README.md) compare the proposed equalities with the original record by depth and with the charged reading.

Each equality is independent even with carrying by both original actors on both sides. Under the right seed tests, each direct answer has an [exact set of possible depths](direct/SPECTRUM.md) and [every active right-turn sequence makes the same distinctions on the third meaning](direct/REUSE.md#every-finite-sequence-of-right-turns). [Bounds, replay and branch receipts](direct/INDEX.md).

## What is fixed before choosing a view?

[From a witnessed pair to the positive triangles](before/README.md) separates construction, parity and present meaning. [Where the assumptions enter](before/SOURCES.md) relates the register, algorithm, interface, geometric realizations and parallel studies. [Proofs, limits and receipts](before/INDEX.md).

## Can expressions access the extra bit?

[Internal access](access/README.md) locates the intrinsic bit on relations, proves [recognition by positive products alone](access/POSITIVE.md) and classifies [when the internal table loses the answer](access/RELATIONS.md). [Proofs, limitations and receipts](access/INDEX.md).

## Must the bit become operational?

[The operational study](operation/README.md) separates possible actions from performed ones. In [two infinite histories](operation/READY.md) every individual always has a revealing act available from stage 44 on. Both histories keep growing while the last independent bit remains undecided. [Exact distance to disclosure](operation/COST.md) · [Evidence and limits](operation/INDEX.md).

[Which expression acts matters](operation/CONTACTS.md). The same two complete sequences of interacting meanings can be realized by histories that reveal their respective tables or by a shared sequence of individual acts that leaves opposite answers possible forever. [Uniform sampling](operation/UNIFORM.md) of ready ordered pairs gives almost sure recovery, with [a short mean and a long tail](operation/WAITING.md) after the specific 44-act start. That distribution is an external assumption. [Verification, source comparison and nine receipts](operation/INDEX.md#continuation-replay-and-receipts).
