# A correction can retain its own discrepancy and use it on the next contact

[Prior protection](PROTECTION.md) · [Lean](TraceResponse.lean) · [Six-charge checks](trace_response.py) · [Full replay](trace-full.log)

## What persists

Write the four incoming answers as s in the order A-self, A-other, B-self, B-other. Let V(s) repeat the shared response of Protection.pool on both sides. The correction discrepancy is

    r(s) = s XOR V(s).

It uses the actual incoming and corrected comparisons. No fault location is passed in. On the two healthy phases and their eight single flips, r is zero for no error and otherwise marks exactly the changed comparison. This identifies a location under a fault model. Different physical causes can have the same record.

Use the following in-place storage law K. Complement all four raw answers when the count comparison is decisive. Leave a tie alone. Complementing reverses the sign and preserves its magnitude. Therefore K is an involution on all 16 states. For every state,

    V(K(s)) = Protection.update(s)
    r(K(s)) = r(s).

Thus the corrected perspective and its discrepancy can coexist in the old four answers. The distinction between the readout and the raw state is essential. Overwriting the raw state with the exact clean tuple would erase the discrepancy. This is an alternative implementation of the previous visible rule, with a different internal trajectory. No fifth answer or initialized blank is used.

In the six-charge example add x+y to each wing when decisive. This toggles both answers, leaves centres unchanged and preserves each aggregate. With supplied centres all 1,152 ordered cases pass. The earlier anonymous selector succeeds at both ends in 720. The general result assumes access to the centres. The test counts include all 16 states, even ties.

## What the next encounter can do

Take a fresh input t. Apply ordinary protection when its vote is decisive. On a tie, flip the recorded position in t and apply ordinary protection. This uses a further law coupling memory into the interaction. It commutes with participant exchange. An equally possible passive implementation keeps K but always applies Protection.update(t). The record alone does not force its own use.

No previous record changes the correct response on clean and single-error inputs. Every double flip is a tie. With a previous single flip, toggling its position reduces two errors to one if it recurs and increases two to three otherwise. Three flips are one away from the opposite phase. Thus the remembered response is correct exactly when the recorded position recurs. An empty record leaves the tie unresolved. This is a two-contact construction. It does not claim reversible storage of an unbounded sequence or automatic updating of trust.

For the controlled intervention start from 01,01. Flip A-self in one history and A-other in the other. The repaired visible phase is 10,10 in both. Give both the identical fresh input 00,00. The first history gives 01,01 and the second gives 10,10. Erasing the record gives 00,00. If the undamaged incoming phase was 10,10, the first history was helpful and the second misleading.

## What is forced

By Obelisk.recovery_iff_constant_on_fibres, at either fixed previous phase the common visible state merges all five histories. Every two histories induce different response functions on some incoming pair. Exactly five labels are necessary and sufficient to reproduce this entire policy (policy_min). This is a requirement of the specified behavior, not of all adaptive behavior.

By Obelisk.recovery_iff_constant_on_fibres, the same all-zero input arises from either fresh phase by deleting its two ones. Exactly two labels recover the correct next phase on this fibre (ambiguous). A known alternating clock already supplies that information (clock). The useful question concerns a fresh phase unknown to the reader. If the previous failure is unrelated to the new double error and all six pairs are equally likely, exactly three include the recorded location. Accuracy is then one half. The memory improves on a fair guess only above one-half recurrence probability, under equal costs for wrong orientations. No preference or environmental correlation follows from reversibility.
