# A recipient loses the original readings

Suppose a collaborator receives an answer encoded relative to a measurement. Tomorrow they lose that measurement. Their authorization to ask the question survives. Does the handoff still work?

The [previous synthesis](../ActiveObservatory/Grand.md) kept the reader’s prior knowledge fixed. The [language proposal](../obl-reconciliation-20261220/Release.md) requires enough information to answer while limiting other disclosure. Combining them gives two ways to fail.

## Exact contract

On a finite set of preparations let R be what the reader has, Q the authorized answer, W the stored state and L the visible release. Write A → B when equal A implies equal B on all admissible rows.

    W → L          the custodian can produce the release
    (R,L) → Q      the reader can recover the answer
    (R,Q) → L      matching prior knowledge and answer give the same release

These are existing covers judgments. Include every visible signal under test. Omitting a visible header, refusal or delay weakens the claim.

Even if W depends on every study at once, the last arrow forces L to depend only on this reader's own pair (R,Q). Changing other preparations cannot change it. With independent preparations and no other inputs, every combination of local release tuples occurs. A global state must distinguish these tuples since it can emit all of them. Conversely it suffices to store their mixed-radix number. This extends the earlier product argument to a joint internal encoder with deterministic releases under this strict ceiling.

## Loss theorem

Include the constant view among possible R. The last two arrows reduce to L → Q and Q → L. They suffice for every richer prior view by ignoring it. The release and answer induce exactly the same partition. Two demands can share a release exactly when their answer partitions agree. For necessity compose the two equivalences. For sufficiency emit either answer.

Within a study count the distinct tuples of required answers on attained rows. Different tuples must remain separate in W because a reader can ask the differing question with an empty record. Conversely number the tuples and emit the requested coordinate. This proves the exact minimum for separate reader outputs. Across 62 independent banks the product is

    3,014,991,538,380,452,755,283,116,032,000
    2^101 < product < 2^102

This requires **102 fixed bits**. Twenty banks grow relative to the previous 87-bit trusted store. The minimum concerns these case tables. Archive size and physical acquisition cost have different units. The 91 previous reader groups can split after loss. Preserving those exact groups may be impossible at any width.

## Results for existing releases

|When prior readings disappear|Count|
|---|---:|
|Both requirements survive|120|
|Recovery fails alone|9|
|Disclosure limit fails alone|2|
|Both fail|44|

The two recoverable but over-informative cases occur in [study 40](return/40.obl). Its shared 0122 release distinguishes rows 0 and 1 even when the first answer agrees. It also distinguishes rows 1 and 2 when the second answer agrees. No shared output can preserve both exact answer partitions after loss. Giving each reader its own answer solves that case.

[Recheck the old labels](return.py) · [Counts and receipts](return.json) · [Compile replacements](compile.py) · [Replacement receipts](compiled.json) · [Study 40 circuit](compiled/40.obl)

The host assigns indices and chooses a branching tree. Each branch on bit x with children a and b evaluates as other(a,change(x,other(a,b))). Substituting x=0 or x=1 proves the identity. The first tree computes internal state from supplied panel bits and the previously identified missing information. Output trees receive only state bits. Target columns enter after computation for verification. The 62 compiled programs use 869 occurrences of change, with no minimal gate claim. There are 673 passed checks in this stage. Obtaining the missing information and enforcing which recipient sees which channel remain external.

## Rebuild the release groups

The canonical labels number answers in order of first appearance on each study. Equality of these columns is equivalent to equality of their partitions. Across the 175 questions, 22 studies have one distinct answer partition, 34 have two and six have three. The minimum for complete loss is therefore **108 release groups**. Rounding each output separately takes 124 bits. The two numbers count different objects. [The 377 native checks](groups.json) verify the ordered factorization relations behind the [group calculation](groups.py).

Allowing the receiver to forget just one column is a separate test. The loss programs also check both directions after each such removal. Empty-view guarantees imply these intermediate guarantees. A result with the complete prior alone need not persist after even one deletion.
