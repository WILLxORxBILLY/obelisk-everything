## 27.4 · A contact with an exact coefficient

Use [26.4](../26/EXTRACTION.md) with $\phi=(1+\sqrt5)/2$, $\psi=-1/\phi$, $\gamma=1/\phi^2$. The lower mechanical word $L=Az$ records the increments of $\lfloor n\gamma\rfloor$ using B for one. Write $F_i$ for the $i$th substitution of A under $A\mapsto AB,B\mapsto A$, so $z$ starts with every $F_i$. Here word products have the **first letter outermost**, using the unscaled upper and lower unit shears $U,V$. A matrix acts on the slope of $(1,t)^t$. Write $y=\sigma(z)$. Then
$$
 F(t)=1+3t+t^2,\qquad m=\frac{9-y/F(y)}{16}.
$$
The use of $F$ without an index denotes a polynomial. By [26.16](../26/OBSTRUCTIONS.md) $y$ is transcendental.

For $i\ge2$, write $F_i=P_i e_i$, where $P_i$ is the palindromic prefix from 26.16 and $e_i$ is BA for even $i$, AB for odd $i$. In matrix notation
$$
 P_i=\begin{pmatrix}a&d\\f&a\end{pmatrix},\quad
 X_i=\operatorname{tr}(P_i e_i)=3a+d+f,\quad
 m_i=\frac{9X_i-a}{16X_i}.
$$
The letters $a,d,f$ depend on $i$. Let $t_i$ be the slope of the infinite string left after stripping $P_i$ from $z$. Then $y=(f+a t_i)/(a+d t_i)$. Since $a^2-df=1$,
$$
 16X_i^2(m-m_i)
 =X_i\frac{1+y t_i}{(a+d t_i)F(y)}>0 .
$$
Indeed $a F(y)-y X_i=(a-yd)+y(ay-f)$. Every single contact is strictly below the required number. No reduction of this fraction is needed.

<!-- page -->

## 27.5 · Two transcendental limits and one growth rate

After $P_i$ the word begins with $e_i F_{i-1}$. Hence $t_i-\sigma(e_i z)\to0$ by nested intervals. Also $a/d\to y$ and $X_i/d\to F(y)$. Substitution into the identity of 27.4 yields
$$
 \kappa_i=16X_i^2(m-m_i)\longrightarrow
 \begin{cases}
 (1+2y+2y^2)/F(y)& i\ \text{even},\\
 (2+2y+y^2)/F(y)& i\ \text{odd}.
 \end{cases}
$$
For example, BA sends $y$ to $(1+2y)/(1+y)$. Both limits are transcendental. Their actual values matter at equality of exponential rates.

Let $N_i=|F_i|$. There are constants $\xi>0,\xi'$ such that
$$
 \log X_i=\xi N_i+\xi'\psi^i+O(\exp(-2\xi N_i)).
$$
Here are details of the error. Cayley–Hamilton at determinant one and cyclic trace give $X_{i+1}=X_i X_{i-1}-X_{i-2}$, starting with $2,3,4$. These traces grow exponentially in $N_i$ by the bounded runs of the word, since every three-letter block has column sums at least two. For large $i$, $X_i$ is between $\frac12 X_{i-1}X_{i-2}$ and $X_{i-1}X_{i-2}$. Thus the additive error in the Fibonacci recursion for $\log X_{i+1}$ is $O(X_{i-1}^{-2})$.

For clarity about indexing, solve the perturbed recursion backwards from infinity. If $\eta_j=\log X_j-\log X_{j-1}-\log X_{j-2}$, a decaying particular solution at index $i$ starts with $-\eta_{i+2}$. The remaining terms have coefficients given by backward Fibonacci recursion, bounded by $2^{j-i}$ for $j>i+2$. Their sum is $O(X_i^{-2})$. Subtract it and the first term to obtain a homogeneous solution. Positivity of the leading coefficient follows from exponential growth.

<!-- page -->

## 27.6 · A forbidden interval of heights

Here is a test for rival rational approximants. It does not require knowing their reduced denominators. Suppose on an infinite subsequence there are integers $p_i,q_i$, $q_i>0$, satisfying
$$
 q_i=(h+o(1))e^{B N_i},\qquad
 p_i/q_i-m=(c+o(1))e^{-D N_i}
$$
with $h>0,c\ne0$ real algebraic, $B>0$. Allow finitely many such prefactors by taking subsequences. Fix any integer shift $j$ and put $R=\xi\phi^j$.

**Exclusion theorem.** Such approximants cannot exist if
$$
                  B\le R<D-B,
$$
or if $B=R=D-B$. In particular they never exist when $D/B\ge\phi^2$, since consecutive $R$'s have ratio $\phi$ and $1+\phi=\phi^2$.

