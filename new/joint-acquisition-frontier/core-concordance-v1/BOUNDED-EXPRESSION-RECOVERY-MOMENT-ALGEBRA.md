# Core LVII — Bounded relational support hierarchy and reconstruction of expressions as idempotents

## Main theorem

Extend the endpoint work of LIV–LVI to an unknown even subset Y of the finite profile space V=F₂ⁿ. A scalar additive response with L(1)=0 acts by L_Y(f)=Σ_(y∈Y) f(y) over F₂. No ordering, ambient metric or independent endpoint primitive is introduced. Under a declared cardinality cap |Y|≤M, with 2≤M≤2^n, the minimum algebraic degree of a universally identifying question menu is exactly

    d_min(n,M)=min(n, floor(log₂ M)+1).

For no support promise (M=2^n) this becomes the full-degree complement obstruction of LVI. For a pair M=2 it becomes degree two. For M=4,8,16,… each doubling of the allowed number of expressions forces one further degree until the full algebra is needed.

### Proof

A nonzero subset Z whose parity pairing vanishes against every monomial of degree at most d<n has at least 2^(d+1) points. Here is a direct induction, the binary Reed–Muller dual distance. For d=0, its cardinality is even and nonzero, hence at least two. For d>0, choose a coordinate along which two distinct points split Z into two nonempty sets. Pairing against x_i g and (1+x_i)g for each g of degree at most d−1 forces each half to satisfy the same vanishing condition in n−1 variables. By induction each half has at least 2^d points. Summing gives the bound. A (d+1)-dimensional affine binary cube attains it, because every degree≤d monomial restricted to that cube has even total parity. At degree n all point indicators are available and there is no nonzero annihilator.

If Y and Y' each have at most M points, their symmetric difference has at most 2M. For d<n with 2^(d+1)>2M, every nonzero such difference is detected by some degree≤d question. Thus the full degree-d record uniquely identifies Y.

Conversely if 1≤d<n and M≥2^d, split a (d+1)-dimensional affine cube into equal disjoint halves of size 2^d. Both are even, within the support cap, and every degree≤d question returns the same value on the two halves. All adaptive continuations in that menu are identical. The degree-zero case already fails to separate distinct even responses for M≥2. Together these establish the exact threshold. This result is a degree/expressivity bound, not a minimum number of questions; the full monomial panel is only an upper construction for identification.

## Recover the expressions as the idempotents of a response-derived algebra

This gives a concrete algebraic version of the current endpoint session's insight that expressions need not be supplied individually once the complete response is given.

On the full Boolean question algebra A define the symmetric form

    H_Y(f,g)=L_Y(fg).

Its radical consists exactly of functions vanishing on Y: one implication is direct; conversely any f≠0 at y∈Y is detected by the point indicator at y. This radical is an ideal, and the quotient A/rad H_Y is canonically the algebra of all Boolean functions on Y, isomorphic to F₂^|Y|. Its primitive idempotents and multiplicative evaluation maps are the individual expressions, recoverable from the observed multiplication structure, not temporal endpoints supplied in advance. Rank(H_Y)=|Y|. The full algebra is semisimple even though we obtained it by allowing an information-losing response and quotienting invisible questions.

This extends the prior endpoint condition: an exact two-expression response is recognized by rank two of this form (subject to complete access), and its two primitive idempotents are unordered. There is no inference that a physical event occurred, only that the response algebra has this decomposition.

### Constructive bounded-moment variant

Suppose 0<|Y|=m≤M and r=floor(log₂ M), capped at n; let f_i range over degree≤r monomials. Their restrictions span all functions on Y. Otherwise there would be a nonzero linear functional supported within Y annihilating all those monomials, but such a support would have size at least 2^(r+1)>M when r<n (and impossible when r=n). Define the moment matrix G_ij=L_Y(f_i f_j). If E is the evaluation matrix with rows indexed by Y, G=EᵀE. Since E is onto, rank G=m and ker G=ker E; no accidental cancellation alters that rank.

Choose m independent monomial restrictions from G's row/column information, giving a square invertible restriction matrix E_B. Then G_B=E_BᵀE_B is invertible. Read the product moments M_j=L_Y(f_b x_j f_c) on this chosen basis. They recover the coordinate multiplication matrices

    C_j = G_B^(-1) M_j = E_B^(-1) diag((y_j)_(y∈Y)) E_B.

These are simultaneously diagonalizable commuting idempotents over F₂. Their nonzero joint eigenspaces are exactly the distinct recovered profile labels, each one-dimensional. They give an explicit algebraic decoder from moments, without naming endpoints and without choosing time or probability. The decoder uses only degree≤min(n,2r+1) questions, polynomial linear algebra in the queried matrix dimensions, and direct simultaneous splitting into 0/1 eigenspaces; no enumeration over all 2^n profiles is needed when a small moment basis is available. This is not asserted degree-optimal; the earlier discrimination threshold is sharp and may be lower. The support cap remains a real premise. Without it, hidden high-support alternatives invalidate low-degree certification.

## Why the distinction matters for Obelisk

This couples the current endpoint-reconstruction, native paid-product, non-invertible quotient, critical binary exponential and computational substrate programs. A bounded cardinality/retention premise buys an exact reduction of required expression degree; the unpromised complete response may force full degree. The rank of the response-derived bilinear form counts the actual expressions at complete access, while its low-degree compression may confuse very different supports. This is a new concrete interface connecting the earlier F09 distinctions (lost question directions) with the present Boolean expression algebra; do not equate that rank with quantum Hilbert-space dimension or Shannon entropy without the separate physical/measure premises.

Standard prior art: the support distance is the Reed–Muller dual distance, derived independently above; see Saptharishi, Shpilka and Volk, [Efficiently decoding Reed-Muller codes from random errors](https://www.cs.tau.ac.il/~shpilka/publications/SaptharishiSV15.pdf) for the classical minimum-distance context. The quotient reconstruction is elementary finite Boolean algebra and moment linear algebra. These are source-grounded deductions for the stated Obelisk response model, not a priority claim over coding or moment reconstruction.

Replay: for n=2,3,4 the companion exhausts all 65,805 nonzero subsets in total and verifies every minimum invisible support. All-size proofs above. No new native Rust, Lean kernel or laboratory run.

Pinned current foundations: LVI `a0e4e662593cb7c85fc4052c36713f100575cdfa`; LV `aede1eb15ee25a69aedd7435696626f687621ab2`; LIV `60f8ba02ddfdbcbd99c5afaf657bb5e4957b94ae`; original endpoint `47ea83327ba87d5e44ed9e0067d023a60507869f`.
