# Can a boundary regenerate its own exclusions?

**Yes. A distinction can be available to comparison while being excluded from a particular productive role.** Requiring the exclusion decision itself to be internally distinguishable and recoverable does not force universal participation. The finite counterexample below recovers both the decision and the four elements that implement it.

[Previous model](../agreement/Result.md) · [Complete census](census.txt) · [Recovery and counterexamples](study.txt) · [Unannounced losses](blind.txt) · [Native receipts](native.log) · [Replay](replay.sh)

## Scope

Use precisely the earlier seven-position minimum, its fixed 14 signed results, at most one signed lift per active parent class, and the variant allowing a subset of confirmed agreements to direct returns. The same binary encoding is used only for reproducibility. For labels $x=(u,v)$, $W_x W_y=(-1)^{v_x\cdot u_y}W_{x+y}$, with binary addition. Write $B(x,y)$ for disagreement between the two orders, and $q(x)=u\cdot v$. Parents have $q=1$. A label number means $u+8v$ with each block encoded as an integer.

For a population $P$, $H(P)$ consists of the nonidentity positive-square labels with at least two distinct unordered parent-pair products and unanimous sign. Let $A$ denote the confirmed outputs used to return parents. Require

$$ A\subseteq H(P), \qquad P_{\rm labels}=D(A)=\{x+y:x,y\in A, B(x,y)=1\}. $$

The right side determines classes. It cannot by itself choose a sign. We check actual signed regeneration separately. The binary encoding, multiplication and comparison operations, and the structural rule below are common to the cases. They are not generated from an empty state.

[Exhaustive code](census.cpp) repeats the earlier search with every solution printed. The 14 compulsory parents already contradict 14 of the 35 positive labels. Enumerate all subsets of the remaining 21 as possible $A$, compute $D(A)$, retain those covering the compulsory parents, and enumerate every possible sign on the additional parents. Recompute $H$ and require $A\subseteq H$. The 29 solutions consist of the full population and 28 selective ones. Every noncompulsory sign in the survivors is positive in these coordinates. All counts below are relative to this model.

## The counterexample

In one 24-parent solution, $36,52,58,63$ are missing from the original 28 possible parent labels. There are 16 confirmed outputs. $4$ and $56$ have six unanimous routes apiece. The 14 active outputs are

$$ A=\{1,2,3,5,6,7,8,16,17,24,32,40,45,48\}. $$

Checking the 36 disagreeing pairs of active outputs gives exactly the 24 parents. Reintroducing the two inactive values would create the four missing classes. In particular 4 with 32 or 48 gives 36 or 52, and 56 with 2 or 7 gives 58 or 63.

### Constructing the decision from the same products

Here is a single uniform rule for the example and its six rotations. For each present parent $p$, count the unordered **other** parent pairs whose product has class $p$. Use as references the ones with exactly three such productions. Call the set $R(P)$. If it is nonempty, a confirmed output is active precisely when it disagrees in order with at least one reference. When it is empty take every confirmed output. The empty case allows the full solution as well. In particular there is no table of excluded names. The choice of this rule, including the count three, is a construction to disprove necessity, not a deduction that this is the unique rule.

There is also a description using only the exchange responses across the entire population. Suppress a confirmed output if its two response classes have equal cardinality. For this example 4 and 56 alone split the parents 12 to 12. All active outputs split them unequally. This second test agrees with the reference rule on the eight surviving populations. No equivalence away from them is assumed.

The references turn out to be $13,19,22,29$. Each reference and candidate give an actual sign in the generated group, since $P_pH_xP_p^{-1}H_x^{-1}=(-1)^{B(p,x)}I$. The decision has two independent descriptions

$$ x\in H\setminus A\quad\Longleftrightarrow\quad B(13,x)=B(22,x)=0
\quad\Longleftrightarrow\quad B(19,x)=B(29,x)=0,\qquad x\in H. $$

Each pair alone distinguishes the excluded values as a class. The complete comparison profiles also separate all sixteen values individually. No single binary exchange probe, even with any of the 64 product classes and an arbitrary one-bit decoder, can mark the class. [The native finite compiler](decision.json) gives minimum two and four optimal pairs within $R$. This lower bound concerns individual exchange measurements, not arbitrary aggregate tests.

Even the two reference pairs can be realized with disjoint supporting parents. Reading the products in the written orders gives

| Reference | Product from other parents | Two intermediate active outputs |
|---|---|---|
| 13 | $(18\,23)(38\,46)$ | 5, 8 |
| 22 | $(9\,15)(44\,60)$ | 6, 16 |
| 19 | $(11\,26)(37\,39)$ | 17, 2 |
| 29 | $(25\,41)(30\,51)$ | 48, 45 |

Numbers inside products denote signed parent lifts. These sixteen supports are all different. Changing the outer order reverses the reference sign but leaves its exchange response unchanged. The signed values in the table were verified by the [native operator](independent0.json).

