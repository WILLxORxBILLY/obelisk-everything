# Quantum-causal substrate: make phase, geometry and weights consequences

2026-12-31. Independent research, not an amendment of the primitives. The author's condensed target is **quantum causal deterministic reasoning and computational substrate**. The research standard is to start from otherness, charge and finite combinatorics and derive additional structures where possible, not to assume Hilbert space, Euclidean space or a probability distribution. This note narrows a concrete unresolved lift in the authored [F8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md), [F18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md), [F19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) and [D6 quantum realization](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md). Established finite Heisenberg/Pauli and Clifford mathematics is used explicitly; the value here is the exact derivation/obstruction in the Obelisk interface and identification of the next missing theorem, not a claim to have discovered quantum mechanics or priority for these algebraic facts.

## 1. The minimal phase witness

Take the finite generated nondegenerate comparison (V,B) over F2 of even rank 2n>0 from F8. We test this precise **lift requirement**, which is not a consequence assumed from F2:

- the charges have representatives E_a in an associative multiplicative group with degrees a in V, whose product degree is a+b;
- the degree-zero group is central; it includes a nontrivial distinguished sign −1 of order two;
- each degree has a chosen representative with E_a²=1, E_0=1;
- signed comparison is realized by E_a E_b=(-1)^{B(a,b)} E_b E_a.

These are algebraic conditions about a proposed realization of charge and its comparison, not a definition of Hilbert space or a probability postulate. Their weakest derivation from the actual charge and composition syntax is a research obligation. F18's involution on profile labels alone is weaker than the involution requirement on charge representatives.

**Proposition 1.** The central phase kernel must contain an element j with j²=−1. Indeed choose B(a,b)=1. Set j=E_a E_b E_{a+b}^{−1}; this has degree zero and is central. Squaring the identity E_a E_b=j E_{a+b} gives j²=−1. Therefore four distinct central phases are necessary. No chosen geometry, amplitudes or probability entered.

Four phases suffice, and the minimal extension is unique up to a choice of the two central roots and symplectic presentation. Choose a symplectic basis (p,q) of V only as a proof coordinate, and take abstract words (k,p,q), k mod 4, with multiplication
$$
(k,p,q)(l,s,t)=(k+l+2\,q\cdot s,\ p+s,\ q+t),
$$
with binary vector additions. Associativity follows from bilinearity. The central j is (1,0,0), and choosing E_(p,q)=(p·q,p,q) makes every E_a square to identity. The commutator is exactly j^{2B(a,b)}. Conversely in any minimal extension take lifts of the symplectic basis, reorder the words using the signed comparison, and obtain these same normal forms; distinct degrees and the four distinct phases guarantee uniqueness. A bare sign-only extension can realize comparison if the square law is weakened to a quadratic-refinement rule, so the four-phase conclusion is conditional on the all-involutive-representative requirement.

## 2. The canonical positive form, without a supplied Euclidean metric

Work first over rational formal combinations of the above words and identify the algebraic sign j² with the scalar −1. No continuous coefficient space is needed for the construction. Its degree-zero coefficient field is K=Q[j]/(j²+1); conjugation sends j to −j. The word algebra has K-basis E_a and involution given by reversal of products and conjugation of scalar coefficients. In particular E_a^*=E_a, j^*=−j.

Define τ by extracting the identity coefficient. Nondegeneracy supplies for each a≠0 a b with B(a,b)=1, so conjugation by E_b changes the sign of E_a. Thus **τ is the unique K-linear normalized functional invariant under every charge conjugation**, since each nonzero-grade coefficient is annihilated by such invariance. It is also tracial: the only pairs of basis degrees whose product has degree zero are equal pairs.

