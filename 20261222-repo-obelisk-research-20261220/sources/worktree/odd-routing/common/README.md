# Which distinctions survive every reversible implementation?

[Try any history](Compare.html) · [General theorem](Boundary.lean) · [Pair criterion](Pairs.lean) · [Exact minimum repair](Result.lean) · [Kernel audit](Probe.log) · [Obelisk receipts](common.log)

The strongest common answer about an arbitrary history is the XOR of its active commands. The three names obey A ⊕ B = C. Taking A and B as bit directions gives two bits, the parity of A together with C and the parity of B together with C. For a closed visible history even this answer is constant.

The distinction between a specified **pair** of possible histories and a **quantity defined on every history** matters. Local persistence tests can force many pairs apart without specifying how all those distinctions fit together.

## Starting point and quantifiers

The [registered four-label reading](../../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) is supplied. Two fields alone do not specify this table. The mixed result F is zero on an idle input, returns the repeated name on a match and the third name on distinct active inputs. A write adds F by XOR to a distinct destination. Histories here are the actual chronological commands reaching this one destination, with zero commands omitted. The destination starts visibly blank. With a known nonzero start, XOR it out. A record with no access to the visible result need not even preserve these two bits.

For any target t on every finite word in A,B,C, allow a different decoder for each implementation. At the weakest level each active command acts reversibly and covers its translation. [bare](Common.lean) proves that all such machines decode t exactly when t factors through visible XOR. Flat XOR itself is an allowed realization. In particular the bare law forces two words apart exactly when their visible answers differ.

The stronger class requires the following at every state, for every permutation a,b,c and every active d.

* Four applications of a return the entire state.
* aa, abc and abab each change it.
* ab and ba end differently.
* abc and dd end differently.

[universal and universal_future](Universal.lean) prove the same common-quantity theorem with those tests, even giving the entire response to every future command word. [complete](Result.lean) gives the observer the whole transformation on **all** starting states. [boardAll](Boundary.lean) even returns the prepared source banks in the observed record. In this construction a contact reads two distinct active sources on opposite fields, leaves all six sources untouched and writes a separate destination. All commands can be delivered in this way. Which contact is used is supplied. This establishes a counterexample without an exchange of roles or an internal clock. It does not construct a scheduler from two fields.

[anyRecords](Boundary.lean) abstracts out the implementation. Any class of records on these words has the same answer if every record determines the visible outcome and the class includes the two constructed full-board observations. Additional realizations, including ones with their own order and cleanup rules, cannot increase what is common. This is a comparison of completed records. Observing the intermediate trajectory, imposing an externally known length, restricting the admissible words, or demanding a particular extra distinction changes the problem. The negative witnesses can be prepended to any common nonempty history.

## Four histories every strong machine must distinguish

From the same preparation compare the empty word, AA, ABC and BAC. All return to the starting visible label. The persistence tests separate the first two from each other and from each triangle. AB and BA are separated by the order test, then the common final C is injective. [splitMenu](Forced.lean) gives the decoder directly through Obelisk recovery. Every visible fibre contains at least four states because all four labels are reachable and this argument works at any preparation. Thus at least 16 states are required. Q attains that count.

For arbitrary u,v, [pair](Pairs.lean) gives an exact criterion without a state bound. Suppose they coincide. Close that proposed equality under equivalence, common continuations and deleting or inserting four identical consecutive commands. A distinction is forced exactly when the visible totals differ or that closure identifies a forbidden comparison after some prefix. For sufficiency of a merger, take the equivalence classes themselves as states and append one command at a time. Fourfold return supplies inverses. The resulting quotient may be infinite. This is a mathematical criterion, with no claimed finite runtime bound.

## Four histories one strong machine can forget completely

The quaternion implementation Q uses the [registered table and packing](../../../obelisk-v7/core/ObeliskV6/Bridges/ReturnRecovery.lean). The chronological marks act on the left. The alternative in [Independent](Independent.lean) has two mod-4 counters and three mod-3 coordinates, one for each unordered pair. A adds (1,0), B adds (0,1), C adds (1,1). Counter parities are the visible label. In each pair coordinate a letter outside the pair acts trivially. A member numbered t in 1,2,3 acts by x ↦ t − x modulo 3.

Repeating a letter twice changes a counter by two. Two different reflections compose to a nonzero translation mod 3. The reverse order gives its negative, and doubling it is still nonzero. In the coordinate for the first two letters of a triangle, the third acts trivially. This proves triangle persistence and separation from every repeat. Four identical writes restore everything.

| Prefix in execution order | Alternative on all 432 starts | Q multiplier |
|---|---|---|
| Empty | Identity | (+1,0) |
| AABBCC | Identity | (−1,0) |
| ACBACBACBCC | Identity | (+1,1) |
| ABCABCABCCC | Identity | (−1,1) |

The nonempty witnesses have a simple explanation. In AABBCC each counter advances by four and each reflection cancels. The other two words are three repetitions of an ordered triangle followed by CC. Three translations vanish mod 3, and each counter advances by eight. Each extra CC cancels on the pair coordinates.

[identical and prepQ](Independent.lean) check every preparation. [independent](Result.lean) proves that before **any** continuation these four invisible prefixes visit every Q value over the same visible answer. Q acts by group multiplication so its action at blank fixes its action everywhere. Consequently any quantity readable from both complete transformations is constant on each visible fibre. This proves the upper bound using two finite realizations. It applies also to the class restricted to finite machines.

[minimum and attain](Result.lean) prove any supplement recovering Q from the alternative's entire transformation needs four distinct values over each attained transformation. Giving the hidden Q slot suffices even with only the terminal state of the other machine. This is a worst-case two-bit information cost. It does not supply a mechanism for generating the supplement. [hidden and binary](Forced.lean) address length parity, quaternion sign and change of the Q total relative to identity. These each admit an exact binary supplement. The last test is one concrete definition of net extension. Questions concerning a particular participant's provenance require that participant and comparison to be specified.

## Why the earlier quaternion theorem stands

At four slots per visible label in the [registered chart](../../../obelisk-v7/core/ObeliskV6/Bridges/ReturnRecovery.lean), the extra triangle-versus-repeat test and the other hypotheses force the regular Q₈ × C₂ action. The 432-state witness drops size minimization. Independently, [small](Universal.lean) retains 16 states and drops triangle-versus-repeat separation. Its two rivals again reduce common quantities to visible XOR. The two restrictions have distinct roles. The [earlier exchange result](../exchange/README.md) assumes a particular four-site comparison, access rules and uncalibrated orders. A requirement inside that experiment cannot establish a universal scheduling law.

## Verification

Run `sh verify-common.sh` here, adding `--controls` for the copied prior fixtures. The studies use Lean 4.36.0, one job, warnings as errors and the existing read-only v7 cache. The [full registry probe](Probe.lean) and [direct imports](Direct.log) each checked 55 declarations including three existing results. Only the three allowed standard axioms occur. This is an isolated research study.

The [independent enumeration](check_common.py) tested all preparations and exhausted the simultaneous transition graph. All 1,728 compatible endpoints occur. Breadth-first search gives shortest lengths 0, 6, 11, 11 from blank in this pair of machines. The [pinned native engine](common-batches.json) and [local suite](common-local.json) agree on all offered minima. Eight batches respect both engines' input limits and keep all four answers for each rival state together. The unrestricted lower bound is in Lean. The [prior control replay](control.log) passed, including a retry for local wall time. The [viewer check](display.cjs) compares the arithmetic and all four prefixes to every saved joint record in Node.
