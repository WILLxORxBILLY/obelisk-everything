# When the signed operator must also return

[Report 30](README.md) · [Certificate](period.py) · [Actors and phases](period.json) · [Output](period.log) · [Earlier operator](../carrier/README.md)

## 1. Three recurrence requirements

The [installed advancement](Rig.md) has period 512. The site quotient under a particular group of advances has its own [reuse test](Reuse.md). A third question concerns finite order of the December signed operator $Q=JT$, $J=2P-I$. Keep all names under the original count and allow a deterministic refinement. On each mixed leaf let $e$ be its normalized indicator and $f=(T-m)e/\sqrt{1-m^2}$. The two-dimensional span is invariant by $T^2=I$, and $Pe=e,Pf=0$. In this basis
$$
 Q=\begin{pmatrix}m&\sqrt{1-m^2}\\-\sqrt{1-m^2}&m\end{pmatrix}.
$$
Pure leaves contribute just their signed eigenvalue. The orthogonal complement of these lines and planes has $P=0$ and $Q=-T$. Thus $Q$ has finite order exactly when every $m$ is a cosine of a rational multiple of $\pi$. The quarter-turn case is precisely zero prediction on the leaf, or unit defect.

For a rational leaf, $2m$ must then be an integer. Indeed $z^n+z^{-n}$ is a monic integer polynomial of degree $n\ge1$ in $z+z^{-1}$ by the two-step recurrence, and equals 2 at an $n$th root of unity. Hence the only possible biases are $-1,-1/2,0,1/2,1$, of respective orders $2,3,4,6,1$. The $55/64$ peak fails this test on every active leaf. So does the weighted peak, since $(2m)^2=448/151$ would have to be a rational algebraic integer. This last assertion applies to the two-setting mixture as well.

A binary signed permutation with finite hidden states cannot compress losslessly onto an invariant copy of either peak operator. A real orthogonal map with these angles exists on its stated carrier. Periodicity of the actual packet or correct recall of its labels does not require the rotation to be a physical permutation. Conversely, finite order by itself does not implement that rotation. This section constrains the mathematical $Q$ constructed from an acquired receipt, with no additional instruction to apply it.

## 2. Exact equilibrium under finite signed order

Write $M=150528,\ t_0=36/49$, and $f(x)=g(\sqrt x)$. Pure leaves contribute no residual variance. Let $4j$ active rows lie in leaves of magnitude $1/2$ and $b$ rows in balanced leaves. The integer $j$ exists by the $3:1$ ratio, and positive $b$ is at least two. Set $\lambda=4g(1/2)/3>1$. Then
$$
 U=(3j+b)/M,\quad S+C=F(U)-(\lambda-1)b/M,\qquad
 F(u)=f(t_0+u)+\lambda u.
$$
The unique maximizing counts are **$j=108,\ b=0$**. Thus exactly 432 active rows have magnitude $1/2$ and 3,664 are pure. All such feasible assignments attain
$$
 U=\frac{27}{12544},\quad r^2=\frac{9243}{12544},\quad
 S+C=g\left(\sqrt{9243/12544}\right)+\frac{432}{150528}g(1/2).
$$

The sum is approximately 0.371234919677 bits. At $u_*=324/M$, the two neighbors $F(u_*\pm3/M)$ both lose by more than $10^{-11}$ natural units. Strict concavity handles every other $j$ at $b=0$. A single tangent excludes every $b>0$ since
$$
 |F'(u_*)|\cdot4/147 < 2(\lambda-1)/M .
$$
The [rational replay](period.py) bounds $(\ln2)(1-f(x))$ by summing $x^i/[2i(2i-1)]$ through 120 and adding at most $x^{121}/(1-x)$ for the tail. The derivative tail is at most $x^{120}/(1-x)$. It bounds $\ln2$ using $2\operatorname{atanh}(1/3)$ through degree 99 and tail at most $3/3^{101}$. No floating-point decision determines the winner.

