# Can interference participate without being a charge?

[Interactive experiment](index.html) · [Kernel proofs](Probe.lean) · [Proof log](check.log) · [Receipts](verify.log) · [Previous representation test](../blocking/RESULT.md)

**Yes, a blocking pattern can make a difference to later interactions even when no single charge has its profile.** The example below uses only existing charges and directed copying for its writes. Its preparation and allowed contacts are supplied. Charge and otherness do not, by themselves, require that all effects have a single carrier.

## The question in operational terms

A symmetric comparison B has a false diagonal. F(a,x) is the new value of the target after actor a attempts to write. In the copying model it is a when B(a,x) is true, otherwise x. This rule is determined by B, respects relabeling and changes every positive target. Fix a and a distinct rival p. The interference profile D(a,p) is true if some target that both can change ceases to be available to p after a acts. A single representing charge z would answer B(z,p) = D(a,p) for every distinct rival.

The earlier [chargeFailure](../blocking/Probe.lean#L403) proved that no charge represents copying's blocking pattern for actor 1 in the four-bit space. All original charges answer 5,8,13 with even parity because 5 XOR 8 XOR 13 is zero. Actor 1 blocks all three. That impossibility survives. The changed question here permits several ordinary participants to interact and asks whether a later *positive write* can express the pattern. No extension of the charge space is allowed.

Three claims have different truth conditions.

* An unsuccessful attempt is deletable if it leaves the full state unchanged and there is no attempt counter or clock. See noTrace.
* A relation can affect which ordinary charge survives a competition and acts next. No new kind of participant is required.
* A distinction with **no** observable consequence under **any** allowed continuation is operationally eliminable. By Obelisk.recovery_iff_constant_on_fibres, erasable proves precisely when a reduced record determines every future response. Equal full response profiles remain equal after any next input by survivesAction. This result does not decide whether unobservable things exist in a metaphysical sense.

## A matched intervention

Use the 15 nonzero four-bit masks, with bits paired 0 with 1 and 2 with 3 over the binary field. Values below are masks. In two preparations (1,p,2,10), five of the six initial pair comparisons agree. Only the 1–p contact changes.

| Rival p | Actor 1 acts on 2 | p attempts to write on that result | Surviving charge acts on 10 |
|---|---|---|---|
| 5 | 2 becomes 1 | Blocked, 1 remains | 10 becomes 1 |
| 7 | 2 becomes 1 | Succeeds, 1 becomes 7 | 10 stays 10 |

Omitting the first write closes the final contact in both trials. Omitting only the failed attempt in the first trial leaves the result unchanged. The final write depends on which contact was available. The failed attempt carries no separate record. In particular, an absence of action has not been promoted to a new cause.

The more general [causal and released](Probe.lean#L15) tests let p also try the second target z before the last write. For a and p initially seeing x, and a seeing z, the final contact is open exactly if a and p are silent to each other and p is silent to z. The p attempts may be interchanged because they affect separate targets. If p is silent to z the final write succeeds exactly when p could no longer change the first target. The finite check found 1,440 positive releases across 5,880 trials including different roles that can carry equal values. [Examples](causes.json) cover every blocked rival of 1.

## A reusable realization and its exact helper cost

Hold actor 1 and helpers 4 and 8 fixed. On each fresh input p, attempt to copy 1, then 4, then 8 onto that slot. The last write succeeds exactly for rivals 4,5,8,9,12,13. These are precisely the six rivals blocked by 1. The output is 8 in those cases and 1 otherwise. The original input need not survive. No external test of a failed action controls a write. The setup prescribes the order and the available directed contacts.

For general actor a and helpers u,v silent to a and positive to each other, the signal is

    (a is silent to p) AND (u sees p OR v sees p).

The two helpers cover all six silent rivals of 1. In the paired model every actor has 24 ordered helper pairs of this form. All 5,040 resulting trials worked. See [circuit through noSingle](Probe.lean#L39), [the truth table](routing.json) and [the sweep](audit.log).

**Two fixed helper values are necessary and sufficient for a final positive contact.** The lower bound permits arbitrary finite expressions formed by directed copying of the actor, the input rival, and a single fixed helper. It permits arbitrary reuse of any intermediate result. For every possible helper h, including 0, there is a blocked rival p and an unblocked rival q with a forward simulation. The supplied relation contains the initial pairs (1,1), (p,q), (h,h), is closed under copying, and sends every positive comparison on the left to a positive comparison on the right. Structural induction covers every expression regardless of depth. A contact that fired for p would also fire for q. [oneHelper](Probe.lean#L137) verifies all 16 certificates. An external Boolean negation can classify the original comparison without any helper. That is a different output specification from a successful physical write.

After initialization, allow any further sequence of offers by 1,4,8 into the same slot. An output of 1 never changes again. Outputs 4 and 8 remain in that pair, with exactly one productive offer at each step. Arbitrary offers preserve the live distinction. No fair schedule or actual occurrence of a next offer is deduced. This stability is restricted to the stated contacts. Both helper orders work when 1 goes first. The four other initial orders all misclassify some rivals. The construction does not derive initialization, wiring or a scheduler.

## A stronger requirement that does force the charge

First allow only the actor and rival as starting material. If they are silent, every expression made from them is inert whenever movement is equivalent to positive comparison. If they see each other, one exchange suffices. Thus requiring a positive action from each blocked pair *alone*, with no other input, excludes every silent blocked rival. Under row completion, movement of each positive target in profile and the earlier static Room condition, this forces XOR by [independent](Probe.lean#L189).

A more permissive test retains the actual altered target y, too. After p loses contact, allow any finite recombination of a,p,y under the same rule. Require that **some** result can meet p again for each blocked trial. This is Return. It gives no deadline, preferred path, particular value to preserve, or instruction to reverse the last write.

[reentry](Probe.lean#L307) proves that Return is equivalent to XOR in profile for that actor under the following conditions.

* B is symmetric with false diagonal, and comparison rows are closed under XOR including formal zero.
* Positive targets change profile. For each positive pair a,x there are three probes other than a, silent to a, positive to x, whose combined profile equals a. This is the static Room condition checked in the preceding study.
* A probe silent to both inputs remains silent to the result. [neutralQuiet](Probe.lean#L329) derives this condition from separated completed profiles and invariance of the rule under all comparison-preserving involutions.

If a is silent to the blocked rival, then a,p,y are all silent to p. Induction makes p unreachable forever within their closure. Return excludes this case. The earlier rigidity theorem now gives XOR, and [Blocking.self](../blocking/Probe.lean#L28) gives the actor's charge as the exact blocking profile. Conversely XOR lets a write once more onto y and restore the rival's contact.

**The new requirement is substantive.** Copying obeys neutrality and preserves joint silence. The trial with 1,5,2 leaves just 1,5,1. Nothing in that triple can act. Charge 10 outside the triple nevertheless enables a downstream effect. This directly separates internal return from participation in a surrounding population.

## What if every blocked rival can return but neutrality is removed?

Partition the 15 charges into five triples, each consisting of two mutually silent independent masks and their sum. For a positive a,x exactly one member of a's triple is silent to x. Add that member to x. Fix silent inputs. This imports a preferred partition. It is a countermodel to the weaker premises.

The rule is an involution for every actor. The second write restores x and every lost rival. Nonetheless D(a,p) is true exactly when p lies outside a's triple, a symmetric pattern of 12 positives that no charge realizes. The rule introduces comparisons absent from both inputs. With the first partition, 1 acting on 2 produces 6, which sees 8 although 1 and 2 were both silent to 8.

[reentryRival](Probe.lean#L349) checks actor 1 in Lean. [The exact search](spread.py) checks all six such partitions, all actors and all targets, with 480 lost contacts under the first partition. [The native matrix receipt](spread-receipt.json) checks the first comparison and interference matrices. Reversibility and participation alone do not imply representability.

## Exact recovery records

Each result below uses **Obelisk.recovery_iff_constant_on_fibres** directly in Probe.lean. The binary costs describe allowed observations. They differ from the number of physical helpers.

| Retained record and target | Minimum repair and decoder |
|---|---|
| Five common initial pair comparisons in the two matched trials. Recover which rival was present. | One bit. Read the final successful write onto 10. Any supplement must distinguish the trials. |
| Offer by 1 into a slot of 1,4,8. Recover whether any of the three offers can change the slot. | Two internal contact probes are necessary. Each alone misses its own value versus 1. OR of the two reads suffices. |
| Same target with extra contact probes allowed. | One probe of charge 12 suffices and zero fails. Charge 12 is supplied for this read only. |
| Recover the entire future response to every finite offer word followed by every next challenge. | The three states require three distinct codes. Two binary reads from 4 and 8 attain the bound. The empty continuation already distinguishes all three. |

The finite decoders were compiled and executed by the native engine and checked with the local compiler. The native Boolean circuit evaluates the gating identities on all bit inputs. Python generates exact cases, compares the gate outputs to the charge updates and carries out the enumerations. Lean proves the unbounded statements for expressions and continuations.

## Reproduction

From this study directory, the following commands use Lean 4.36.0 one file at a time and the read-only native installations.

```sh
bash controls.sh >controls.log 2>&1
python3 -B audit.py >audit.log
python3 -B spread.py >spread.log
bash check.sh >check.log 2>&1
python3 -B verify.py >verify.log
bash test-local.sh >browser.log
```

[Previous fixtures](controls.log) · [Native and local replay hashes](verify.log) · [Browser checks](browser.log). No new axiom is registered. The remaining question is whether a blocked participant must have a future contact *inside its own surviving encounter*. The surrounding population can make interference operational without meeting that condition.
