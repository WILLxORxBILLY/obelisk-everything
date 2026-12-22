# Erased histories and physical predictions

[Lean](Probe.lean) · [Lean output](probe.log) · [Earlier future quotient](../future/README.md)

Use the native three-position path P and triangle T. During the first two encounters suppose a coherent law changes P to T with probability p, holds P with 1−p, and forces T to change back to P. A one is a visible change, zero an unchanged encounter. The law is supplied as a model parameter. Every legal finite continuation has positive probability for 0<p<1.

The possible two-event histories and probabilities are

    00 → P    (1−p)²
    01 → T    p(1−p)
    10 → impossible
    11 → P    p.

Lean checks lawful distributions at p=1/4 and p=3/4. Both give P probability 13/16 and T probability 3/16. The weights of 00 are 9/16 and 1/16, while the weights of 11 are 1/4 and 3/4.

At the boundary after two encounters suppose all that survives is the current relational state. Suppose the subsequent experiment, including adaptive operations and recorded outputs, has the same conditional response law in the two models given that state. For any future event, let x and y be its response probabilities from P and T. The future probability equals (13/16)x+(3/16)y under both models. Lean proves this for arbitrary real x,y in pushforward. The same observation covers full future records by applying it to every event. No resets, sampling frequency or observed probability is needed for the formal implication. The physical relevance of an ensemble is not supplied by this mathematical example.

The equal response-law condition is essential. If the old parameter p remains available to determine subsequent transitions, it can have observable consequences. For example a P-state under an unchanged p has next-change probability p, so the two model parameters are distinguishable in repeated preparations. That is an extra persisting difference in the dynamics. The mathematical construction instead explicitly allows both laws to share any chosen continuation kernel after the second event.

Native.Rec and Obelisk.recovery_iff_constant_on_fibres give the exact repair in repair. On the two laws the record is the same state distribution (13/16,3/16), the target is the 00 weight, and any supplemental record succeeds exactly when its two outputs differ. A binary label attains this bound. This bit is only for this two-model family. If the common continuation law is also a record, it still agrees by hypothesis. An exact arbitrary real historical weight would not in general be recoverable with one bit.

The histories 00 and 11 have the same continuation language (paths). Under p=1/4, their weights 9/16 and 1/4 are unequal. The earlier characterization shows equality is equivalent to p=(3−√5)/2 within the one-parameter full-support predictive family. Future equality alone does not force it. The branch distinction can be quotiented out of all post-boundary observations, while a prior model may still assign unequal cylinder probabilities. Physical meaning is a modeling interpretation, not decided by this operational equivalence. If physical meaning is defined as post-boundary distinguishability, the separate weights have none. That definition does not equate the numbers.

The observation quotient does not itself prescribe how hidden histories should be weighted. Even an added rule that weights are functions of the endpoint is a fresh restriction on the history measure. For these two histories it implies equality, and normalization then fixes the golden value. It is stronger than equality of conditional future predictions, which holds for all 0<p<1.

Replay the saved checks via bash replay.sh in this folder. These use only prebuilt v7 objects and local prior-study sources. No claim of equivalence to the complete native algorithm or a physical Born rule is made.
