# Which returns can carry the maximum?

[Report 30](README.md) · [Exact checks](reuse.py) · [All lags and subgroups](reuse.json) · [Separate two-visit theorem](lean/Lean.md)

## 1. Closed action is more demanding than a good second reply

Keep one of the eight original addresses and all 512 phases at equal conditional weight. Restore the address between visits. Use $X_i=(-1)^{h_i}$ from the original phase. A partition is reusable for a group of advances when each advance acts on its labels without the phase as a side input. By the [attained-fibre algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35a14ef2/algorithm-20261223/ALGORITHM.md), this is exactly invariance of the partition. The least such refinement of a given site is the tuple of its translates under that group. Necessity follows by running each continuation. Translation permutes the tuple coordinates, proving sufficiency. This concerns a deterministic fixed reader. Releasing a phase dependent program counter, or transporting a comparison so it always asks the original question, changes the experiment.

**Theorem.** For a nonidentity subgroup of advances, the $55/64$ deterministic maximum with retained names is compatible with a reusable quotient **exactly for the half-turn subgroup** $\{0,256\}$. It needs four labels per address. The least cyclic binary rank of the decoded polarity of such an optimal partition is **270**. Thus no bank of fixed linear readings on the installed cycle, with their whole results retained, attains this reusable maximum. One additional Boolean product of available comparisons suffices if only the result and the required swap bit are released.

**First reduction.** Every optimal leaf has 119 agreeing and 9 disagreeing rows per 128, or multiples, relative to its polarity $G$. Both polarities have 256 rows. There are at most four cells. By the [actual distance spectrum](reuse.log), between $h$ and any nonzero shift the Hamming distance is between 136 and 298 inclusive. Between $h$ and $G$ it is 36. Consequently no nonzero shift takes $G$ to itself or its complement, by the triangle inequality since both 136 and $512-298$ exceed 72. In particular the least full-advance deterministic quotient of **any** optimal receipt has 512 distinct phases. The prescribed cyclic advance attains this price. Exact reading after every delay also requires orthogonal supports for distinct phases in a reversible unitary display, since some common delay separates each pair. The permutation construction attains dimension 512 at a fixed address. This dimension counts distinguishable states, unlike binary linear rank.

Every nontrivial subgroup contains the half-turn. Its label permutation is an involution. With fewer than four cells, a 256-row polarity is either fixed as a set or exchanged wholesale with its complement. With four cells they have equal size. An involution exchanging two pairs also maps any two-element polarity set to itself or its complement. Thus exactly one pair is exchanged, with one label of each polarity, and the two fixed cells have opposite polarities. A group of order at least four would supply a square root of a single transposition, impossible since a square is even. This also explains why one successful second read need not provide closed action.

## 2. Binary rank and the matching construction

For each of the two fixed cells let $r_+,r_-$ count true split pairs in that cell, with a pair meaning $\{i,i+256\}$. Each such pair contributes one minority row, while unsplit pairs contribute zero or two. Thus $r_\pm$ are odd integers from 1 to 9. Put $L_i=G_i+G_{i+256}$ over the binary field. This marks the exchanged cells. Both $L$ and the corresponding true difference $p$ have weight 128 on the first half. They differ at $2(r_++r_-)$ indices there, between 4 and 36.

If $G$ has rank at most 269 then $L=(1+S)^{256}G$ has rank at most 13. Write $E=L+p$. It is a function modulo 16 with weight at most two per period. It must have weight two, one point with $p=1$ and one with $p=0$. On a four-bit cube the coefficient of the monomial with index 13 (all bits except bit one) is the parity of the function on the face with bit one zero, by binary inversion. It equals one because $p$ separates just those two points by that bit. This contradicts rank at most 13, which stops at index 12. The bound is tight.

For a concrete choice change $p$ on residues 1 and 3 modulo 16 to form $L$. This difference is $i_0(1+i_2)(1+i_3)$ and has highest index 13. Among the 128 opposite pairs with $L=0$ there are 56 double-plus, 56 double-minus and 16 split pairs. Give the fixed plus cell 56 double-plus, one double-minus and seven split pairs. The remainder is the fixed minus cell. Each has ratio $119:9$. On the exchanged pairs use the true first-half polarity on each representative, its opposite on the partner, then reverse one genuinely split pair. The eight double-plus and eight double-minus pairs there already supply eight errors per orientation. The reversal adds the ninth. Thus the four cells are exactly optimal.

Write $U_0(i)=G_{i\bmod256}$ and $t_8=[i\ge256]$. The two output fields can be taken as
$$
 (G,L)=(U_0+t_8 L,L),\qquad
 (G,L)\longmapsto(G+L,L)
