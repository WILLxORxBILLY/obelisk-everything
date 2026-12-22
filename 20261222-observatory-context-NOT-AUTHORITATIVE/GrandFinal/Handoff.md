# One record, three exact lengths

The original joint-record question asks how many distinctions have to survive. The disclosure work asks which ones another expression may see. The recovery plan asks what happens if that expression later loses its notebook. When a message remains in the history, these questions have to be solved together.

**Result of this pass.** For the 62 independent finite study banks, with 175 individual answer obligations, one trusted binary record can be read at lengths **98, 100 and 102**. The first length works while each recipient has their declared prior readings. The second tolerates the loss of any one named prior column per demand. The last works even after complete loss. Each length is minimum under the following contract. Passing from one length to the next requires only two more bits. The previously read bits do not change.

[Encoder and decoder](prefix.py) · [Count certificate](prefix.json) · [Compiled encoder](native/Progressive.obl) · [Native receipt](pack.json) · [Independent review of the endpoint costs](ProofReview.md)

## What is promised

1. A bank has a finite set of admissible rows. Different banks vary independently. Their joint source need not be uniformly distributed. We require zero error on every row.
2. The trusted encoder initially has the complete answer tuple $Q=(Q_i)_i$. Acquiring its components has its own cost. The encoder may retain an internal prefix and put the remaining bits in a separately recoverable place. If all 102 bits are kept from the start, the whole system has paid for 102 bits.
3. At each public stage the custodian emits one deterministic message to each recipient from the prefix available then. The recipient knows which column was lost. The same stage message must serve every allowed loss pattern. Each must recover their own answer using the message and remaining readings.
4. The messages already delivered persist. At complete loss, equal individual answers must give equal visible histories for that recipient. We measure messages, with a fixed public schedule. Internal indices stay private. A coalition, a visible state-dependent delay or an observer who retains a private copy of the prior would require a new observation model.

This is an exact finite factorization requirement. It makes no statistical assumption. The historical 87-bit minimum allowed earlier releases to depend on information still available to the recipient. The new initial requirement is stronger.

## Why a later correction cannot erase an earlier disclosure

Let $H_{i,s}$ be everything the recipient has been shown through stage $s$. Write $A\to B$ for equality of A implying equality of B on all rows. Stage s requires

$$ (R_{i,s},H_{i,s})\to Q_i. $$

Complete loss also requires $Q_i\to H_{i,2}$. Projection immediately gives $Q_i\to H_{i,s}$ for every earlier stage. Conversely, if every component depends only on the individual answer, their tuple does too. The full history therefore imposes a constraint **before the first release**.

In study 1 let the two independent bits be compatibility and occurrence. The XOR of the two is an economical shared label while each recipient knows the other bit. A recipient entitled to occurrence can receive two different XOR values for the same occurrence. Once their side information is lost the XOR remains visible. Sending occurrence afterward repairs recovery and leaves the extra distinction in the history. [Original rows](../Grand150/return/1.obl) · [New circuit](native/1.obl)

The earlier releases fail the final ceiling on 46 of 175 recipient views across 31 banks. Of those 46, two still recover correctly and 44 fail both tests. There are 34 offending group columns when counted once per bank. This describes a changed contract. The earlier implementation was tested under its original assumptions.

## Why 102 minus 87 is the wrong repair cost

For an unchanged legacy record W, one additional fixed field must distinguish the different complete answers inside each W class. Its minimum alphabet is

$$ K=\max_w |\{Q(x):W(x)=w\}|. $$

The lower bound is pigeonhole. For sufficiency number answers separately inside each class and reuse those indices in other classes. On independent banks we can choose every maximizing class at once, so the maxima multiply. The calculation gives **1,698,693,120 symbols**, requiring 31 extra bits. Twenty-seven banks need some addition. Seven of these had unchanged static minimum size even though the old partition loses a required distinction.

|Operation|Minimum fixed bits|What is retained|
|---|---:|---|
|Original service|87|Legacy W|
|Keep the old field unchanged and append an auxiliary|118|87 old plus 31 new|
|Recode the attained pairs together|107|Both W and Q|
|Recode only the complete answers|102|Q|
|Plan before the first message under the persistent ceiling|98 → 100 → 102|An extendible private prefix and recipient-specific outputs|

The middle two rows count distinct attained pairs and distinct answers, respectively. The first two migration methods repair information for the custodian. Neither can retract a message already delivered. No patch is computable from W alone when one W class still contains different answers. The original witness or another source must be available.

## Exact lower bounds at each stage

For one recipient draw a graph on its **attained answers**. Join unequal answers whenever two rows giving those answers can have identical remaining readings under the same allowed loss. A message depending only on that answer is admissible exactly when it is a proper coloring. An edge with the same color would make recovery impossible. Conversely, on each remaining reading the color identifies a unique answer.

For several recipients count the **attained tuples of colors**. Every trusted state must determine this tuple. Storing the tuple suffices. We minimize the joint count, since optimizing each coordinate separately may miss correlations.

