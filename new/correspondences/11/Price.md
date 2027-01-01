# 1 · Minimal retention over an existing action

## The exact contract

A released item has a visible value in a finite set Y with an existing right action of a binary vector group V. Consider a central extension E of V by a distinguished sign z of order two. Write π for projection. The required implementation is an E-set R mapping onto Y, equivariantly via π. Every retained state must distinguish r from rz. We count future-distinguishable states, so we can take the quotient by all legal future tests first if that quotient retains Y and separates z. Tests in the abstract upper construction can inspect the retained label. The later native construction gives actual internal comparisons. A retained controller or auxiliary record that influences the future belongs to R.

This task preserves the **composition law**, including inverses. It is stronger than predicting a selected loop, weaker than identifying every literal operator from one probe, and different from counting dimensions of linear modules. If the same legal value has different future menus those menus must be specified before using the group model. The two-order test requires both orders, or a presentation with explicitly charged alternatives.

## Theorem 1 · Exact fibre law

For a visible point y let H be its stabilizer in V. For v in V write the square of either lift as $z^{q(v)}$. This is well defined. Commutators are central, so reordering two factors gives
$$q(v+w)=q(v)+q(w)+B(v,w)$$
where B is the binary commutator exponent, bilinear by the class-two identities. Let $w(H)$ be the maximal dimension of a subspace of H on which q vanishes identically. Then
$$\boxed{\min |R_y|=2^{1+\dim H-w(H)}.}$$
The minima hold simultaneously on all base orbits. In particular a **single bit** suffices exactly when every stabilizer is totally singular. A trivial commutator restriction alone is insufficient. A single stabilizing direction whose lift squares to z already needs four states over the point when H is just that line.

**Proof.** Fix r above y. Its stabilizer K in E avoids z, so projects injectively into H. Squares of its elements belong to $K\cap\langle z\rangle$, hence are trivial. The projection is totally singular. The orbit of r has $2|H|/|K|$ points over y, giving the lower bound even on one live orbit. Conversely choose a largest singular subspace L. Its preimage is abelian of exponent two, hence a binary vector space. Split off the distinguished line by extending z to a basis, leaving a subgroup K projecting isomorphically onto L. The right cosets $K\backslash E$ with right multiplication map to the orbit of y by $Ke\mapsto y\pi(e)$. Centrality keeps z out of every conjugate stabilizer. Count the fibre as above. Take the disjoint union over visible orbits. This also supplies a finite algorithm by enumerating subspaces, testing q, then enumerating cosets. No polynomial running-time claim is needed. ∎

This is an application of orbit–stabilizer, splitting of elementary abelian groups and classical quadratic-space theory. The cost refers to simultaneous legal operations at each point. If only $r\mapsto rz$ is ever requested as a returned scalar, two labels suffice regardless of the size of E.

## Four disjoint contacts

Use the two joint proofs at 32e210f9. For k fixed anticommuting involutions on independent supports in a common all-one chart, write an ordered subset x with sign s. In chronological order the product is
$$(x,s)(y,t)=(x+y,s+t+\sum_{i>j}x_i y_j),\qquad q(x)=\binom{|x|}{2}\bmod 2.$$
Moving factors proves the rule. Distinct subsets have disjoint expansions by the independent parent assumption. Each product is invertible and the two signs are distinct. For k ≥ 2 the commutator supplies z. This calculation needs no geometry. It is **conditional** on literal contacts obeying the relations. Our crossing construction realizes this group presentation separately.

For k=4 the nonzero singular masks are precisely the four singletons and 1111. The sum of any two has weight two or three. Thus w is at most one, and equals one exactly when H includes a listed mask. Consequences follow immediately.

| Visible value | H | States per value | Smallest lifted orbit |
|---|---|---:|---:|
| Complete accumulated effect mask | 0 | 2 | 32 |
| One unsigned parent | three unused axes | 8 | 16 |
| One signed parent | even part on those three axes | 8 | 32 |
| An inert value, including identity | all four axes | 16 | 16 |

For a signed parent each unpaired other contact negates it and the paired contact swaps its index. In particular a single two-state system cannot implement the full law over a fixed input. Equivalently its permutations commute. An independent carrier whose update depends only on the next letter needs at least 16 states by the inert-value case. It suffices to take such an orbit in product with **any** base. For four contacts B is nonsingular, so every nontrivial normal subgroup contains z by taking a commutator if needed. A z-sensitive action is therefore faithful as a permutation representation.

![Sheet counts](price.svg)

## Full rank-eight alphabets

Use eight independent parents with mutual hits, in four designated pairs, and the conjugation action of their normalized sums. An unsigned monomial is a subset of the eight parents. A signed one includes a ± coefficient of its ordered product. No quotient by reversal is made. A contact swaps its two axes up to common signs and negates each other axis, by expanding the sandwich. An unused pair (zero or two included ends) preserves the mask. With both ends present, the swap reverses their order once and the two endpoint signs cancel. With one end present the mask changes.

Let m be the number of unused pairs in this sense. The unsigned stabilizer has dimension m, giving **max(1,m) bits**. The signed stabilizer is its subspace cut by one parity equation with coefficient $|x|+d_j$ on each unused pair j, where $d_j=1$ for two included ends. This follows from the outside negations and the one possible reversal. Fixed choices of plus or minus on each sum have no effect on this calculation. Use Theorem 1 on the resulting subspace, testing the five singular masks.

| Sheets | 2 | 4 | 8 | 16 | sum of fibres |
|---|---:|---:|---:|---:|---:|
| Unsigned points | 80 | 96 | 64 | 16 | 1312 |
| Signed points | 256 | 192 | 62 | 2 | 1808 |

For unsigned points m has multiplicities $16\binom4m$. For signed points enumerate the 16 choices of unused positions and the 16 choices of empty/full or left/right at each position pattern, with two signs. [fibres.py](fibres.py) instead computes each stabilizer from the explicit permutations, checks every product, finds the singular subspaces by enumeration and constructs each minimal lifted orbit. There are 81 and 97 base orbits respectively.

**Implementation without a coset lookup per call.** For each orbit choose a six-slot seed with stabilizer generated by a lift of a singular mask in H if available. Otherwise choose any nonzero singular mask. In the product of Y and that crossing orbit the stabilizer is precisely the intersection with the preimage of H. This realizes the optimum by restricting to the reachable orbit. All ten possible nonidentity involutions occur as stabilizer generators. Indeed the volume flips one of two planes, its negative the other. Keeping just the fixed plane nonzero suffices. Each odd generator interchanges the planes with inverse maps, so its two signed versions have nonzero fixed vectors too. The intrinsic offset can be chosen nonzero in each case. No larger stabilizer can avoid z. The labels can be initialized from the three profiles of a single positive pair. Choosing a seed requires knowing the base orbit or measuring it, and physically restricting the memory to reachable states would require encoding these labels. The theorem prices distinct states, not wiring or acquisition. A direct uncompressed six-slot register may retain excess capacity.
