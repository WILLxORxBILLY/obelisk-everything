# Sign flips, joint observations and a hidden copy of 3-SAT

[Figure](visibility.svg) · [Python verification](verify.py) · [Receipts](receipts.json) · [Lean](Probe.lean) · [Kernel log](lean.log)

## 1. Model and exact observation theorem

On m≥3 variables use M=8 binom(m,3) clause activation bits. The bit (T,a) forbids assignment a on triple T. A formula is a subset of these clauses. Let F be its satisfiability bit. The group G=F₂^m changes the signs of variables. On T, g sends label a to a+g|T. This permutes the M raw bits and translates the set of witnesses. F is invariant. We charge arbitrary ordered binary ANDs with free affine operations and reuse.

A decision y is a table indexed by formulas. Consider any number of observations with the following rules. Each is a polynomial of degree ≤d in the 0/1 entries of y with values modulo 2^b, d,b≥1. The polynomial as a function on the entire Boolean table cube is invariant under G. The decoder combining observations is arbitrary. Degree refers to a single observation before decoding. We will even allow unbounded total degree if the number of distinct entries touched inside each individual formula orbit by each multilinear monomial is ≤d.

**Theorem.** On invariant decisions, equality of the entire observation record is equivalent to agreement on the formulas whose sign orbits have size 2^r with

    r ≤ K = min(m, floor(log₂ d)+b−1).

For any individual orbit the minimum degree at b bits of precision to expose its bit is 2^max(0,r−b+1). These are diagnostics of a decision, not operations granted to its computing circuit.

**Proof.** Every Boolean-cube polynomial has a unique multilinear representative by triangular subset inversion, which works over this ring with zero divisors. Its coefficients are constant on orbits of monomials. Write S for the set of entries in a monomial. On an invariant decision its value is constant over its translates. A monomial orbit of size 2^p therefore contributes zero if p≥b. Otherwise its stabilizer H has index 2^p. For any formula A in S of sign orbit size 2^r, S contains H·A. Its size is at least 2^(r−p) since the full orbit is a union of at most 2^p such translates. Thus r≤p+floor(log₂ d). This uses only the degree inside the orbit of A. Summing over orbits gives the upper bound on visibility.

Conversely an orbit is a regular translation space G/Stab(A). Choose a subspace of dimension q=max(0,r−b+1) in that space. Partition the orbit into its cosets. For each coset multiply its table entries, then add these products modulo 2^b. The polynomial is invariant. On an invariant decision it gives 2^(r−q)y(A), a nonzero multiple when y(A)=1. This supplies a decoder at the stated minimum degree. The argument applies to arbitrary finite actions of an elementary binary group on indices.

The sign orbit of a monomial here means the orbit of its support set, not an ordered list. Discarding set stabilizers would give an incorrect bound.

## 2. One polynomial-cost rival for the entire record

Define B_K(A)=F(A) on orbits of size ≤2^K, and zero elsewhere. This decision is invariant. For K<m it differs from F on satisfiable formulas with trivial stabilizer. It agrees with F on every observation above, simultaneously. B_K has a single nonuniform XOR–AND circuit of size

    O(m² M + m² 2^K M).

Here is a circuit existence proof. The stabilizer L_A of a formula is the common kernel of a binary matrix with at most three rows per triple. Indeed the periods of an eight-bit label block form a subspace of F₂³. Its annihilator has a basis of at most three rows, selected by a constant-size table on that block. Extend by zeros. The rank of the stacked rows is the orbit exponent r. Sequential row insertion against m pivot positions, with fixed-length vector updates, costs O(m² M) Boolean gates. This yields the rank cutoff.

When A is satisfiable, its assignments contain a coset of L_A. For r≤K this coset has density at least 2^(-K). There exist O(2^K m²) fixed points meeting every affine coset of codimension ≤K. There are at most 2^(m²+m) such cosets by describing each by m padded equations, and each is missed by t independent samples with probability at most exp(−t/2^K). Apply the union bound. Hardwire one common list, each witness check costing O(M). The OR of these checks gated by the rank cutoff computes B_K exactly. This proof pays for the whole DAG. The list is independent of the formula. No efficient uniform choice is claimed. B_K deliberately rejects all larger orbits and is not a decision procedure for general SAT.

