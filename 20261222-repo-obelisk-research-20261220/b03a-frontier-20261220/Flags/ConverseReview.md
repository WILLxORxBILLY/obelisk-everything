# Independent review of the ordinary-HGP converse

**Verdict.** I found no obstruction to the stated lower bound. In fact the argument extends to every integer distance target \(D\ge2\), with the same fixed weight budget \(W\ge5\). A two-layer projection replaces the spare-layer step. There is also a direct invariant family of short relations that avoids iterating a closure rule. Both variants are written out here.

## Strengthening to distance two

Keep the notation of [Converse.md](../Converse.md). Equation (67) of [He et al., Appendix A](https://arxiv.org/html/2607.12948v1#A1) gives the factor dimensions before any classical reductions. The transitivity assumption applies after changing sectors because a full linear action has full contragredient action. A minimum X representative of class \(b\) attains the contraction lower bound \(|b|\), forcing the second block to vanish. Each nonzero row in the first block must have the common positive weight of the classical kernel. Hence exactly one active layer occurs. This recovers the layer sets by intersections of distinct minimum supports, whose within-layer intersections have size \(d_X/2\).

The projected X stabilizer is the full even-column space on \(I\times J\). Its weight-two words recover the column sets even for \(|I|=2\), and intersections with the recovered layers force the Cartesian action. The active columns therefore carry a permutation group \(G\) inducing the full logical group.

Now replace the single-layer projected Z family by
\[
 \mathcal Z_2=\{(L_i+L_h)^T|_J:\ i,h\in I,\ i\ne h,\ (L,R)\in S_Z,\ |L|+|R|\le W\}.
\]
This family is invariant under \(G\). Any *one* pair already spans the desired space under unrestricted projection. Indeed the row difference of \(L=\Gamma B\) can be made any row combination of \(B\) by varying row \(i\) alone. Short Z stabilizers span all of \(S_Z\), so the span of \(\mathcal Z_2\) is \((K|_J)^\perp\).

For every such pair choose \(u\) with \(A^Tu=e_i+e_h\), possible because \(r_i=r_h=1\). Then
\[
 \widehat z=(L_i+L_h)^T=B^T R^T u,\qquad t=R^Tu,\qquad
 |\widehat z|+|t|\le |L|+|R|\le W.
\]
The last inequality holds even when \(u\) is dense, since each nonzero output uses at least one entry of a distinct column. Neither layer has to be empty. The X tests in the draft still work, because coordinate projection of \(r^\perp\) is onto for each \(i\in I\) when \(|I|\ge2\). Thus \(d_Z\ge2\) suffices. At distance one, take \(A\) with one column and no rows, and \(B\) the weight-three parity presentation of the unreplicated binary simplex. The resulting Z-only code gives a counterexample to extending this bound without any distance condition. Its length is \(2^k-1\) and the parity rows on \(x,y,x+y\) enforce linearity, with all GL actions induced by permutations.

## An alternative to the iterative closure

Let \(h_j=W2^{W-j}\) and \(H=W2^W\). Define \(\mathcal F\) to consist of nonzero binary vectors \(z\) on \(J\) with \(j=|z|\le W\) satisfying the following condition. For **every** \(\sigma\in G\), there exists a pair \((\widehat z,t)\) with
\[
 \widehat z=B^Tt,\qquad \widehat z|_J=\sigma z,\qquad
 |\widehat z|+|t|\le h_j.
\]
This definition is invariant by composition in \(G\). It contains the nonzero part of \(\mathcal Z_2\) and lies in \((K|_J)^\perp\) by taking the identity. No action of \(G\) on inactive positions or auxiliary rows is required.

Retain the members that do not split into two nonzero disjoint-support members of \(\mathcal F\). Induction on support size proves spanning. Suppose a sunflower of \(R_0=H!W^H+1\) distinct retained supports of the same size \(j\) shares a nonempty core \(C\). Fix any \(\sigma\in G\). Choose witnesses for the translated family. Their combined supports are distinct by restriction to \(J\). The [sunflower lemma, Mao–Sun–Zhang, Lemma 5.1](https://arxiv.org/html/2609.16542v1#S5.SS1) gives a lifted sunflower of size \(W+1\). Its core restricts to \(\sigma C\). Every short test \((s,Bs)\) misses at least one of the disjoint lifted petals and is therefore orthogonal to the lifted core. The \(s\)'s span the full space, so that core satisfies the witness equation. Its weight is at most \(h_j\). Subtract it from any one of the original witnesses, including an unselected one, to get a petal witness of weight at most \(2h_j\).

Since the same argument works separately for every \(\sigma\), the core and **all** original petals belong to \(\mathcal F\). They are nonempty, strictly smaller and thus allowed budget at least \(2h_j\). This contradicts retention. One may use the draft's bounded-degree conclusion unchanged. In the original version of the proof, specify “of equal-size projected supports” at the first definition of the closure. The deferred qualification is essential for the unselected members.

## Connectivity, exact rounding and the upper bound

No component of the incidence graph can be inactive since every column lies in \(J\), and no row has empty support. If the graph disconnects, restricting kernel words to two different components gives two disjoint nonzero kernel words. Their sum contradicts constant weight. The column action is faithful on this graph and surjects on logical GL. Therefore [Mao–Sun–Zhang, Lemmas 5.5–5.6](https://arxiv.org/html/2609.16542v1#S5.SS3) give the exact divisor \(L=|\mathrm{GL}(k,2)|_{>\Delta_W}\) of every column orbit. This does not invoke the distance hypothesis in their Lemma 5.7.

A stronger finite-size bound follows. Every nonzero coordinate functional of the kernel occurs equally often because the column action induces full GL and the dual action is transitive. Consequently \(|J|\) is a multiple of \(2^k-1\) and \(d_X=|J|2^{k-1}/(2^k-1)\). Put
\[
 U=\operatorname{lcm}(L,2^k-1),\qquad
 J_0=U\left\lceil\frac{D(2^k-1)}{U2^{k-1}}\right\rceil .
\]
The two block sizes and ranks give
\[
 n=n_A n_B+m_A m_B
 \ \ge\ |I||J|+(|I|-1)(|J|-k)
 \ \ge\ D J_0+(D-1)(J_0-k).
\]
This includes the cost of the vertical block for arbitrary redundant input matrices.

For the upper bound assign the incidence to the previous index, the incidence to the next index and the panel incidence to three distinct fixed copy numbers in each replicated chamber path. Missing incidences leave unused slots. This makes equivariance explicit. All row and column degrees remain at most three. The chosen replication count, length estimates and exponent interpolation in the draft check out. The last scope statement should say the more general tensor construction *need not be* an ordinary HGP. The super-square-root sequences are excluded from ordinary HGP by the bound proved here, without requiring a claim about every choice of inner complex.
