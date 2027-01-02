# 31.5 · A quaternionic recovery boundary from the actual words

## What is forced

The [coordinated state theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f86809486d83a35fc0c2828353fcb285ba6edd9/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md) gives a second experiment on the **same source**. Its price is markedly different. In §31.3 the charged characters can be erased with $b^T$ classical messages. Here there is a dimension below which even unlimited classical feedback fails.

**Theorem 5.** Use the 4,320 real lines generated below. A supplied write selects one line. At any nonempty prefix one late test selects a line $y$ and asks for a binary outcome of mean $|\langle y,x\rangle|^2$ on the latest line $x$, after any intervening signed native turns. One unitary per full write, no releases, same finite quantum contract and coherent alternative as §31.3. No state or basis label goes to the service decoder. Then

* The exact service minimum is $16^T$. Every minimizing device contains a real sixteen-dimensional family at its first step, up to a common isometry and individual phases. This follows even for the binary tests alone.
* At minimum memory, **perfect coherent recovery requires $Q\ge8$ for every horizon** whatever the finite classical alphabet. At one write $Q=8,M=1$ attains it. In particular the dimension-only candidate $Q=4$ fails even with unlimited classical information.
* For every $T$ at minimum memory one needs $MQ^2\ge16^T$. **Equality is impossible for $Q<128$**. At $Q=8$ one needs $M\ge16^{T-1}$. For two writes and no classical communication this proves $17\le Q_{\min}\le64$. The charged-character pairing law cannot be applied to these real lines.

## What is supplied

Take the signed section obtained in §31.1 by multiplying the eight chosen generators in order. Split the plus space into four hyperbolic pairs by successively removing two interacting singulars. For a vector with coordinates $a,b$ in this basis use the real signed permutation $e_i\mapsto(-1)^{b\cdot i}e_{i+a}$ on 16 points. Choose these representatives on the original eight then take their ordered products for all grades. [Integer verification](rays.py) checks their multiplication against the ten-case gauge on all 65,536 pairs. Thus the use of real signed matrices here is explicit.

Match the two five-sets in §31.1 in their displayed order. The first four diagonal sums $v_i$ give commuting symmetric involutions. Only the empty product has nonzero trace, so $\prod_{i=1}^4(I+J_{v_i})/16$ is a rank-one projector. Start there. Supply the signed quarter-turns $(I+J_a)/\sqrt2$ on the original eight charged generators. Obtain each child by applying $I+J_a$, dividing the integer coordinates by their gcd and making the first nonzero entry positive. This exact projective search reaches closure without a precomputed ray list. [Replay data](data/rays.json) give

| Primitive norm squared | 1 | 2 | 4 | 8 | 16 |
|---|---:|---:|---:|---:|---:|
| Distinct lines | 16 | 240 | 1,120 | 1,920 | 1,024 |

In particular we get every coordinate vector and every $(e_i\pm e_j)/\sqrt2$. The uniform projector sum is $270I$. The ten local signed coefficients leave one fibre of 1,920 and 100 fibres of 24. Pulling back under the actual eight turns gives successively 101, 2,545, 4,296, 4,320, 4,320 record classes, with maximum fibre 1,920, 272, 2, 1, 1. The original 135 nonidentity singular coefficients span the real traceless symmetric matrices. The peer's two quaternionic factors, equal local radii on pure joint states and continuous relative fibres describe a larger real scalar model. We need only the finite signed orbit. We choose an explicit quaternionic structure for the receiver below. Uniqueness of that structure is unnecessary.

An exact coefficient, a yes/no random test and an externally selected coherent control are different access models. An indexed write can be compiled on a blank slot with a fixed preparation of the root and a path of charged rotations from the search. Path selection, root preparation, reference phases and controlled application are supplied operations. The protocol charges one such word as one **write**, not one native turn. A path physically executed letter by letter with further legal stops during preparation would be another service. Exact access to a prescribed transition probability is not required on a single specimen.

## Minimum repair and price

**1. Force the geometry inside an arbitrary optimum.** In Theorem 2 use all the lines as the alphabet and self-acceptance as the test. The average is $1/16$ by the projector sum. A tape of pure 16-vectors, rotated and acted upon as in §31.2, with the line projector at the stop, attains $16^T$. At equality the seed is pure and the first diagnostic span has dimension 16. Each test acts there as the projector on its own pure first output by saturation. Thus those outputs preserve all squared overlaps. No state preparation hypothesis on competing writers was used.

Map the outputs for the coordinate lines to the coordinate basis. For every other line the coordinate magnitudes are now known. The pair tests force the phases too. Rephase basis vectors so the output of the all-positive uniform line is positive (this line occurs, as directly checked). Its squared overlaps with pair sums force equal phases on their two coordinates by equality in the triangle inequality. Pair differences are their orthogonal mates. Hence for every other line the pair tests give the real part of every coordinate cross term. Those real parts already attain the possible extremal magnitudes for a real line. All relative signs are therefore fixed. This proves rigidity including the unknown individual phase freedom. Append any common fixed suffix of writes. The family still sits as those same lines in a single complex 16-space by unitarity, even though service may no longer show them.

