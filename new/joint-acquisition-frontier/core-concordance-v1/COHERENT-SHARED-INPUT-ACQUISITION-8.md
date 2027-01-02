# Core concordance XXXI — exact coherent shared-input acquisition: eight queries versus fourteen

2027-01-02. This extends [XXIX](ATTAINABLE-JOINT-FUSION-MEMORY-238.md) and [XXX](OPTIMAL-CHARGED-CENTER-ACQUISITION.md) into a sharply specified quantum-information comparison, connecting the actual native-generated joint residue space with an optimal coherent query procedure. We do not assume the corresponding physical oracle exists. We derive the query law conditional on this explicit interface, with no free outputs or uncharged hidden classical oracle.

## 1. Define the same input/output operation for both acquisition models

Let V=F2^16 in the common original grade coordinates. The current fixed-grade residual pair (M_E,M_U) ranges independently over the two 119-dimensional norm-zero spaces of alternating forms (XXIX). Consider the standard reversible vector oracle

    |x, z_E, z_U> -> |x, z_E+M_E x, z_U+M_U x>,

where x is a single common input in V and the two 16-bit response registers are separately supplied. M x denotes the dual row using the fixed coordinate pairing. The oracle must be the same occurrence and residual state throughout the query sequence. No intermediate output of the unknown processor is otherwise available. We allow arbitrary x, not merely the sixteen installed charged axes, and arbitrary coherent superpositions. Thus this is stronger than the restricted physical menu of XXX; it is an openly declared read interface.

On computational basis inputs this is precisely the full center-vector read of XXX and exactly fourteen adaptive classical settings are necessary and sufficient. The new claim is:

**Eight coherent invocations of the same shared-input oracle are necessary and sufficient for exact recovery of all 238 bits, with a constructive polynomial-coordinate-complexity query synthesizer.** If actual protected contact only supports specified charged inputs or incompatible source settings, the theorem does not license free coherent access to every x.

## 2. Exact Fourier lower bound (arbitrary quantum strategy)

Fourier conjugate the two response registers individually. The oracle becomes diagonal:

    |x,y_E,y_U> -> (-1)^( M_E(x,y_E)+M_U(x,y_U) ) |x,y_E,y_U>.

The unknown pair is a finite additive group K_E×K_U; its dual consists of pairs of alternating bivectors (A,B) modulo the two contraction functionals J_E^-1,J_U^-1, independently. One oracle query applies one of the characters represented by

    (x wedge y_E, x wedge y_U).

After t calls interleaved with arbitrary known unitaries and ancillas, the final pure output state, including any purification of observations/randomness, is a vector-valued Fourier polynomial in the unknown group element, with frequencies contained in t-fold sums of these allowed characters. Proof by induction: known unitaries only take linear combinations and the diagonal oracle multiplies each component by one allowed character. Thus the span of all possible final states has dimension at most the number of attainable frequency classes. Exact discrimination of every unknown pair requires all 2^238 character classes attainable, because the final states must be pairwise orthogonal.

For a single chart, every t-term sum of decomposable bivectors has alternating matrix rank at most 2t. Choose hyperbolic coordinates identifying J^-1 with the standard cross-block identity. Let A be the alternating matrix with off-diagonal cross block R and R^T, where R is the direct sum of four invertible 2×2 matrices [[0,1],[1,1]]. Both R and R+I are invertible over F2. Consequently A and A+J^-1 both have rank16. This character of the norm-zero quotient cannot be attained by fewer than eight decomposable terms. Taking its partner character trivial suffices to exclude seven queries for the full pair, irrespective of ancillas, coherent adaptation, measurement or arbitrary quantum postprocessing.

## 3. The key shared-input theorem: two alternating forms admit a common half-dimensional isotropic plane

For any two alternating bilinear forms a,b on an n-dimensional vector space over F2, there exists a simultaneously isotropic subspace of dimension at least ceil(n/2), found by deterministic linear algebra. We prove this without appealing to generic regularity of a matrix pencil.

Induct on dimension. If a is degenerate, take nonzero x in rad(a). Restrict to ker b(x,·) and divide by the line x. Both alternating forms descend to that quotient of dimension at least n−2. Lift the inductive isotropic subspace and include x to attain the bound. If a is nondegenerate, define S by b(x,y)=a(Sx,y). It is a-self-adjoint; cyclic span L of any nonzero x under S is invariant. It is simultaneously isotropic: for any k, a(x,S^k x)=0 because for even k=2j this is a(S^j x,S^j x), and for odd k=2j+1 it is b(S^j x,S^j x). Self-adjointness then also gives b=0 on L. Its a-orthogonal complement is S-invariant; both forms descend to L^perp/L, with nondegenerate a. Induction there gives dimension dim L + (n−2dim L)/2=n/2. All steps are nullspaces, solves, cyclic span and quotient bases, polynomial in n. Odd dimensions necessarily start with a degenerate alternating form. No probability is used in the statement.