Pass to one parity. Write $X=X_{i+j}$, $a$ for the corresponding palindrome entry and $\kappa=\kappa_{i+j}$. By 27.5, $X/e^{R N_i}\to1$. The integer
$$
 I_i=16X p_i-(9X-a)q_i
    =16Xq_i(p_i/q_i-m)+\kappa q_i/X
$$
has two terms with respective exponents $R+B-D$ and $B-R$ per letter. At the lower endpoint the limit is transcendental, including when the first term tends to $16hc$. In the strict interior both terms tend to zero, forcing $I_i=0$ eventually. Exact cancellation requires $D=2R$ and $16c$ equal to the negative of the transcendental limit of $\kappa$. Both possibilities are impossible.

This test also works with any bounded offset of the prefix length absorbed into the algebraic prefactors. The prefactor hypotheses cannot be silently discarded. The target contacts themselves provide the opposing example at $D=2B$.

<!-- page -->

## 27.7 · The remaining endpoint and arbitrary witnesses

At $B<R=D-B$ the first term alone may have an integer limit. We will use the following sufficient regularity. After factoring out the leading exponentials suppose $q_i$ and the signed error are respectively
$$
 h\exp(h'\psi^i)(1+O(e^{-bN_i})),\qquad
 c\exp(c'\psi^i)(1+O(e^{-bN_i}))
$$
for some $b>R-B$. The same form holds for $X$ by 27.5 with exponent $2R$. An integer sequence tending to $16hc$ must eventually equal it. Thus the combined coefficient of $\psi^i$ in the first term must vanish, since $|\psi|^i$ dominates every $e^{-tN_i}$ with $t>0$. But then the remaining first-term error is $o(e^{-(R-B)N_i})$, whereas $\kappa q_i/X$ is positive of exactly this order. Contradiction. This closes the interval under the stated regularity.

**Without any asymptotic hypothesis** there is still an effective one-sided bound for all fractions above $m$:
$$
                     p/q-m\ \gg\ q^{-\phi^2}.
$$
Choose the first $X_i>Kq$ for a sufficiently large fixed $K$. The contact term is below $1/2$ and the integer in 27.6 is positive, so the distance is at least $1/(32X_i q)$. Use $X_i\ll q^\phi$ by 27.5. The same argument with absolute values works below $m$ except for exact contacts.

In particular consider any putative series of 26.4, even with noncommuting matrices. Replace $L$ by $A(F_i)^\infty$. The resulting values are rational by the stable representation in 26.14. The common prefix has length at least $N_i+N_{i+1}-1$ by 26.18. If the coefficient bound is $K\lambda^n$, every such value above $m$ must have reduced denominator $\gg\lambda^{-N_i}$. Below $m$ the only possible exceptions are the exact contacts just identified. This constraint is independent of the arithmetic families below.
<!-- page -->

## 27.8 · Signed rational scalar updates

Evaluate a rational scalar recurrence from the outside in along $z$. Its maps are $x\mapsto b_l+r_l x$ for $l=A,B$. Either multiplier may be negative or expansive. Assume both are nonzero and their geometric average is strictly contracting. Put $\nu_A=1-\gamma,\nu_B=\gamma$ and
$$
 d=-\sum_l \nu_l\log|r_l|>0,\quad
 v_p=\sum_l\nu_l\operatorname{ord}_p(r_l),\quad
 B=\sum_p\max(0,-v_p)\log p .
$$
Thus $B\ge d$, with equality if all $v_p\le0$. This is a finite sum over ordinary prime divisors. A zero multiplier on a recurrent letter gives a rational value directly.

**Scalar obstruction.** No rational affine rescaling of the value can equal $m$ if for any integer $j$
$$
               B\le \xi\phi^j\le\phi^2d-B .
$$
In particular this excludes every pair with $B=d$ and every pair of signed reciprocal integers with $d>0$. This test concerns infinite evaluation, without any positivity or peak constraint.

Write the composed map for $F_i$ as $a_i+u_i x$ and $s_i=a_i/(1-u_i)$ for all large $i$. Balance gives convergence to the infinite value. Indeed the prefix products of length $n$ decay like $e^{-dn}$ up to a constant, and $s_i$ stays bounded. Since $u_{i+1}=u_i u_{i-1}$,
$$
 a_{i+1}(1-u_i)-a_i(1-u_{i+1})
  =-u_i\,[a_i(1-u_{i-1})-a_{i-1}(1-u_i)].
$$
If the initial bracket vanishes then the $s_i$ are eventually identical and rational. Otherwise the product $u_1\cdots u_i=u_{i+2}/u_2$ gives a nonzero rational constant times $(-1)^i u_{i+2}$ on the left.

<!-- page -->

## 27.9 · Pricing the denominator, including cancellation

The difference $s_{i+1}-s_i$ divides the left side of 27.8 by $(1-u_i)(1-u_{i+1})$. Summing differences to infinity changes this leading term by a relative $O(e^{-dN_i})$, since $|u_{i+3}/u_{i+2}|=|u_{i+1}|$. Counts on $F_i$ satisfy the Fibonacci recursion. Thus $|u_{i+2}|=\exp(-\phi^2dN_i+c'\psi^i)$ exactly, for a fixed $c'$. The sign has finitely many possibilities. The error regularity of 27.7 follows with $D=\phi^2d$ and $b=d$.

To clear denominators take
$$
 H_i=\prod_{v_p<0} p^{-\operatorname{ord}_p u_i}.
$$
This is integral for sufficiently large $i$. On each prefix of length $k$ of $F_i$ the order of its multiplier differs from $kv_p$ by a bounded amount by balance. If $v_p<0$ it is at least the order of the full product minus a constant. If $v_p\ge0$ it is bounded below independently of $i$. Hence a fixed positive integer $K$ suffices to make $K H_i a_i$ and $K H_i(1-u_i)$ integral. Enlarge $K$ for any fixed rational affine read. The chosen denominator has the form
$$
        K H_i(1-u_i)=K\exp(BN_i+h'\psi^i)(1+O(e^{-dN_i})).
$$
No assertion of lowest terms is needed. At the upper endpoint $R-B=\phi^2d-2B\le(\phi^2-2)d<d$, so 27.7 applies. This proves 27.8.

For example $r_A=2/3,r_B=1/4$ has $v_2=1-3\gamma<0$ despite the numerator two. For $r_A=r_B=2/101$ the interval contains $\xi\phi^5$. Equal discounts $2/3$ fail the test because $\phi^2d<2B$. The last case remains undecided by this comparison.

<!-- page -->

## 27.10 · Arbitrary local memory in a scalar recurrence

Allow the two affine coefficients to depend on **any fixed finite window** of the Fibonacci history. After fixing a finite prefix and shifting the evaluation point, take the window at time $n$ to start there and look forward $h$ places including the current bit $x_n$. This is a representation of a number. It does not grant advance observations to a controller.

Every rational function on the occurring length-$h$ blocks has the form $c+\sum_{j<h}c_j x_{n+j}$ with rational coefficients. An integer table allows integer coefficients. Indeed the intercept of the irrational rotation is partitioned at $0$ and the $h$ distinct points $\{-j\gamma\}$ for $1\le j\le h$. The length-$j$ prefix counts are constants plus the step indicators at those points. They separate the intercept intervals, and irrational rotation visits them all. This also proves bounded gaps for each occurring block. Initial letters of $L$ are covered by the same floor convention.

Apply the integer statement to the prime orders and the sign exponent of each nonzero local multiplier. Since $x_{n+j}-x_n$ is the difference of consecutive sums of $j$ bits, exponentiating gives
$$
      r_n=r_{x_n}\,t_{n+1}/t_n
$$
for fixed signed rationals $r_A,r_B$ and nonzero rational local factors $t_n$. A recurring zero truncates the computation. Multiplying each tail value by $t_n$ absorbs the ratio, leaving a rational local reward and letter multipliers.

It remains to remove the local dependence of the reward. Simply shifting a bit through a product of unequal weights would leave an extra past-dependent multiplier. Instead we remove one letter at a time by an exact change of potential.

<!-- page -->

## 27.11 · Eliminating a window by a finite graph

At window length $h>1$ the $h+1$ blocks are directed edges between their overlapping $(h-1)$-blocks. A change of potential adds $V(\mathrm{tail})-r_{x_n}V(\mathrm{head})$ to the reward, contributing only the rational initial value on summation. To reduce the window by one it suffices that edges with the same tail receive identical adjusted rewards.

Exactly one tail has two outgoing edges since all $h$ vertices occur and have successors. Its two heads are distinct. Both outgoing letters at the **current** position coincide. Their shared nonzero multiplier therefore lets one choose the difference of the two rational head potentials to cancel the reward difference. All other tails have one outgoing edge. Repeat down to length one. The end term vanishes by geometric contraction. This gives the exact scalar form of 27.8 up to rational affine change, with the same average logarithmic rates computed on the original windows. To replace $L$ or a fixed shift by $z$, remove or restore finitely many invertible affine letters.

**Conclusion.** No amount of fixed suffix storage rescues this scalar family in the excluded band. The proof permits negative multipliers, exact cancellation across different letters and arbitrarily many rational table entries. It does not treat an arbitrary finite-state transducer as a bounded window. A parity flag, for example, may remember a letter outside every such window.

The rate $\xi$ can be read directly from [24.12–14](../24/SWITCHING.md). The extremal squares imply $X_i$ divided by the inverse normalization converges to one, so
$$
             \xi=-(1-\gamma)\log u-\gamma\log b .
$$
Here $u,b$ are the fixed input scales. For the traces, $F_i$ is conjugate by cyclic rotation to the rational mechanical period. One verification uses $F_i$ as a factor of the balanced word $z$ with the convergent counts. Its shorter factors have counts between the floor and ceiling at that rational slope by 24.13. The height argument there gives the rotation.