**2. Force rectangular matrix equations.** Dilate each sender outcome $m$ to a single linear map $V_m$ from memory to the transmitted $Q$-space times a retained space $E_m$. Include all private Kraus labels there. Perfect restoration implies that the state left outside the receiver is independent of the path, including its classical copy of $m$. Indeed dilate the whole protocol, apply it to basis inputs and their pair sums and use purity of the restored input. All residual vectors coincide. A receiver operation cannot change a sender marginal. Thus on each basis path the unnormalized $E_m$ density is the same $\tau_m$. Write $r_m$ for its rank. Then $r_m\le Q$ by purity in this dilation. The path vectors span the full memory at equality by Theorem 2. Stacking all $V_m$ gives an isometry into the direct sum of $Q r_m$ coordinates because there is no component outside those fixed supports. Hence
$$
                    16^T\le\sum_m Q r_m\le M Q^2 .
$$

Fix an occupied message. On the first-letter family followed by a fixed suffix identify each $V_m e_i$ with a $Q\times r_m$ amplitude matrix and whiten its columns by the common positive Gram inverse square root. The possible transpose in the environment density is common as well. Denote the result by $A_i$. Testing the basis and pair sums gives
$$
 A_i^*A_i=I,\qquad A_i^*A_j+A_j^*A_i=0\quad(i\ne j).
$$
Taking a first column gives 16 real-orthogonal unit vectors in $\mathbb C^Q$. Thus $Q\ge8$ regardless of $M$. If $Q=8$, that column as a real linear function of real input is onto $\mathbb C^8$. Write the next column as $Az+B\bar z$ in this coordinate. Orthogonality for $z$ and $iz$ yields $z^*Az=0=z^*B\bar z$ for all $z$, so $A=0$ by complex polarization and $B$ is skew. Norm preservation forces $B$ unitary. Two such additional columns would imply $B_1^*B_2=0$ by polarization, impossible. Hence $r_m\le2$ and $M\ge16^{T-1}$.

Equality in the dimension bound requires every $r_m=Q$. Left normalize by $A_1^*$ to set $A_1=I$. The remaining 15 square matrices are skew-adjoint anticommuting unitaries. Take seven disjoint pairs among the first fourteen. Their products times $i$ are commuting involutions. A member of each pair flips its own eigenvalue and preserves the rest. All $2^7$ joint eigenspaces therefore have the same nonzero dimension. In particular $128\mid Q$. This obstruction comes from the forced geometry on the **oldest** surviving slice.

**Exact implementation criterion for a fixed pure writer.** The common-marginal equations also suffice. Seek maps $V_m$ with $\sum V_m^*V_m=I$, each to $Q$ by $r_m$ amplitude matrices with $r_m\le Q$, giving the same column Gram for every path at each fixed $m$. The stacked map is a physical isometry. Measure its block. Within a block any two output matrices with equal column Gram are related by a unitary on the transmitted rows, by isometry extension from their column spans. The receiver can align to one fixed matrix by path control, preserving every superposition. This proves an if and only if, including relative phases. For a single real family the rectangular equations plus the stack condition suffice because real linear combinations preserve the Gram by polarization. This gives a finite feasibility test for a specified finite path list.

**3. Attain eight.** Identify $\mathbb R^{16}$ with $\mathbb C^8$ as a real space. Write $z=x+iy$ for the first and last eight entries. Let $J$ be four copies of the two-by-two real skew quarter-turn. Use
$$
                  v\longmapsto [z,\ J\bar z]/\sqrt2 .
$$
Extend **complex linearly from the real coordinate basis**. This does not conjugate an unknown complex amplitude. The two column contributions to the inner product on real inputs add to its real part after division by two. Thus the extension is an isometry, in fact a unitary onto $\mathbb C^8\otimes\mathbb C^2$. For every real unit vector the columns are orthogonal and of equal norm by skew symmetry. The retained two-space is always maximally mixed. Send the eight-space, then use the known path to align the two columns with a fixed pair of coordinates. A fixed entangled state remains and the coherent input is exactly restored. This is the quaternionic anti-linear structure with square $-I$. The integer replay verifies all 4,320 Gram equations, including the isometry test on complex superpositions. Replacing $\bar z$ by $z$ breaks 480 line equations and the isometry. Independent application on $T$ slots gives $Q=8^T$.

## Next irreducible reduction

This is an obstruction to saturation for a whole class of devices. It does not settle the rectangular equations on many compatible slices. For two writes one must fit them on the different planes determined by the second write, with one common isometry. Even deciding the optimum for the product tape alone would leave the possible twists of the earlier state inside the later write. Additional persistent dimension also matters. A literal orthogonal tape of line labels has a flat Fourier readout for purely classical feedback. Thus the eight-dimensional floor is an operational consequence of **minimal service memory**, with a sharp change when that hypothesis is removed.
