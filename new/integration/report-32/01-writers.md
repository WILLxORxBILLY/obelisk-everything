# 32.1 · What a minimum writer can hide

## What is forced

Continue [Integration 31, §5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/015996e36dbc0f6c56ee3bd0b8854d1fca930bda/new/integration/report-31/05-rays.md). The goal is the integer dimension $Q_T$ of the one-way **quantum-only** message, at the exact minimum persistent width. This report reduces the full optimization to a finite test with no word-length cutoff and gives stronger bounds. It does not assume all implementations use a product tape.

**Theorem 1 · Normal form.** At depth $t$ the span of the histories containing just writes is a space $S_t$ of dimension $16^t$. These spaces are nested, including the initial line $S_0$. They admit one consistent identification
$$
 S_t=\mathbb C^{16}\otimes K_t,\qquad
 \dim K_t=16^{t-1},\qquad K_t\subset K_{t+1}\quad(t\ge1).
$$
The late effects are $|y\rangle\langle y|\otimes I$. On $S_{T-1}$ each write has the form
$$
            U_y v=y\otimes W_y v
$$
where $W_y:S_{T-1}\to K_T$ is unitary and $W_y S_j=K_{j+1}$ for $0\le j<T$. Different $W_y$ need not agree on the old real vectors. Each obeys the **same** nested constraints. All compatible choices can be realized with one unitary per command. A legal turn has a forced first factor but can also act on the hidden space.

## What is supplied

Use the [dictionary](inputs/Dictionary.md), [D1–D7, F1–F22](inputs/spec) and [algorithm §4.1](inputs/Algorithm4.1.md). The source is the actual ten-row cancellation case set of the [previous checkpoint](../report-31/01-source.md). Dual rows form the two five-sets. Match them and take the real rank-one joint eigenspace of the four independent commuting signed products. The eight quarter-turns generate the 4,320 lines $\mathcal X$ in $\mathbb R^{16}$. We use their finite properties from [the integer reconstruction](../report-31/rays.py). Every line lies in a full orthonormal basis inside $\mathcal X$ by orbit symmetry. It contains the coordinate basis, all normalized pair sums and differences and the uniform positive line. Lines are represented by fixed signed unit vectors. The sign lift, scalar completion, probabilities and coherent control are supplied adjacent mathematics.

A write selects a line. After any nonempty prefix, including after any number of interposed original turns, one possible stop asks for the test $y$, of mean $|\langle y,x\rangle|^2$ on the current line $x$. No previous result is issued. There is one installed binary effect per question and one unitary per letter, with all seeds, private labels, clocks and environments charged. A mutually exclusive terminal choice instead asks for exact restoration of any coherent path and its inaccessible reference. The receiver has the supplied orthogonal control register indexing the actual sequence, with known phases. The ordinary service decoder has no such history. The sender has only the persistent writer. One system of dimension $Q$ may be sent, with no classical communication, shared randomness or prior entanglement. Terminal local isometries are allowed. The final residual system must be independent of the path and may contain fixed entanglement. This is not a requirement to restore every ancilla to its local pure blank.

## Minimum repair and proof

**Widths without entropy.** Use the support of the seed for $S_0$. For every orthonormal line basis, images $U_y S_{t-1}$ for its sixteen members are mutually orthogonal because a binary question accepts one certainly and the others never. They are contained in $S_t$. Thus dimension grows by at least sixteen at each step. The rotating tape of $T$ real unit vectors, each written by applying a line preparation on the back blank before rotation, attains $16^T$. Fix equality. The seed is pure, $S_T$ is everything, and **each** such basis tiles $S_t$. On $S_t$ the actual effect $F_y$ is exactly the orthogonal projection onto $U_y S_{t-1}$, by the basis containing $y$ and positivity. This assertion holds as an operator on the ambient space restricted to that domain. From $S_{T-1}\subseteq S_T$, compare the ranges of the same $F_y$ at successive depths and pull back by the same $U_y$ to obtain all inclusions recursively.

**Force the tensor factor.** For any two labels $x,y$ on $S_t$ one has
$$
       \operatorname{Tr}(F_x F_y)=16^{t-1}|\langle x,y\rangle|^2 .
$$
Here and below traces on $S_t$ use the restrictions. To see this, take the orthonormal basis of $S_{t-1}$ given by actual histories of coordinate writes. Each basis image under $U_x$ gives precisely that success probability. In particular, with $n=16^{T-1}$ the normalized Hilbert–Schmidt Gram of the full effects equals the Gram of the real line projections. This yields a well-defined real linear isometry from $\operatorname{Sym}_{16}$ onto their span since the coordinate and pair projections span that space.

Decompose into the 16 coordinate subspaces. Write $A_{ij}$ for the image of $e_i e_j^t+e_j e_i^t$. The two pair projections sum to the identity on the two corresponding blocks and vanish outside. Their difference $A_{ij}$ is an involution there. To see that its **diagonal blocks** vanish, one must use more than the trace. The pair-sum test accepts every history of output $i$ with probability one half. This alone on an orthonormal basis would be insufficient. Instead use all signed full-support vectors in the orbit whose sign patterns separate the required coefficients, as follows.

