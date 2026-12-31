# 30 · Completion on a fixed roster and the price of a common descendant

[Direct obstruction](REPORT-27.md) · [Table recovery](REPORT-28.md) · [Intrinsic mark](REPORT-29.md) · [Lean](silence/Reuse.lean) · [Enumeration](silence/access.py)

## 1 · When can completion be known locally?

Freeze a finite set of **ordered questions**. Let $S$ be the true enabled subset, $H$ the subset actually produced at least once, and $L$ the positively authenticated subset still visible. Under sound production and sound surviving incidence,

$$L\subseteq H\subseteq S.$$

These are variables describing possible worlds. They need not be registers possessed by an expression. We make no inference from delay. If sound production is itself disputed, a single authenticated silent output refutes it. For a locally complete additive diagram, [28](REPORT-28.md) gives the charge test against a given table. Arbitrarily hidden invalid events cannot be ruled out by observations that ignore them.

| Comparison | Ever produced | Live receipt | Meaning |
|---|---|---|---|
| 0 | 0 | 0 | silent, whether tested or untouched |
| 1 | 0 | 0 | enabled and unexecuted |
| 1 | 1 | 0 | executed and erased |
| 1 | 1 | 1 | executed with live evidence |

One visible positive receipt forces positivity and existence. An absent receipt leaves the first three rows. Direct comparison distinguishes silence, leaving a binary defect between unexecuted and erased. Distinguishing all four statuses without any side information takes four codes, three if distinguishing the two executed rows is unnecessary. Given comparison and live presence, the remaining worst-case defect needs exactly one bit. This prices an available, truthful code. An erased fact cannot retroactively supply its own bit.

Suppose a local observation gives $L$ and prior geometric restrictions leave possible enabled sets $\mathcal F$. Grant no other constraints on the missing actions, so every $S\in\mathcal F$ with $L\subseteq S$ and every intermediate $H$ are possible. On a nonempty fibre:

* **Completion is forced** iff every compatible $S$ equals $L$. Any strict extension admits $H=L$ as a countermodel. With arbitrary erasure it also admits $H=S$.
* **The enabled relation is determined** iff the compatible $S$ form a singleton. That singleton can strictly contain $L$. See [28](REPORT-28.md) for an example with many unexecuted questions.
* With perfect retention $L=H$, every completed set certifies its own completion iff $\mathcal F$ is an antichain under inclusion. A known cardinality is sufficient. Without it, maximal members can still certify themselves. A strict inclusion is the minimal obstruction. [Lean `antichain`](silence/Reuse.lean) states the two directions. A single optional question with possible supports empty and singleton already fails. F2 elsewhere can be supplied by a fixed positive pair.

For a known full binary symplectic profile roster of size $2^r$, every nonzero anchor sees exactly $2^{r-1}$ different profiles. Distinct authenticated positives reaching that number cover its **profile** questions. Raw calls can repeat, and Lincoln's actual identity pairs are a different domain. If updates constrain erasures or make some unseen actions logically mandatory, replace the unconstrained interval by the actual reachable fibre. F15–F16 give the general boundary. A record decides the question at every later cut exactly when the reachable configurations giving each possible reading agree on that question. A deterministic reusable implementation additionally requires equal records to have equal permissions and equal successor records under the same allowed input. Reports [24](REPORT-24.md) and [26](REPORT-26.md) compute those classes for specified right actions and unmarked arms. With no survivor, the erased and unexecuted configurations of 27 can agree on every future trial.

## 2 · Exact storage when duplicate calls are possible

Fix $m$ enabled labels, all repeatable independently. Ask only “have all occurred?” at the present cut and after every suffix, including empty. An online deterministic record needs exactly $2^m$ states. Take two different seen subsets, choose $i$ present in just one, then issue every label other than $i$. The final answers differ. The subset with union update attains the bound. It is idempotent and irreversible. Preparing the call identity and writing a persistent cell are additional resources. No stored bit needs to be supplied as an oracle for completion. If repeats are prohibited and the input contract guarantees freshness, the count through $m$ suffices, but this is a different promise.

**Injective updates.** For an unbounded contract with each labelled transition injective, the minimum number of states visited through $T$ positive calls is exactly

$$\boxed{\binom{T+m}{m}}.$$