The evaluation
$$
\tau(X^*X)=\sum_a \overline{x_a}x_a,\qquad X=\sum_a x_aE_a,
$$
is a nonnegative rational number, zero only at the zero element. This follows from graded word cancellation, not assigned squared amplitudes. Define the scalar product by τ(X^*Y), which is positive definite as a consequence. Its Euclidean norm after real scalar completion is a reading of the algebra. Moreover any Hermitian scalar product that is invariant under left and right multiplication by every E_a has this form up to one overall scalar: conjugation forces distinct basis grades to be orthogonal, and left multiplication equates their squared lengths. The proof uses only the signed comparison and normalized invariance. Selecting a real/complex completion when a continuous model is needed remains an extra mathematical operation; the rational calculation itself does not require it.

In the proof coordinates, an explicit faithful representation on K-valued functions of n binary variables is obtained from translations X_p and signs Z_q. The E_(p,q) act as j^{p·q}X_p Z_q; elementary character orthogonality proves that the 2^{2n} matrices are linearly independent. They exhaust the full matrix algebra on dimension 2^n. A faithful linear representation cannot have lower dimension by the dimension bound. Thus the usual finite Hilbert-space reading at dimension 2^n is recovered from the charge algebra; no metric or matrix algebra was used as a premise. The particular coordinate basis is a presentation, not an intrinsically distinguished Lagrangian.

## 3. Exact combinatorial weights, not a stipulated distribution

For a nonzero charge a, (1±E_a)/2 are complementary self-adjoint idempotents, with τ-weight exactly 1/2 since τ(E_a)=0. For k independent pairwise silent charge degrees a_i, the products
$$
P_s=2^{-k}\prod_{i=1}^k(1+(-1)^{s_i}E_{a_i})
$$
are pairwise orthogonal self-adjoint idempotents summing to unity. Expanding the product, all nonempty subsets have nonzero degree, so τ(P_s)=2^{-k} exactly. The weights are the result of cancellation plus invariance. They agree with the normalized dimension of the corresponding joint eigenspaces in the matrix representation. More generally the positive normalized word trace assigns nonnegative, additive weights to orthogonal idempotents. No population-frequency or prior distribution was supplied.

These are **canonical reference weights**, not an automatic probability law of actual outcomes. Inventing actual outcome frequencies, or interpreting an arbitrary non-invariant state as this trace, would reproduce the same error corrected in Entropy37. The next test is whether the declared observation and causal process force this reference trace or another functional, and whether the relevant weights are geometric surface weights, actual occurrence counts, or an inferred state. Do not collapse them.

## 4. Exact obstruction to a fully involutive signed turn

The F18 action is T_a(b)=b+B(a,b)a. Construct an algebra automorphism
$$
A_a(X)=(1+jE_a)X(1-jE_a)/2.
$$
This is a *-automorphism: the two factors before normalization are conjugate inverses up to the scalar 2. If B(a,b)=0 it fixes E_b; if B(a,b)=1 it sends E_b to jE_aE_b, which is self-adjoint and has degree T_a(b). Thus the authored F18 grade transformation has an exact signed lift directly from words. The rational formula needs no stipulated Hilbert-space angle or square root. If one wishes to normalize a single implementing vector operator, the sqrt(2) factor results from the norm calculation.

But A_a²=Ad(E_a), not identity on signed words. It has order four for a≠0. The discrepancy is invisible at degree level and visible to a comparison of signs. It cannot be removed by merely asserting that F18 is involutive.

**Proposition 2 (complete lift classification at this cut).** All K-linear *-automorphisms that send each charge grade to T_a of that grade are
$$
\Phi_c=\operatorname{Ad}(E_c)\circ A_a,\qquad c\in V.
$$
To prove it, compose any such lift with A_a^{-1}. The resulting grade-preserving map takes each self-adjoint E_b to λ_b E_b, with λ_b∈{±1} because square and involution are preserved. Multiplication makes b↦λ_b an additive character. Nondegeneracy identifies each character uniquely with b↦(-1)^{B(c,b)}, exactly Ad(E_c).

