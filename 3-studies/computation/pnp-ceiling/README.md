# Recursive comparisons and the price of one decision

[Diagram](compare.svg) · [Executable checks](verify.py) · [Receipts](receipts.json) · [Lean](Probe.lean) · [Log](lean.log)

## 1. Three different dimensions

Work on V = F₂ⁿ, n ≥ 2, N = 2ⁿ. The input is x, the output is one bit f(x). Constants, XOR and fan-out are free. Count binary AND gates in an arbitrary ordered straight-line program. All function arithmetic and inner products below are binary. Let bₐ(x) = f(x+a), and Dₐ = I + translation by a. The diagnostic observations are identities between functions, tested over every x. We do not give a circuit free access to any translate of its target.

The previous [common-map proof](../pnp-transversal/README.md) factors a path difference as ℓ(x)+g(Lx). After any positive number of differences only a constant and a function of Lx remain. Every z in ker L preserves those results. More generally any deterministic sequence of operations on functions of Lx still factors through Lx. Adaptive choice based on those values obeys the same restriction. An operation reading fresh raw state is outside this premise.

In fact the smallest rank of L that works simultaneously for a family of functions up to individual affine terms is exactly

    n − dim K,   K = {z : D_z f is constant for every f in the family}.

Necessity follows by taking differences. K is a subspace since constant differences add under composition. For each f those constants give a linear functional on K. Extend it to V and subtract it from f. The remainder descends to V/K, attaining the bound. A collision between states differing by z outside K is exposed by a comparison at some translation where the derivative differs from its value at the original state. Thus this sensor has an exact minimum repair and a ceiling n.

Function dimension behaves differently. Assume f has odd Hamming weight. Then

    ⟨bₐ,b_b⟩ = [a=b].

Off the diagonal every contribution pairs with its translate by a+b. The diagonal is the weight modulo two. Thus these N functions form an orthonormal basis. The labelled derivatives D_S f formed by applying the coordinate differences indexed by S are sums of bₐ with support(a) contained in S. The subset incidence matrix is triangular with diagonal one. Hence all N derivatives including order zero are independent. At exact coordinate order k the dimension is binomial(n,k). At positive orders together it is N−1. The positive-order span is the even-weight hyperplane.

For any directions of order at least k the dimension is Σ_{j≥k} binomial(n,j). Indeed Dₐ expands as the sum of all nonempty coordinate products D_S for S contained in support(a), and D_i²=0. Coordinate products attain the bound. The span is exactly the functions of degree ≤ n−k by the degree drop and matching dimension.

Finally the complete future profile a ↦ f(x+a) distinguishes all x, since a nonzero period would force even weight. Its minimum lossless record is n bits. Independent functions, bits of state and paid products are distinct quantities.

## 2. A collision for every linear comparison history

Fix any labelled XOR and translation programs, including arbitrary iterated differences, with constants allowed. Every result is a coefficient vector in the b basis independent of which odd f was chosen. The constant one has all coefficients one. Every linear identity, rank, intersection, binary inner product and dependence test agrees across all odd f. This includes adaptive tests branching only on these answers. Even comparison modulo the affine subspace agrees since the order ≥ n−1 span equals that subspace. Point evaluations, real correlations and general nonlinear operations are outside this record.

The point indicator costs n−1 products. The degree lower bound follows by induction on gate count, substituting the first product as a new variable, then restoring its quadratic expression, which raises multilinear degree by at most one. Every odd function has full degree because its top coefficient is the parity of its truth table.

Even fixing weight N/2+1 leaves a cheap representative x₁ + [x=0] of cost n−1 and functions requiring Ω(√N) products. Indeed the number of circuits with at most s products, padding with zeros, is at most

    2^[Σ_{j=0}^{s−1} 2(n+1+j) + n+s+1] = 2^[(s+n+1)²−n(n+1)].

