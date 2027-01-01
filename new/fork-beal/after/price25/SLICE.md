# 25.3 · The first lost product on unequal axes

[Report](REPORT.md) · [The signed test](../bank24/FOUR.md) · [Rigidity](derivative/EQUALITY.md) · [Earlier equal-axis argument](PAIR.md) · [Constructive upper bound](CODES.md)

**Theorem.** Let the largest column class have k sites and any other have $\ell\ge3$. On the actual bank, **$S\ge L+k$**. The sizes can be very different. At rank two the terminal evaluates to one on every column. Its affine level set has just two possible columns, and both occur by rank. The exact price is therefore
$$
S=(13k+2)(13\ell+2)-1-4(k+\ell)+k+\lceil\ell/2\rceil-2
\quad(k\ge\ell,\ 1\le\ell\le4).
$$
For $\ell=1,2$ use the original $k-1$ lower surcharge. [The diagonal code](CODES.md) attains the stated values. For arbitrary rank this also closes the case of two triples together with any number of pairs and singletons, using the original upper bound. We retain the independent proof for equal triples.

## 1. An adversarial free restriction costs at most one power

Work on a single class of h sites. Let $Q=\sum q_i$ over the binary field and let v be any linear combination of the given local V readings, zero at the common origin. Give unit, XOR and these local readings away. Even on the restriction $v=0$, every program for Q costs **at least $h-1$ products**, allowing a final free correction. The bound is sharp. Take v equal to the first factor a of $q_1=a_1d_1+\text{free}$, so that only $h-1$ other diagonals remain.

Write T for the integer sum of signs on the product of h copies of $(0,0,0,5,13,12,14,10)$. The zero-slice test of a bit f is
$$T_0(f)=(T(f)+T(f+v))/2.$$
It is divisible by $2^{2h-1}$ on every free affine f. We show that some free z has $T_0(Q+z)$ divisible by exactly $2^h$. Each $T(Q+z)$ is $2^h$ times an odd number. We need two such odd parts, at z and z+v, equal modulo four.

If v is zero on the test, use z zero. Otherwise select one site where the local pattern of v is nonzero. There are five nonzero test cells there, and the pattern has even weight, hence has an inside and an outside position. Take the local free shift u supported on one of each. Every even pattern occurs, already from the four raw coordinates. For a local corrected q write its odd part as $4-\mathrm{wt}(q)$, with multiplicities. For shifts $0,v_i,u,v_i+u$ the four odd parts sum to 2 modulo four. Indeed on the union of the shift supports each bit appears twice, and this union has odd size. Outside the union each bit appears zero or four times.

The other sites supply unchanged odd multipliers within each pair of shifts differing by u. Each pair sum is even, so multiplying it by an odd number leaves it unchanged modulo four. Thus the four **global** odd parts sum to 2 modulo four. If the two pairs differing by v both disagreed modulo four, each such pair would sum to zero modulo four. This proves the claim for z zero or u. The backwards signed expansion loses at most one power per product, giving $2h-1-h=h-1$ as claimed. The artificial multiplicities are integer test coefficients.

## 2. Locate the redundant gate wherever it occurs

Suppose $S\le L+k-1$. Use the union of the k-site A axis and the $\ell$-site B axis, with all unused sites fixed at zero. The [projection and compression argument](PAIR.md) gives at most $k+1$ independent gates modulo free local readings on this union. Its required span includes $(Q_A,0)$ and $(0,Q_B)$, since the two columns are independent and the two sums vanish at the common zero. The projection to A needs k gates, and its kernel contains $(0,Q_B)$. Thus exactly $k+1$ gates survive, with rank k on A and a one-dimensional kernel.

Normalize gate operands to vanish at zero. Scan in time order on A. Exactly one gate g is dependent on its predecessors modulo free functions. Write G for the k others, including any after g. Substitute the earlier combination for g on A. This gives a k-product program computing $Q_A$ modulo free functions. By [all-size rigidity](derivative/EQUALITY.md), G on A uses free operands and its sum is $Q_A$ modulo free functions. In particular the G gates **before g** have free operands on both axes, since their earlier output projections are independent on A and coefficients on gates are common. We never need the later G gates to have free operands on B.

Using masks supported only on the earlier G gates, write
$$g=(u+\alpha G)(v+\beta G),\qquad
g+\delta G=(0,Q_B)\pmod{\text{free}}.$$
The second identity holds because the left side is the sole relation on A, nonzero on the union. Free operand parts u and v vanish at zero. The masks $\alpha,\beta$ are dependent by the signed expansion in [25.1](PAIR.md), using only A. Explicitly, $2T(Q_A+g)$ vanishes modulo $2^{k+1}$ because g lies in the k-gate span there. If the masks were independent, exactly one of the four terms in the expansion would survive modulo $2^{k+1}$. The other three would omit at least one free-operand gate of G.

Swap or XOR operands to leave the second mask zero. XORing one operand into the other changes the product by the first operand, so absorb its gate mask into $\delta$ and its free part into the correction. We now have
$$ (u+\alpha G)v+\delta G=(0,Q_B)\pmod{\text{free}}.$$

## 3. Use the same free test on both sides

On A where $v=0$, $\delta G$ is free. Consequently $Q_A$ can be computed there with $k-|\delta|$ products, by retaining just the complementary gates of the substituted free-operand program. Section 1 forces $|\delta|\le1$. On B where $v=0$, $Q_B$ equals $\delta G$ up to a free term. All selected gates precede g, so $|\delta|\ge\ell-1\ge2$ by the same lemma. This is impossible. Neither side needs a nonempty one-slice.

This uses the point of failure of **any** shared program at saturation. There is no demand that it implement the displayed diagonal code. With two or more redundant gates on A the projection need no longer be an optimal local program. Applying this argument to successive redundant gates without new invariants would be unjustified. The [general exact criterion](EXACT.md) handles arbitrary multiplicities by a different method.
