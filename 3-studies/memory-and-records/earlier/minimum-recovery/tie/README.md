# When does otherness force a tie?

**It matters which two things are being compared.** In a single binary record the answer follows from counting. In the pooled crossed-charge experiment the general implication is false, even for two unit triples and a common signed exchange symmetry. The two statements use different data.

[Lean proofs](Tie.lean) · [Lean output](lean.log) · [Exact finite check](exact.py) · [Counts](exact.log)

## 1. The implication that needs no probability law

Take a nonempty finite record of binary observations. Retain only the relation “these positions have different answers”. This uses equality and its complement on two answer classes, as in [Otherness §1](../../otherness/OTHERNESS.md). A general irreflexive symmetric relation need not even give two classes.

Call the two class sizes a and b. Use every ordered pair, including the diagonal. No orientation of the classes is needed.

| Kind of pair | Count |
|---|---:|
| Same | a² + b² |
| Other | 2ab |
| Same minus other | (a − b)² |

Consequently perfect balance among comparisons forces a = b, and conversely. More generally the unsigned imbalance of the observations is the square root of the excess count of same over other. For independent draws with replacement from the same binary law this becomes

**1 − 2 Pr[different] = (2 Pr[yes] − 1)².**

[Counting and probability proofs](Tie.lean#L11). The finite proof uses no distribution. The sampling convention matters. With three yes and one no, excluding the diagonal gives six equal and six different ordered pairs.

If the same preparation is independently compared with itself on a uniformly random common charge, the analogous excess is (x² + y² + z²)/3. A tie forces all three charge biases to vanish. [Lean proof](Tie.lean#L29). It says nothing by itself about an additional detector.

## 2. What symmetry alone can force for a different observation

Let R identify experimental descriptions related by allowed answer-preserving relabellings. Let J reverse the answer names, with J² = identity, respecting R. Consider all binary probability assignments p constant on each R-class and satisfying p(Jx) = 1 − p(x).

**All such assignments tie at x exactly when x and Jx are in the same R-class.**

If the two descriptions are equivalent, p(x) equals its complement. Otherwise put probability 1 on the class of x, 0 on its reversed class, and 1/2 everywhere else. This is an admissible counterexample. [General Lean theorem](Tie.lean#L48). This result concerns just the stated symmetry constraints. The next example also handles calibration.

For the signed charge questions use simultaneous signed rotations, swapping the two preparations, and reversing both together as answer-preserving operations. Reversing only the second preparation complements the direct answer. At a pair of perpendicular coordinate axes a half-turn fixes the first and reverses the second, so an observation tie follows from symmetry. A numerical tie in the average mismatch is a weaker fact.

## 3. A collision for the exact Obelisk experiment

Use the three bias coordinates of the [previous experiment](../from-otherness/Balance.lean#L15). Set

    s = (2, 1, −2)/3       n = (1, 2, 2)/3.

Each coordinate is twice the corresponding yes probability minus one. Both triples have squared length one. The two independent binary answers on each charge disagree at the following rates.

| Charge | Pr[yes on s] | Pr[yes on n] | Pr[different] |
|---|---:|---:|---:|
| X | 5/6 | 2/3 | 7/18 |
| Y | 2/3 | 5/6 | 7/18 |
| Z | 1/6 | 5/6 | 13/18 |
| Uniform average | | | **1/2** |

The first two charges contribute excess agreement. The third cancels both. For self-comparisons the excess is a square. Here it is a product of two generally different biases.

To see why the direct yes rate is undetermined, keep the same six signed axis preparations and the 24 distinct signed permutations of n. Use the same calibrated axis responses in both models. For either argument equal to a signed axis, use the other argument's probability for that axis. On the remaining pairs both observers accept identical preparations with certainty and reject opposites with certainty.

On every remaining pair of oblique preparations choose the following two complete rules.

- **A** returns a fair bit.
- **B** tosses a fair coin. On one branch return a fair bit. On the other choose a coordinate uniformly and accept if the signs of the two biases agree there.

For the displayed pair two signs agree. Hence A accepts with probability 1/2 and B with probability (1/2 + 2/3)/2 = **7/12**. This second rule uses only binary comparisons and random choice. Neither table was constructed using a quantum transition formula. To see that A also differs from that formula elsewhere, for n and (2,1,2)/3 it returns 1/2 while the qubit formula gives 17/18.

Both tables are reciprocal. Both respect all 24 proper signed rotations, simultaneous reversal, and complementation on reversing just one input. Both recognize their own preparation and its opposite uniquely. They agree on every axis response and every conditional and pooled charge-disagreement rate for every ordered pair. The [Lean instance](Tie.lean#L89) checks the rates, direct answers and failure of recovery for the selected pair. [Exact Python enumeration](exact.py) checks both tables globally with rational arithmetic.

| Ordered pairs | Count |
|---|---:|
| All pairs | 900 |
| Uniform charge comparison tied | 120 |
| Of these, symmetry forces a direct tie | 24 |
| Of these 120, the rules disagree on the direct tie | 96 |

The orbit obstruction is visible even by inspection. The sum of the three products of coordinate signs is +1 for the example and −1 after reversing n. Every allowed relabelling preserves this sum. Hence no relabelling connects the pair to its reversal.

[Forcing.split_iff](../../forcing/Cohen.lean#L174) now applies to the yes/no question “is direct acceptance tied?” The two possible tables retain identical charged data. The single collision already disproves recovery. Independent choices of the table on independent copies would additionally permit the generic projection. One unknown table held fixed through repeated trials does not give independent choices.

### Mixtures and the scope of the rivals

The reciprocal tables extend by ordinary random sampling of the input labels. A mixture may carry information beyond its mean triple. They are alternative probabilistic models of the given comparisons. They are not presented as qubit effects.

If instead all tests must be affine on the convex hull of those 30 triples, the [separate check](exact.py) gives another pair of rivals. This time reciprocity is relaxed. For oblique n use the two bias functionals

    f₀(s) = s·n
    f₁(s) = [s·n + s·sign(n)/(5/3)]/2.

Use (1+f)/2 for acceptance and the original axis tests for axis references. The absolute coordinate sum is at most 5/3 on this hull. Both laws are therefore valid, covariant and sharp. Their rates here are 1/2 and 11/20.

There is a reason for separating those tests. If one imposes both affine dependence on the three biases alone and reciprocity with all calibrated axes, an affine bias b(s,n) = c(n)+u(n)·s must satisfy b(±eᵢ,n) = ±nᵢ. Adding and subtracting gives c(n) = 0 and uᵢ(n) = nᵢ. That already fixes the qubit formula. Invoking this package as if it followed from the word “other” would put the desired rule back into the inputs.

## 4. Answer to the original implication

The [earlier randomized tie condition](../from-otherness/Balance.lean#L32) includes zero added controls. The displayed pair violates the implication already there. In fact allowing arbitrary control proportions turns that condition into a complete numerical probability law. The positive counting result is restricted to the same observation compared with itself. The symmetry result covers a separate observation only where an actual answer-reversing symmetry is available.

The concrete distinction is what survives erasure. If one retains comparisons **between direct answers themselves**, their unlabelled partition determines balance by counting. If only the three charge comparisons survive, those comparisons can be perfectly balanced while the direct answers are not.

## Verification

Checked outside v6 main using the [recorded revision and Lean version](lean.log). With the workspace layout and previous build outputs in place, run `bash check.sh` and `python3 exact.py`. To regenerate imported study objects first run `bash ../otherness/check.sh` and `bash ../from-otherness/check.sh` from this directory. The verification files separate general Lean proofs from finite enumeration.
