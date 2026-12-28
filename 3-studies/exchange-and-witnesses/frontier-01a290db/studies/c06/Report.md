# Turnover across five-strand blocks

Grant the complex Ising Majorana realization on an even number \(m\) of labelled five-strand blocks, with global vacuum parity, as an extension of [a05](../a05/Report.md). Write \(C_i=\gamma_{i1}\cdots\gamma_{i4}\), \(r_i=\gamma_{i5}\) and \(\Omega_i=C_i r_i\). Each block's even matrix algebra is \(M_4\). Their commuting product acts as the full matrix algebra on \(L=(\mathbb C^4)^{\otimes m}\), with multiplicity \(S\) of dimension \(2^{m/2-1}\) by the vacuum-parity dimension count. The odd \(\Omega_i\) commute with all block-even operators and satisfy Majorana relations. Their even products act exclusively on \(S\). In the four-block fusion tree both ten-strand pairs have matching charge, with either vacuum or fermion allowed. These two paths are the spectator basis.

Put \(D_i=C_iC_{i+1}\), \(Q_i=i\Omega_i\Omega_{i+1}\) and \(B_i=i r_i r_{i+1}\). Then
\[
 B_i=D_i\otimes Q_i,\qquad Q_i Q_{i+1}=-Q_{i+1}Q_i .
\]
Here \(Q_i\) is the pair charge sign up to convention, since it is the normalized ten-Majorana volume. On four blocks \(Q_3=\pm Q_1\) by global parity, and \(Q_2\) exchanges the two \(Q_1\) sectors. Thus in a definite \(Q_1\) sector the physical middle bilinear transfers every state to the other sector. The bare eight-Majorana \(D_i\) preserves every spectator sector.

For a retained spectator subspace \(T\), \(B_i\) preserves \(L\otimes T\) exactly when \(Q_i T=T\). It acts there as a calibrated logical \(D_i\) exactly when \(Q_i|_T=q_i I\), \(q_i=\pm1\). The criterion follows by multiplying by \(D_i\). Adjacent links admit no nonzero simultaneous such subspace by anticommutation. Disjoint links commute and admit joint eigensectors, subject to global parity. Opposite logical signs paired with opposite spectator signs collide in the \(B_i\) reading. One extra sign, obtained by jointly reading the commuting \(Q_i\), resolves this collision. For coherent turnover, granting executable \(Q_iB_i=D_i\otimes I\) supplies the exact repair without reading either sign.


The uncorrected two-rotor word gives an exact leakage witness. Substitution of \(B_j\) in c05 gives
\[
 \widetilde W_j=\tfrac12(I+A_jA_{j+1})\otimes I
  +\tfrac12 D_j(A_{j+1}-A_j)\otimes Q_j .
\]
With fresh \(A_{j+1}=+1\), an incoming \(A_j=+1\) leaves the spectator fixed and \(A_j=-1\) applies \(Q_j\) with unit probability. In a definite neighboring pair-charge sector the latter leaks completely. In a fixed \(Q_j=q\) sector the turnover is coherent with a logical sign \(q\), which follows by replacing \(C_{j+1}\) with \(q C_{j+1}\) in c05's conjugation.

With that permission, [c05](../c05/Report.md)'s rotor uses the repaired link observable. At step \(j\to j+1\), its two-rotor word takes \(C_1C_j\) to \(C_1C_{j+1}A_j\) and exchanges \(A_j,A_{j+1}\). Each fresh \(+1\) phase eigenstate therefore certifies the next step and leaves a reusable eigenstate behind. Every step acts identically on \(S\), even for spectator-entangled inputs. This requires logical phase operators and coherent rotor access in addition to the encoding.
