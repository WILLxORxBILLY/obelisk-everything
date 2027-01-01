# When do the working legs meet?

## I. What is forced

Join the [two-comparison decision](Edges.md) to a physical delivery question. Require exactly one use each of four specified working connections in this window, indexed demand, actor, old destination and committed output. First check these counts or impose them as an installation promise. They can be charged separately by saturating each use count at two. An elementary footprint lists the **actual** connections used on that step. A missing leg fails the count rule. For the remaining cases the four unique occurrences define a partition by simultaneous use.

For a tested pair of legs let the report bit be 0 for same occurrence and 1 for distinct occurrences. One implementation, given actual elementary footprint bits, sets this distinction if their presence indicators ever differ. This does not require comparable global timestamps. The simultaneous samples still have to be available on the actual cuts. Positions in the model are mathematical indices. The algorithm does not report undocumented physical identifiers.

Write $p$ for the six disagreement bits in order 01,02,03,12,13,23, low bit first. Let g be the two-bit discrepancy between the normalized movement readings and their required value. Study the **joint** target $[p=0\land g=0]$. All four g values and all fifteen partitions are admitted independently. A positive answer implies the intended elementary action only when the movement bank is bound to that event, the elementary law applies and there is no unobserved payload step. The product domain deliberately includes split realizations reporting the right arithmetic.

**Nine-report theorem.** For fixed binary reports affine in these eight bits, with at most one arbitrary report bit wrong after formation, exactly nine binary reports suffice and are necessary. The following realization uses each pair comparison just once and only three extra geometry reports. Transmit the nine-bit vector
$$
  y=p\ \mathbin{\mathrm{xor}}\ (75g_0)\ \mathbin{\mathrm{xor}}\ (385g_1),
$$
where multiplying a mask by its bit selects it or zero. Accept iff the received word has weight at most one. This tolerates an error on **any one** of the mixed readings.

![Wiring](receipt.svg)

Proof of sufficiency. The fifteen p masks, obtained by grouping the four positions in all possible ways, are
```text
0  7  25  30  31  42  45  47  51  52  55  59  61  62  63
```
The four translates use masks 0,75,385,458. The exact weight counts are one at zero and 11,11,13,6,7,6,4 at weights 3 through 9. Thus only the clean positive has a radius-one ball meeting the acceptance set. [split.py](split.py) derives the list, searches all mask pairs in this systematic menu and tests all 600 cases. [native.py](native.py) synthesizes every corrupted word and threshold using `other` and `change`. On inserting a new bit b, let h mean any previous one and k mean at least two. Then
$$
 h'=h+b+hb,\qquad k'=k+(h+k)b
$$
over the binary field. This bills 16 `change` nodes for this simple nine-input threshold implementation, plus the supplied comparisons and free affine mixing. No claim of minimum Boolean gates is needed for the report lower bound.

Proof of necessity. The partitions into at most two groups give all cuts of the complete four-vertex graph. Assign binary vertex labels and take pairwise XOR. The image has dimension three since only a common flip is lost. Including the two independent discrepancy bits gives a five-dimensional subspace **inside** the admitted inputs. Subtract the constant of any affine sensor bank. Every nonzero word of this subspace must have image weight at least three. Otherwise two competing radius-one errors could present the same received vector on success and failure. By linearity this holds for all differences in that subspace, even though we only asked for one Boolean answer. Hence $32(n+1)\le 2^n$, excluding every $n<9$. This is the usual binary sphere packing argument. [Contact.lean](Contact.lean) checks its final arithmetic.

**Separated bill.** In a menu testing physical pairs individually, the selected graph must be connected to detect all splits. Otherwise its components can execute separately. Conversely equalities on a spanning tree force a joint event by transitivity. This gives three reports and exactly 16 optimal trees in the fault-free four-leg case. With one report fault the minimum cut must be at least three, requiring six reports by the singleton bounds and attained by all six pairs. Two independent discrepancy bits separately need five affine reports to detect zero under one error. The three nonzero words must have weight at least three, so their weight sum is at least nine and each column contributes at most two. Repeating both inputs twice and their XOR once attains five. Mixing therefore saves **two reports, 11 to 9**, with the same one-fault promise. Without faults, five linear reports suffice by a tree and the two bits and are necessary by the five-dimensional restriction. Neither figure counts the four once-only checks.

