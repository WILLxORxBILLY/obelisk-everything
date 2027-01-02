# An obstruction from the sizes of classical records

## The Fiber Size Theorem

For **classical records with classical shared randomness**, every protocol on eight input bits per station with at most thirteen stored bits in total satisfies
$$
\sum_{t\ne0}\beta_t\le \frac{253}{3}.
$$
In particular, a requirement above $253/765$ on each mask forces at least fourteen bits. At any of the caps $j=2,\ldots,6$ in the [Strength Schedule Theorem](Schedule.md), or any looser cap, the minimum reserved classical bill is therefore exactly $14\cdot175927$ throughout
$$
\frac{253}{765}< f\le\frac13.
$$
The construction uses the [six-dimensional perfect part](Spread.md) and the corresponding balanced public schedule. The proof below uses deterministic classical encodings after conditioning on coins. General quantum preparations or measurements need a separate argument.

### A Fourier estimate

For a finite subset $A$ of binary vectors let $a=|A|$, $U_A(t)=|\sum_{x\in A}\chi_t(x)|$ and $L(A)=\mathbb E_t U_A(t)$ with a uniform mask including zero. The following two inequalities hold in every dimension,
$$
L(A)\le\frac{a+8}{6},\qquad L(A)\le\frac a4+\frac56.
$$

To prove the first, write $u=U_A(t)$. We have $\mathbb E u^2=a$ by character cancellation. When $a$ is even, $u$ is even and $(u-2)(u-4)\ge0$. When $a$ is odd, $(u-1)(u-3)\ge0$, giving $L(A)\le(a+3)/4$, sufficient for $a\le7$. For $a\ge9$, character cancellation counts the ordered zero-sum quadruples in $\mathbb E u^4$. The three possible pairings alone give at least $3a^2-2a$, since constant quadruples occur in all three pairings. Consequently
$$
\mathbb E(u-3)^2\ge\frac{\mathbb E(u^2-9)^2}{(a+3)^2}
\ge\frac{3a^2-20a+81}{(a+3)^2}\ge1.
$$
The last difference in numerators is $2(a-4)(a-9)$. This gives the first estimate. The second follows from the first for $a\ge6$, and from the odd estimate for smaller odd $a$. At sizes zero and two the expectations are zero and one. At size four translate to put one point at zero. The other three distinct points either sum to zero, giving the four-point subspace and expectation one, or are independent, giving expectation $3/2$ by averaging three independent signs with the constant one. This proves both estimates.

### A pair of records

Let $B$ have size $b$ and write $F(A,B)=\mathbb E_t U_A(t)U_B(t)$. We need a special bound when $b=2$,
$$
F(A,B)\le(a+4)/3.
$$
If $v$ is the difference of the two points, $U_B$ is twice the indicator of masks annihilating $v$. Thus $F$ is the mean absolute Walsh sum for the projection of $A$ to the quotient by the span of $v$, counted with multiplicities. These multiplicities are at most two. Their squared sum is at most $2a-(a\bmod 2)$, bounding $F^2$ by Cauchy–Schwarz. This suffices except at $a=4,6$, as seen by comparing with $(a+4)^2/9$. At those two sizes a singleton in the projection forces at least two singletons, decreasing the bound to $2a-2$. If all points are paired, the projected sum is twice that for two or three distinct points. Its mean absolute value is respectively two or three. Both satisfy the bound.

### Applying the estimates

Fix all classical randomness, including potential fresh coins for each readout. Each encoder partitions its input into fibers $A$ or $B$ of equal stored value. Count unused symbols by empty fibers. For each question, the local signs are constant on the corresponding fibers. Extracting the desired Fourier coefficient in both inputs and using absolute values yields, after averaging over coins,
$$
1+\sum_{t\ne0}\beta_t
\le \frac1{256}\,\mathbb E_{\rm coins}\sum_{A,B}F(A,B).
$$
Indeed the extraction averages over $256^2$ input pairs, and the mask sum introduces the factor $256$. Include the constant question by giving both readers the constant sign. Conditional calibration need not hold on individual coin outcomes.

Pad to thirteen total bits, hence $8192$ ordered pairs of fibers. For splits with smaller arm at most four, the earlier [capacity bound](previous/Frontier.md) gives $\sum\beta_t\le\sqrt{15\cdot255}<253/3$. For the remaining splits it suffices to bound the mean of $F(A,B)$ over the $8192$ pairs by $8/3$.

