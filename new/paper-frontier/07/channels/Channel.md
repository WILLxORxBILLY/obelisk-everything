# When a spin projection has a physical implementation

**Conclusion.** On the actual three-wire fixture a mixture of four signed permutations exactly realizes the spin projection on *every real density matrix*. In particular every real table mixture from the language walkthrough is covered. A complex state with nonzero bivector mean defeats any extension agreeing on the whole canonical ball. The [approximation theorem](Price.md) prices the gap in both ordinary and reference-assisted tests.

## 1. Three distinct tasks

Work with finite complex matrices, ordinary trace, and $k\ge 2$ pairwise anticommuting Hermitian involutions. Put $Q(a)=\sum a_i Q_i$. The Hilbert–Schmidt projection
$$E(X)=\big(\operatorname{tr}(X)I+\sum_i \operatorname{tr}(XQ_i)Q_i\big)/D$$
is unital and trace preserving. Conjugation by a different axis kills each axis trace, and distinct axes are trace orthogonal. For $X\ge0$ of trace one, $a_i=\operatorname{tr}(XQ_i)$ satisfies $\|a\|^2=\operatorname{tr}(XQ(a))\le\|a\|$ by $Q(a)^2=\|a\|^2I$. Thus $E(X)\ge0$ and every ball point is attained by $\rho_a=(I+Q(a))/D$. The trace projection is classical spin-factor theory. Compare [Størmer, §2, p. 4](https://arxiv.org/pdf/1308.3332v2#page=4). The finite derivations below make no claim of priority.

* Preserving the expectation vector alone is possible by doing nothing. Exact preservation for every state forces the dual unital CP map to fix each $Q_i$, hence the whole generated algebra. Products can retain information absent from the vector.
* Sending each state to its specified $\rho_a$ over the entire state space specifies the full complex-linear map $E$, since densities span. Positivity suffices for the relative entropy comparison. Physical implementation on arbitrary inputs including a reference requires complete positivity.
* On a promised set $\mathcal S$, a different CPTP extension may agree there. For any finite list of density matrices $R_j$, the **exact necessary and sufficient** feasibility test is
$$C\succeq0,\quad \operatorname{Tr}_{out} C=I,\quad
\operatorname{Tr}_{in}[(R_j^{\mathsf T}\otimes I)C]=E(R_j).$$
Here $C=\sum |m\rangle\langle n|\otimes\Phi(|m\rangle\langle n|)$ is unnormalized. A positive decomposition of $C$ gives Kraus matrices by reshaping the vectors, and the partial trace enforces their normalization. A spanning subset suffices for infinite promises. The test is on the system marginals. Agreement on a list does not imply agreement on arbitrary purifications.

## 2. Exact CP classification

A unital CP map $T$ fixing a unitary $U$ satisfies $T(UX)=UT(X)$ and $T(XU)=T(X)U$. Indeed write $T(X)=V^*(X\otimes I)V$ with $V$ isometric. The squared length of $(U\otimes I)Vh-VUh$ vanishes by $T(U)=U$. Apply also to $U^*$. This is the multiplicative-domain argument.

If $E$ is CP, $Q_1Q_2$ is fixed. It is traceless and orthogonal to $Q_1,Q_2$. For $k\ge4$, conjugating a product of three distinct axes by a fourth flips the sign, killing every remaining overlap. Consequently $k=2$ and $k\ge4$ are impossible. For $k=3$ the only available direction is $Q_3$, and skew-adjoint unitarity forces $Q_1Q_2=\pm iQ_3$ with one global sign. Conversely this identity closes the span under multiplication and adjoints. Diagonalize $Q_1$, identify the two eigenspaces by $Q_2$, and obtain the Pauli algebra $M_2\otimes I_{D/2}$. Discarding the multiplicity subsystem and reattaching its maximally mixed state is CPTP and equals the trace projection. Mixed signs on distinct summands fail the global condition.

## 3. Reconstructing the five axes

[ManyQuestions.lean, lines 305–317](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean#L305-L317) orders the three bits lexicographically. Let $X$ flip a bit, $Z=\operatorname{diag}(1,-1)$ and $J=XZ$, so $J^2=-I$. In the source's order starting at zero the matrices are
$$X_1,\quad Z_1,\quad J_1J_3,\quad J_1J_2X_3,\quad J_1J_2Z_3.$$
Their product in this order is $+I$. The sixteen Hermitian involutions
$$\mathcal P=\{I,Q_i,B_{ij}=iQ_iQ_j\ (i<j)\}$$
are mutually trace orthogonal. Indeed any nonempty word of one to four distinct letters has trace zero by conjugation within an even word or outside an odd one. Complementing words by the five-axis product closes this basis under multiplication up to phase. It spans an algebra $\mathcal A$.

The four **real orthogonal** matrices
$$\mathcal R=\{I,J_2,X_2J_3,Z_2J_3\}$$
commute with the axes and form the quaternion units up to sign. Their complex span is $M_2$, represented with multiplicity four (the first two nonidentity elements times $i$ are anticommuting Hermitian involutions). Its commutant has dimension sixteen, hence equals $\mathcal A\cong M_4\otimes I_2$. The channel
$$G(X)=\tfrac14\sum_{U\in\mathcal R}UXU^*$$
is the orthogonal projection onto $\mathcal A$ by averaging the four conjugations. It discards and remixes multiplicity. Therefore
$$G(R)=E(R)+\tfrac18\sum_{i<j}\operatorname{tr}(RB_{ij})B_{ij}.$$
Every real symmetric $R$ kills the second term since each $B_{ij}$ is imaginary skew under transpose. This includes arbitrary real mixtures, well beyond the filling construction at [lines 376–383 and 498–542](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean#L376-L383). For a known pure real table the four outputs are pairwise orthogonal, since relative products of different units are real skew. The canonical state has rank four there. Its five-axis vector has unit length. Thus four branches are also necessary for any random-unitary implementation on all real inputs. The required number of branches says nothing about a realized device.

## 4. Maximal domain and uniqueness

Suppose a CPTP map $T$ agrees with $E$ on the canonical ball, or just on any six affinely independent points of it. Then it fixes $I,Q_i$ by linearity, hence all of $\mathcal A$ by the multiplicative domain. Its adjoint also fixes every unitary $W$ of this algebra. Indeed $T^*$ is unital CP, so $\|T^*(W)\|_2^2\le D$ in Hilbert–Schmidt norm, while $\langle W,T^*(W)\rangle=D$. Thus the ten bivector means cannot change. The **largest** domain compatible with this calibration is exactly
$$\mathcal Z=\{R\ge0:\operatorname{tr}R=1,\ \operatorname{tr}(RB_{ij})=0\text{ for all }i<j\}.$$
The proof of sufficiency is the channel $G$. The state $(I+B_{01})/8$ has zero spin yet cannot be sent to $I/8$ under the calibration. Purely real promises remain admissible after products of real operations that keep states real. An acquired complex phase may take a state outside this domain.

Agreement on all real densities forces **uniqueness**. Such $T$ is an $\mathcal A$-bimodule map. For every nonidentity $U\in\mathcal R$, the product $Q_0Q_1 U$ is real symmetric and orthogonal to the spin span since $G(U)=0$. Real densities span the real symmetric matrices. Hence $0=T(Q_0Q_1 U)=Q_0Q_1 T(U)$ and $T(U)=0$. Products of $\mathcal A$ with the four units span the full matrix algebra, so $T=G$.

This maximality is conditional on calibration. A lone nonadmissible state by itself can always be sent to its target by a replacement channel. Commuting input families also admit exact implementation by measuring in their joint eigenbasis and preparing the projected basis states. Without calibration the Choi test governs the actual family. For entropy-equality ensembles the [sector criterion and split-chirality cost](../quantum/Chirality.md) give a stronger explicit result. Even with real marginals, joint reference tests need extra hypotheses. The [diamond bound](Price.md) quantifies the obstruction.
