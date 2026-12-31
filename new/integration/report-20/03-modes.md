# 03 · Exact quantum and classical decisions with one paid sign

**Theorem 20.2.** Use the one-bit panel $L=s$, with $s(Dx)=s(x)$, on a public permutation cycle of length $p$. Select one label in it and work there with the return $D^p$. The other labels require $p$ copies in total. Pasting the copies along the cycle and applying the return at the wrap realizes any solution. Distinct public labels are orthogonal, so the costs add. Use signs $+,-$ for bit 0,1. Let $A,B$ list the lengths of the return cycles of the two signs in the selected label. Put $a=\sum A$, $b'=\sum B$, $N_0=a+b'$. Payload is already treated in §02.

Within a sign exact final naming makes the vectors orthonormal. In the point model a merger pairs two opposite-sign cycles of equal length. Indeed equality propagates by the calibration and its inverse, and a first return on either side forces a return on the other by same-sign injectivity. Conversely match any equal-length orbits in cyclic order. For either the sign or full-input game the point cost is $N_0$ below error $1/2$, and otherwise
$$
 N_0-\sum_\ell \ell\min(\#A_\ell,\#B_\ell)
$$
with terminal randomization. Here the counts refer to cycles of length $\ell$. Without calibration the last saving would be $\min(a,b')$.

Use complex amplitudes, with $L_0$ any common multiple of the lengths. A cycle of length $\ell$ has one Fourier direction at each frequency $j$ such that $j\ell=0\bmod L_0$. Denote the multiplicities for the two signs by $P_j,M_j$. The two orthonormal lists span representations of the same unitary. Let $r_j$ be the dimension of their intersection in frequency $j$. Then
$$
       0\le r_j\le\min(P_j,M_j),\qquad r=\sum_j r_j,\qquad d_0=N_0-r.
$$
Every integer choice is possible before imposing a game, by identifying only the selected directions. The best underlying saving is therefore a common **representation** dimension, whereas classical savings require common cycles. This conclusion uses the phase convention in §01. With arbitrary per-input phase factors the spectrum calculation would require new constraints.

## General two-list test for both games

For each of the $r_j$ shared directions supply two nonnegative numbers $u,v$ with
$$
 u+v\le1\quad\text{for the sign game},\qquad
 u^2+v^2\le1\quad\text{for the full-input game}.
$$
Complete the positive list at each frequency by $P_j-r_j$ ones and the negative list by $M_j-r_j$ ones. On **each side separately** allow any convex combination of permutations of that frequency's list on its incident cycles. For each cycle of length $\ell$ sum the resulting entries over its frequencies. Require at least $\ell(1-e)$ in the sign game and $\ell\sqrt{1-e}$ in the full game. This finite linear or second-order cone test for fixed ranks is necessary and sufficient. Permutation polytopes here specify diagonals of single matrices. They do not constitute random hardware selection.

**Necessity.** Symmetrize the terminal effects over the return permutation, relabelling full guesses. This forms one POVM with unchanged worst guarantee. Let $E_s$ be the sum of effects guessing sign $s$ and $H_s$ its compression to that sign's list. These compressions respect frequency. On each shared subspace the two compressed operators sum to identity. Diagonalize that pair there. If the first has eigenvalues $t_i$, the second has $1-t_i$. By the min-max principle the sorted eigenvalues of $H_s$ on the whole frequency are at most the sorted list obtained by padding this common compression with ones. This follows by interlacing, even if the compression is not a reducing subspace. Use $u=t_i,v=1-t_i$ for signs and their square roots for full guesses.

For signs, on any union of cycles of the same sign, success sums to the compression trace there, bounded above at each frequency by the sum of as many largest list entries as the number of selected incident cycles. For full guesses use amplitudes. Let $V$ map a list basis to its encoded states. For each selected $x$, normalize the vector of its correct measurement component in an isometric measurement dilation. These vectors are orthonormal because their reported outcomes differ. The sum of square roots of correct probabilities is thus bounded by the nuclear norm of the selected columns of the sign branch, whose Gram is the corresponding compression of $H_s$. Zero terms may be omitted. The selected cycles reduce the return, so this norm is the sum over frequencies of traces of square roots of the respective compressions. Interlacing again bounds each by the required number of largest entries on the padded square-root list.

Those subset inequalities imply simultaneous feasibility of the diagonal allocations. Indeed the support function of the sum of the padded permutation polytopes on the cycle coordinates, for any nonnegative weight vector, sorts those weights at each frequency. Write the weights as nonnegative increments of nested upper sets. The subset inequalities sum with precisely those increments. Separation from the downward closure would require a nonnegative weight violating one of these bounds. This proves necessity without supposing a preferred basis for measurement.

**Attainment.** Increase the pairs to the respective boundary if necessary. Make the unshared directions private and mutually orthogonal, with sharp sign there. Split each shared direction between signs by probabilities $u,v$ or $u^2,v^2$. Rotate each list independently inside its frequencies by Schur–Horn, realizing the specified diagonals of $H_s$ or $\sqrt{H_s}$. This changes the embeddings and uses a single installed return. Undo the cyclic Fourier transform to label the list vectors. Each state in a cycle has the average of its frequency diagonals. For the full game refine the sign effect by the vectors $E_s^{1/2}V|x\rangle$ on side $s$. Their outer products sum to the sign effect, since it is supported on that side. The correct probability is the square of the corresponding diagonal of $\sqrt{H_s}$. Thus the bounds are attained, including arbitrary protected payload by §02.

## A rational dual for the measured family

Here all negative cycles have the full period $L_0$ (eight or four). Thus any negative frequency diagonal can be spread evenly over those cycles. For the sign game a shared direction consumes exactly one unit of **error** across its two signs. Send $r_j$ units from frequency $j$ either to a negative reservoir of total capacity $b'e$, or along unit-capacity edges to incident positive cycles of capacities $\ell e$. This is exact. A positive error diagonal lying in $[0,1]$ with sum $t\le r_j$ is majorized by $\lfloor t\rfloor$ ones, a possible fraction and zeros, so one positive compression realizes it. The complementary errors go to the negative side. Conversely any attainable diagonal obeys these capacities.

For any subset $I$ of positive cycles, writing $P_{j,\bar I}$ for the number incident outside it, the cut criterion is
$$
 \boxed{\quad \sum_j(r_j-P_{j,\bar I})_+\le (b'+\sum_{i\in I}\ell_i)e .\quad}
$$
Choose the source-side frequencies with positive excess to obtain the worst cut for $I$. This proves the dual and supplies a finite exact algorithm. On the measured family **every** allowed total saving $0\le r\le\sum_j\min(P_j,M_j)$ has optimal sign error $r/N_0$. The all-cycle cut proves necessity. [Exhaustion](frontier.py) checks all 16 cell types including the constant control, all 218 saving levels, with 15,437 multiplicity choices modulo permutation of frequencies having the same incidences. Only counts of equal-length cycles matter to a cut. [Data](data/frontier.json) include an attaining $r_j$ and a maximizing cut at every level.

For a record with representative cells $i$, public cycle lengths $p_i$ and capacities $c_i=\sum_j\min(P_j,M_j)$ in that representative, the complete sign law is therefore
$$
 d_Q(e)=64-\sum_i p_i\min(c_i,\lfloor N_i e\rfloor).
$$
For each of the 17 nonconstant choices, $\sum p_i c_i=24$ and exactly 16 classical positions can be saved with a fair guess. Hence $d_Q$ bottoms at 40, $d_C$ at 48. In the absence of a paid reply both equal 64 for any error. Without the private calibration update at high tolerance both costs become $\sum p_i\max(a_i,b'_i)$, varying from 33 to 36 across these records.

With a positive invalid-bank multiplier $M-1$, quantum saving survives the **closed** bill precisely at the first nonzero admissible saving below $1/2$, and always at or above $1/2$ on this family. Below that first threshold both require all 64. For the sign game the first threshold is $1/\max_i N_i$. For the full game use the minimum first threshold in §04. At zero game error there is no advantage for a single paid sign. If the entire exact input can already be demanded on the offline path, no sign-side borrowing is possible at all.
