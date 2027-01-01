# 26 · Lean certificates and unrestricted-quota counts

[Counting reductions](COUNT.md) · [Kernel receipts](axioms.txt) · [Replay](checks.log) · [Inputs](../pins/PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md) · [Two-sided test](../pins/TWO-SIDED-FRAGMENT-REDUCTION-20270101.md)

Run from this directory with Lean 4.36.0 and Python 3. The script invokes Lean on eight modules in fresh temporary storage. It checks 54 named theorem dependencies and two independent arithmetic replays. The driver adapts the prior Blueprint 25 audit. The proofs use the Lean standard library, with only `propext`, `Classical.choice` and `Quot.sound` permitted as dependencies. No extra axioms, incomplete proofs or native decision procedure are allowed. Python arithmetic is checked separately.

~~~sh
python3 -B replay.py | diff - checks.log
python3 -B delta.py | diff - delta.log
python3 -B hole.py | diff - hole.log
~~~

## 1 · What is forced

[Fragments](Fragments.lean) proves the all-size characterization `Fragment26.exactKey`. A law declares the exact quota of each occurrence label, a target per label, an internal displacement caused by each earlier actor and an oriented pair sign. The guard register combines a Boolean under XOR with an integer under addition. Thus, to test actor $i$, the bit target can be its desired guard XOR initial comparison. Set the bit displacement from $j$ to $B(j,i)$ when $j$ is paid and zero for a stationary letter. Integer displacements count previous paid letters for each scheduled marker, and are zero at ordinary paid tests. The marker target is its required cut. Exact position tests, affine binary guards and arbitrary exact multiplicities fit together, even without complete cross-hit.

Every occurrence contributes an internal required displacement at its label. On a productive block these demands must agree within the label, because the common left displacement cancels. `merge` unions the demands of the left block with the right demands translated by the left displacement. `chain` proves validity of that composition. For two productive blocks, substitution in every left and right context holds exactly when all of the following agree.

* The histogram, including every required stationary occurrence.
* The internal demands at used labels.
* The intrinsic signed bit.

For necessity, select one completing context for the first block. Substitution gives the same completing context for the other. Subtract its two histograms from the common quota, cancel the same incoming displacement, and cancel the external crossing terms. For sufficiency, those three equalities preserve every context. All impossible fragments share one denial. This reduces a pairwise domain test for productive exact-guard programs to equality of the normalized demands. It still requires nonemptiness certification. The theorem does not assert polynomial nonemptiness for every interaction matrix.

[Crossing](Crossing.lean) proves the signed product law and invariance of each external cross term under a permutation inside the block. [Relabel](Relabel.lean) proves that changing the orientation on unordered pairs corrects the sign by the XOR of products of the two count parities. Under a declared bijective transport, this gives an exact swap or preservation of the two count columns. It also proves balance from a sign-reversing permutation of a finite history family.

[Streams](Streams.lean) strips the quota-two assumption under complete cross-hit. In paid-time parity coordinates, actor $j$ next requests phase $(1-P_j)\oplus(c_j\bmod 2)$. One payment toggles its own requested phase and the common phase. A remaining stream of $r+1$ hits is encoded by $r$. The two lists collect active streams requesting the present phase and the opposite phase. Each occurrence of a list element is a distinct stream, and the selection rule lets any position pay. Let $a,b$ count the odd lengths in the respective lists. Exact feasibility requires $a-b$ equal to the parity of total remaining work and a nonempty current list unless finished. Every payment preserves the balance equation. If any actor waits for the opposite phase, paying any presently enabled stream keeps the next list nonempty. Otherwise pay a stream of length at least two, unless one last singleton suffices. Two singletons cannot exhaust the current options with no opposite stream under balance. The well-founded proof descends by exactly one payment.

[Triple](Triple.lean), [Imbalance](Imbalance.lean) and [Hole](Hole.lean) derive three-letter signed cancellation, its exact all-size finite-sum recurrence, and an unsigned one-hole transfer directly from the comparison rule. [COUNT.md](COUNT.md) gives the resulting coefficient algorithms, bit costs, applicability and falsifying examples. The formalization proves the algebraic transfer and signed recurrence. The power-series extraction, operation counts and implementation are mathematical derivations and independent checks outside the kernel.

## 2 · What is supplied

The law, initial grades, actor costs, quotas, cut requirements, sign orientation and signed output contract are fixed before the theorem. A quota-free service can merge repeated full cycles. A disjunction of possible guard observations need not determine one displacement. A selectively enabled stationary marker inside a paid sequence can invalidate the unfiltered cancellation identity. [Negative checks](delta.log) show the latter failure and failure on a missing edge. The legal execution host and any authority to issue calls are external to these logical reductions.

## 3 · Minimum information

[Bound](Bound.lean) proves `Bound26.boxes`. In a complete all-positive family with quotas $2m_i$, use any selection from $0,\ldots,m_i$ adjacent pairs per actor and pay the rest in the suffix. All these prefixes return to the initial comparison profile. The full product of coordinate boxes injects into any sound code. Thus explicit representation requires at least $\prod_i(m_i+1)$ distinct entries, and arbitrary fixed-width encoding needs at least $\lceil\sum_i\log_2(m_i+1)\rceil$ bits even at one comparison profile. This grows as $2^n$ entries already for quota two. On this no-marker class the normalized histogram, one bit per used actor and one signed bit meet the bit bound in order for positive $m_i$. The exact productive histogram excludes any shorter paid equivalent representative.

## 4 · Remaining reduction

The structural key theorem leaves discovery of a live context as a separate requirement. The complete interaction proof tests arbitrary remaining quotas. The signed difference is available beyond the cases where both unsigned totals have an efficient construction here. A general output-sensitive total count for unbounded quotas with unrestricted initial masks would extend the one-hole calculation. A compact test for a context does not provide a physical issuer or an occupied reference.
