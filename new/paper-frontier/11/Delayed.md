# Two sharp delayed-choice programs

Here are the analytic reductions and explicit upper and lower certificates behind the [receipt table](Receipt.md). Each maximizes survival F for a single preparation facing an unknown later question. They hold at any $0\le e\le1/2$. Both use symmetry averaging in the Gram program. Equivalently take a coherent direct sum over relabelings, carrying the corresponding permuted effects in separate sectors. This preserves the squared mean norm, per-input guarantees and the common preparation. There is no restriction to a classical simultaneous decoder.

## Matching edges

Number the three even and the three odd permutations independently. An edge of the original matching instance belongs to exactly one even and one odd permutation. Every even-odd pair shares exactly one edge, so the questions are the nine cross pairs. The permutation action on the two sides plus side exchange is transitive on queries. The invariant Gram matrix has just two off-diagonal entries, within and between sides. Its eigenspaces are the constant line, side contrast and the two centered planes. Thus the vectors can be written
$$
 x_{\pm,i}=\sqrt F\,u\ \pm\sqrt D\,v+\sqrt{2w}\,d_{\pm,i},
 \qquad F+D+2w=1
$$
with nonnegative masses. Here u,v are orthogonal unit vectors perpendicular to two orthogonal planes, each carrying a unit equilateral triangle of directions d.

Consider the query selecting index 0 on both sides. Average its effect under its stabilizer. Within each triangle the two negative labels have mean component $-d_{\pm,0}/2$. Their remaining deviations can be answered no with certainty since they are orthogonal to all the positives. In the symmetric and antisymmetric sums of the two directions the effect splits into two planes, one containing u, one containing v. In plane $l=F,D$ the two positive states project to $(\sqrt l,\sqrt w)$ up to an overall sign. Negative states have projected means $(\sqrt l,-\sqrt w/2)$ with the same sign convention.

Let $p=(1,1)^t$, $n=(1,-1/2)^t$. Congruence by $\operatorname{diag}(\sqrt l,\sqrt w)$ converts the effect to $X_l$. Maximize F subject to
$$
 0\preceq X_l\preceq\operatorname{diag}(l,w),\qquad
 \sum_l p^t X_l p\ge1-e,\qquad \sum_l n^t X_l n\le e .
$$
Planes are separately indexed even at $F=D$. Invert on the support to recover the effects and conjugate by the nine relabelings. This proves the exact reduction in both directions.

**Certificates.** Choose slopes s separately and set $X_l=lw(1,s)^t(1,s)/(w+ls^2)$. These are projections after undoing the congruence. If $a,b\ge0$ and $U_l$ dominates both zero and $app^t-bnn^t$, then
$$
 F\le\max\{1+(U_F)_{11},(U_D)_{11},((U_F)_{22}+(U_D)_{22})/2\}
       -a(1-e)+be .
$$
This follows by taking traces against $X_l$ and their positive complements. [Exact checks](bound.py) use the two-by-two principal minors, and mix in perfect revelation on an orthogonal branch as needed. At one fifth the optimal survival lies between 0.7592831236024 and 0.7592831236025. The small, positive contrast mass in the construction is about 0.0182042. Identifying all products with the same individual selector probability would erase this distinction.

## Chart questions

The native chart words consist of **all** nonconstant three-bit words. Use signs $p=\pm1$ and an index i for the minority bit. The answer to question j has sign p for $i=j$ and $-p$ otherwise. Under permutations and complement the invariant Gram matrix splits into constant and centered spaces in each sign parity. With mutually orthogonal carriers the preparation has the form
$$
     x_{p,i}=\sqrt A\,u+\sqrt B\,d_i+p(\sqrt C\,v+\sqrt D\,f_i),
            \qquad A+B+C+D=1 .
$$
All masses are nonnegative and F equals A. Both d and f are unit equilateral triples.

Represent a binary reply by its signed contraction. Averaging under complement with output negation removes the even-even and odd-odd blocks. The stabilizer of j makes the remaining map block diagonal between the two planes $(u,d_j),(v,f_j)$ and between their one-dimensional transverse directions. In matched orientations let Z be the two-by-two matrix of the plane contraction scaled on the left by $\operatorname{diag}(\sqrt A,\sqrt B)$ and on the right by $\operatorname{diag}(\sqrt C,\sqrt D)$. Let r be the transverse entry scaled by $\sqrt{BD}$. Then
$$
 \begin{pmatrix}\operatorname{diag}(A,B)&Z\\Z^t&\operatorname{diag}(C,D)\end{pmatrix}
 \succeq0,\qquad r^2\le BD .
$$
The signed bias constraints for the two input types, with $\delta=1-2e$, are
$$
 2\langle J,Z\rangle\ge\delta,\qquad
 2(\langle K,Z\rangle-3r/4)\ge\delta,\qquad
 J=\begin{pmatrix}1&1\\1&1\end{pmatrix},\quad
 K=\begin{pmatrix}-1&1/2\\1/2&-1/4\end{pmatrix}.
$$
Here the pairing sums entrywise products. The negative sign on the transverse term comes from the majority answer. Its squared projection is $3/4$. Maximizing A with these constraints is exact. Indeed the block inequality gives a contraction by Schur complement on the support. Extending it to a signed observable with that off-diagonal block and reading $(I\pm O)/2$ realizes both biases pointwise. One averaged bias alone would be an incorrect relaxation.

**Primal.** Use amplitudes $(a,b,c,d)$ from [the certificate](bound.py) divided by their Euclidean norm. Take transverse contraction $-1$ and plane contraction
$$
 \begin{pmatrix}-x&y\\y&x\end{pmatrix},\qquad
 x=(1-t^2)/(1+t^2),\qquad y=2t/(1+t^2).
$$
The positive transverse contribution in the second bias is then $3bd/4$ inside the parentheses before normalization. The numerical fit targets both bias constraints simultaneously.

**Dual.** Let $\lambda,\eta\ge0$, $R=\lambda J+\eta K$, $H\succ0$ and $s>0$. The block matrix with diagonal blocks $H,R^tH^{-1}R$ and off-diagonal block $-R$ is positive by factorization. Its trace pairing with the primal matrix bounds $2\langle R,Z\rangle$. Bound $-2r\le sB+D/s$ by the scalar square. Thus with $V=R^tH^{-1}R$,
$$
 F\le\max\{1+H_{11},H_{22}+3\eta s/4,V_{11},V_{22}+3\eta/(4s)\}
          -\delta(\lambda+\eta).
$$
The rational calculation takes $s=d/b$ and checks positivity of H, giving the interval from 0.7666644060113 to 0.7666644060114.

The common preparation is essential in both proofs. For example each chart question alone is balanced, allowing survival 0.9 at one fifth. A product of three independent binary survival factors gives 0.729, below even the attainable sequential result 0.732. Which bit can be asked, when it is chosen and whether the entire transcript must represent a single lawful history are distinct mathematical constraints.