The first implementation enumerates partitions of the joint answers. For a proposed state S, take the equivalence generated by equal S or equal individual answer. Every permissible release must be constant on these components. Using a separate label per component preserves every legal distinction. Reject the candidate exactly when this coarsening merges a conflict edge. A partial assignment can be pruned at its first such failure, since further mergers can only enlarge its components. An independent search enumerated individual answer colorings for the initial stage. [State search](migrate.py) · [Separate answer search](proof_review_check.py) · [All loss masks](prefix.py)

Every individual message must depend only on its own answer. Thus the output tuple of a bank cannot encode another bank's variation. Every combination of local output tuples occurs by independence. Their minimum counts multiply, even for a pooled trusted encoder.

|Remaining readings|Minimum attained tuples of releases|Bits|
|---|---:|---:|
|All|180,899,492,302,827,165,316,986,961,920|98|
|Any one named column can be lost|1,205,996,615,352,181,102,113,246,412,800|100|
|Any two can be lost|3,014,991,538,380,452,755,283,116,032,000|102|
|None|3,014,991,538,380,452,755,283,116,032,000|102|

Two erasures already exhaust the increase in optimum storage here. In the [separate audit of old labels](../obl-final-20261220/radius.json), 121 old demands still work at two erasures. Bank 62 loses one more at the third erasure. This conclusion is specific to these rows. The lower bounds apply even when all earlier messages are reused, because the current trusted prefix contains all previous prefixes, hence determines their message history.

## General packing theorem

Fix nested required output partitions at successive stages. If individual stage outputs are not nested, use their cumulative tuples. Require an additional $b_s$ bits between stages s and s+1. For each final class set $c=1$. Work backward, assigning to each class C at stage s

$$ c_s(C)=\left\lceil\frac{\sum_{D\text{ child of }C}c_{s+1}(D)}{2^{b_s}}\right\rceil. $$

A code exists with a first field of h bits exactly when the sum over first classes is at most $2^h$.

**Proof.** One prefix cannot represent two different required classes. Each has at most $2^{b_s}$ distinct extensions. Counting the required child prefixes gives the lower bound independently within each parent. For attainment arrange the required child prefixes in groups of at most that size, assign one parent prefix per group and use its new bits as the within-group index. Child subtrees can be relabeled together because the only restriction is their shared prefix. Repeat back to the root. This is exact for fixed nested requirements. If output partitions are also design variables, their compatibility must still be optimized.

## Attaining all three minima at once

Only banks **7, 10, 55, 56 and 62** require a changing partition in the selected construction. The other 57 contribute a constant mixed-radix factor of 502,498,589,730,075,459,213,852,672. The five active banks have 360 early tuples, 2,400 middle tuples and 6,000 final tuples.

In bank 7 the six side columns form a one-hot reading. Removing a named coordinate preserves the reading because the missing one is forced by the rest. Two erased coordinates can hide which of them was active. Any two distinct one-hot readings can be made equal by erasing those positions. Thus any two different answers conflict at that stage. The initial safe two-color partition of the five joint answers has class sizes three and two. The two final bits can resolve either. [Bank 7](native/7.obl) · [Original FUSION BOUNDARY history](../Grand150/notes/16.md)

|Middle children per early tuple|Early tuples|Private first indices needed with two more bits|
|---:|---:|---:|
|2|32|32|
|4|136|136|
|8|160|320|
|16|32|128|
|Total|360|616|

Each middle tuple has at most three final children. Assign one middle prefix per middle tuple. Apply the recurrence again to obtain 616 first indices. Multiply by the other 57 banks to obtain **309,539,131,273,726,482,875,733,245,952**. This fits below $2^{98}$. The first two extra bits select a middle child and the final two select the full answer. All three lower bounds are attained.

There is a subtle price to insisting on the smallest possible count of initial symbols. That count leaves a worst class of 48 joint answers, hence a six-bit auxiliary. The 98-bit field has room to subdivide classes privately. A two-stage subdivision requires fewer first indices than this three-stage layout. Both fit in 98 bits. The extra internal subdivisions must stay invisible to the recipients.

## What ran

The [five-bank check](native/Pages.obl) verifies the prefix implications on all 6,000 active combinations. The host encoder and decoder checked 36,000 stage returns covering those combinations at both extremal values of the other-bank index. The product argument handles intermediate indices. The 62 individual programs compute legacy repair and recipient outputs, verify every named single-column loss, and test complete visible histories. [All local receipts](receipts.json)

The [102-output circuit](native/Progressive.obl) computes the private record from supplied joint answer IDs using only existing expressions. The lowest four output bits are the two suffixes. Output 101 through output 4 form the first field. A shared decision tree computes the five active digits. A binary carry circuit appends the remaining mixed-radix contributions. The encoder matched the reference on 65 joint tuples including the two extrema. This is a sampled implementation check. The finite counting proof and the exhaustive active-table check carry different evidence. The reference decoder, search, grouping and custody remain host-side. [Compiler](pack.py) · [Receipt](pack.json)
