# 29.11 · Why a single reader loses the compression

Allow even different internal postprocessing at the two releases. Suppose the first effect for return at label $y$ is $F_y$ and the input dimension is $D=N-1$ in the plus case. Pick one diagnostic state $\rho_x$ per label. For $S=\sum_x\rho_x$ the double-return test gives
$$
 \|S-I\|_2^2+\sum_x(1-\operatorname{tr}\rho_x^2)
     \le v=N(N-1)c^2-1 ,
$$
where the norm is Frobenius. Write $b_0=c(1+(N-2)\sqrt c)$. Then
$$
                          \lambda_{\min}(S)>b_0 .
$$
Indeed at $s=8$ we have $v=233/343$ and $b_0=69/343$. An eigenvalue $\lambda\le b_0$ would contribute at least $(1-b_0)^2+(2-b_0)^2/(N-2)>v$ with the other eigenvalues, by trace $N$ and Cauchy. At powers $s\ge16$, $v\le977/3375<.29$ and $b_0\le269/3375<.08$, since both decrease. The simpler bound $1-\sqrt v$ suffices.

**One input line per difference.** Let $Q_y\preceq F_y$ be the two-return conjunction at $y$. Its fixed space contains the support of $\rho_y$ and of every alternative representative history after legal common turns giving $y$. Write $P$ for projection onto that space, of rank $r$. Then $P S P=\rho_y+Z$ for positive $Z$ of trace at most $(N-1)c^2$. Compressing the Frobenius error to this space gives
$$
 v\ge\|P-\rho_y-Z\|_2^2+1-\operatorname{tr}\rho_y^2
       \ge r-1-2(N-1)c^2.
$$
For $s\ge8$ this forces $r=1$. In particular the preparation is pure even if mixtures were allowed.

<!-- page -->

## 29.12 · The return operation itself has only one certain line

Represent the first return branch at $y$ by a single map $V$ into the residual space tensored with all discarded systems, so $V^*V=F_y$. For unit representatives $v_x$ of the inputs let $t_x=Vv_x$. For $x\ne y$ their squared norms are at most $c$. For distinct $x,x'$ in that set their normalized overlap has modulus at most $\sqrt c$ if both vectors are nonzero. Indeed their residuals face the second query at $x$ with certainty versus probability at most $c$. Pull it back trivially over the environment. The same argument works with any fixed second address selected after this first query and return.

By the absolute Gram row-sum bound,
$$
 \left\|\sum_{x\ne y}t_xt_x^*\right\|_{\rm op}\le b_0.
$$
The other term $t_y t_y^*$ has rank one. Hence the second eigenvalue of $V S V^*$ is at most $b_0$. Yet $V S V^*\succeq\lambda_{\min}(S) V V^*$. It follows that **the second eigenvalue of $F_y$ is strictly below one**. This step rules out a hidden extra space of states confident about the right label after a release. Counting double returns alone only constrained $Q_y$.

If the very same effect is used for the next matching query, every positive first branch at grade $y$ must therefore return the state on its original line, for **every** first question. Repeat this mathematical instrument on that line as often as desired. Its outcome law stays the same and all false matches are still bounded. This constructs longer tests on the representation, even if the original legal promise stopped at two. Equivalently a dilation must send $v_x$ to $v_x\otimes e_x$ up to phase. Two overlapping input lines require equal environment states and hence identical answer laws, impossible by the matching question. So there must be $N$ orthogonal lines, a contradiction.

The grade register achieves $N$ by stochastic sampling from a fixed table without changing the stored grade. This completes 29.6.

<!-- page -->

## 29.13 · One missing stage distinction can be fatal

On the actual eight, at width 255, suppose just **one nonzero target** uses the same return effect at the two stages. Allow all the other release addresses to differ. Assume the actual eight shared turns use the same unitary for their respective letters before and after release, with no change of address space. Then this weaker coincidence is already impossible.

Let the special target be $y$. For any $x$ in its orbit there is a legal forward turn word carrying $x$ to $y$. Before the first release that word carries the input line for $x$ to the one for $y$, by 29.11. After an arbitrary first question the word is still available. Conditional certainty and 29.12 force its output to that same line at $y$. Injectivity of the same word forces the post-release state at $x$ to be on its original line. Thus all labels in this orbit have pairwise orthogonal input lines by the dilation argument. Actual orbits have sizes 120 and 135.

This many orthogonal lines cannot be hidden inside the near-simplex. Off-diagonal input overlaps are bounded by $c$ from the double test. With an orthogonal subset of $l$ and $m=N-l$ others, a null vector in the Gram matrix has maximum absolute coefficients $A,B$ on the two parts satisfying
$$
                   A\le cm B,\qquad B\le cl A+c(m-1)B .
