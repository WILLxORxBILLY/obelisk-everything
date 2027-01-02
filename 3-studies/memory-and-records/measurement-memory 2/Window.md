# The Observation Window Theorem

**A full history determines every initial direction exactly if and only if the gain is greater than one and at most $P-1$.** Here $P=\operatorname{lcm}(Q,2)$ for $Q\ge2$ bins on each of four wires. Above this interval there is first a region of twofold ambiguity, then a region in which a single infinite history can have continuum many starts.

The statement concerns the entire real projective line and a specified operation on the state after each reading. The initial direction means the state at the first reading. All later readings are retained. The question is whether two different starting directions can produce identical readings forever.

## Read, retain and advance

Write a direction as $y=u/\pi$ modulo 1 and choose its representative in $[0,1)$. Put $J y=y+1/2$ modulo 1. An observation returns

$$
R(y)=\big(q(y),q(Jy),q(-y),q(J(-y))\big),\qquad q(z)=\lfloor Q\{z\}\rfloor ,
$$

where braces denote fractional part. Decompose

$$
P y=i+t,\qquad 0\le i<P,\quad i\in\mathbb Z,\quad 0\le t<1,\qquad x=t-1/2.
$$

The observation specifies $i$ and whether $t=0$. Every interior point of the same cell has the same observation. To see this, the cuts of $q(y)$ and $q(Jy)$ together form the grid $k/P$. For even $Q$, the first bin already gives $i$. For odd $Q$, $P=2Q$ and $q(y)$ gives $\lfloor i/2\rfloor$. The difference $q(Jy)-q(y)$ modulo $Q$ is $(Q-1)/2$ for even $i$ and $(Q+1)/2$ for odd $i$. These two values distinguish the two halves, including their left endpoints. Finally,

$$
q(z)+q(-z)\equiv
\begin{cases}
0&Qz\in\mathbb Z,\\
-1&Qz\notin\mathbb Z
\end{cases}
\pmod Q .
$$

Apply this to $z=y$ and $z=Jy$, since $-Jy=J(-y)$ modulo 1. At least one test reports a cut exactly when $t=0$. In that case the reading identifies the exact direction $i/P$. Otherwise neither reflected wire adds a cut.

After recording $R(y)$ replace $t$ by $1/2+\lambda(t-1/2)$, with $0\le\lambda\le1$. This uses the cell to the right at a boundary, including $y=0$. Then advance by a fixed positive even number $d$ of simultaneous partner rounds. One round multiplies the direction by $-3$, so the advance multiplies it by $A=3^d$. Write $g=A\lambda$ for the gain and $C=(A-1)/2$ for the integer shift. The new first wire is $\{A(i+1/2+\lambda x)/P\}$. Equivalently,

$$
k=\lfloor 1/2+g x\rfloor,\qquad
i'=(A i+C+k)\bmod P,\qquad x'=g x-k .
$$

The integer $k$ is the branch taken in that transition. Consecutive readings determine $k$ modulo $P$ from the cell indices. A new boundary occurs exactly when $1/2+g x$ is an integer, in which case $x'=-1/2$. The gain can only take values in $[0,A]$. All intervals below are understood within that allowed range.

## Multiplicity of an infinite history

For a constant gain, the **maximum** number of initial directions giving one infinite sequence of readings is

| Gain | Largest set of starts with the same infinite history |
|---|---:|
| $0\le g\le1$ | Cardinality of the continuum |
| $1<g\le P-1$ | 1 |
| $P-1<g\le P$ | 2 |
| $g>P$ | Cardinality of the continuum |

For $Q=2$ the interval $1<g\le P-1$ is empty. The maxima describe worst cases. The twofold region includes the endpoint $g=P$.

### A boundary hit determines the past when $0<g\le P$

This also holds with varying positive gains bounded by $P$. If a reading is a boundary, it fixes that exact state. Work back one step using the preceding reading. If that reading was a boundary it already fixes the preceding state. Otherwise two possible preceding states have the same $i$ and residuals $x,\tilde x$ strictly between $-1/2$ and $1/2$. Equality of the next exact state forces $g(x-\tilde x)\in P\mathbb Z$ by the update formula. Its absolute value is strictly below $P$ even when $g=P$. Positivity forces $x=\tilde x$. Induction proves that any history containing a boundary is a singleton in this gain range.

### Small gains and the region of exact recovery

For $0\le g\le1$, every interior residual remains interior and $k=0$ forever. The entire open cell produces the same history.

For $1<g\le P-1$, consider histories without a boundary. Write $P=2H$. Since $|x|<1/2$,

$$
1-H < 1/2+g x < H.
$$

The possible integers $k$ lie between $1-H$ and $H-1$, all different modulo $P$. Hence identical histories require identical branch integers. The residual difference is multiplied by $g$ at each step. Its absolute value must remain below one, so it was zero. The first cell was already common, proving uniqueness.

### Two possible starts, with both attained

Assume $P-1<g\le P$, so $g>1$. Once again restrict to histories without a boundary. The possible integers are now $-H,\ldots,H$. Only $-H$ and $H$ agree modulo $P$. If all starts giving a particular history use the same integer at every step, expansion gives uniqueness as before.

Otherwise take the first step at which two different integers occur among starts giving this history. They must be $-H$ and $H$. The two groups have strictly opposite residual signs immediately afterward. Indeed $k=H$ gives $x'=g x-H<0$, and $k=-H$ gives $x'=g x+H>0$.

