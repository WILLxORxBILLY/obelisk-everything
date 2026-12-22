# Does dependence force valuation?

[Lean](Value.lean) · [Finite checks](value.py) · [Replay log](value.log) · [Shared event](MUTUAL.md)

Use the calibrated event of the previous study. At fixed nonzero identity s the restored ordered pairs are (x,s+x) and (z,s+z), with both first constituents pairing positively with s. Every such x,z is admissible. The historical answer is e=B(x,z). The question is whether this answer will be recoverable later. A preference for answering it has not been assumed in the charge algebra.

## Test the channel from the inside

Grant two scheduled attempts and assume the link either works on both or supplies no cross turn on both. A missing turn acts as identity. Each attempt prepares the local pair, receives the other first constituent's turn if available, compares locally and undoes the operations as in Mutual.back. Use the original role order for the first attempt and reverse the local roles for the second. The partner keeps its roles fixed. Restore local order afterwards.

With a working link the first answer is 1+e. Reversing roles replaces x with s+x, so the second is e. Without the link both answers are 1. Hence the XOR of the answers detects availability, even when the first answer alone looks unchanged. These are transient readings. Keeping them after the decision would supply another memory channel.

The test cannot authenticate the original partner. Substituting s+z for z flips the event answer and still passes the link test. The model assumes reliable coupling when connected. Silence, delay and a defective partner are indistinguishable if they produce the same operations.

## Which decisions preserve the event?

Let k(x,z) be a deterministic decision to keep the connection available for a later test. Closing it removes access to z. No side records survive. Grant the future reader even the full local x and the two test answers. Apply [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) to this reading and target e. The connected readings 10 and 01 reveal e and never equal the disconnected reading 11. The only possible collision with different targets therefore requires the same x and two closed histories with different e. This is exactly Value.criterion.

* Before reading e, if the decision depends only on x, closing at any x closes both worlds z=x and z=s+x. Their event values are 0 and 1. By Obelisk.recovery_iff_constant_on_fibres, guaranteed later recovery is equivalent to keeping every link in this domain (Value.before). This is a condition on universal correctness, not a claim that any evaluator must pursue it.
* After reading e, choose one value for which to close and keep the other. By Obelisk.recovery_iff_constant_on_fibres, the closed fibre has a single target and the connected readings still decode. No auxiliary symbols beyond the trivial alphabet are required (Value.selective). The decision itself carries information. This relies on knowing the policy and excluding unrelated link failures.
* For every failing policy, Obelisk.recovery_iff_constant_on_fibres supplies a fibre carrying both values. Two auxiliary symbols are necessary and sufficient by saving e in advance (Value.extra). Once information has already disappeared, adding blank storage cannot restore it.

A functioning connection strictly enlarges the set of recoverable questions relative to the isolated slot. It retains x and adds e. A score strictly increasing under this enlargement must rank keeping higher. A score based only on the preserved aggregate s is indifferent. A rule preferring fewer exposed distinctions reverses the ranking. The algebra determines the enlargement, not the ranking. Value.free constructs both decisions after the same successful detection. No claim about felt experience follows.

## Verification

Run bash check.sh here. Lean 4.36.0 checks the two readings, detection, policy criterion, timing results, both possible actions and sharp repair. The native turn replay covers every allowed x,z for each nonzero s in dimensions 2, 4 and 6, plus all subsets of partners kept at each local slot in dimensions 2 and 4. For h partners, h/2 yield each bit by reversal. A valid closed subset lies within one class, giving 2·2^(h/2)−1 safe choices out of 2^h. This counts abstract policies and does not assume a local evaluator can implement every subset.