All normalized four-coordinate equal-sign combinations on an affine binary plane of coordinate indices, with arbitrary relative signs, are in the orbit. This finite premise is independently checked in [the replay](orbit.py). Each such projection is the image of the sum of its coordinate projections plus the six signed $A_{ij}$, divided by four. Its square equals itself for every sign. **Constant coefficient** gives no extra restriction. Take the coefficient of the sign product on $i,j$ on a plane $i,j,k,l$. With $\{A,B\}=AB+BA$, this gives
$$
            2A_{ij}=\{A_{ik},A_{jk}\}+\{A_{il},A_{jl}\}.
$$
Both terms have zero $i,i$ and $j,j$ blocks by support. Any pair extends to a plane. Thus $A_{ij}$ has just the two off-diagonal blocks, mutually adjoint unitaries. The $i,j$ block equation says twice its unitary is the sum of the two composed unitaries via $k$ and $l$. Equality in the norm triangle on each vector forces both compositions to equal it. Any three indices extend to a plane. Trivializing along index zero now gives ordinary matrix units in all the symmetric combinations. Consequently $F_y=yy^t\otimes I$ for every label. All invariant subspaces $S_j$, $j\ge1$, reduce these self-adjoint effects, which generate the full first matrix factor. This gives the asserted simultaneous form. No untested complex phases or complete state decoder were assumed.

**Sufficiency and turns.** Take a nested tower, a seed line inside $S_1$, and the stated unitary maps. Each partial write extends to a unitary by matching orthogonal complements. Its action on every earlier layer is its restriction, so a clock is unnecessary. Native turns can act on the first factor by their signed matrices. This suffices for service. For a general implementation, an installed turn $V_a$ sends each latest-line space at full depth into the space of its turned line by certainty. Dimensions give equality. Therefore $V_a=R_a\otimes B_a$ with $R_a$ the signed turn and $B_a$ a hidden unitary, since the first-factor projections generate the full matrix algebra. All legal histories with $j<T$ writes, including turns, belong to $S_j$. Indeed append $T-j$ fixed writes to any such history. The last write has to reach its certain full-depth subspace, forcing its predecessor into $S_{T-1}$. At each earlier step apply the same argument on the forced layer. This shows each $B_a$ preserves every $K_j$. Conversely these conditions suffice. One cannot generally delete $B_a$ in a recovery converse.

## Next irreducible reduction

**Exact acceptance test for arbitrary $T,Q$.** Choose the flag of subspaces in standard coordinates, the seed, the unitaries $W_y,B_a$ above, and a terminal isometry $V:S_T\to\mathbb C^Q\otimes\mathbb C^r$, $r\le Q$. For a Hermitian matrix $Z$ write
$$
       \Gamma(Z)=\operatorname{Tr}_{Q}(VZV^*)-(\operatorname{Tr} Z)\tau
$$
where $\tau$ is a single density on the retained side. Start with the real span $L_0$ of the seed density. Form $L_j$ by spanning $U_y L_{j-1} U_y^*$ over writes, then closing under the eight conjugations by $V_a$. One layer is stable as soon as a round adds no dimension, hence at most $16^{2j}$ rounds suffice. Accept exactly if $\Gamma(L_j)=0$ at every required stop $1\le j\le T$.

Indeed any final operation without classical communication can be purified to this isometry. Perfect restoration of the control on each basis path and their pair sums forces all residual vectors after the receiver to agree. The sender marginal is unchanged by the receiver. Its rank is at most $Q$ and the reachable vectors span $S_T$, so its support bounds the whole retained space. Conversely equal marginal means the coefficient matrices of all the vectors have identical column Gram, so each can be brought to one common matrix by a unitary on its rows. Apply that unitary coherently using the supplied path, preserving scalar phases as well. Span closure is precisely F21–22 applied to the *linear tests* of equal marginal. No effect on the answer branch is allowed before the terminal choice. Even if recovery is asked only at the horizon, the same lower bounds below use length $T$ alone.

Equivalently guess invariant spaces in the real vector spaces of Hermitian matrices, require inclusion of the seed and all the indicated images, and impose the zero tests. Orthogonal projections onto these spaces implement the inclusions by polynomial equations. These conditions, the tower restrictions and isometries constitute a finite real algebraic feasibility problem for each $T,Q$, with algebraic constants. Superspaces cannot give a false positive by induction. The bounds below limit the number of candidate $Q$ values. This is a terminating exact criterion for this specific experiment. Its direct matrix sizes are exponential in $T$ and standard real quantifier elimination can be far more costly. It does not give a compact formula for every optimum and it does not decide unrestricted recurrence with released outcomes.

**Two writes.** After fixing coordinates, take a seed $d\otimes c$ in $S_1=\mathbb C^{16}\otimes c$. Write $W_y$ now as a 16 by 16 unitary acting on the earlier first factor. It must take $d$ into the line of $c$. Every $B_a$ preserves that line. The required length-two matrices before final turns are
$$
       yy^t\otimes W_y xx^t W_y^*,\quad x,y\in\mathcal X.
$$
The same hidden factor is used even after the first input has been commanded through a turn. After the second write the hidden unitaries can act as well. Setting all twists to the identity is a construction choice, not a universal converse.
