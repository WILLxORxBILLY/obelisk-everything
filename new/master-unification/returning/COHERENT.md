# Exact obstruction for coherent detector programs

[Classical route and a failed extension](KICKS.md) · [Threshold checks](programs.py) · [Independent live test](LIVE.md)

A coherent record can program a surviving **subspace** without revealing any perfectly readable bit. The obstruction admits a necessary and sufficient compression test. For two equally frequent pure programs, a perfect clean score forces mixing precisely when the absolute inner product exceeds **7/8** on the native carrier. Replacing one of eight directions can preserve the other seven in both the success and complementary output.

## 1. Contract and theorem

Use the [Kicks](KICKS.md) contact cut. Now a fresh quantum tag in state σ_i accompanies visible ray i, conditionally independent of the incoming memory and its reference. Only the following feedback is allowed. A single fixed channel D consumes E and the tag, producing E. Each F_i(X)=D(X⊗σ_i) is bistochastic. There is no additional output of D that can later affect the experiment. The joint unitary U follows, then discard S. The tracial-input score of U with that route neutralized is bounded below by h>1−1/d. The dimension cap and VIII therefore force m=d. The finite-dimensional σ_i and calibration of the route are supplied inputs. A classical encoding with hidden nonunital subbranches need not satisfy the stronger classical model of an individually bistochastic kick for each reported symbol.

For each k=1,…,d−1 seek the following objects.

* A family of rank k orthogonal projections P_i on the d-level intermediate E (individual projectors, not necessarily mutually orthogonal).
* Two channels A,B from the tag space to E obeying, simultaneously for every i,

      A(σ_i) = P_i/k,           B(σ_i) = (I−P_i)/(d−k).

* A common unit vector e in E. Set a_i=⟨e|P_i|e⟩. Let T index the k largest a_i, breaking ties arbitrarily. Define

      H = (Σ_{i∈T} a_i + Σ_{i∉T} (1−a_i))/d.

Let H_max be the largest H over these witnesses. The sets are nonempty (constant projections and constant channels) and compact in finite dimension.

**Theorem.** The score and tag menu force complete mixing for every compatible device **iff h>H_max**. If this holds the actual traceless Hilbert–Schmidt norm is uniformly bounded below one. If h≤H_max, a compatible device preserves a nontrivial hidden sector at every step. The obstruction is for a score **lower bound**. It need not describe the behavior of a particular calibrated processor.

Equivalently, to break the guarantee at a perfect score one needs k rays where e lies in P_i and d−k rays where it is perpendicular, with both normalized families physically preparable from the tags. Perfect discrimination is not required. Requiring the complementary family is essential to the derivation, as the unused portion of a unital input must also be accounted for.

## 2. Reduction from all future histories to one projection

For unital trace-preserving maps the Hilbert–Schmidt norm cannot increase. If the one-step update Ψ has norm one on traceless operators then some nonzero traceless Hermitian X attains equality by compactness and splitting into Hermitian parts. Apply the two contractions

    X ↦ Y = diag_i F_i(X) ↦ K(Y) = tr_S UYU†/d,

using the joint norm scaled as in Kicks. Equality forces ‖F_i(X)‖₂=‖X‖₂ for every i. Also K* K(Y)=Y since K* is isometric, so UYU†=I⊗Ψ(X).

Here is why an equality case transports projections exactly. Write F_i(X)=V†(X⊗I)V with V an isometry. The positive Schwarz defect F_i(X²)−F_i(X)² has trace zero. Factoring it through I−VV† gives (X⊗I)V=VF_i(X). Hence F_i agrees with polynomial functional calculus on X. Take any nontrivial spectral projection P of X (a polynomial on its finite spectrum). Each P_i=F_i(P) is a projection of the same rank k by trace preservation. The joint equality gives

    U L U† = I⊗Q,        L = diag_i P_i,

with Q a rank k projection. Feed P/k and its normalized complement to D with arbitrary tag input. This supplies precisely the two channels A and B above. This step tests all input coherences even though the output witness is a projection.

Let e attain the clean score and write N=I⊗|e⟩⟨e|. The preimage of visible pass under U splits into a rank k subprojection of L and a rank d−k subprojection of its complement. Its trace against N, divided by d, is the score. The nonzero eigenvalues of LNL are the nonzero a_i. Those for the complementary compression are 1−a_i with zeros omitted. Maximizing independently on the two subspaces selects the largest k values in the first and largest d−k in the second (the elementary Ky Fan bound, obtained by assigning diagonal weights between zero and one of the indicated sum). Thus the score is at most H. Equality is attainable by extending orthonormal bases in the two subspaces.

Conversely fix a feasible witness and choose a hidden rank k projection P. Measure P versus I−P on the incoming E. On the two outcomes apply A or B to the tag. This single processor has F_i(P)=P_i and F_i(I−P)=I−P_i and is trace preserving and unital on E for each tag. In the maximizing extension choose Q=P and map the selected pass subspaces to φ⊗P and φ⊗(I−P), respectively, using range notation. Complete on the orthogonal complements to realize U L U†=I⊗P. The clean score on e is H. The update fixes P and I−P forever. Thus even a one-step norm obstruction, which for a fixed channel could be transient, can always be converted into permanent memory **within the class**. This proves both directions.

