# A delayed change generates a matrix algebra

[Overview](README.md) · [Odd periods](Periods.md) · [Noisy test](Noise.md) · [Lean](Probe.lean)

## 1. Start with the two operations

The [original field predicates](../../../obelisk-v7/core/Obelisk/Primitives.lean) are geometric. They admit a reading with no active operation. We start at the stronger [linear contact](../../gamma-half-01a2913b/Report.md#L17). In a unital algebra take $N^2=0$ and $NL+LN=1$. Put

$$M=LNL,\qquad P=NM=NL,\qquad Q=MN=LN.$$

Indeed $NLN=N$, and $NL^2=L^2N$ gives $M^2=0$. These are matrix units. Write $A=P-Q$ and $R=N+M$. Then $A^2=R^2=1$ and $RAR=-A$. Conversely from any such pair, set $P=(1+A)/2$, $Q=1-P$, $N=PRQ$, $M=QRP$, $L=M-N$. Then $L^2=-1$, $NL+LN=1$, $LNL=M$. Both directions are exact. We use the Hilbert reading $M=N^*$, so $A,R$ are Hermitian involutions. A single algebraic contact can always be put in that form by choosing a metric on its multiplicity space and copying it to the other corner. Simultaneous compatibility of several contacts with a common metric is extra.

An isolated pair generates the span of $P,Q,N,M$. No number of returns enlarges it. Even retaining $L$ adds nothing when $L^2$ is scalar, since $L=M+L^2N$. The no-go concerns these operations. An unrestricted new operator on the multiplicity space would be another input. For example, given one contact on a two-dimensional space, repeating it on every label of a spectator register leaves the action on that register trivial.

**Use two contacts.** Take $(A,R)$ and $(B,S)$ on the same nonzero finite complex space. The operation $T=SR$ is one step. Observe

$$A_j=T^j A T^{-j},\qquad j\in\mathbb Z.$$

We use the coherent sign $A$ as an operation and the outcome projections $(1\pm A)/2$ as a binary instrument. A tracked intervention can apply $T$ and undo it. This is a precise reuse assumption. Recording two isolated contact tables cannot supply it. The first implication below needs only one sign and one reversible step.

## 2. The delay theorem

Suppose for some $n\ge1$

$$[A,A_k]=0\quad (1\le k<n),\qquad A A_n=-A_n A. \tag{1}$$

**Conclusion.** The unital operation algebra contains a copy of $M_{2^n}(\mathbb C)$ with the same identity. The carrier dimension is $2^n m$ for an integer $m\ge1$. A common prepared sector of dimension $m$, a grading and $2n$ Clifford letters are constructed below. There is no periodicity assumption in this implication, and no restriction on comparisons past lag $n$.

For $0\le i<n$ set

$$p_i=(1+A_{n-1-i})/2,\qquad s_i=A_{2n-1-i}.$$

The $p_i$ commute. Each $s_i$ swaps its own two outcomes and commutes with **every earlier** $p_j$, $j<i$, since the lag is $n-i+j$. No commute relation with later projectors is needed. This triangular pattern is why only $n$ comparisons suffice.

Let $q_i=\prod_{j<i}p_j$ and $q=q_n$. On $q_i H$, $s_i$ is a bijection between the two parts cut out by $p_i$, so each step halves the remaining dimension. There is no prior assumption that any desired joint outcome exists.

For a binary string $x$ put $u_x=s_0^{x_0}\cdots s_{n-1}^{x_{n-1}}$, using operator order, so the rightmost acts first. The maps $u_x q$ have orthogonal ranges. In $q u_x^* u_y q$ the common prefix cancels. At the first differing index exactly one swap occurs, and all later swaps preserve that earlier bit. Thus the sandwich vanishes for unequal strings. Summing the range projections, beginning with the last index, restores $q_{n-1},\ldots,q_0=1$. Therefore

$$E_{xy}=u_x q u_y^*,\quad E_{xy}E_{zt}=1_{y=z}E_{xt},\quad E_{xy}^*=E_{yx},\quad\sum_x E_{xx}=1. \tag{2}$$

Equivalently $|x\rangle\otimes v\mapsto u_x v$ is unitary from $\mathbb C^{2^n}\otimes qH$ onto $H$. This construction determines the tensor factor after the tests. It never labels the original space as a collection of qubits.

The [kernel proof](Probe.lean) establishes the triangular induction over any unital ring using $p_i,s_i$ and their relations, with separate left and right factors. It proves completeness, nonzero corner, matrix-unit multiplication, and attained-record decoding, with a concrete two-dimensional inhabitant. In the Hilbert version choose the right factors as adjoints by the displayed construction. The reduction from delayed measurements, physical implementation and the statements below are written proofs.

## 3. Common preparation, grading and access

**Preparation by actual tests.** Measure $p_0$ first. If the outcome fails, apply $s_0$. Continue in increasing $i$, applying $s_i$ on failure. Each step leaves all previous successes intact. The instrument needs one repeatable binary readout under transport, feedback, and at most $n$ reads. It prepares $q$ from *any* initial state without postselection. When $d=2^n$ this is a fixed ray. On larger carriers it prepares the logical vacuum independently of the residual state. The complete outcome paths have Kraus operators $q u_x^*$, by moving earlier projectors through later swaps. The resulting channel resets the logical factor and retains the reduced state on the multiplicity space in the coordinates of (2).

**Sharp cost.** With one Kraus operator per recorded binary outcome and otherwise only unitaries, no external discard and no postselection, a depth-$h$ protocol has at most $2^h$ Kraus branches. Deterministic preparation into a fixed rank-$m$ sector forces every branch to have rank at most $m$. Completeness then gives $2^n m\le 2^h m$. Thus $h\ge n$. The same rank argument applies to the unavoidable environment dimension of this reset. The transcript can be discarded after use.

**Operators.** In the derived coordinates define $Z_i|x\rangle=(-1)^{x_i}|x\rangle$ and $X_i|x\rangle=|x\oplus e_i\rangle$, acting trivially on $qH$. They are explicit sums of (2). Set

$$\Pi=\prod_i Z_i,\qquad
\gamma_{2i}=\left(\prod_{j<i}Z_j\right)X_i,\qquad
\gamma_{2i+1}=i\gamma_{2i}Z_i.$$

Each pair anticommutes by the one-site exchange and pairs on different sites incur exactly one crossing. All letters are odd Hermitian involutions, $\Pi q=q$, and the $X_i$ connect all prepared sectors. These algebra elements can require coherent linear combinations. For the periodic construction below, even that cost disappears for the letters up to a global phase. We distinguish an operator identity, an implementable unitary word, and an available measurement of that word throughout.

## 4. Two contacts suffice in every size

Here is an existence proof with exact words, including the mechanism that realizes the odd period. It uses a reference representation to **construct witnesses** of (1). The forward extraction above used no such representation.

Let $p=2n+1$. In the usual $n$-bit basis take

$$A_j=Z_j\ (0\le j<n),\quad A_n=X_0,\quad A_{n+j}=X_{j-1}X_j\ (1\le j<n),\quad
A_{2n}=iX_{n-1}Z_0\cdots Z_{n-1}.$$

The only anticommutations are at cyclic distances $\pm n$. The first $2n$ generate every $X_i,Z_i$, and the ordered product of all $p$ letters is $iI$ (the middle block telescopes to $X_{n-1}$). For $c=0,1$ prescribe a reversal $A_j\mapsto-A_{c-j}$ modulo $p$.

To verify implementation, the first $2n$ involutions with their signed commutations have at most $2^{2n}$ ordered words, and their images span a matrix algebra of this dimension. Thus there are no further independent relations. Reversal preserves the prescribed commutations and reverses all $p$ anticommuting pairs. Each cyclic rotation of the product is harmless because each letter has exactly two anticommuting neighbours. The order reversal sign $(-1)^p$ cancels the $p$ minus signs. The scalar product relation, hence the last letter, is preserved. The prescription gives a complex-linear involutive *-automorphism.

Such an automorphism is conjugation by a unitary. Indeed use the images of the column matrix units applied to a unit vector in the image of the first diagonal unit to form an implementing orthonormal basis. The implementing unitary squares to a scalar. Change its phase to make it an involution, hence Hermitian. Call these implementers $R,S$. Then

$$RAR=-A,\quad SBS=-B,\quad T=SR,\quad T A_j T^*=A_{j+1},\quad A=A_0,\quad B=A_{n+1}.$$

Both are normalized contact pairs by section 1. No external cyclic shift gate is required. Their particular *relative alignment* is essential. Defining $L=M-N$ realizes the negative-square interior in both. The primitive charged signs $A,B$ belong to the same orbit. On the calibrated cycle the operations $Z_i=A_i$, $X_i=\prod_{j=0}^{i}A_{n+j}$, $\Pi=\prod_{j<n}A_j$ are words. The ordered full product supplies $iI$ in the reference witness. On a general multiplicity space it may supply a central skew unitary for the orbit algebra instead of a fixed complex scalar, and complex phases are available in the complex algebra. At minimal dimension only a scalar orientation remains.

One contact cannot generate $M_4$, by section 1. Two suffice simultaneously for **every requested finite mode count** in the sense of a separately constructed pair per size. For $n=1$ one already suffices. No finite pair supports unbounded $n$ on one fixed finite carrier.

## 5. Three equal capacities

Let $\mathcal A$ be a finite-dimensional unital complex *-subalgebra, with simple matrix sizes $d_\lambda$. Count abstract internal operations here. All three numbers agree.

1. The greatest $n$ admitting a unital $M_{2^n}$ inside $\mathcal A$.
2. The greatest $n$ admitting (1) with $A,T$ in $\mathcal A$, even if $T$ must be a product of the switches of two contacts with the charged signs in one odd orbit. Use zero if none exist.
3. $\min_\lambda v_2(d_\lambda)$, with $v_2$ the exponent of two dividing a positive integer.

The implication 2 to 1 is (2). Every unital embedding splits each simple block into $2^n$ equivalent corners, proving 1 to 3. Conversely use the explicit odd cycle tensored by $I_{d_\lambda/2^n}$ in every block. This proves 3 to 2. For completeness, the block description comes by splitting the unit into minimal nonzero orthogonal projections using spectral projections. A minimal corner is scalar, or its Hermitian part splits further. A nonzero link between minimal corners normalizes to a partial isometry since both squares lie in scalar corners. Being linked is an equivalence relation by composition. Choosing links to one basepoint in each class gives matrix units spanning every corner, hence the block description.

This invariant concerns the **available algebra**, rather than the ambient dimension or the cardinality of a chosen alphabet. In particular the maximum over internal devices need not be witnessed by one particular supplied time step.