### Erasing the references and all decisions

Delete the entire decision record, all stored outputs, and the four references together. Call the remaining 20 parents $Q$. Compute all pair reports afresh. For this calculation a pair label is demonstrably ambiguous only if its surviving reports contain **both** signs. Silence never counts as a disagreement.

Consider every triple of distinct mutually commuting parents for which each of the three pair labels is demonstrably ambiguous. Multiply the three signed parents. The complete set of new products outside $Q$ consists of exactly

$$
\begin{aligned}
P_{18}P_{44}P_{51}&=P_{13}, & P_{15}P_{37}P_{57}&=P_{19},\\
P_{26}P_{53}P_{57}&=P_{22}, & P_{23}P_{38}P_{44}&=P_{29}.
\end{aligned}
$$

No omitted slot names are needed to identify these products. This time the factors commute, so there is no choice of ordering. Recompute the reference set from the restored parents and the two exclusions follow again. The disjoint support table and the order-independent recovery are separate constructions.

### Closing the signs and handling unknown losses

Write $T(Q)$ for the signed triple proposals above. On each of the seven selective solutions retained by the rule and on the full solution, every present parent has a signed return in $T(P)$ with that parent excluded as an input. All such returns agree with the present lift. The representative has 68 triple routes in total, including routes to four classes outside $P$. Thus the exact signed update uses $T(P)$ restricted to the labels in $D(A)$. Proposals and participation are different relations. Repetition at a fixed point preserves all signs. This is an algebraic closure with reusable data, not a physical time evolution.

For a single algorithm without a supplied loss count, form every subset of the new unambiguous proposals from the survivors. Adjoin each subset provisionally. Test exact return of the population by the reference rule and require every present signed parent to have a correct triple return with no opposing return. Keep the intersection of the passing populations. This last choice means retaining only what all admissible extensions agree on. It is a specified inference rule. The code checks that the intersection itself passes in every case tested.

| Test across the eight populations | Cases | Original recovered |
|---|---:|---:|
| All derived records cleared, parents intact | 8 | 8 |
| Any one parent also erased | 196 | 196 |
| Four references erased together in each selective population | 7 | 7 |

Of 211 cases, 77 admit two extensions, the original 24 and the full 28. This is why bare existence of an extension cannot identify the original in general. These are finite guarantees for these losses only. The [check](blind.py) uses no loss count, identities of missing parents or stored mask in proposing and comparing extensions. All candidate lifts computed in this coordinate representative are positive, which is explicitly checked. Recalibrating every parent by $(-1)^{c+L(x)}$ with $L$ linear preserves the comparisons and transports every odd return to the corresponding signed result.

## Two ways to strengthen the requirement

**Keeping a distinction out of the active set is weaker than denying its reliability.** Suppose the boundary uses a shortcut and treats every label outside $A$ as ambiguous. For the example it then admits both

$$P_{29}P_{38}P_{50}=P_9,\qquad P_{13}P_{18}P_{22}=-P_9.$$

The second route uses $18+22=4$, which is confirmed by six products. Across all 28 selective rivals the shortcut gives opposing signs for 12 or 16 present targets. Even misclassifying one suppressed agreement is sufficient for a conflict in each tested case. This does not preclude abstention. A system can simply require positive evidence of disagreement, as the counterexample does.

**Immediate redundancy after a loss forces the full solution within the census.** Require each active confirmation to retain two independent agreeing routes after deletion of any one parent, before repairing the lost parent. For a fixed label, distinct pairs are disjoint by cancellation. A loss removes at most one route. Three routes therefore suffice, and two fail on deletion of a member of one route. Every selective rival has an active output with exactly two routes. For example 17 has only $(11,26)$ and $(15,30)$. The full solution has six routes at every active output. This gives a sharp distinction between eventual repair and preservation of independent confirmation throughout a loss. The latter is an additional premise.

## Logical conclusion and verification

A requirement that a decision be recoverable from the present comparisons says that equal retained records must give equal decisions. It does not require a constant decision. Here the recovered sign profiles are a nonconstant witness. An excluded output continues to exist as a distinction in the comparison record. Claiming it has vanished from every physical and informational role while still using it for a decision would contradict the meaning of erasure.

The conclusion is limited to the stated distinction between availability and participation. The algorithm regenerates the discriminating data. It does not derive the rule of inference, or a physical implementation of that rule, from no premises.

[Lean 4.36.0](Probe.lean) checks the general recovery, collision and redundancy lemmas. [Obelisk Core](native.log) checks the minimum probes, exact comparison records, 154 pair reports, 68 triple proposals, independent reference products, 72 ordered return products, 64 comparison signs, and balances on the worked example. The finite classifications and loss tests are executable checks outside the guarded registry. Run [replay.sh](replay.sh) with the sibling studies and local tools. [Replay results](replay.txt).
