# Recovering the boundary from otherness

**Equal sampling of the three charge tests follows from a recovery requirement.** In the four-endpoint model, take two independent preparations of the same state. Choose one of the three signed charge tests, use it on both preparations, and keep only whether the two answers differ. Discard the test name and both answer labels. Across repeated trials retain the exact probability of disagreement.

The question is which fixed sampling probabilities let that one number recover the six [locked v6 classifications](../../../obelisk-v6/core/Obelisk/Primitives.lean) at every supplied height in [0,1]. On the [normalized Bloch ball](../../../obelisk-v6/ObeliskV6/Analysis/Information/BlochBall.lean) **the only answer is (1/3, 1/3, 1/3)**. In particular every charge must be available. The statistic is minimal in the sense that every record sufficient for the whole family also recovers that statistic.

[Probability and minimality proof](Pooled.lean) · [Signed matrices and generic failure](Calibrated.lean) · [Original forcing argument](../../forcing/README.md)

## Derivation

A binary answer of mean u has probabilities (1 ± u)/2. For independent preparations giving means u and v under the same test, the probability of different answers is (1 − uv)/2. Simultaneous reversal has no effect. For two Bloch vectors s and t under uniform sampling, the pooled probability q therefore satisfies

**3 − 6q(s,t) = s · t.**

The proof checks the means against the complex matrices and both signed exchanges of the [forcing package](../../forcing/Context.lean). Each test may be reversed independently provided both members of a pair receive the same calibration. The state model, the exchange rules and the binary probability law are inputs.

For identical preparations, write q = q(s,s). Then

- r² = 3 − 6q and det ρ = (3q − 1)/2.
- The highest h in the closed region is 1 − √(3 − 6q).
- At any specified h the pair (r,h) determines all six classifications. At r = 0 the top point is the apex. For r > 0 the top point of the closed region is on the lateral interface.

Conversely the set of heights with a positive closed-region answer has largest element 1 − r. Hence any record that determines those answers determines r and q. This converse needs the family of heights. One fixed classification at one height can retain less. [See the two implications in Lean](Pooled.lean#L79).

At the maximally mixed state, q = 1/2. At every pure state, q = 1/3. In particular the opposite Y preparations in the original crossing have identical self-comparison rates. Comparing one with the other instead gives q = 2/3. With three known positive-axis reference preparations, the same comparison gives the three signed coordinates via 3 − 6q separately. The reference states supply orientation.

## Necessity and forcing

Let the probabilities of X, Y and Z be a, b and c. The retained self-comparison rate is (1 − ax² − by² − cz²)/2. Compare two legitimate preparations with Bloch vectors

- (√b, 0, 0)
- (0, √a, 0).

Both give (1 − ab)/2. Their maximum heights differ whenever a ≠ b. Interchanging Y and Z gives the second necessary equality a = c. This argument includes zero weights. Opposite eigenstates alone would fail to prove this bound because they have equal radius.

For every unequal weighting the collision gives the surjective disagreement map of [Cohen.lean](../../forcing/Cohen.lean). [The final theorem](Calibrated.lean#L60) applies it to a countable family of independent comparison problems with the same retained rate within each twin. Its disagreement pattern meets the specified countable dense requirements and avoids every listed old pattern, starting from any finite condition. The two independent preparations inside one trial and the independent copies used for forcing play separate roles.

## Scope and replay

This proves uniqueness of the sampling distribution within the specified pooled experiment. It does not derive the quaternion refinement, availability of the signed exchanges, or quantum probabilities from the primitive. It covers physical states r ≤ 1. Exterior sites with r > 1 were included in the earlier [four-answer lower bound](../repo/RESULT.md) for a different observation family. An exact probability is a real-valued statistic. A single trial provides just one random bit.

Lean 4.36.0 at v6 commit ceac0e4a57cbd69af78431688a9c2bbad9e34909. Run `bash check.sh` with the built checkout and the original forcing directory in their workspace locations. The script checks the original hashes and rebuilds all nine files with warnings as errors. [Original replay](original.log) · [Probability proof](pooled.log) · [Matrix proof](calibrated.log).