$$
At $(120,136)$ and $(135,121)$, $c(m-1)+c^2lm<1$. No such nonzero vector exists. The same proof applies if any nonzero target has the same first and second effect through identification of its command. It says nothing here about the exceptional zero target alone.

Thus a completely external stage selector needs two distinguishable values, sufficient by the staged construction. In a fixed common space all 255 nonzero target commands require a difference in their effects. This does not require 255 separate stored flags. One extra *internal dimension* instead gives the untagged implementation. Appending a literal private bit to a 255-level tape would cost 510.

<!-- page -->

## 29.14 · A quantitative same-reader obstruction

On the eight let $\epsilon=10^{-8}$, $c=1/225$, $p=c+\epsilon$. Each true match must return with probability at least $1-\epsilon$ and each false match at most $p$, also conditionally on every positive first outcome. No restriction is needed on the two non-return probabilities. Even under these inequalities the untagged price is **256**.

For two different labels the true double event has failure at most $2\epsilon$ and the false success is at most $p^2$. Thus the root fidelity of the inputs is bounded by $\mu=p+\sqrt{2\epsilon}$, by processing to that binary event. Its square bounds their trace product above. Pad to dimension 255 if needed. Now
$$
 \|S-I\|_2^2\le 256\cdot255\mu^2-1<.38 .
$$
Hence $S\succeq .38I$, and every rank-two projector $P$ satisfies $\operatorname{tr} PS\ge2-\sqrt{.76}>1.12$.

For the conjunction effect $Q_y$, $\operatorname{tr} Q_y(S-\rho_y)\le255p^2<.0051$. Its two largest eigenspaces together see mass above $.12$ from $S-\rho_y$. Hence its second eigenvalue is below $.043$. Since $\operatorname{tr} Q_y\rho_y\ge1-2\epsilon$, all but $3\epsilon$ of the state is on its top eigenline, and the residual spectral mass of $\rho_y$ outside its own top eigenline is at most $3\epsilon$.

Again dilate the return at $y$ as $V$. For $x\ne y$ purify $V\rho_x V^*$ separately, or use the following operator bound directly. Put $D_x=V\sqrt{\rho_x}$. Then $\|D_x^*D_j\|_{\rm op}$ for distinct $x,j\ne y$ is bounded by the trace norm of that product, the root fidelity of the subnormalized outputs. It is at most $p(\sqrt p+\sqrt\epsilon)$ by the second test. Diagonal block norm is at most $p$.

<!-- page -->

## 29.15 · Finite precision still separates the two interfaces

The block Gram row bound therefore puts the norm of $\sum_{x\ne y}D_x D_x^*$ below $.081$. The omitted term is rank one up to norm $3\epsilon$, since $V$ is contractive. As in 29.12 this puts the second eigenvalue of $F_y$ below $.22$. Write $f_y$ for its top unit eigenvector.

A state passing the matching test with probability at least $1-\epsilon$ has weight at least $1-2\epsilon$ on $f_y$. This holds for $\rho_y$ and every positive conditional output after any first request, by use of the same effects. The complex alignment of a purification can therefore be chosen so that the purification is within $2\sqrt\epsilon$ in vector norm of $f_y$ times some environment unit vector, since $2-2\sqrt{1-2\epsilon}\le4\epsilon$.

Fix a first query and its trace-preserving dilation $W$ with a readable outcome register. Apply it to this input purification. Its output is also within $2\sqrt\epsilon$ of a product with memory factor $f_y$. By the triangle inequality the component of $Wf_y$ orthogonal to that memory line has norm at most $4\sqrt\epsilon$. Normalizing its projection gives an environment unit vector $e_y$ with
$$
                     \|Wf_y-f_y\otimes e_y\|\le6\sqrt\epsilon .
$$
For two distinct labels $i,j$ choose the first query at $i$. The probability on $f_i$ or $f_j$ differs from that on its actual input by at most $\sqrt{2\epsilon}$ in absolute value by pure-state trace distance. The environment measurement on $e_i,e_j$ therefore has true failure and false success bounded respectively by $\epsilon+8\sqrt\epsilon$ and $p+8\sqrt\epsilon$. Thus $|\langle e_i,e_j\rangle|<.11$. Preservation of inner products now gives
$$
 |\langle f_i,f_j\rangle|\le 12\sqrt\epsilon/(1-.11)<1/255 .
$$
Strict diagonal dominance is impossible for 256 unit vectors in dimension 255. The tolerance is sufficient and not asserted optimal.
