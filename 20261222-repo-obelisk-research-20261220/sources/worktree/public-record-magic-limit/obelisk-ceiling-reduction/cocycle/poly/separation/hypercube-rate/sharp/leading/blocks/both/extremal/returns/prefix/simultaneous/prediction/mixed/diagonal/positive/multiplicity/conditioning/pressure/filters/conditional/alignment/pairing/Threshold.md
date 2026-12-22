# Exactly when the signed return loses a vanishing factor per letter

On one odd incidence cube let $M=2^{r-1}$, $N=Mr$ and let $q$ be any positive even integer, possibly depending on $r$. Write $H=N^{-1}\sum_e O_e=T/\sqrt r$ in the [parent notation](../Proof.md), with **arbitrary** edge signs. Write $\tau$ for trace divided by dimension. Define

* $U_q$ as the probability that the endpoints on both sides all have even multiplicity after $q$ iid uniform edges,
* $S_q=\tau H^q$ as the signed return, and
* $R_q=(S_q/U_q)^{1/q}$ as the retained factor per letter.

The word count definition of $S_q$ sums the products of edge signs times the Pauli phases on returning words and divides by $N^q$. This equals the spectral expression by the binary sign compiler and Pauli trace orthogonality. The injectivity of endpoint labels uses odd $r$. Returning real words are $\pm I$. In particular, the **conditional mean sign** is $R_q^q$. A small conditional mean sign can coexist with a factor per letter bounded below.

**Theorem.** For any sequence of odd $r\to\infty$, any signings and even lengths,
$$
 \boxed{ R_q\to0\quad\Longleftrightarrow\quad qr/M\to\infty .}
$$
In fact with $x=\min(q,M)/(Mr)$ and $Q=\min(q,M)r/M$ there are absolute constants $c,C>0$ such that eventually
$$
 c x/(1+Q)\le S_q^{2/q}\le C x,\qquad
 c x Q\le U_q^{2/q}\le C x(1+Q).
$$
Consequently $c'/(1+Q)^2\le R_q^2\le C'/Q$. This is a threshold for vanishing, without a claim of a limiting profile at fixed $Q$.

## Signed half-words at low degree

First suppose $q=2m\le M/(2r)$. Count ordered choices of $m$ edges for which any two lack both cross incidences. Each previously selected edge excludes at most $2r^2$ next choices. Thus there are at least $(N/2)^m$ ordered choices. The sites and centers are all distinct. Their endpoint mask has $m$ bits on either side, so **any** length-$m$ word reaching it must be a matching of exactly those vertices. The induced matching is unique. The $m!$ orders commute and have the same Pauli coefficient, including the supplied signs. Squaring coefficients in $\tau (H^m)^*H^m$ gives
$$
 S_{2m}\ge \frac{(N/2)^m}{m!}\left(\frac{m!}{N^m}\right)^2
 =\frac{m!}{(2N)^m},\qquad S_q^{2/q}\ge q/(4eN).
$$
For larger $q$ the normalized Schatten mean is nondecreasing. Freeze the degree at the largest even integer below $M/(2r)$, at least $M/(4r)$ eventually. This gives $S_q^{2/q}\ge1/(16er^2)$ and hence the claimed lower estimate since $x/(1+Q)\le1/r^2$.

## Signed upper estimate from pressure

Use the [earlier entropy inequality](../../../../Proof.md) for every state $v$,
$$
 \ln D-S(v)\ge \frac{3}{16e} M (\operatorname{Tr}vT)^2,\qquad D=2^M .
$$
Apply it to uniform eigenstates on each upper or lower spectral tail (the normalized projector). The fraction with $|T|\ge z$ is at most $2e^{-aMz^2}$, $a=3/(16e)$. Integrating $qz^{q-1}$ against this bound gives $\tau T^{2m}\le2m!/(aM)^m$. Hence $S_q^{2/q}\le q/(aMr)$. For $q>M$ use $\|T\|^2\le e$ from the [one-sweep inequality](../../../../../../../../../../../../../../README.md). This is the only step that uses the quantum entropy theorem. It holds independently of optimization.

## Unsigned estimates and the sharp intermediate constant

Let $A$ be the incidence matrix, $C=A/r$, and let $X,Y$ be independent uniform sign lists. By parity testing,
$$
 U_q=\mathbb E Z^q,\qquad Z=X^t CY/M .