Here the contract must remain correct beyond $T$. By the previous suffix argument equal states have equal support. Consider the canonical words with the labels in increasing blocks. If two count vectors differ, cancel the common terminal blocks by injectivity, then cancel the smaller count at the last differing label. The remaining prefixes disagree in that label's support. Thus all weak compositions of totals up to $T$ are distinct. [Lean `sorted`](silence/Reuse.lean) proves this cancellation argument by list induction with the order reversed, using the support questions on reachable states. One can restrict an implementation to its forward reachable carrier. At a fixed finite alphabet take unused higher indices to act on independent formal slots, or restrict the quantifiers in the proof to the indices used. Stars and bars gives the count. Multiplicity vectors attain it, with append by adding a unit and partial undo by subtraction. Total bijections can use integer translations with the same forward image. No commutation was needed for the lower bound. The bit price is the ceiling logarithm of the displayed count.

This counts distinguishable states of the entire accessible system. It does not assign free space to an environment. Reversing a command is allowed to undo its effect on the represented word. If the question instead demands persistent knowledge that a hit **ever took place even through an exact inverse of every observable component**, one hit then its inverse versus idle proves impossibility outright. Nor can any reversible fixed finite carrier retain even one unrestricted repeated-label “ever” flag. This is a different lower bound from [20](REPORT-20.md)'s inverse challenges on a comparison channel.

## 3 · A sharper prior changes the comparison problem

A concurrent [positive-receipt result, 8b5b4bdb](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb/new/positive-receipt-certificate/README.md) establishes $D-t$ as the sharp comparison certificate size for a disclosed $2t$-dimensional vector space with **nondegenerate** unknown alternating form and arbitrary labelled pair access, $D=\binom{2t}{2}$. Its Pfaffian argument also lower-bounds the number of successful production equations here. On an affine fibre of dimension greater than $t$, the sum of the degree-$t$ Pfaffian is even, precluding a unique nonsingular solution. [28](REPORT-28.md) allowed all initial tables including degenerate ones. Both counts refer to equations with no metadata from the choice of trials.

Production has an additional access problem. In a start consisting of two disjoint symplectic planes, no positive production can mix the planes. Adding a single cross entry and its symmetric mate keeps the form nondegenerate and all observed internal answers unchanged. In block form the correction to the Schur complement vanishes since an alternating inverse has zero diagonal. Thus even the **entire** positive generation from those starts cannot identify the nonsingular law. Freely testing a mixed coefficient vector would be a different experiment.

### Complete starts and the cost of aggregating evidence

For the complete graph on $2t$ starts the nondegenerate law has all off-diagonal coefficients one. Only singleton and two-element labels are positively reachable. Two different singletons form their pair. A singleton and a pair must overlap to compare positively and give a singleton. Two pairs must meet in one endpoint and give the third edge of that triangle. Consequently the bank equations amount exactly to the observed pair entries being one.

**Such a bank determines the nondegenerate law iff the omitted edges are a matching.** If two omitted edges meet, set both to zero. In the binary Pfaffian expansion the complete graph has odd perfect-matching count, each specified edge belongs to an odd number of perfect matchings, and no matching contains both. The alternative is therefore still nonsingular. If omitted edges are disjoint, setting any nonempty $k$ of them to zero makes the count even. Inclusion-exclusion modulo two gives $2^k$ terms, all odd, including the empty remaining matching. Thus exactly $D-t$ pair labels suffice as a collection of actual calls.

**Four versus five.** For $K_4$, four successful calls suffice as a bank. Exactly four calls must produce four different pair labels forming a four-cycle. Such a collection contains no triangle. No pair-valued output in it can be consumed to make another observed pair, and there is no spare call for a singleton. Hence the four cannot all feed one descendant. Five calls suffice, shown below in order. Each plus denotes an enabled production.

$$ab=a+b,\quad ac=a+c,\quad bd=b+d,\quad bc=ab+ac,\quad cd=bd+bc.$$

The final item uses all five. The four-cycle $ab,ac,bd,cd$ already determines the table. Here “feed one descendant” means actual operand ancestry with the local evidence merge of 28. The final profile $cd$ alone would not report that ancestry.

[Native K4](silence/K4.obl) checks the five outputs against independent formal sums by four probes. [Rank-four enumeration](evidence/access.txt) independently finds the following across all 28 nondegenerate labelled starts. The disconnected row uses the proof above. The other lower bounds use the degree bound and, on the four-call boundary, all possible distinct-tag productions. Repetitions cannot meet that boundary.

| Start graph | Number | Separate bank | One descendant |
|---|---:|---:|---:|
| Two disjoint edges | 3 | impossible | impossible |
| Path | 12 | 4 | 4 |
| Triangle with pendant | 12 | 4 | 4 |
| Complete | 1 | 4 | 5 |

This comparison isolates four separate resources. A mathematical prior can remove degrees of freedom. Actual available operands decide which equations can arrive. Composition decides which equations can meet. No one of these conditions selects a command or guarantees its enactment.
