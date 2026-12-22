# Deriving fusion directly from what can be recorded

This route needs **no supplied exchange operators**. It does not require a system at a second resolution. It starts with the comparison outcomes at the cuts and asks what kind of additional records can erase local predictive information while coexisting with one another.

## A one-resolution theorem

On a finite-dimensional quantum system let D₁,…,D_n be commuting sharp binary signs with product I. Use n≥3. These are the agreement signs for successive sides with equal outer caps as in [the setpoint construction](README.md). We do not assume that every section occurs, that the joint spaces are lines, or that the dimension is a power of two. Suppose each sign takes both values. Require at least three distinct joint sign lists to occur. For odd n the latter follows automatically since two lists would have to be negatives, which cannot have the same product. A single gap lies between D_i and D_(i+1).

Offer one further binary record at each gap. Make the following operational requirements.

1. **Predictability.** For each gap the inputs predicting either answer with certainty together span the system. A sufficient implementation is an immediately repeatable instrument whose average output on some input is full rank. Neither outcome probability nor the update channel is prescribed.
2. **Coexistence.** Any pair of gap records has a joint measurement with the stated effects as marginals. Each gap record also has such a joint measurement with each nonincident D_j. The joint instruments can be different for different pairs.
3. **Loss of local information.** Among all preparations certain to give the same answer at a gap, the mean of each of its two neighboring signs is constant. Allow two different unknown constants for the two answers and two different constants at the two ends. No value is prescribed. This tests the whole predictable subspace, not just the states produced by a particular reset channel.

**Conclusion.** Both means, on both answers at every gap, must be zero. Thus each incident comparison has equal probability of the two values. There are exactly 2^(n−1) allowed sign lists with equal multiplicities. In a single basis the gap observables are plain flips X_i, and the comparison signs are Z_(j−1) Z_j with equal caps. This forces the alternating Ising vacuum generators and the interval acquisition law for composition of these reflections. The statistics determine a representation of the sharp tests. Executing their reflections coherently is a separate control capability.

### Why the operators are forced

Write E for the effect of the positive gap answer. Its deterministic states live in the eigenvalue-one or eigenvalue-zero subspaces of E. Spanning makes E a projection. For the sufficient implementation in item 1, conditional outputs must predict immediate repetition. A full rank average forces their supports to span. Thus S=2E−I is a Hermitian involution derived from the detector.

A joint measurement of two projections forces commutation. Each positive joint effect is dominated by each of the two corresponding projections, hence supported in both ranges. Multiplying a marginal by the other projection in either order extracts the same joint effect. This proves all distant commutations required here. It does not assume non-disturbance of arbitrary physical update channels.

For a fixed gap write L=D_i, R=D_(i+1), H=LR. Since H equals the product of all outside signs, S commutes with H. Let P be either of the two gap outcome projections. Item 3 and polarization give

    P L P = l P,       P R P = r P,       r P = l H P.

Suppose at least three of the four (L,R) pairs occur. Both H signs occur. If P meets both H signs then l=r=0. If P misses one H sign, the other outcome contains the entire missing H space. On it L has an eigenvalue ±1, so the other outcome has a nonzero compression constant. It too must be supported on a single H sign. The two outcomes would then be precisely the two H spaces, with L constant on each. That permits at most two joint pairs, a contradiction. This argument includes a zero outcome by considering its complement first.

Thus L and R have zero diagonal blocks in the S decomposition. Equivalently S anticommutes with L and R. This argument has made no choice of a Pauli basis, a trace, a loop parameter or a mixing probability.

There is at least one neighboring pair with three or more possibilities. Otherwise every D_(i+1) would equal ±D_i since each is nonconstant, giving at most two lists altogether. Once the gap between L and R is settled, S reverses R and leaves the next outside comparison unchanged. That next comparison takes both values. The pair with R therefore has all four possibilities. The same argument propagates leftward. Every gap is settled.

Adjacent double changes generate every even sign change. Their span has no relation on a path, by stripping off the leftmost used edge. Thus all even words occur. Choose an orthonormal basis in the all-plus joint space. Move it by the product of the S_i indexed by each binary gap word. The products are unambiguous because the S_i commute and square to one. They produce orthogonal bases of the joint spaces and identify the hidden multiplicity. This proves the conclusion, including the concrete simultaneous basis.