Apply this theorem to the dual alternating matrices A,B of the target character, viewed as forms on V*. Choose common isotropic plane L of dimension eight and set U=Ann(L) in V. Then both bivectors vanish in Λ²(V/U). For any basis x_1,...,x_8 of U, extended to a basis of V, each bivector is expressible as sum_i x_i wedge y_i: assign cross terms to its unique first index in U and within-U terms to the lower index. Therefore every pair of character representatives can be written simultaneously as

    A = Σ_{i=1}^8 x_i wedge y_E,i,
    B = Σ_{i=1}^8 x_i wedge y_U,i,

with **the same eight x_i**. Unlike two unrelated single-chart algorithms, the construction preserves the shared input on every query. It works for any chosen representatives in the norm-zero dual quotient; no independent chart-selection input is given to the unknown oracle.

## 4. Exact constructive upper bound

Use 238 qubits for a coherent character label register, initially uniform over all characters of K_E×K_U. For each label choose a canonical bivector representative per chart (a linear complement to its one-dimensional quotient relation). Reversibly compute the simultaneous isotropic decomposition above into eight shared x values and associated dual y registers. Apply the phase oracle once per triple, then uncompute the decomposition. The character register has acquired the exact Fourier character of the unknown (M_E,M_U); apply the inverse Boolean group Fourier transform (Hadamards in a dual basis) to recover its coordinates.

This achieves the lower bound eight. The known linear algebra can be implemented with polynomial-size reversible computation using ordinary deterministic pivots and bounded workspace; the retained character-label register and reversible scratch are not free physical resources and are not priced here. The lower bound is a query bound, not a qubit-memory theorem. In particular the existing Integration 33–34 channel memory question asks a different thing, namely a transmitted message preserving coherent history, and the two numbers cannot be identified.

The theorem also gives an all-size family: for d=2b with b even, choose b/2 repeated invertible 2×2 cross blocks as above, so b coherent calls are exactly necessary and sufficient for a pair of nondegenerate norm-zero spaces; independent classical arbitrary vector queries require d−2 when both share a suitable annihilator plane. For b odd≥3 choose an invertible b×b block with no eigenvalue 1 (e.g. blocks of degree two and three from irreducible binary polynomials), giving the same lower bound. The actual 16-dimensional pair has already verified common nondegenerate omitted planes. This all-size statement is only at the stated oracle interface.

## 5. Exact verification and connection to the current programme

Independent Python implementation constructs the common isotropic subspace, dual basis decomposition and exact reconstruction of both alternating matrices. Exhaustive all 4 pairs at dimension2 and all 4096 at dimension4, plus 256 seeded random pairs at each of 6,8,16, all passed (4,868 total exact pairs). The explicit full-rank representative and its shifted representative both have rank16. See core31-pair-oracle.py and replay log. The upper bound is proven constructively for all choices, not inferred from testing random examples. The Fourier discrimination proof is analytic, not a hardware or Lean test.

This is the higher-level bridge between the original critical exponential and quantum causal computational substrate: an actual generated 2^238 distinguishable categorical state, an optimal classical full-vector acquisition program of fourteen settings, and an exact coherent shared-input reduction to eight. The advantage arises from the common isotropic geometry of the two dual forms, not from stipulating that arbitrary quantum access is cost-free. This is not a P versus NP separation or a proof that arbitrary Obelisk workloads speed up. A restricted charged-input control bank could constrain the common isotropic decomposition and raise its cost; finding that optimum, and realizing the coherent oracle under native port and source obligations, are the next tests.

The new integration owner has published main at ad58868817c2bf97a8beebff2210c243b4f2ea06, with [START-HERE](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad58868817c2bf97a8beebff2210c243b4f2ea06/START-HERE.md), the canonical atlas and [center.py](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad58868817c2bf97a8beebff2210c243b4f2ea06/canonical/tools/center.py) connecting XXIX's actual residue witnesses to a small native judgment bank. This is a genuine operational bridge; its host-supplied categorical outputs do not certify the physical read or replace the mathematical derivation. The all-size proof here remains on the research branch for the normal intake. 
