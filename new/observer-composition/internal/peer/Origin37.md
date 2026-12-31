# 37 · Two infinite runs with identical receipts

[Closure](REPORT-35.md) · [Local service](REPORT-36.md) · [Lean](enact/Erasure.lean) · [Run generator](enact/twins.py) · [Native experiment](enact/Echo.obl)

**Even the entire time-ordered sequence of positive profile receipts can agree on a complete run and a run missing one specific ordered encounter.** Each call in both runs makes a new term. Every profile population and every carried comparison computed from that input stream agrees at every cut. This concerns receipts of *meanings*. If the receipt contains the actual operand identities the two runs separate at the third call.

## 1 · The first possible collision

Start with distinct items numbered 0 and 1, of profiles 1 and 2 in the active plane. The new output of call $i$ has number $i+1$ for $i=1,2,\ldots$. The numbers name occurrences for the proof. Nothing in the comparison table assigns those numbers.

| Call | Served run, parent numbers | Omitting run, parent numbers | Ordered profile receipt |
|---|---|---|---|
| 1 | 1, 0 | 1, 0 | $2,1\to3$ |
| 2 | 1, 2 | 1, 2 | $2,3\to1$ |
| 3 | **0, 1** | **3, 1** | $1,2\to3$ |

After two calls the original 0 and the generated 3 have the same meaning. Thus the third call can differ. It cannot differ earlier under the identical ordered profile test from these two starts, since before either of the first two calls each live profile has only one representative. The omitted pair is $(0,1)$, always positive. In an ordered-identity model, the first call did not discharge it.

## 2 · Continue the collision forever

Use retained construction identities, and use each ordered pair at most once. Give all directed pairs an enumeration by the larger birth index, breaking ties in any fixed order. Every pair has finitely many predecessors.

* **Omitting run.** After the table, always take the earliest unused positive pair other than $(0,1)$. There is always one. A new child hits both makers, adding four fresh ordered edges while one is used. Every positive pair that appears here except the forbidden one fires at a finite stage. The order has only finitely many earlier pairs. Descendants requiring the missing child as an operand never become enabled. They are outside this count.
* **Served run.** Read just the two input profiles of the next omitting call. Use the earliest unused ordered pair with those profiles. Both runs have the same number of available pairs of each ordered positive type $(p,q)$, namely $n_p n_q$ minus earlier uses of that type, **before** removing the forbidden pair from consideration. Here $n_p$ counts present items of meaning $p$. This proves feasibility inductively, with matching new output and matching population.

Every one of the six ordered types occurs infinitely often in the omitting run. To see this directly, use start 1 (meaning 2) repeatedly as first maker with the previous output, beginning at start 0. No such call is forbidden. The distinct terms alternate between meanings 3 and 1. Taking start 0 with infinitely many of those 3s supplies infinitely many 2s. All ordered cross-type pairs except the one forbidden pair eventually occur. Thus in the served run every positive identity pair eventually reaches the head of its own type. No probabilities or convergence assumption are used.

If an **unordered** counterexample is wanted, install one extra copy of profile 1 and forbid both orders between the original 1 and 2. Use the copy with 2 to start the infinite ladder. The same proof supplies all three populations and all six types. Starting from only two items forbidding both orders would preclude the first act. Three initial items are therefore minimal for this stronger omission under uninterrupted positive activity.

These constructions exhibit possible streams. The use of ordered indices in their existence proofs does not give the bare system a queue. [Exact checks](evidence/traffic.txt) align 4,096 successive calls. [Echo.obl](enact/Echo.obl) evaluates two 96-call profile programs and compares all first makers, outputs and moved references on six probes. The interpreter operates on profiles. Identity use and fairness are proved separately. [Twenty negative controls](evidence/echo-native.txt) independently contradict its judgments.

## 3 · Why neither lift supplies a firing law

The tags of [31](REPORT-31.md) obey $\hat x+\hat y=\widehat{x+y}$ on a positive pair. Hence every lifted receipt in the two runs agrees, even though their ancestry differs. If a reference is transported on both runs by the same function of the encountered profiles, its entire trajectory agrees, including the physical reference coordinate. Any deterministic update driven solely by this same stream agrees by induction, regardless of memory size. [Lean `blind`](enact/Erasure.lean) states the induction. This is the algorithm’s fibre test applied to **a whole infinite observation**, so even a perfect profile log would fail.

