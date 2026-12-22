# Obelisk under attempted falsification

[36 reports](INDEX.md) · [Review instructions](BRIEF.md) · [Targets](targets.tsv) · [Clean replay](evidence/replay.log)

**The unconditional reconstruction fails.** A direct detector can preserve the exchange symmetries and every orthogonality tie while disagreeing with the quantum probability law. Farther along the chain, a vacuum wave can match every Ricci reading of flat space and change the area of a beam. Neither example contradicts the corresponding restricted Lean theorem. The assumptions that exclude the examples carry mathematical content.

We also found a claim that needs narrower wording in the original counting discussion. The exact finite code length can be *smaller* at balance than one step away. The Shannon limit survives.

## 1. Two attempts to force observation from algebra

Write a unit preparation as v, a unit test direction as w, their dot product as t, and q(x) = x₁x₂x₃. The independent equal-weight comparison has mismatch probability (1−t/3)/2. The direct acceptance probability is a separate observable. Two tests isolate two distinct gaps.

**First, can an exactly balanced comparison force a direct tie?** Consider the smooth response

    p₀(v,w) = (1+t)/2 + (1−t²) q(v) q(w)/4.

It stays in [0,1], is reciprocal, complements under reversal, respects simultaneous signed permutations, gives certainty on matched inputs, and returns the calibrated probabilities for all coordinate tests. At the repository pair v=(2,1,−2)/3 and w=(1,2,2)/3 the three mismatch probabilities are 7/18, 7/18, 13/18. Their mean is 1/2. Conjugation by the preparation flips the test, yet direct acceptance is **721/1458**. A physical detector invariant under that conjugation would rule this out. The existence of the conjugation as a matrix identity alone leaves this response available. [Review 08](reviews/08.md) · [Lean](Detector.lean)

**Second, keep that conjugation symmetry and every tie. Does the full Born law follow?** The stronger control developed during this audit is

    c = v × w
    p₁(v,w) = (1+t)/2 + t q(c)²/4.

The preparation conjugation sends w to 2tv−w. It leaves t unchanged and sends c to −c. Thus p₁ is invariant. Interchanging the arguments also negates c. Reversing one argument complements the result. Simultaneous signed permutations preserve q(c)². A coordinate test makes one component of c zero, so **every coordinate calibration survives**. The correction also vanishes at certainty and at every tie. In fact

    p₁ − 1/2 = t (2+q(c)²)/4.

Since q(c)² ≤ ‖c‖² = 1−t², the correction has magnitude at most (1−|t|)/2. Hence this is a probability throughout the unit sphere. Set v=(1,2,2)/3 and w=(2,2,−1)/3. Then t=4/9, c=(−6,5,−2)/9, and

    linear prediction = 13/18
    p₁                = 768437/1062882.

The deviation is small and exactly nonzero. [Lean](Covariant.lean) verifies the bounds, axis formulas, reciprocity, complementation, conjugation, equivalence of ties and failure of the randomized law. The signed-permutation observation follows from the cross product transformation rule.

**The missing test can be stated precisely.** Mix this comparison with a negative standard in relative amount 4/9. The pooled contrast 4/27 cancels the standard contribution −4/27. The direct bias after adding that standard, before dividing by total weight, is 2p₁−1−4/9, which is nonzero. The response fails the repository's [randomized tie law](../from-otherness/Balance.lean#L28). The construction is a smooth response on pure pairs. It makes no claim of affinity on mixtures or covariance under arbitrary simultaneous spatial rotations. Those stronger premises can exclude it. At fair weights the Lean equivalence `born_iff` makes clear how much the randomized law supplies. Treating that law as a consequence of unmixed ties would be circular.

## 2. What the entropy record forgets