Each operand selects an affine combination of inputs and predecessors. The number of functions of this weight is at least 2^N / (2(N+1)) by the central binomial bound. Take s=floor(√N)−n−2 for sufficiently large n. The circuit count is strictly smaller. This is existence by counting, with no efficient description of a hard family implied.

Thus a sound lower bound from the linear record alone is at most n−1 on every odd target, and this is tight. The same ceiling holds with the weight supplied on the displayed weight class.

## 3. An exact repair with one product per comparison

Add the labelled expansion of each product b₀ bₐ in the translate basis. Its coefficients are

    T(a,b) = Σ_x f(x) f(x+a) f(x+b) mod 2.

This is a triple parity because coordinates in an orthonormal basis are inner products. It is a one-product extension of the language of linear identities. As a matrix T represents multiplication by f, so its rank is exactly the weight of f. Keeping that rank alone still admits the collision in §2.

The entries give the whole multiplication law by translation.

    (u ⋆ v)_c = Σ_{a,b} uₐ v_b T(a+b,a+c).

Let μ be the XOR of all accepting inputs. In translate coordinates the function x_i+μ_i has coefficient a_i at index a by change of variables in its inner product with bₐ. Multiply the n vectors with entries 1+a_i using ⋆. This computes the indicator of μ. Its coefficients are exactly f(μ+a). Thus the table decodes the entire centered truth table. Conversely translating f leaves T unchanged, and the center translates by the same vector because the weight is odd. Equality of tables is equivalent to translation equivalence. The decoder requires no external orientation.

There are 2^(N−1−n) translation classes since every orbit has size N. The minimum fixed-width record for this target is N−1−n bits. Store the centered truth table omitting indices zero and the n unit vectors. The zero first moment reconstructs each missing unit bit and odd parity reconstructs the origin. This is optimal for translation-class recovery, not a minimum for recovering only gate count. Multiplicative depth one is minimal for the stated identity language since its linear level identifies all odd functions.

## 4. Exact ordered construction in the repaired coordinates

Start with B the affine bank spanned by the all-ones vector and the n vectors a ↦ a_i. A paid step chooses u,v in the current B and adjoins u ⋆ v to its linear span. Stop when the unit vector indexed by zero belongs to B. The shortest length is exactly MC(f). The basis transformation maps the initial bank onto affine functions, every step onto a legal product, and the terminal vector onto f. Its inverse carries any ordinary circuit back step for step. This is an exact reformulation allowing all reuse and cancellation. The table is exponential in n, so the reformulation gives no efficient circuit synthesis procedure.

## 5. Every decision embeds

For arbitrary f take two additional bits t,u and set

    H(x,t,u) = t f(x) + (1+t)u [x=0].

The weight is 2 wt(f)+1. Restrict t=1 to recover f. With d=u[x=0], implement H=d+t(d+f). Thus

    MC(f) ≤ MC(H) ≤ MC(f)+n+1.

On languages use the last two bits as t,u and reject strings of length less than two. A verifier uses the original witness when t=1 and checks the special point directly otherwise. The reduction x ↦ x10 preserves membership. Thus even NP-complete decisions can be padded to saturate every linear comparison rank at every padded length. No assumption on P versus NP enters the argument. The explicit lower-bound problem remains to prove that all short ordered banks miss the terminal vector for a specified efficiently verifiable family. A superpolynomial lower bound there would exclude polynomial-size Boolean circuits for that family, stronger than a uniform separation.

## Verification boundary

Run `python3.12 -B verify.py` and `bash check.sh` here. Python checks all odd four-bit tables, all centered decodings, all translations via centering, and all 65,536 padding weights and restrictions. The pinned Core and .obl evaluate all 256 triple parities on each of four fixtures and all 64 padded quadratic inputs. The diagram uses integer mask bit x as the truth value at x. Lean verifies an abstract point-evaluation lemma for product-preserving bijections and the fibre decoder implication. The direct coordinate decoder, circuit counting and reductions above are written proofs. The archive's closed route 80 already records the single-rank obstruction. The argument here uses the full labelled linear relations and an explicit multiplication decoder.