There is a more general obstruction that also covers a device that can tell the runs apart. Suppose there is a projection from extended states to base states. From every reachable extended state let **each** legal base transition have at least one extended realization from that state, projecting to the required successor and preserving the event label. Then every infinite base path lifts by successive choice. Encode labels in the base successor if necessary. [Lean `liftPath`](enact/Erasure.lean) proves the underlying statement. An unfair path remains possible. This uses stepwise lifting, stronger than just covering every finite prefix when infinite continuation might be restricted.

Therefore a device enforcing universal progress must change at least one contract. It can remove some continuations, impose a condition on which infinite paths count as runs, or change what discharges an obligation. No increase in passive storage alone suffices. The lifted charge can sharpen a seed bound, and transport can keep a previously written bit intact. Both allow every originally permitted turn in their transport role.

### Completion by inclusion is different from the passage of time

From an active finite start let a configuration be a set of actually included finite terms containing the starts and each included term’s ancestry, using only sound positive constructors. The full set of constructible terms is the unique inclusion-maximal configuration. Indeed a missing enabled child can simply be adjoined, and if any constructible term is missing, one of least depth is such a child. The same reasoning gives the least closure of the finite-premise implications in [35](REPORT-35.md). This is a precise order-free sense of completion. Taking the actual world to be inclusion-maximal is **itself** an assumption about what is realized.

An infinite sequence can be maximal as a sequence under prefix extension while its union is still missing an enabled child. Our omitting run is such a sequence. Every finite legal prefix extends both ways. To obtain a full extension enumerate all enabled pairs fairly. To obtain a deficient one choose any still missing enabled pair and enumerate the rest, avoiding that one forever. A finite active term stock always has at least two pending orders involving a largest active term and a positive neighbor. Newly produced terms ensure continued supply. Thus **no sound yes/no verdict on eventual completeness is available at any finite prefix** of the unrestricted system, even with full identity history. [Lean `undecided`](enact/Erasure.lean) verifies the decision implication. This does not forbid checking a particular receipt already in hand.

### Repeating the same pair and exact inverse erasure

These are separate failures.

1. With construction equality and repeated acts, issue $(0,1)$ exactly $j$ times. Every $j>0$ leaves the same set of terms, the same distinct pair support and the same receipt value. This cannot certify the number of firings. Exact multiplicity through $T$ needs $T+1$ distinguishable whole-system states including idle. A bounded counter attains this on the forward promise. A record of distinct terms can still certify **one** occurrence when provenance is trusted.
2. With a reversible recipient rather than an append-only term stock, a single active plane suffices. Under actor 1, $2\to3\to2$. The actor and every jointly transported reference return as well. If every accessible coordinate is actually undone, idle and this two-step experiment have identical continuations. The first positive turn changed the recipient, so two effective turns are minimal for such a return. No decoder of that final state can answer “did it ever fire?”. [Lean `erased` and `repeats`](enact/Erasure.lean) prove the collision and the involution. [Erasure.obl](enact/Erasure.obl) checks repeated production, opposite order, exchange, writing, paired transport and exact undo. Restoring the entire observer requires undoing any additional counters too.
3. To preserve a particular past fact under a specified family of future updates, the reachable observations from its two answers must be disjoint at every required cut, as in [29](REPORT-29.md). A protected bit suffices for one Boolean fact if the allowed operations leave it readable. The fact cannot survive an exact inverse on **all** distinguishing coordinates. For the independent, repeatable, fixed-roster completion question [30](REPORT-30.md) already proves the stronger storage bounds. Those bounds address a different demand from enforcing an eventual act.

The local rules in 35 and 36 identify precisely what has to hold on actual relations and streams. One can stipulate persistent responses without privileging an actor or ordering concurrent work. Their implementation would have to establish that responses really occur. Pair-local **permission**, accessible complementary targets, and an observation carried reversibly across the common boundary leave this step open.