**Finite counts.** [Counting.md](../entropy/Counting.md#L51) should say that the *limiting per-position rate* is maximal at balance. For ten identifiable positions with erased answer names, a 5–5 split gives 252/2 = 126 records, needing seven bits. A 4–6 split gives 210 records, needing eight. Only at balance do both complementary subsets occur in the same fixed-size enumeration. This is a counterexample to the finite reading of “exact rate.” The finite bounds and convergence to the Shannon rate stand. [Review 10](reviews/10.md) · [Exhaustive enumeration](controls.py) · [Kernel computation](Rate.lean)

**Dynamics.** Take Tₜ(v)=a(t)v with a(t)=3⁻ᵗ for 0≤t<1 and a(t)=−3⁻ᵗ thereafter. Each map separately is a physical qubit channel by the explicit nonnegative Pauli weights in [review 15](reviews/15.md). Every fixed-reference entropy agrees between a single step of duration s+t and the two composed steps. Yet on e₁, one full step gives −e₁/3 and two half steps give +e₁/3. This discontinuous family defeats substituting equality of entropies for equality of states. It violates the actual vector semigroup premise. [Lean](Rate.lean)

**Exact phase.** U=diag(1,i) and −U have the same determinant, the same action by conjugation on every input, and the same even and odd order intensities for every matrix A. Against I, the two values of |det(I−U)|² are 0 and 8. A common nonzero exact input–output pair exists in only one case. [LostSign.lean](LostSign.lean) invokes the repository's own `Recovers` predicate. This is a single-event record with no phase lift. Retaining exact amplitudes, or choosing a continuous lift with known initial sign and the determinant along the path, changes that record. The [incidence proof](../geometry/Incidence.lean) expressly uses exact vectors. If only rays are compared, every pair of unitaries shares an output ray on an eigenvector of their relative unitary. [Review 30](reviews/30.md)

## 3. The gravity obstruction

**Same algebra, different initial focusing.** [Review 36](reviews/36.md) keeps the entire unitary record and changes the physical metric from g to Fg. Let θ be the phase of det U and m a positive integer. Choose

    F(θ) = 1 + (cos(mθ) − cos(2mθ))/(6m²).

This preserves all matrix comparisons as functions of phase and every unparameterized null path. It also preserves the affine duration of every phase step of length 2π/m from every starting phase, using dλ/ds = F along the null projector curves. At identity, the two metrics and their first derivatives agree. Both clocks give H″(0) = −1/(9 ln 2). Yet the second derivative of (log F)/2 is 1/4, so the conformal Ricci correction is −1/2. The physical Ricci reading changes **from 1/2 to zero**. The rescaled metric violates the continuous affine-clock premise and bi-invariance. It also breaks the identification of the full matrix discrepancy with the physical metric scale away from identity. [Independent scalar check](clock_control.py) · [Output](evidence/clock.txt)

**Even perfect Ricci data can miss gravity.** In the four-dimensional bi-invariant family the repository derives

    Ric(k,k) = g(a,k)²/2               for null k.

If this vanishes on e₀±e₁, e₀+e₂, e₀+e₃, then a is orthogonal to a spanning set. Hence a=0, its bracket vanishes, and R=0. [Vacuum.lean](Vacuum.lean) checks the implication from vanishing on the entire cone and uses only those four directions. Thus the family has **no nonflat Ricci-flat member**.

Now take two cases of the repository's [wave metric](../focusing/README.md#L104) with b=h=e=0 and d either zero or one,

    ds² = 2 du dv + dx² + dy² + d (x²−y²) du².

Both have zero scalar source, zero circulation, the same constant comparison entropy, and zero Ricci tensor. On x=y=0 the metric and all first derivatives also agree. The transverse tidal matrices there are 0 and diag(−1,1). For an initially parallel unit beam along the central null ray the width matrices are I and diag(cosh s, cos s). Before the first caustic the areas are

    flat      1
    wave      cosh(s) cos(s) = 1 − s⁴/6 + O(s⁸).

Both second derivatives vanish. Their fourth derivatives are 0 and −4. This is the missing information in the Ricci trace made observable as a later area difference. [Symbolic check](tidal.py) · [Output](evidence/tidal.txt)

Seven calibrated null readings do recover full curvature *within* the four-parameter family. Outside it, even all null Ricci readings can miss a trace-free tide. For the stronger claim that the recorded rotation always recovers even Ricci focusing, [review 29](reviews/29.md) constructs an entire nonconstant record common to a curved and a flat example. That pair relaxes the geometric restriction h=0. The vacuum pair above keeps h=0 and varies d.

**Even within the homogeneous geometry, beam preparation matters.** At angular speed 2 and with unit initial width matrix, compare zero initial width derivative with diag(1,−1). The first beam has area cos²(s). The second has widths cos(s)±sin(s) and area cos(2s) before its first caustic. Both initial area slopes vanish. Their second derivatives are −2 and −4. The order comparison is unchanged. The prescribed parallel initial data remove this ambiguity. [Review 34](reviews/34.md)

**What the algebra fixes.** The coherent order calculation gives a real two-dimensional area determinant. Identifying the matrices with displacements, the determinant cone with physical null directions, and phase with affine time supplies additional information. For example, the same internal operations can ride on ordinary affine translations, with Ric(k,k)=0 instead of 1/2 at k=e₀+e₃. [Review 22](reviews/22.md) The induced Einstein–scalar identity also survives, with both sides determined by the bracket. A constant independent scalar on that same Pauli geometry violates the equation for every cosmological constant. [Review 25](reviews/25.md)

## 4. Which minima survived?

| Target and retained observations | Result under the stated restrictions |
|---|---|
| Complex qubit state, named calibrated charge probabilities | All [three](reviews/05.md) are necessary, even for strictly positive states. |
| Bias up to reversal, fixed pooled entropies | [Five](reviews/12.md) on the full ball. Four can suffice if purity is promised. |
| Scalar affine map, fixed tie tests against unchanged references | [Eleven](reviews/13.md) suffice and are minimal for this measurement model. |
| Arbitrary symmetric form modulo the metric, fixed null evaluations | [Nine](reviews/20.md) are necessary and sufficient. |
| Curvature in the variable-a family, fixed affine null evaluations | [Seven](reviews/28.md) are necessary and sufficient. |
| Conformal scale up to a constant, rank-one phase clocks | [Two](reviews/31.md) appropriately chosen families through every starting point suffice. One central timelike family can suffice in a broader class. |

These are separate identification problems. Adding the counts would double-count shared structure. None gives an absolute number of axioms from which all the physical identifications follow.

## 5. Scope and reproduction

The coordinator dispatched 37 separate Sol 6.2 High reviewers with fresh contexts and one falsification assignment apiece, at most three active simultaneously. One stalled assignment was replaced before it produced a report. The [index](INDEX.md) counts each completed assignment once. A surviving argument means the specified attack did not refute it. The reviewers covered the selected chain from exchange to gravity, with targeted checks against the sibling v6 source. This is not a proof of consistency of the entire repository or a census of every theorem.

Run from this directory with a built v6 checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`, Lean 4.36.0, Python 3 and SymPy.

    bash replay.sh /absolute/path/to/obelisk-v6
    python3 clock_control.py

The clean run passed all 39 local modules, including the five audit files. The replay rebuilds local modules into a fresh temporary directory and uses the existing compiled v6 and Mathlib libraries. It treats Lean warnings as errors and checks printed axiom reports for sorryAx. It then runs the order and clock checks, enumerates finite comparison records, and runs the wave and tidal controls. The five new Lean files are [Detector](Detector.lean), [Covariant](Covariant.lean), [Rate](Rate.lean), [LostSign](LostSign.lean) and [Vacuum](Vacuum.lean). The smooth geometry, interpretation of channels, and general lower bounds include written arguments. The wave calculation uses SymPy. The builds do not establish the physical observability of the assumed data.