Thus even an unrestricted decoder of the *entire* degree-limited invariant record cannot certify more than this cost on F. The record may be exponentially long, the degree aggregated across orbits may be unbounded, and the postprocessing need not be polynomial. This is different from the [previous total-degree barrier](../pnp-history/README.md). It requires symmetry of each observed function under relabelling, a restriction absent in that earlier theorem.

At K=0 the exact minimum rival cost is M−1. A fully fixed formula has each triple block either empty or full, so the point indicator of the empty formula matches F there. The global table parity is a permitted invariant linear test. All nontrivial sign orbits cancel, and the empty formula is the sole satisfiable fixed formula. Hence F and every matching decision have odd weight, requiring input degree M. A circuit with s products has degree at most s+1 by replacing its first product with a fresh variable, inducting and restoring a quadratic expression. The empty-formula point attains the bound.

## 3. Breaking symmetry and the Obelisk law

Allow each probe its own sign subgroup of index ≤2^a. On a G-invariant decision the same proof with that subgroup bounds visible G-orbit exponents by a+b−1+floor(log₂ d). Indeed every subgroup orbit has at least 2^(r−a) elements. The bound is sharp if all such probes are allowed. For a specified orbit, choose a subgroup containing its stabilizer whose image has dimension max(0,r−a), then apply the block construction on that smaller orbit. Even adaptive queries with different subgroups share the same rival with this enlarged cutoff. In particular arbitrary postprocessing of polynomial local degree probes with a,b=O(log m) cannot yield a superpolynomial lower bound on F. This conclusion does not apply to arbitrary nonsymmetric probes.

The [previous multiplication tensor](../pnp-ceiling/README.md) has entries T_y(u,v)=Σ_x y(x)y(x+u)y(x+v) mod 2. Sign flips permute the raw clause coordinates linearly, so they also permute tensor indices. A sign-invariant binary polynomial of degree D in these tensor entries pulls back to a sign-invariant binary polynomial of degree ≤3D in the table. Both F and B_K are odd by the parity observation. Thus one rival at K=min(m,floor(log₂(3D))) passes every such probe. For precision beyond parity, the cubic substitution is not automatic. An integer lift of a parity of bits is the sum over nonempty subsets of their products with coefficient (−2)^(size−1), by expanding (1−∏(1−2x_i))/2. Modulo 2^b only sizes ≤b remain. Degree ≤3bD therefore suffices for tensor observations of degree D at precision b. The local-degree extension applies to the pulled-back monomials.

## 4. The hidden region preserves the original decision

Add one variable z to any formula A on m variables. Keep every old block. On every triple containing z activate exactly the clause forbidding 000. Setting z=1 satisfies the added clauses independently of all old values. Conversely every satisfying assignment restricts to a witness of A. A sign flip preserving a singleton block must vanish on all three of its coordinates. The added triples cover every coordinate. Hence the enlarged formula has trivial stabilizer and orbit size 2^(m+1), regardless of A.

The map copies bits and sets constants. If R is any cheap rival zero on full orbits, (F+R) on that slice is exactly the original decision. In particular for B_K with K<m+1 on the enlarged domain,

    MC(F_m) ≤ MC(F_{m+1}+B_K) ≤ MC(F_{m+1})+MC(B_K).

Thus a restriction of the part invisible to every permitted observation still contains every original formula. The argument supplies no high-cost bound on that residual. A single high-precision probe can read a specified orbit via its sum modulo 2^(m+2). The precision threshold concerns observability; it does not price actual computation of that probe.

## 5. Scope and checks

Run python3.12 -B verify.py, python3.12 -B figure.py and bash check.sh here. For m=3 the Python verifier enumerates all 256 formulas, all monomial subset orbits on regular actions of sizes 1,2,4,8 and all 256 free embeddings. Each subset orbit is evaluated by its multiplicity on the all-ones versus all-zeros table. No exhaustive enumeration of polynomials across all 256 labels is claimed. The pinned Core and .obl evaluate F and B₂ on all 256 cases and all bits of the four block sums on every eight-entry binary vector. B₂ here uses a direct nonzero-period test. It costs more than F at this small size. The asymptotic rival is an upper bound. The Lean file proves the exponent implications and the decoder collision, with the group and circuit derivations supplied as written proofs.