The construction also proves sufficiency of the premises. For the ordinary X_i, a definite gap answer makes the two incident Z products unbiased. Distant measurements commute. The standard projective update is repeatable with full rank average on maximally mixed input. Hence the requirements characterize the stated sharp representation, allowing arbitrary unused multiplicity.

## Tolerance without assuming a tensor product

Keep items 1 and 2. In item 3 let d be a uniform upper bound on the **diameter of the mean signs** for preparations with a fixed certain outcome, separately for each incident comparison. Probability diameters are d/2. For d<1 the occurrence of all words with equal multiplicity still follows. On any joint input word, the derived reflection changes exactly its two neighboring signs with probability at least 1−d².

To prove it, start again at a pair supporting at least three joint values. If a gap outcome misses one H sign, its complement contains that full H sector. Take there an L eigenvector of sign a. If the complement also meets the opposite H sector, let b be the mean of L on any such vector. Comparing both L and R gives |a−b| and |a+b| at most d, impossible since |a|=1. Otherwise the outcomes must be exactly the H sectors, and at least one has L diameter two. Thus both outcomes meet both sectors.

For any two unit vectors of opposite H signs within one outcome, their L means u,v satisfy |u−v|, |u+v|≤d. Hence |u|,|v|≤d. The compressions respect H, so their operator norms are at most d. For P₊,P₋ the two projections,

    ‖(SL+LS)/2‖ = ‖P₊ L P₊ − P₋ L P₋‖ ≤ d.

Applied to an L eigenvector, the left operator measures the component of its transformed vector with unchanged L, up to a sign. The unchanged probability is at most d². The outside signs and H are preserved exactly. There is a nonzero component in the changed neighboring word for every nonzero input vector. Projection of S onto that target is injective on the source word space, and conversely. Thus both spaces have equal dimension. Propagation and orbit generation work as before. This is a robust statement about dimensions and measured transitions. No exact Temperley–Lieb identities are asserted at positive d.

## What is doing the work?

* **Only two profiles.** At even n, take a single classical sign Z, set every D_j=Z and every gap record equal to Z. Both predictability and coexistence hold. On each certain answer both neighboring signs are fixed, with no unbiasedness. This saturates the two-profile exception. Equal outer caps hold.
* **A frozen sign.** With n=5 take two independent classical signs A,B and comparisons (A,A,I,B,B). At the first two gaps record A and at the last two record B. All four profiles occur and the three operational requirements hold. The constant comparison stops propagation.
* **Dropping the local information condition.** Read the comparison signs themselves as the gap answers on the full classical space. Their perfectly predictable sectors still contain many preparations with different adjacent statistics.
* **Dropping coexistence between gaps.** In the [twisted family](Proof.md), every gap reflection still reverses both adjacent signs. The local information condition holds and all outside signs commute. Nontrivial square phases prohibit joint measurement of the two corresponding sharp gap tests.
* **Dropping predictive coverage.** Take a direct sum of the ordinary solution and a classical copy with effect I/2 at each gap. Every certain state lies in the ordinary summand. On the extra summand joint measurements can toss coins. No sharp reflection of those effects results.
* **Replacing predictable inputs by actual reset outputs.** On classical words answer any query by an independent coin and prepare an unrelated distribution with fair comparisons. Such output statistics alone do not give the compression equations above.

All arguments use ordinary finite quantum probabilities as supplied mathematics. The local information condition is a substantive claim about a detector. It is weaker than prescribing its output probabilities but rules out a purely comparative observer that never loses the local information. There is no inference from the existence of two fields to the existence of that detector.

## Which parts require agreement between gap tests?

Joint measurement between *different gaps* is needed only for the common flip basis and the full set of fusion relations in this proof. Coexistence with nonincident comparisons suffices for the half probabilities, the individual exchanges and the equal dimensions. Under full pairwise compatibility the [acquisition proof](Acquisition.md) gives a second route to the common basis. It also turns d<1 into an exact coherent memory requirement and a lower bound on a directly observable endpoint event. [Change the two probabilities](detector.html) in a four-dimensional instance of the compression argument.
