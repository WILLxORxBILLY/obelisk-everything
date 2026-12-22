# A real rotor from a conjugated Ising crossing

Use a05's ten-strand vacuum sector with five strands per block and reverse the right path. Write $Z=\operatorname{diag}(1,-1)$, let $X$ flip a bit, and set $Q_j=\sqrt2 e_j-I$ for bonds numbered left to right. On either block the bonds ordered from the outer end are $Z_u,X_u,Z_uZ_v,X_v$. For the middle bond the neighboring charges are the two $v$ bits. The turn-back is $\sqrt2$ on equal charges and zero otherwise, so $Q_5=Z_{v_L}Z_{v_R}$.

On each block take
$$
 A=X_v,\qquad B=X_u(Z_uZ_v)X_v,\qquad C=Z_u(Z_uZ_v)=Z_v.
$$
Here $B=-(ZX)_u(ZX)_v$, a product of two skew factors. All three are real symmetric involutions. The $v$-bit skew factor in $B$ anticommutes with both $A$ and $C$, which also anticommute with one another. With the convention $Q_j=i\gamma_j\gamma_{j+1}$, the block triples are
$$
 (i\gamma_4\gamma_5,-i\gamma_2\gamma_5,-\gamma_1\gamma_2\gamma_3\gamma_4),\qquad
 (i\gamma_6\gamma_7,-i\gamma_6\gamma_9,-\gamma_7\gamma_8\gamma_9\gamma_{10}).
$$
Thus $D=C_LC_R=Q_5$. The Majorana products act within the vacuum sector, whose sign is fixed by $Q_1Q_3Q_5Q_7Q_9=I$.

In the embedding $a=e^{3\pi i/8}$, $R_j=aI+a^{-1}e_j=e^{i\pi/8}(I-iQ_j)/\sqrt2$. Since $A_R=Q_6$ anticommutes with $D$, expansion gives $R_6 D R_6^{-1}=iD A_R$. Consequently
$$
 e^{-i\pi/8}R_6R_5R_6^{-1}
 =\frac{I+D A_R}{\sqrt2}
 =\exp(\pi D A_R/4),\qquad D A_R=-\gamma_5\gamma_7.
$$
This is a single conjugated braid up to scalar. Swapping the direction of conjugation reverses the rotor.

For a recovery test, admit the two preparations $\psi_\pm=(e_0\pm e_1)/\sqrt2$, where $e_b$ varies only $v_R=b$ and the other bits are zero. The target is their relative sign. Allow words in the block gates and $D$, followed by computational-coordinate probabilities. Every such word is a signed permutation, so the two preparations have identical readings. The rotor sends $\psi_+$ to $e_0$ and $\psi_-$ to $-e_1$. One additional use followed by a binary coordinate test suffices, and zero uses leave the collision. This test assumes coherent preparations and coordinate readout, with the rotor phase irrelevant to probabilities.