At every subsequent step, a positive residual can produce only a nonnegative integer, and a negative residual only a nonpositive integer. Since both groups must produce the same residue modulo $P$, either both use zero or the positive group uses $H$ and the negative group uses $-H$. In the first case the signs persist. In the second they reverse. Neither can become zero. Thus each group follows a single entire sequence of exact integers. Expansion by $g>1$ leaves room for at most one initial residual per group.

To attain two, choose the same cell with residuals

$$
x_+=\frac{H}{g+1},\qquad x_-=-\frac{H}{g+1}.
$$

They are strictly interior precisely when $g>P-1$. The relation $g x_+=H+x_-$ gives branch $H$ and new residual $x_-$. The opposite start takes branch $-H$ and returns to $x_+$. The cell indices stay identical because these branches agree modulo $P$. The residuals exchange places at every step. Their circular separation in normalized directions stays $1/(g+1)$.

At the lower endpoint $g=P-1$ these proposed residuals would be endpoints, which cannot be two interior states of one cell. At $g=P$ the example remains strictly interior. The exact states in this example never merge.

### Continuum many starts above $P$

Take $g>P$ and choose a positive integer $M$ large enough that

$$
\frac{H}{g(1-g^{-M})}<\frac12.
$$

For every infinite sequence of independent sign choices, assign $k_j=H$ or $-H$ at all nonnegative multiples of $M$, and zero at other steps. Define

$$
x_n=\sum_{j=n}^{\infty}\frac{k_j}{g^{j-n+1}}.
$$

The geometric bound above gives $|x_n|<1/2$ for every $n$. Since $g x_n=k_n+x_{n+1}$, the floor rule gives exactly the assigned integers. Their residues modulo $P$ are independent of the signs. Starting in one common cell, every such sequence therefore produces the same infinite observation history without any boundary. Distinct sequences must give distinct starts because the forward rule is deterministic. This yields continuum many starts, the maximum cardinality of the full state space.

There is also a distinction between identical histories and identical next states. Above $P$, the two interior residuals $\pm H/g$ give the same next cell and both produce residual zero. At or below $P$ such a merger from two distinct states with the same current observation is impossible when $g>0$, by the backward argument.

### How frequently twofold ambiguity occurs

For $P\ge4$ and $P-1<g\le P$, the set of starts belonging to a two-start history has length zero. After a first differing branch there are at most two choices per subsequent step for each sign group, zero or the extreme integer dictated by that sign. Over $m$ further steps each exact branch sequence confines the residual to an interval of length at most $g^{-m}$ by expansion. The total length is bounded by $(2/g)^m$ for each group and tends to zero. Taking the union over the countably many finite prefixes and first differing steps preserves zero length.

For $P=2$ and $1<g\le2$ the behavior differs. Every noncentral interior residual whose orbit avoids boundaries has a partner given by its negative in the same cell. Away from the boundary ties the two branch integers are negatives, always equal modulo two. The residuals remain negatives and cannot reach zero from nonzero interior residuals since $|gx|<1$. The excluded boundary preimages and cell centers form a countable set, as there are finitely many affine branches of nonzero slope per step. Thus almost every start in this case belongs to a pair.

# The Cumulative Gain Theorem

Now let the retention fractions $\lambda_0,\lambda_1,\ldots$ be a known schedule fixed in advance, with $0<g_j=A\lambda_j\le P-1$ for every $j$. The first reading is numbered zero. Put

$$
G_0=1,\qquad G_k=\prod_{j=0}^{k-1}g_j,\qquad B_n=\max_{0\le k\le n}G_k.
$$

Use circular distance in units of one projective turn, $\operatorname{dist}(y,z)=\min_{m\in\mathbb Z}|y-z-m|$. Among nonempty sets of starts with the same readings **from 0 through $n$**, the largest diameter is

$$
\boxed{\frac{1}{P B_n}.}
$$

A diameter is a supremum, so the endpoints need not be attained. Multiply by $\pi$ for distances in radians. For constant $1<g\le P-1$, this is $1/(P g^n)$ after $n+1$ readings.

**Upper bound.** A history containing a boundary has one start by backward uniqueness. Otherwise, the branch range $1-P/2,\ldots,P/2-1$ forces the same branch integers for any two starts in the history. Their residual difference after $k$ transitions is $G_k$ times its original value and stays strictly below one in absolute value. At the index attaining $B_n$ this bounds the initial difference by $1/B_n$. Dividing by $P$ gives the claim because both starts are in one cell of width at most half a turn.

**Sharpness.** In a fixed initial cell take all residuals with $|x_0|<1/(2B_n)$. Then $x_k=G_k x_0$ is strictly inside $(-1/2,1/2)$ through index $n$ and each transition takes branch zero. The observed cells and interior statuses agree throughout. This open interval has the required diameter.

**Infinite history.** The schedule identifies every start if and only if the prefix products $G_k$ are unbounded above. If they are unbounded, the diameter bound tends to zero. If $B=\sup_{k\ge0}G_k<\infty$, the central open interval $|x_0|<1/(2B)$ gives identical readings forever. In that case the largest infinite-history diameter is exactly $1/(PB)$ by the same two arguments. This criterion allows products that repeatedly shrink after growing. Once a reading has been retained, a later contraction cannot enlarge the set of starts compatible with the complete history.

These results use the exact update and floor rule above. They concern an ideal history of all observations. Restricting the available observations, imposing finite precision on the state itself, or allowing errors in the recorded bins changes the reconstruction problem.
