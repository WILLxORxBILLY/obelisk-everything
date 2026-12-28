# Can a relationship diagnose its own remembered response?

[Prior mechanism](TRACE_RESPONSE.md) · [Lean](Attribution.lean) · [Native checks](attribution.py) · [Full replay](attribution-full.log)

## What is being diagnosed

A wrong orientation is a threat to alignment with a continuing condition. It need not destroy the ability to distinguish. Both clean orientations sustain the reciprocal cycle in isolation (ungrounded). The analysis assumes the fresh encounter concerns the same underlying condition as the first. A change in that condition can produce exactly the same disagreement as an earlier error.

Fix a previous single-site record r. Compare the response answer(r,s) to the earlier protection rule update(s) with the remembered intervention disabled. For every four-answer stimulus s the response is oriented. It differs from update(s) exactly when the vote tied (routes). This yields two observable questions.

* Did the answer disagree with what the continuing condition supports?
* Would disabling the remembered response alone have changed the answer?

| Disagreement | Memory changed answer | Operational diagnosis |
| --- | --- | --- |
| No | No | Present input gave the right orientation |
| No | Yes | Memory resolved ambiguity correctly |
| Yes | No | Present input alone gave the wrong orientation |
| Yes | Yes | Memory turned ambiguity into a wrong orientation |

In the last row the disabled rule would have returned 00,00. Thus the remembered intervention produced a definite error where there would have been no orientation. It did not override a correct answer. The disturbance still contributed. No ranking of silence versus error follows.

## How the same interaction checks its answer

Let p=(b,1+b) be the earlier response carried by one participant. Bring the other participant into contact with first answer c from a consequential signal. The existing Renewal.side rule gives

    side(p,q) = (1+c,b).

The first participant therefore loses separation precisely when b differs from c. Its new self answer then equals its old self answer. Agreement makes that answer alternate. Both cases can be read from successive local comparisons, without reading the other participant's verdict. The second participant supplies a signal, with no judgment about correctness required. In the triples, three positive local edges encode self answer 1 and one edge encodes 0. At verification no post-contact centre identification is needed. One must still retain the previous self answer or an equivalent comparison.

For clean input phase a the scheduled response has first answer a+1. The theorem attribution needs only c=a+1. The other channel is arbitrary. Theorem fresh derives this condition by applying the same protection rule to a new sample of phase a with at most one answer flipped. This is a sufficient source of evidence. The sampling, routing into contact and persistence of the underlying condition are assumptions. No independent evaluator, infallible introspection, or autonomous choice to recheck is inferred.

## Two different collisions

1. **Before evidence.** With the same stored history and all-zero incoming table, deleting the two positive answers of either clean phase yields identical observations and opposite verdicts. Directly by Obelisk.recovery_iff_constant_on_fibres, supplementary evidence permits recovery on this pair exactly when it separates the two worlds (evidence_iff, evidence_min). Two labels suffice and are necessary. Further deterministic processing of the common state cannot separate them. A known schedule could already supply this bit.
2. **After failure.** Fix clean 01,01, so 10,10 is the expected response. Retain a record of A-self. Present 10,00 or 00,00. The first stimulus votes directly for the wrong response 01,01. The second ties and memory gives that very same wrong response. The record, output, and failed contact coincide. Directly by Obelisk.recovery_iff_constant_on_fibres, two labels are necessary and sufficient to recover the route on this pair (matched, route_min). The tie bit works. It survives in the reversible encoding of the stimulus (retained), if that encoding remains available.

These are conditional minima for different observations. They do not require two new registers. The earlier stored record alone does not encode whether it was used on this encounter.

## Scope of the checks

Lean covers all four nonempty single-site memories and all 16 incoming tables. The native test checks all 288 orderings of the four possible verification contacts, including participant exchange. It also checks 640 combinations of phase, memory, incoming table and fresh single-error-or-clean sample. These counts describe exhaustive cases, not probabilities. The anonymous result concerns verification contact. The earlier limitations on centre access during formation of a record still apply.
