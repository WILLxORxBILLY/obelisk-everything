# Execute a turn, then ask what the record determines

[Reproduction code](Native.py) · [Actual output](native.log) · [Two-pair Lean certificate](Count.lean)

## What is enacted

The 6:44 starting point in [T03](../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts), B0271–0263, asks for answers on an attained fibre. B0262–0258 distinguishes a known trace from a selection forgotten by the record. B0257–0249 separates the work of a prescribed action from the rank of an extension. B0248–0222 gives static counts. B0221–0196 introduces independent uniform actors and then selection of the number of requests. Our [exact theorem](Proof.md) uses the last experiment. It does not identify its count with the minimum word for a transformation.

We use the [native evaluator](../REPLAY.md) and the [F18 rule](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). The operations in the generated Turns.obl are actual `other`, `turn` and `compare` expressions. [Native.py](Native.py) constructs all 16 profiles from four anchors and applies each to every recipient. After reading all four probes it verifies all 256 answers, and checks the subspace result for all 15 maximal silent planes against all actors. In order J=0,1,2 the actor counts per row are

    10  6  0
     8  6  2
     0 12  4

These are exhaustive counts. They give probabilities only upon division by 16 **under the uniform choice**. Put masses (3,0,24,64)/91 on lengths (0,1,2,3) independently. Starting at J=2 the resulting J distribution is (3,3,1)/7. This resolves a size where the original length selection failed. [Count.lean](Count.lean) checks the integer propagation and the ≤3/8 bound for attaining J=0 with any nonnegative integer weights through two requests. It takes the actor table as input.

## What is recoverable

The [Obelisk force test](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) uses the set of answers on the attained fibre of a specified record. [Coverage](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) needs equal answers on every such fibre. No counts are required for these judgments.

* [Records.obl](Records.obl) enumerates all four actors and all four inputs on one positive pair. The complete answer and actor recover the input. The complete answer without the actor can fail. With the actor and only one probe, two of the actors leave the original question free. Even a second probe taken at the wrong stage can fail. One bit of mean loss on the free fibres requires the conditional balancing assumption.
* [Future.obl](Future.obl) presents the four phases of the minimal binary orbit. One reading leaves the next free. Two determine all remaining readings. The [deterministic proof](predictive/Reversal.lean) supplies the missing implication from entered runs and minimum predictive memory to the orbit.
* [Moments.obl](Moments.obl) uses normalized integer codes within four pairs of cases. The earlier equalities, the differently scaled separating moments and a geometric mean tie are checked in Python. The native algorithm finds a collision on the lower means and separates the promised examples after the next reading. Repeating the seven-list twice defeats recovery without the restriction on multiples of p. The general result is the [arithmetic proof](prime/README.md), not an inference from the sample.

The [reversal harness](../occurrence/cases.py) flips all 28 judgments of these four examples individually. Each rerun must reject exactly its flipped judgment. The collisions in [native.log](native.log) use zero-based case indices.

## Three distinct transformations

On a positive pair the F18 turns are involutions, acting as transpositions on the three nonzero profiles. Two distinct such turns compose to order three. A single comparison does not force order four.

The signed construction in the [7:29 companion result](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) instead multiplies by a binary sign X with operator T and projects onto the visible record via P. On the span of visible functions and their products with X, a balanced sign on each positive-mass fibre makes these two spaces orthogonal. T swaps them and 2P−I has opposite signs on them. Their product squares to −I. In the F18 probe experiment, each missing linear bit is balanced for a uniform hidden profile, so it admits this construction. If the bit is already determined, multiplication preserves the visible space and there is no such two-space rotation there.

In the [9:55–10:02 progression](predictive/README.md) the map (a,b) ↦ (b,1−a) acts on **consecutive observations**. Its quarter turn comes from a prediction and persistence theorem. The three transformations have different domains. None supplies the random actor or a command to execute.

## Replaying later sources

The [December 23 pickup](../../../beal-pickup-20261223/README.md) is separate evidence. [native.sh](native.sh) checks the pinned QuarterTurn.lean and B16SevenAll.lean with Lean 4.36.0. The latter supplies collisions for p=7 at every m≥65 with 7 ∤ m. This is outside the triangular range. The proof dependencies and source blob identifiers are recorded.

The later B16-parity.obl passes unchanged. The consolidated evaluator rejects B16-decoder.obl at its Boolean-only derive call on integer class codes. Running all its other judgments works. In a temporary file the replay expands the two codes into 18 binary readings, checks coverage **both ways**, then runs derive on those bits. All eleven judgments of this version pass. The archived source is untouched. We make no claim to have recovered the historical December 21 Lean files or original v8 dependency.