When the obstruction is absent, compactness of the permitted D,U,e gives a common norm bound c<1. The reference estimate is min(1,d c^n/2) in half diamond distance to tracial replacement after n contacts. For algebraic tag entries and thresholds the obstruction is decidable in principle by real quantifier elimination. Enumerate k and the subsets T, represent the two channels by positive Choi matrices with trace constraints, enforce the projection equations and H≥h. Maximizing over T allows omitting ordering constraints. The problem is not a single convex program. A certified rational upper bound c<1 can likewise be sought by testing candidate violations over D,U,e,X with ‖X‖₂=1 and tr X=0. Bisection eventually separates from one under strict margin. This is a finite semialgebraic reduction, without a claim of practical general runtime. Uncertain tags need robust bounds over their admitted set.

## 3. Two pure tags, exact solution

Let d=2n, n≥2, with n labels carrying each of two pure tags. Write f for their absolute inner product. Then

    c₀ = max(0, nf−(n−1)),
    H_max = max{1−1/d, (1+√(1−c₀²))/2}.

In particular for h>1−1/d the exact condition is

    f > (n−1 + 2√(h(1−h)))/n.

Equality admits the obstruction. For the 16-level experiment at h=1 this becomes f>7/8. At h=99/100 the boundary increases to (7+√99/50)/8. The test is on the *root* overlap, not its square.

**Proof.** There are at most two P_i values, say P₀,P₁, since A is fixed. If k≠n, the list of a_i consists of two constants each repeated n times, so dH≤max(k,d−k,d−|n−k|)≤d−1 by checking the four endpoint pairs of the two constants (a maximum of linear forms is convex). The value 1−1/d is attainable with k=1, constant P_i and e perpendicular to their range.

If k=n choose orthonormal column frames V₀,V₁ of the two ranges. Let s₁≥…≥s_n be the singular values of V₀†V₁. Purifications of P_j/n have Schmidt form n^(−1/2) Σ_l v_jl⊗u_jl with the u_jl orthonormal in an environment. Choose the v_jl in principal bases so their cross matrix is diagonal with entries s_l. A dilation of A must take the two input tag vectors to such purifications preserving their inner product. Therefore

    nf ≤ Σ_l s_l ≤ n−1+s_n.

In those bases the difference P₀−P₁ splits into two-dimensional principal planes with eigenvalues ±√(1−s_l²), and vanishes on common directions and their common complement. This follows by writing the second vector as s_l times the first plus √(1−s_l²) times its unit perpendicular, treating s_l=1 separately. Thus |a₀−a₁|≤√(1−c₀²), giving the bound.

For attainment choose n−1 common axes and one moving line with overlap c₀ in the remaining two-plane, leaving another n−1 axes orthogonal to both ranges. Their complements have the same list of principal cosines. For either family use matching environmental bases. The resulting purification inner product is (n−1+c₀)/n. To reduce it to f append two pure environment flags with the required overlap ratio. The two output vectors now have the same Gram matrix as the input vectors, after harmless phase choices. Extend their span isometry into a sufficiently large environment, then discard the environment. This constructs each of A,B. Choose a top eigenvector of P₀−P₁ for e. The extension in §2 realizes the score and the sealed sector. This includes the coincident-tag endpoint by continuity or identical frames. The formula follows.

At f=7/8 the participating processor can use seven identical purification components and one orthogonal pair. Only that last component needs to differ. Every measured classical reading of the tags still fails to separate the two groups perfectly. The coherent processor consumes the tag, and can output a normalized projection over eight directions conditional on a hidden population. The [simpler attack](KICKS.md#3-a-nonorthogonal-quantum-record-can-defeat-the-classical-criterion) is a direct exact matrix control, not the optimizer.

## 4. Historical link and limits

This is the projection version of the [Master VII paired Gram question](../continuity/TRANSFER.md). A source must support both images of a distinction using the **same** tag family and a single admissible processor. Purification matching, monotonicity of fidelity, the multiplicative domain of a unital map and principal angles are classical tools. See [Chefles, Jozsa and Winter, On the existence of physical transformations between sets of quantum states](https://arxiv.org/abs/quant-ph/0307227) for common channels and Gram compatibility. The extra reduction here turns norm equality into a score-optimized pair of complementary output families and then constructs a permanent hidden obstruction. No general quantum-state transformation or priority claim follows.

The tag channel is a supplied physical resource. An orthogonal meter copy outside this model, nonunital conditional action, steering of U, or an intermediate tag correlated with prior E changes the problem. In particular this does not derive a coherent detector from the native logical comparison. [Live scoring](LIVE.md) provides a different route when the feedback can be left on during calibration.