$$
under a half-turn. The three ingredients are direct installed comparisons of ranks at most 256, 257 and 14. The product is the only required nonlinearity for the read expression. Its output polarity has rank $256+14=270$. The receipt requires two bits, is uniform on four labels, and two repeated half-turns restore it. The distinct sites at phase zero and at the half-turn give exactly the same two fields by XOR.

**Why extra linear comparisons do not evade the lower bound.** If an entire linear record is retained it can have only four attained codewords at such a maximum. Any balanced two-versus-two bit on four distinct binary vectors is affine on them. The only possible nontrivial affine dependence is their full four-term sum, and the proposed values sum to zero as well. Extend the affine functional from their affine span. Thus the polarity itself would be in the installed 265-dimensional prefix, a contradiction. Computing many comparisons privately and erasing intermediate outputs is a different resource. In particular this proof does not exclude nonlinear decoding of a hidden linear bank. It proves that at least one product is necessary in the XOR, constant and binary product model even with private linear inputs.

**Live access.** [The executable control](reuse.py) compiles $U_0,U_0+L,L$ as fixed actors. A private comparison of $t_8$ selects one of the first two installations, and the other site question reads $L$. These use two actual four-turn contacts with the [same completion filter](native/Native.md), two retained input boundaries and restoration of the initial address before the next call. Each witness is reconstructed from its actor. A released choice of the high bit spoils this particular optimum, as the negative control confirms. Switching on a private comparison needs that controller. Alternatively one can use live product placement, for which the [register construction](Peers.md) gives the operations. The one-product theorem prices the read formula. It does not count the entire setup or authorize a switch.

## 3. A sharp extra loss for a linear first site

Suppose an optimal balanced binary site $G$ is a linear read on the installed cycle. Retain it and the same fixed site at lag 256. For each address the variance gain is at least $1/4096$ conditional on that address. The least whole-packet gain under this requirement at every address is
$$
             \frac4{147}\frac1{4096}=\frac1{150528}.
$$
The exact folded area decreases by $\pi/150528$. This is the mass of one raw active start times $\pi$, obtained here from an integrality constraint.

**Proof.** Now $L$ has rank at most 9. Its discrepancy with $p$ uses at most 36 opposite pairs, as each discrepancy needs at least one sign error. A function in this prefix is an arbitrary function modulo eight plus an optional bit three. The latter makes weight 128 in the first half. Hence $L=p$ or the difference occupies a single residue modulo eight, of size 32.

If $L=p$, within each orientation the second observation separates 128 rows of either type. Errors on unsplit pairs occur in twos. They cannot number nine, the amount required for a free refinement. The two new means deviate from their parent by at least $1/64$ each. Equality is realized by eight unsplit and ten split error rows per orientation, as in [the first series](rig.json) at $n=18$.

Otherwise the discrepant residue belongs to the larger of the two $L$ strata of opposite pairs, of size 160. Each orientation has 160 rows there. Indeed all pairs in the exchanged stratum split the output, and the orientation totals are equal. At least 32 sign errors lie in that larger stratum in total. Its mean orientation-aligned error rate is at least $32/320=1/10$, compared with $18/256$. The gain from that stratum alone is at least
$$
 \frac{320}{512}\,4(1/10-18/256)^2>1/4096
$$
by Jensen. This finishes the proof without assuming that the two orientations divide the errors equally.

## 4. Unclosed visits and long histories

[The two-visit theorem](lean/Lean.md) proves a different exact price. At most **two consecutive fixed captures**, including the first, can preserve the maximum for the initial sign. An explicit linear comparison attains two. A third forces too many cells or an impossible short period. For larger strides, whenever a joined partition stops growing it is already invariant, by the deterministic next-label test on the finite orbit. Thus for binary first captures, if a second optimal capture produces four cells, a third optimal capture requires stability. If it produces two, the polarity already repeats up to complement, ruled out at any nonzero lag. A third visit at the same nonzero stride can therefore stay optimal only for the half-turn and only with the four-cell structure just proved.

At the other extreme, transport the reader along the physical map. For an invertible pairing-preserving advance $A$, $B(A^j a,A^j x)=B(a,x)$. Transporting the original question discloses no new phase contrast. The earlier site can be repeated indefinitely in this prediction sense. This does not establish an actual new firing. An occurrence test must still see a trusted difference, for example by comparing the **fixed** address probes across the new contact. The [all-lag data](reuse.json) distinguish one extra visit from closing under its entire subgroup. All these comparisons concern specified operations, without a random delay law.