$$
A third equal definition is the sum of squared probabilities of all half-word endpoints, by splitting the word in two. For $q\le M$, averaging conditional on the two empirical sign means gives $\mathbb E[Z\mid\bar X,\bar Y]=\bar X\bar Y$. Thus
$$
 U_q\ge (\mathbb E \bar X^q)^2
 \ge \left(\frac{(M)_m (2m-1)!!}{M^{2m}}\right)^2 .
$$
Here $(M)_m$ is the falling factorial. The terms counted have exactly $m$ different variables each occurring twice. Since $(M)_m\ge(M/2)^m$ and $(2m-1)!!\ge m!$, $U_q^{1/q}\ge q/(4eM)$. For $q\ge M$ take the all-positive sign lists of probability $4^{-M}$ to get $U_q^{1/q}\ge1/4$.

For the upper estimate, $\|C\|\le1$ and $\|C\|_F^2=M/r$. Use the Gaussian comparison in the [earlier multiplicity proof](../../../../../../Proof.md). For $0<\beta<1$,
$$
 \mathbb E e^{\beta M Z}
 \le\det(I-\beta^2 C^t C)^{-1/2}
 \le (1-\beta^2)^{-M/(2r)} .
$$
Indeed apply $\cosh u\le e^{u^2/2}$ to the $X$ expectation, write the resulting exponential as a Gaussian linear expectation, apply the same bound to $Y$, then integrate the independent Gaussian coordinates in a singular basis. The last step is the chord inequality for $-\ln(1-\beta^2 x)$ on $[0,1]$. As the odd moments vanish,
$$
 U_q^{1/q}\le \frac{(q!)^{1/q}}{\beta M}
 (1-\beta^2)^{-M/(2rq)} .
$$
Set $z=qr/M$, $\beta^2=z/(1+z)$. The final factor is at most $\sqrt e$. Squaring gives $U_q^{2/q}\le e(q/N)(1+z)$ for $q\le M$. Otherwise $U_q\le1$ suffices. This proves the threshold. The [Lean proof](Probe.lean) verifies the passage from the four finite inequalities to the asymptotic iff, using $Q=\min(qr/M,r)$. The counting and spectral inputs are written proofs.

There is a sharp equivalent in the entire intermediate window:
$$
 \boxed{ M/r\ll q\ll M\quad\Longrightarrow\quad
 U_q^{1/q}\sim q/(eM). }
$$
Here both inequalities denote ratios tending to zero in the indicated direction. The upper bound uses Stirling, $\beta\to1$ and $\ln(1+z)/z\to0$. On the lower side $\ln((M)_m/M^m)=O(m^2/M)=o(m)$ and $(2m-1)!!=(2m)!/(2^m m!)$. The argument for $U_q$ applies to every regular bipartite incidence matrix of degree $r$ with these side sizes.

## A physical obstruction for every state

For the absolute word means of [the product theorem](Proof.md),
$$
 \boxed{\min_s F_q(s)=U_q.}
$$
Every returning word has modulus one on every state. The maximally mixed state annihilates every other Pauli. This is also the minimum possible mean absolute contribution before alignment.

Suppose $q\sim cM/\sqrt r$ with $c>0$. Then
$$
 \frac{(\min_s F_q(s))^{1/q}}{b}=\frac{c}{e B_r}(1+o(1)),
 \qquad B_r=\sqrt r\,b .
$$
For any fixed $c>e\limsup B_r$ (in particular $c>4.482$ using the parent bound), **every** state, including the maximizing balanced power, exceeds the product scale exponentially at those lengths. Indeed its mean absolute discrepancy from any mixture of physical single-letter products is at least $U_q-b^q$. For $q\gg M/\sqrt r$ the rooted ratio diverges, using the lower bounds above even for $q\ge M$. The Haar example in §5 of the product proof is a weaker independent check. For $c<e\liminf B_r$ the maximally mixed state falls below the product scale. This latter assertion concerns the minimum and gives no upper bound on the maximum.

The sign cost is localized. On the identity endpoint alone the probabilities of positive and negative returns are $(U_q+S_q)/2$ and $(U_q-S_q)/2$. Their ratio approaches one for $q\gg M/r$. Positive and negative paths can therefore swamp the product scale even when all the resulting off-identity coefficients are ignored. The theorem says nothing about the sharp value of $B_r$ by itself.
