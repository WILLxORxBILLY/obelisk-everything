# Can a judgment permit the loss of its own input?

[Lean proofs](Continuation.lean) · [Native checks](continuation.py) · [Replay](continuation.log) · [Detection model](VALUE.md)

A current judgment can permit the destruction of a distinction necessary to reproduce that very judgment. Complete indifference across all inputs is a different claim. A constant ranking cannot require the bit for its reproduction.

## An evaluator can predict what it will lose

Use the calibrated shared bit e=B(x,z). The evaluator reads it while the link is open, predicts both possible future two-test transcripts and ranks the actions. Only its restored slot x and the later transcript survive. Closing severs access permanently inside this model. Temporary computations, including the judgment itself, leave no other record. Erasure here means loss from that accessible state.

| e | Keep | Close | Judgment if the second response 1 is preferred |
|---|---|---|---|
| 0 | 10 | 11 | Close |
| 1 | 01 | 11 | Tie |

The forecast follows from the turns in Value.report. In either row the XOR of the two predicted responses is 1 for keeping and 0 for closing. The loss is predictable. The ranking criterion is an explicit counterexample assumption, with no claim that a positive comparison has positive value by nature. The table compares two actions by one component of their actual consequences.

The decision to close in both rows respects the ranking. At e=1 closure is permitted by indifference. At e=0 closure is strictly preferred. Yet distinguishing these rows is indispensable for the evaluator to know whether closure is mandatory under strict preference or merely allowed. Merely repeating the motor action is a weaker task. With deterministic tie-breaking toward closure, the action is constant.

## Exact classification

Let r map each bit to one of three rankings (prefer closing, tie, prefer keeping). Let p map the bit to a deterministic action. The future target is the same ranking r(e) for the original event. The rule r remains known. The future reading R consists of x and the two later test answers. All worlds from Mutual.reach are admitted. No substitute partner or independent record is available.

By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), r(e) is recoverable from R exactly when r(0)=r(1) or p keeps at least one input. A live transcript reveals the bit. A closed transcript is 11 and cannot equal a live one. If both close, partners z=x and z=s+x produce the same reading at fixed x and opposite e. When the ranks differ this fibre has two targets. By the same theorem one extra bit saved beforehand is necessary and sufficient. In all successful cases no added bit is needed. See replay_iff and minimum.

An optimal policy respects strict preferences and chooses either action at a tie. Such a policy can make the judgment unrecoverable exactly when the ranks differ and neither rank strictly prefers keeping. Thus the only two destructive optimal combinations are close/tie and tie/close with both inputs closed. This is permitted loss, not inevitable loss. If the tie instead keeps, connection status carries the missing information. See permitted_loss.

If a tie must give both actions positive probability, the same counterexample admits a fair coin there. Both event values can still yield the same closed reading, so exact zero-error recovery fails by Obelisk.recovery_iff_constant_on_fibres on histories including the coin. That extension is a written consequence, outside the deterministic policy enumeration.

## What is forced?

For an e-sensitive ranking, requiring the capacity to reproduce it under every admitted history rules out closing in both rows. Requiring reproduction without signaling through the decision, with a policy independent of e, forces keeping in both. Requiring every permitted action, including every tie resolution, to preserve reproducibility forces a strict keep preference in at least one row. Reproduction alone does not imply a strict preference in both.

The result concerns repetition of an informational judgment. It does not claim conscious experience, an autonomous obligation to keep evaluating, or global physical destruction. Run bash check.sh here to compile with Lean 4.36.0 and replay all finite checks.