## II. What is supplied

* The probes observe joint use on real elementary boundaries, as in Origin 71–73. A program that simply evaluates the six predicates on supplied labels does not acquire this data. Reads of individual counts or endpoint values cannot replace them. Step splitting into {0} and {1,2,3} has the same four counts as {0,1,2,3}. A cut performed for the entire run cannot in general answer a within-step question.
* The error acts after forming the independent reports. Losing one primary sensor shared by many columns is not covered. The report code is neither correction of all role signs nor correction of the full partition. If two bits may be changed, p=7 and g=0 can arrive as 4 and pass.
* A sign-injective product on actual occupied inputs, exclusivity between windows and protection through release are separate. Neither report encoding nor rank creates those inputs. Any rival equal-signed wire that goes around an unmeasured required link gives the same computations. The always-detached realization has no discriminating value probe. The impossibility extends to any finite adaptive query sequence by [14's hidden-step lemma](../14/ForkIndex.lean). A last unobserved negation after the acknowledged sign read is also outside the experiment.

## III. Minimum repair after composition

The actual Swift Core call on the 241 ordered footprints of length zero through two receives individual counts, the exact-joint question, and six co-use probes. Its first completed conflict is rows 15 and 29, the full footprint versus masks 1 then 14. It returns minimum 3 with 16 optima. The tree proof extends the result to arbitrary lengths when counts are known. Here co-use and agreement on both indicator streams coincide after passing all four counts. For the fixed demand the residual classes are empty, exactly one joint, and other. Composition has empty as identity, other as absorbing, and two joints become other. Observation of success alone merges empty with other. Appending a joint separates them. Core computes exactly three stable classes with both argument contexts and replays the compiled product on all nine input pairs. This recovers the Origin 72 quotient.

The E refusal has no motion signal. When the domain is omitted, once and repeated, all current payload probes and their repeated stationary continuations retain one class. The exact-once query is mixed. Both started and repeated bits suffice in that fixed tap menu, and the saturated three-state monitor is necessary for compositional testing. This is a retrospective monitor, not a reversible actuator. A preventative pending/discharged interlock instead costs a binary distinction under the working-edge premise. A signal from a detached side operation cannot prove E occurred.

For the isolated triple [checkcore.py](checkcore.py) starts at the actual grade pattern and closes all six offered directed positive moves including denials. The joint target keeps the count of A→X capped at two and whether the first mutation of A or X was absent, that hit, or another write. Core runs on both the Gram observation and the augmented answer. The following are reachable case counts, stable Gram classes and stable classes when the answer must remain available. Holding means no incoming writes to the marked slot.

| Holds | Cases | Gram only | Gram with answer |
|---|---:|---:|---:|
| none |123|4|23|
| A |43|4|23|
| J |31|4|16|
| A and J |6|3|6|

Every Gram-only future still has a conflicting pair for this stronger query. Thus even after forcing the entry transfer, arbitrary past multiplicity cannot be read back. The classes are for a three-role grade process with this demand, not the 231 route states.

## IV. Next irreducible reduction

Given a splicable family of routes, condition the test on the intermediate state needed to preserve correlations. A designated connection is necessary exactly when it is in every feasible delivery route, equivalently when deleting it alone removes every such route. A copied store downstream of the last tested connection may still stand in. No linear code, physical label convention or compiled program forbids this by arithmetic. The remaining problem is to realize the **measurement or enforcement of the cut itself**. If all that is supplied is an extensional evaluator, a faithful and a detached implementation agree on its entire observation alphabet, so the minimum repair in that alphabet is infeasible.