**If $Q^{512}=I$ is demanded**, the half-bias leaves are forbidden. Now $S+C=f(t_0+U)+U$, strictly decreasing since $-f'(t_0)>1$ by the same bounds. The only maximizers recover the entire sign. More generally, for any prescribed even exponent divisible by three the preceding $j=108$ maximum is attained. Without three the complete sign wins. Odd exponents are impossible because of the negative flats. The finite optimum has order six, hence the least common period with the phase advance is 1,536 for a parallel pair. No commutation or physical combined tick is presumed.

## 3. Two actual contacts attain the minimum alphabet

At each address both signs occur. With just two labels, any recurrent optimum there would need either two pure cells, two opposite half-bias cells using $j=128$, or a half-bias and an opposite pure cell requiring size $1024/3$. The last two are impossible at the global optimum. Hence at least 17 active labels are necessary across eight names.

Use addresses one through seven to report the sign directly. At zero issue two [filtered contacts](Rig.md), restoring the address between them. Order opposite pairs $(i,i+256)$ by their first index. Mark the first 40 double negatives as a pure class by an indicator $H$. Let $G$ be the original minus bit toggled on the first 32 split pairs, the first double positive and the next 21 double negatives after the pure class. These corrections depend only on the low eight phase bits. Both $G,H$ are single installed comparisons, with ranks 259 and 255. Their full two-bit outputs have three values because $H=1$ implies $G=1$.

Use integer label $G+H$. The three plus and minus count pairs are $(222,74),(34,102),(0,80)$. They realize the maximum and the lower bound of 17. Two binary readings are necessary at the exceptional name. The selected address is already public. Each reading takes four contact turns, one filter turn and three sums after setup, with four more turns for successful restoration. The later two-site service can reuse the captured displacements. This is an attained schedule at a specified cut, with no mandatory policy. Each pair of counts still has the same proportion when refined by its destination after a half-turn. Thus the finite-order maximum itself admits half-turn reuse. All active starts, both measurements at zero, endpoint filters, omitted pulses and undo are checked on the installed points.

## 4. One more retained state for linear evidence

Among first receipts attaining the minimum 17 labels, the least number of active labels on half-turn closure preserving this new maximum is **32 with unrestricted partitions and 33 with fully retained linear first comparisons**. Seven pure addresses require four classes each on closure, because all pairs of sign values occur. At the exceptional address exactly two mixed cells are necessary. One mixed cell cannot hold 432 rows since 324 of one sign would be needed. The remaining 80 pure rows and sign balance force the three displayed counts up to polarity and label. Call the cells $A,B,C$ in that order.

The sizes are distinct. An invariant three-cell partition would have to fix each cell. But a union of opposite pairs has signed excess at most 128, using all 64 double positives. Cell $A$ has excess 148. To close with four labels only $A$ can split, since it cannot be fixed. One piece must exchange with the whole of $B$ or $C$. Otherwise the union $A$ would be fixed. If the original three labels are fully retained linear codes, some bit separates the exchanged labels. Its difference across 256 has weight 136 or 80 on the first half. This is impossible. Its rank is at most nine and its trace is a function modulo eight plus an optional fourth bit, giving weight divisible by 32. The constructed linear receipt closes with five classes, of respective plus and minus counts
$$
 (126,42),\ (96,32),\ (32,96),\ (2,6),\ (0,80).
$$

For four classes, use 60 split and 20 double negative pairs for an exchange between $A$ and $C$, giving the negative member to $C$ on the splits. In fixed $A$ use 54 double positive pairs and 54 splits. Fixed $B$ gets ten double positives, 44 double negatives and 14 splits. Every part preserves its parent prediction. The [nonlinear witness](period.json) lists the assignment. Given private raw phase flags it is a Boolean function, implementable by sums of disjoint products. This version requires that access or equivalent computation. Its smaller number of labels does not imply a cheaper selector.