The square is Ad(E_(c+T_a c+a))=Ad(E_((1+B(a,c))a)), so **Φ_c is involutive iff B(a,c)=1**. There are exactly 2^{2n−1} such lifts. The involutive candidates are permuted without a fixed point by conjugation with A_a, since c→T_a c=c+a. A_a fixes the signed input E_a, and is an automorphism of the entire comparison-derived signed algebra. Therefore an assignment of a signed involutive lift depending only on this signed a and the algebra cannot be natural under all automorphisms preserving that input: it would have to commute with A_a, and none of the involutive candidates does. An additional complementary relation (or a recorded choice of one), not a coordinate trick, is necessary for this **particular fully signed involution contract**. The canonical A_a still gives a coherent order-four lift without that supplied companion. This is the precise separation: involutive effect in the comparison quotient, signed continuation, and selected presentation. It gives a concrete mathematical test of what additional distinctions actual causal memory must carry.

Exact independent word enumeration verified the following (not a Lean or native compile):
| Rank | Group elements | Associativity triples | Lift squares | Commutator pairs | Involutive signed T lifts, all nonzero a | Fixed under canonical turn conjugation |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 16 | 4,096 | 4 | 16 | 6 | 0 |
| 4 | 64 | 262,144 | 16 | 256 | 120 | 0 |
| 6 | 256 | 16,777,216 | 64 | 4,096 | 2,016 | 0 |

## 5. Paid change is the route beyond pure Clifford logic

The lifted F18 transforms grade as a linear symplectic map, but D7 paid change is nonlinear Boolean conjunction. A Clifford-only coherent unitary (allowing fixed clean computational ancilla) cannot implement AND exactly on arbitrary basis inputs as a designated deterministic output. Conjugate the output's Z by the Clifford: its input expectation is either zero (if any X/Y changes a basis label) or a signed parity of input bits. If the bit is deterministic on every basis input, only the parity case survives. This cannot equal AND of two independent bits. A classical controller with a nonlinear feedback operation changes the supplied resources. Thus pure F18/Clifford closure does not yet implement the actual D7 grammar.

The reversible truth-table extension (x,y,z)→(x,y,z⊕xy) is an exact combinatorial permutation and supplies a candidate action in the basis presentation. Its coherent implementation is not fully determined by the classical truth table: any lift may carry input-dependent phases. A simple exact criterion is that the lifts must preserve the specified relative signed superpositions along a graph of basis labels. For a unitary U mapping basis e_x to a phase α_x times e_f(x), preserving the sum ray e_x+e_y→e_f(x)+e_f(y) on each tested edge forces α_x=α_y. If the graph is connected, all phases are common, so the entire coherent map is determined up to an overall irrelevant phase; if there are c connected components, c−1 independent relative phases remain. This is a precise preservation/force condition on continuation probes. Which such probes are constructible and payable by the authored comparisons is the crucial open interface, not a free invocation of superposition.

## 6. Research destination and established prior art

Known baseline: Gottesman's [stabilizer formalism](https://arxiv.org/abs/quant-ph/9705052), Gurevich–Hadani's [Weil representation in characteristic two](https://arxiv.org/abs/0808.1664), finite Heisenberg quantization and Clifford calculus. Hardy's [reconstruction](https://arxiv.org/abs/quant-ph/0101012) shows why one should distinguish operational probability and continuity axioms from the claim of deriving geometry. The quantum network [comb construction](https://arxiv.org/abs/0904.4483) and [quantum causal models](https://arxiv.org/abs/1906.10726) are important targets for comparison, not substitutes for a derived causal interface.

The next **frontier-level** goal is the minimal composition/causality theorem linking the existing unsigned charge algebra, its unavoidable signed phases under the stated lift contract, D7's nonlinear paid change, the F15/F22 future quotient, and the original two-arm information geometry. Prove what is necessary and sufficient for coherent comparison, selection of signed turns and representation of all lawful continuation requests, without stipulating an underlying Euclidean/Hilbert geometry, a probability distribution, or a model-specific universal dynamics. Prove either a canonical extension or a sharp countermodel with the exact smallest missing distinction. Compare with known quantum-process and causal-reconstruction frameworks; identify a rigorous result they do not already supply. The existing geometry, native grammar and causal memory must be kept as the same object. This is how the research becomes a computational substrate, rather than merely rediscovering a stabilizer group.