- At split $5+8$ the mean fiber sizes are eight and one. The triangle bound $F(A,B)\le bL(A)$ and the first Fourier estimate give mean at most $8/3$ since the two fiber indices are averaged independently.
- At split $6+7$ the mean sizes are four and two. For fixed $B$, the mean over $A$ is at most $11/6$ if $b=1$ by the second Fourier estimate, and at most $8/3$ if $b=2$ by the special pair bound. For $b\ge3$, Cauchy–Schwarz gives mean at most $2\sqrt b\le11/6+5(b-1)/6$, since $(5b+6)^2-144b=25(b-3)^2+66(b-3)+9$ is positive there. The same affine upper bound holds at $b=0,1,2$. Averaging it gives $8/3$.

It follows that $1+\sum\beta_t\le32\cdot8/3$, proving the claim. ∎

### Exact arithmetic checks

The following integer replay checks the projection exceptions, fourth-moment margin, affine envelope and final threshold for the eight-bit case.

~~~
sizes = range(257)
assert [a for a in sizes if 9*(2*a-a%2) > (a+4)**2] == [4, 6]
assert all(9*(2*a-2) <= (a+4)**2 for a in (4, 6))
assert all(3*u <= a+4 for a,u in ((4,2), (6,3)))
assert all(3*a*a-20*a+81 >= (a+3)**2 for a in range(9,257))
assert all(2*(a+8) <= 3*a+10 for a in range(6,257))
assert all((5*b+6)**2 >= 144*b for b in range(3,257))
assert 3**2*15*255 < 253**2
assert 8192*8 == 256*(253+3)
assert 253 < 255 and 765 == 3*255
~~~
## The Paired Difference Theorem

The 127-question cap $\lambda_7=1/127+1/1378$ forces the full classical bill $16R_0$ as soon as the floor is at least $137/500$. In particular, at floor $1/3$ all seven tested caps now have exact classical prices. In order of increasing menu sizes these are
$$
(14,14,14,14,14,16,16)\,R_0.
$$
The claim concerns classical shared randomness and the prescribed caps. No precise switch between caps is asserted.

**A seven-bit arm.** Fix a row and an allowed history. Put $\delta_v=\Pr_{t\sim q}[t(v)=1]$ for nonzero $v$. Choose a minimizing $v$, set $\delta=\delta_v$ and let $\delta'$ be the second smallest value counting ties. Two different nonzero binary vectors are independent, so just 63 nonzero masks annihilate them both. The probability cap gives
$$
\delta+\delta'\ge 1-63\lambda_7.
$$

Fix the coins of the local classical encoder, giving fibers $A$ with sizes $a$ on this arm. Let $p_A$ count the unordered pairs inside $A$ with difference $v$, and $P=\sum_A p_A$. Such pairs are disjoint. For any mask taking value one on $v$, their signs cancel. The absolute Fourier coefficient attainable at this mask is at most $1-2P/256$ even if the decoder is told all coins. Extracting the coefficient from the product and bounding the other arm by one gives $b\le1-2\,\mathbb E P/256$ after averaging coins. Independence of current input, question and writing choices from each other in this Fourier calculation holds conditional on the history. The uniform input is used only to extract the calibrated coefficient.

For a fixed mask let $d_A$ count unordered pairs in $A$ having opposite signs. With $a_+,a_-$ the two sign counts, the local loss on this fiber before normalizing by 256 satisfies
$$
a-\left|a_+-a_-\right|=2\min(a_+,a_-)\ \ge\ 2d_A/a,\qquad d_A=a_+a_- .
$$
Omit empty fibers. Average over the question, separating the pairs of difference $v$ from the rest. For $B=\sum_t q_t\beta_t$ this proves
$$
256(1-B)\ \ge\
\mathbb E\sum_{A\ne\varnothing}\left[
  \delta'(a-1)-(\delta'-\delta)\frac{2p_A}{a}
\right]
\ \ge\ 128\delta'-(\delta'-\delta)\mathbb E P .
$$
Here there are at most 128 nonempty fibers, and $2p_A/a\le p_A$ whenever $p_A>0$. Thus for any enforced floor $b\le1/2$,
$$
1-B\ge\frac{\delta(1-b)+\delta'b}{2}
\ge\frac{b(1-63\lambda_7)}2.
$$

**Bill comparison.** At $b=137/500$ the right side exceeds $1-(R_0-2)/\lfloor16R_0/15\rfloor$. The [Random Exposure Theorem](Ladder.md) excludes a $7+8$ split even at the greatest competitive trial count. Every other smaller split is excluded by the [Two Budgets Theorem](Schedule.md), checked exactly in [Check.py](Check.py). A stronger floor preserves these exclusions. Full storage attains the clean count by uniform questions, as does the balanced schedule. ∎
