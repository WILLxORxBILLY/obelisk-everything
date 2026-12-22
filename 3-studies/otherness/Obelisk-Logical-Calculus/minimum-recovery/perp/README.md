# Orthogonality and completeness

The proposal is to replace the arrows between subjects by ⟂. Here is one precise interpretation. The pairing is between a **question** and a **change of realization**. It makes sense before choosing probabilities, a metric or a dynamics.

## Binary × sign

Let a binary question b have signs −1 and +1. A pair of possible realizations x,y gives a signed contrast δₓ−δᵧ. Evaluate the question on it.

    ⟨b, δₓ−δᵧ⟩ = sign b(x) − sign b(y)
    b ⟂ (x,y)  iff  ⟨b, δₓ−δᵧ⟩ = 0.

The pairing vanishes exactly when the answer is unchanged. Take a family S of retained questions. Form S⟂, all pairs on which every retained answer agrees. Take the complement again, now on the question side. This gives every question silent on those pairs.

**Theorem.** A binary question b is recoverable exactly when b ∈ S⟂⟂. For an arbitrary target t, recovery is equivalent to membership of every binary question about t in S⟂⟂. Equivalently, for a record r and target t, write Hᵣ for pairs agreeing on r and Δₜ for pairs disagreeing on t. The criterion is

    Hᵣ ⟂ Δₜ,         meaning Hᵣ ∩ Δₜ = ∅.

The supports can also be represented by orthogonal indicator vectors on a finite pair space. Neither a norm nor a measure is needed for the disjointness statement. The choice of what is hidden and what is required carries the direction of recovery.

**Proof.** A decoder gives the same answer at both ends of every hidden pair. Conversely, take any realization producing the observed record and read off its answer. Orthogonality makes this independent of the representative. If two target values differ, the binary question asking whether the value equals the first distinguishes them. This is the repository's [fibre criterion](../../forcing/Cohen.lean#L159) in paired form. [Lean proof](Perp.lean)

## Two meanings of complete

* The recoverable families form a **complete lattice**. Closing a record adds no new distinctions. Closing it again changes nothing. Arbitrary intersections of closed families are closed, and the least closed family containing a union is its double complement.
* A record determines **every** question about the realization precisely when the only hidden pairs are diagonal. For a specified target it suffices that all hidden pairs agree on the target. If deleting a test breaks recovery, a pair exists that agrees on every remaining test and changes both that test and the target. This gives inclusion-minimality when every deletion fails. Global minimum cardinality needs a separate lower bound.

For instance, on the four two-bit words, each coordinate alone misses parity. Together the two coordinates separate every word, so parity belongs to their double complement. Closing the union captures this joint consequence. An omitted question outside the closure gives the surjective disagreement map of [Cohen.lean](../../forcing/Cohen.lean#L174). Generic traces still use independent copies and specified dense requirements.

## What is complete in the charge algebra?

For unit bias vectors let P(v) be the set of unit directions u with v·u=0. In the Pauli chart these are exactly the anticommuting directions, by [BinarySign.balanced](../reverse/Algebra.lean#L60) and the pooled tie formula.

    P(v) = P(w)  iff  w = v or w = −v.

Indeed u=w−(v·w)v is perpendicular to v. If nonzero, its normalization is a test and must also be perpendicular to w. Then ‖u‖²=0, a contradiction. Thus w is a multiple of v, and unit length leaves two signs. One oriented sign against a nonperpendicular reference separates them. The sign here reverses the bias vector and changes the pure state. A ket's global phase leaves its bias vector fixed.

**What the same tests leave open.** With t=v·w and q(c)=c₁c₂c₃, the two responses

    p₀ = (1+t)/2
    p₁ = (1+t)/2 + t q(v×w)²/4

tie on exactly the same pairs because p₁−1/2 = t(2+q(v×w)²)/4. At v=(1,2,2)/3 and w=(2,2,−1)/3 the respective values are 13/18 and 768437/1062882. These detectors are a hidden pair for the entire tie record. The numerical probability distinguishes them. The same double-orthogonality criterion certifies both the positive result for unit directions modulo reversal and the obstruction for the response law. [Lean proof](Directions.lean) · [Detector validity](../falsification/Covariant.lean)

For gravity, the two metrics in [review 36](../falsification/reviews/36.md) preserve all tangent orthogonality relations under positive conformal rescaling. They differ on a null Ricci reading. Thus physical focusing also needs a record that separates that pair.

## Verification

Run `bash check.sh` here with the sibling v6 checkout and existing local study builds. The script rebuilds both files in a temporary directory using Lean 4.36.0 with warnings treated as errors. [Verification log](check.log)
