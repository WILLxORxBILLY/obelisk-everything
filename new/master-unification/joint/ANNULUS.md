# What must return with the historical spin annulus?

[Core CXVI and the earlier V6 premise](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef9eb03fe7b2245b26c28d3a9a218d34718380d1/new/joint-acquisition-frontier/core-concordance-v1/core-cxvi-historical-nappe-annulus/CORE-CXVI-HISTORICAL-NAPPE-CLIFFORD-ANNULUS-SANDWICH.md) · [Core CXV §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef9eb03fe7b2245b26c28d3a9a218d34718380d1/new/joint-acquisition-frontier/core-concordance-v1/core-cxv-unlabelled-annulus/CORE-CXV-ORIGINAL-C76-UNLABELLED-ANNULUS-INTERFEROMETER.md) · [Native and matrix checks](annulus.py) · [Log](logs/annulus.log)

## 1. The sharp conditional law

Keep the peer's actual eight-dimensional representation and the actual unknown boundary operation T_b=XP₊+(−1)ᵇP₋. The datum b is the twist affecting the physical operation. The [historical wall pairing](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ComparisonTheorem.lean#L738-L770) already decides the two permitted classes under its pairing hypothesis. Here the question is how well one noisy return carries that distinction when this independent pairing is unavailable.

Take the balanced sector probe of CXVI, allowing arbitrary sector-dependent correlations. Up to a known sign and sector-preserving bases, just before readout the joint state on sector, returned record R and inaccessible environment H is

    ( |+⟩ |u⟩ + (−1)ᵇ |−⟩ |v⟩ ) / √2,         ‖u‖=‖v‖=1.

The two kets lie on R⊗H and are the same for both hypotheses. Any purification that cannot be accessed belongs to H. Assume equal priors, phase-sensitive joint operations on the accessible factors and one use. Let P and Q be the H marginals of u and v. Put F(A,B)=‖√A √B‖₁ for positive, possibly subnormalized operators.

**At prescribed conclusive mass p>0 the best conditional probability of a correct decision is**

    1/2 + (1/p) max F(A,B)
    over 0≤A≤P/2,   0≤B≤Q/2,   tr(A+B)=p.

In particular at p=1 the answer is (1+F(P,Q))/2. The largest conclusive mass with zero error is

    p_exact = max { tr Y : 0≤Y≤P, Y≤Q }.

It is positive exactly when the hidden supports intersect nontrivially. Deterministic perfect readout requires P=Q. These statements concern a *known* coupling and optimized instrument. Merely knowing the two visible directions cannot calibrate an arbitrary unknown measurement.

**Proof.** Average any three-outcome measurement with its conjugate by the sector sign while exchanging the guesses. Both total success and total conclusive mass are unchanged. The sum E of its conclusive effects is block diagonal and has the same probability under either hypothesis. Realize it by its block square root and a binary measurement on the support. The passed vectors have H marginals on the two arms A and B as above, including the factor 1/2. Conversely any A≤P/2 is achievable by a contraction on the accessible purification of P, by taking the transpose of the effect 2P^(−1/2) A P^(−1/2) on the paired Schmidt support. Do the same independently for Q. With a common purification convention one can write the passed arms as matrices L,M with L†L=A and M†M=B (or both transposed). The opposite-sign output difference has off-diagonal blocks 2LM† and its adjoint. Polar decomposition gives ‖LM†‖₁=F(A,B). The binary trace-norm formula proves the displayed optimum. By Hilbert–Schmidt Cauchy–Schwarz optimized over unitaries, F(A,B)≤√(tr A tr B)≤p/2 with equality precisely at A=B. Set Y=2A. A nonzero common substate exists iff a small positive multiple of a rank-one projector fits in both supports. At trace one both inequalities force equality of P and Q. ∎

The root-fidelity identity and binary testing are standard. The reduction above includes the entire abstention curve for these two sector-correlated purifications. It specializes mixed-state discrimination with an inconclusive outcome. It is not a priority claim for the general optimization.

## 2. Sharp examples, including a discontinuity

* For P=diag(9,1)/10 and Q=diag(1,9)/10, p_exact=1/5. At p≤1/5 the best score is one. For larger p it is 1/2+√((p−1/10)/10)/p, reaching 4/5 at p=1. Dephase A,B in this basis. Fidelity cannot decrease, as seen by bounding the trace norm of the sum of the two column outer products by the sum of their norms. Average with the swapped and reflected solution using concavity of the scalar geometric mean. The diagonal pair is now (h,l)/2 and (l,h)/2, with h+l=p, l≤1/10 and h≤9/10. Choose l as close to p/2 as permitted. [Replay](logs/annulus.log) diagonalizes ten passed output differences exactly.
* For distinct nonorthogonal pure P,Q, p_exact=0 even when F(P,Q) is arbitrarily close to one. Consequently no positive lower bound on exact yield follows from near-perfect deterministic success alone.
* Let inaccessible H have n≥2 binary factors and take two phase-opposite equal superpositions of the all-zero and all-one words. If the two arm tags are identical the score is one. If opposite, the score is 1/2 for every p. Every proper marginal of each hidden tag is identical between the two worlds. Return even one of these factors and the new hidden marginals agree, restoring perfect discrimination. Conversely tags consisting of the two constant computational words require **all** factors back to restore any advantage. These conclusions use the full phase-sensitive joint read. They do not assert that separate direct inspection of hidden systems leaves the same interference available.

## 3. Native control and physical debt

The [published twist banks](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f2ef357a80540c97e8ee2f330474690400566447/new/native-twist-sign/native) were replayed byte for byte as source, twice per polarity including opposite controls. In the [composed bank](data/Sector.obl) let j be a returned phase error. In CXVI's convention the odd quarter U=(I+CW)/√2, actual operation CʲT_b and inverse quarter take the prepared plus vector into the nappe sector b XOR j. The reader finds twins (0,3) for the detector and (0,1) for the mark. Together they derive b. The matrix check reconstructs C,W,G,V and the four Clifford generators, checks the two projector ranks 6 and 2 and verifies all four responses. It does not create the actual T_b or the error tag.

At minimum this exercise pays for the peer's odd crossing and its inverse, a sector read and, for classical correction, a matched error mark. The optimized quantum theorem additionally requires a general filter on accessible purifying coordinates and an optimal binary measurement. Its zero-error value is a semidefinite program in the hidden dimension if the full coupling is specified. No pulse-optimal realization of those general operations is claimed. The [autonomous occurrence result](activity/README.md) addresses the opposite engineering use of hidden tags, where one deliberately prevents coherent recombination of histories. Which side can access the record changes the theorem.
