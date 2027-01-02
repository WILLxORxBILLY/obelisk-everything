# Removing the binary coordinates

Even the word model can be recovered in a more abstract problem. Begin with an arbitrary finite set of N≥4 names and at least one return convention. Each convention pairs every name with exactly one different name, reciprocally. Equivalently its matrix J is a fixed-point-free permutation involution. No labels, locality, tensor structure, commutation rules, distances or dynamics are used. Ask only the [zero questions on signed lists](Return.md).

**A reader with exactly N unsigned rational linear aggregates exists if and only if all the partner maps commute.** When the graph of possible returns is connected, such a reader forces a regular action of a binary vector space. The number of names must be a power of two. If the return graph also has an odd cycle, all minimum readers are the sign characters of that vector space up to row scales and row order.

### Necessity

The kernel collision, disjoint-pair null tests and one-coordinate reflection in [Return §3](Return.md) used only the fact of a perfect matching. Hence M is square and invertible, and each M⁻ᵀ J M⁻¹ is diagonal. For any two matchings J,K, the permutation JK is therefore similar over the rationals to a diagonal matrix. A permutation has finite order. Its real diagonal eigenvalues can only be +1 and −1. Consequently (JK)²=I, or JK=KJ. A pair whose union has an alternating cycle of length six or more already obstructs minimum width. The nontrivial alternating components of commuting distinct involutions are squares. Shared edges are allowed.

### Sufficiency and the origin of binary labels

The commuting permutations generate a finite group all of whose elements square to the identity. Composition gives a vector space over the binary field. Choose any name o in an orbit. The stabilizer of o fixes every element of that orbit, since the group is abelian. Its quotient thus acts freely and transitively there. This identifies the orbit with the quotient binary space after choosing o. No preferred origin is needed. Use the ordinary sign character rows on each orbit separately. Their disjoint union gives exactly N readings deciding all the questions, even if the orbits differ in size.

On one orbit the return masks generate the space. If an odd sequence closes at any name, its product is identity there. Every mask can consequently be expressed as an even sum. The diagonal ratio argument then forces the character rows individually. If there is no odd closed walk, the orbit has a two-coloring by parity of path length. Scaling its two colors differently gives an unbalanced rival. Connectedness is used for the regular action on the whole set. It is not claimed necessary for some particular disconnected family to have a unique minimum reader.

**A check on eight anonymous names.** There are 105 matchings. With one matching fixed, exactly 25 commute with it, including itself. To count, leave four, two or zero of its pairs internally matched. This gives 1, 6·2 and 3·4 choices respectively. Among connected commuting sets of three matchings, removing the anchor and dividing the 7! labelings by the 168 linear changes of basis gives 30 translation groups. Each has 168/6=28 unordered generating triples, giving 840 sets. A fourth matching in the same group either closes a triangle or completes the even four-cycle relation. The exact census in [check.py](check.py) starts with permutations and does not choose a vector space. This parallels the [earlier 30 kernels](../cover-fusion/README.md) via freely choosing an origin and identifying every other name with its unique translation. The memory question differs from the linear pair-cover problem.

### Why a cancellation test is enough, by a second proof

Let w be a row of the square reader, v its dual column of M⁻¹. For a signed list f the hidden change of row sign is f ↦ f−2w(f)v. If Q(f)=0 its new score also vanishes. Expanding gives

    w(f) · r(f) = 0,    r(f) = ⟨Jv,f⟩ − Q(v) w(f).

Choose x with w_x nonzero. The singleton tests imply r_x=0. For y≠Jx, if r_y is nonzero then w_y=0, contradicting the null list x+y. Only r_(Jx) could remain. If it is nonzero, apply the same two-point argument with the roles of w and r exchanged to conclude that w vanishes away from x. The four-point list x+Jx+z−Jz on two disjoint pairs is null and now gives the contradiction w_x r_(Jx)=0. Thus Jv=Q(v)wᵀ and Q(v) cannot vanish. Pairing with every other dual column gives exactly the required diagonal congruence. This argument has a [Lean verification of the residual step and row sign inference](Return.lean).

### What if successful pairs have unequal weights?

In this paragraph allow real coefficients, all real lists, and strictly positive symmetric weights on each matched pair. Call the resulting symmetric monomial matrices C_e. The same argument works. Replace one coefficient of the four-point test by the ratio of the two pair weights. The product C_e⁻¹ C_f is a positive monomial matrix similar to a real diagonal matrix. On a cycle of length k its eigenvalues are the k roots of the product of its weights, as seen by following the coordinates in turn. All are real only for k≤2. The underlying permutations therefore still commute.

In the connected odd-cycle case there is an exact stronger criterion. With J_e the underlying permutations, a minimum reader exists precisely if they commute and there are positive numbers a_e and **one common positive diagonal G** such that

    C_e = a_e G J_e G.

Indeed take an odd closed word and multiply its C matrices with alternating inverses, starting and ending without inverse. The underlying permutation is identity by transitivity and commutation. The product is a positive diagonal matrix L in the original coordinates, simultaneously diagonal by congruence in the recorded coordinates. Set G=√L. The matrices G⁻¹ C_e G⁻¹ are symmetric and simultaneously diagonalizable by an orthogonal transformation. To see this, rescale the recorded coordinates so the recorded L becomes identity. They commute, so the square of each is a diagonal commuting with every one of the others. The diagonal must be constant by transitivity. Positivity now gives G⁻¹ C_e G⁻¹=a_e J_e. Conversely the character reader on the reweighted input Gf works.

Thus the common measure can itself be inferred up to scale in this weighted model. For any second solution G′, ratios r_x=G′_x/G_x obey r_x r_(x+u_e)=constant_e. Following two steps twice forces equal constants by positivity. An odd cycle and connectivity then make all r_x equal. Equal counting is the native unweighted choice. With externally weighted return pairs, balance refers to the derived weighted coordinates. An arbitrary independent choice of weights need not admit a minimum reader.

### How much of the measurement convention is essential?

A known signed linear record can always retain the point entries themselves and evaluate the questions later. A reader that can take an arbitrary nonlinear function could simply precompute the answer bits. Even within unsigned linear readers, the minimum condition matters. Replace two sign coordinates u,v by three magnitudes |u+2v|, |2u−v|, |u−2v|. They determine u² and v² from the sum of the first and third squares and the sum of the first and second squares. Thus N+1 channels suffice with a non-character direction, and N is the sharp threshold for the uniqueness theorem. If v differs from u by a one-gap character the new rows can be biased on that gap.

The underlying joint eigenlines of the native incidence operators exist whether or not a physical observer uses this kind of reader. The minimum condition proves when every reader in the stated class must expose them.
