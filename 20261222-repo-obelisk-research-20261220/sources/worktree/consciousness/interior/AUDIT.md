# Can a reversible evaluator remember that an error ever stopped?

[Lean proof](Audit.lean) · [Replay](audit-replay.log) · [Two active paths](CURRENCY.md) · [Session scan counts](history_scan.log)

## What the other results change

* [Circular dependence](../../origin-survival/Circular.md) distinguishes simultaneous solutions from a process that selects one. [Source or return](../../location-completion/return.md) shows why different consistent records at identical complete inputs need feedback in a finite deterministic implementation. Neither implies that a returning record is current.
* [Mutual dependence](../../continuation-readout/dependence/README.md) supplies a static route to disagreement under its finite pair hypotheses. [Access](../../moving-witness-internal/Access.md) separates having a possible comparison from being able to perform it. [Interaction without agreement](../../interaction-without-agreement/README.md) exposes a further gap between reciprocal influence and a common readable result.
* [Observable capacity](../../exchange-visibility/Capacity.md) separates the number of registers from the number of distinguishable states. Its general exchange axiom and the finite binary turn model here have different hypotheses.
* [Self-awareness and regress](../../light-inquiry/bridges/04.md) identifies the additional demand for a distinct later verifier of every verification. That demand is absent from our task of answering one question about a history.

## A sharp additional cost

Fix a positive source y and probe q. Each interval is either two turns about q, or two turns about y+q. Currency.fork proves every turn hits. The error bit follows 111 in the first interval and 101 in the second. Both end at y. Any word of n such intervals is therefore admissible if the controller can select either interval at each boundary.

Ask whether an interruption ever occurred, even once. Grant a monitor an input bit identifying each interval. Require exact decoding only at the final horizon from its remaining state. Assume a fixed initial state, deterministic updates and injectivity of the update for an interrupted interval at each time. In particular this holds for two permutations. No side log is accessible. Time-dependent updates are allowed. This is a reversible monitor conditional on each input, not a promise to recover the input stream from the monitor.

**The minimum is n+1 monitor states.** By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), exact detection requires separation of the clean word from every interrupted word. The same must hold at every earlier horizon because an identical clean suffix preserves any state equality and the difference in the target.

At time n take n+1 histories with k final interrupted intervals and a clean prefix, for k from 0 to n. If two end in the same state, cancel their common interrupted suffix by injectivity. At the earlier horizon a clean history and an interrupted history then coincide. The recovery theorem rules this out. Conversely count interruptions modulo n+1. Each update is a permutation and the count never wraps within the allowed horizon. Equal final states give equal counts, hence equal targets, so the same recovery theorem supplies the decoder. Audit.lower, upper and reversible prove the bounds. Lists in Lean put the most recent interval first.

The earlier three-state monitor answers a different, finer question but allows irreversible overwrites. On the restricted words used here, its two possible final statuses are uninterrupted and returned. A two-state irreversible latch suffices for this binary target. A one-bit latch is not an injective transition when an interruption maps both old values to the same value. Global reversibility can coexist with that local overwrite if another system carries the displaced information.

## Next test

Can a native monitor obtain the input bit without a designated interval oracle? With access to the control u of either turn, B(u,q) separates q from y+q. With access only to y at interval boundaries, no deterministic feedback on those snapshots can do so. Even responding identically to both turns by applying their common control twice to a witness erases its response by involution. The missing step is to derive a retained signal with a specified reversible interaction schedule and identify the minimum physical record, counting any phase marker, partner and discarded trace. The counter proves a bound for an abstract interface. It is not a compilation into charge turns.

## Scope

December 17 local snapshot. Read-only screening covered 672 transcript files including 331 compressed and 30 archived files, with more detailed inspection of recent session answers and selected proof sources. The local index had 664 threads. These counts use different inventories. This is not independent certification of all sessions. Reproduce this folder's proofs using bash check.sh.
