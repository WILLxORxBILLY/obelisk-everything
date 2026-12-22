# Two copies recover parity statistics from word readouts

Assume the two probes are real symmetric involutions, with a common frame for the two preparations. The eigenspaces of $B$ have equal dimension because $A$ interchanges them. Choose matched bases to write $A=X\otimes I,\ B=Z\otimes I$ on a visible and a hidden real plane. Put $J=XZ$. Anticommutation forces the third probe to have form $J\otimes K$. Symmetry forces $K$ skew, so normalization gives $C=\pm J\otimes J$.

Write the whole-copy swap as $S=S_v\otimes S_h$, grouping the visible and hidden pairs. Every word belongs to $M_4(\mathbb R)\otimes\operatorname{span}\{I,S_h\}$, and linear combinations of words give the whole algebra since local words span the visible matrices. The hidden factor $J\otimes J$ of $C\otimes C$ distinguishes the symmetric Bell vectors $\Phi_\pm=(|00\rangle\pm|11\rangle)/\sqrt2$. Consequently $\Phi_+^v\otimes\Phi_\pm^h$ collide on every word effect with opposite target signs. These are entangled across preparations.

**Independent preparations.** If symmetric involutive words have binary readouts, there is no collision on real product density matrices with different target means. This includes identical mixed copies. The target mean is

$$
\langle C\otimes C\rangle
=\big\langle [I-A\otimes A-B\otimes B-(AB)\otimes(AB)]S\big\rangle .
$$

The right-hand operator is $-2(J\otimes J)_v\otimes S_h$. Expand $S_h=(I\otimes I+X\otimes X+Z\otimes Z-J\otimes J)/2$. Terms with a skew operator on either original copy have zero expectation on real product inputs. The surviving term is the target. Thus four word means recover the two Born probabilities.

**Exact binary measurement.** Any effect giving the correct probabilities on all independent products must act deterministically on the product basis of $C$-eigenvectors. Positivity of both effects forces the actual spectral projectors, outside the word algebra. The obstruction persists on identical pure inputs. Take both copies of the single-copy Bell state $\Phi_+$ and choose the sign of $C$ so this state has eigenvalue $+1$. Across visible and hidden pairs this input is maximally entangled, with full visible support in each matching swap sector. A positive minus effect with zero probability there vanishes on both matching sectors. Every identical pure input lies in those sectors, yet a real product of visible and hidden vectors has single-copy $C$-mean zero and requires minus probability $1/2$.

One added hidden Bell projector $P_{\Phi_+}$ supplies exact parity since $J\otimes J=2P_{\Phi_+}-S_h$. It splits the symmetric sector on which the original hidden effects were scalar.
