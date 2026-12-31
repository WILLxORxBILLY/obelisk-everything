# Which uncertainty can actually recur?

[Calculations](cycle.py) · [Certificate](cycle.json) · [Original return](../capture/Period.md) · [Installed bank](../capture/Rig.md)

## 1. Three requirements

Use one active address with $N=2^k$ equiprobable phases, $k\ge2$. A classical receipt $Y$ reports **one phase** $\hat i(Y)$. It can hold extra data. Answer every future question on that phase with error at most $e\le1/2$ for each actual input and each fixed question. No further source access. Let $F$ be the squared return of the original uniform matched row with all apparatus kept.

Ask for **all linear comparisons on the orbit**. For each such sign $T$ separately require $(2P_Y-I)T$ to have order dividing $N$ on the occurrence space of phase and receipt. $P_Y$ averages at the full release. This does not require finite order of arbitrary products or that a physical word implements the rotation. The mixed block at signed posterior mean $m$ has eigenvalues $m\pm i\sqrt{1-m^2}$ in the basis of normalized record indicator and residual after sign multiplication. Pure and leftover signs have order dividing two. For rational posteriors the criterion is exactly $m\in\{-1,0,1\}$. Indeed $2m$ must be a rational algebraic integer, and half-means require a factor three in the order.

## 2. A general circuit theorem

For an exact-period linear orbit of binary rank $r+1$, $N/2\le r<N$, put
$$
 t=\begin{cases}
 N/2^{\lfloor\log_2(N-r-1)\rfloor}, & r<N-1,\\
 \infty,&r=N-1,
 \end{cases}\qquad b=\begin{cases}4,&t=4,\\2,&t>4.\end{cases}
$$
A circuit is a minimal dependent set of columns including the constant coordinate. Use $(t-1)/(t-2)=1$ at infinity. Under the rational recurrence and accuracy requirements the **sharp maximum matched return** is
$$
 \boxed{F_{\rm per}=\frac{1+b\min\{1-1/b,\ e(t-1)/(t-2)\}}{N}.}
$$
It applies to coherent production of a classical receipt. Private classical randomization with a retained coin also attains it. Availability of the coins or amplitudes is additional.

**Coordinates.** For advance $U$, $(I+U)^N=0$ on the cyclic span and $(I+U)^{N/2}x_0\ne0$. The chain to exponent $r$ is independent by applying powers to the leading term of a relation. At phase $i$ coefficient $j$ is $\binom ij\bmod2$, the product of the bits of $i$ selected by $j$, by expanding $(1+z)^i$. The linear readers therefore give the XOR span of the monomials of indices $0,\ldots,r$. Full access is assumed as in [Report 30](../capture/Rig.md).

**Shortest circuit and a dual certificate.** For a prefix of $m$ monomials on $n=2^a$ points including the constant, the shortest circuit has size $t=n/2^{\lfloor\log_2(n-m)\rfloor}$ when $m<n$. There is a partition into such circuits. For each $i$ there is a distribution on tests taking value 1 at $i$ with probability of value 1 at each other point at most $1/(t-1)$. This proves minimality too since any dependence through $i$ forces at least one additional 1. For $m=n$ use the singleton test. For $m\le n/2$ take the vertical pairs differing only in the high bit and use the constant test.

For $n/2<m<n$ the tests are $f(u)+z g(u)$ with arbitrary $f$ on the lower half and $g$ in the shorter prefix of size $m-n/2$, $z$ the high bit. Double each smaller circuit vertically. This gives a dependence of size $2t'$ since the $f$ terms cancel and the $g$ terms sum to zero. With probability $a=1/(2t'-1)$ test just the vertical pair of $i$. Otherwise draw the smaller isolating test for its lower point as $g$. Select the side containing $i$ on its pair, choose either side fairly on every other split pair, and set both values zero on unsplit pairs. This is possible by free $f$. The chance of another 1 is at most $\max(a,(1-a)/(2(t'-1)))=a$. This proves the induction. Averaging individual error tests at a fixed actual input gives
$$
          \Pr(\hat i\ne i\mid i)\le e(t-1)/(t-2).
$$
The distribution is a dual certificate. The experiment need not draw a random question.

## 3. Why four changes the answer

At each receipt all binary linear characters have means zero or unit magnitude. Those constant on the support are precisely the ones constant on its affine hull. All others have mean zero. By finite Fourier inversion the posterior is **uniform on that entire affine hull**. Conversely this suffices. The orbit includes every function of the low $k-1$ bits. Three or more occupied low points would allow an unbalanced nonconstant singleton test on those points by choosing a least-mass one. Thus at most two low points and four phases occur. A four-set must be a circuit. If $t>4$ only singles and pairs remain.

For a general channel with posterior $\mu_Y$, [the sector inequality](Law.md) gives
$$
             NF\le E_Y\left(\sum_i\sqrt{\mu_Y(i)}\right)^2.
$$
Here the right side is mean support size $Es$. Any estimate has conditional error at least $1-1/s$. Since $s-1\le b(1-1/s)$ the claimed upper bound follows.

If $t=4$, with probability $\lambda=2e$ reveal only the block in a shortest-circuit partition, otherwise reveal the phase. On a block choose an independent uniform representative. Keep the mode and block. Each test is constant or balanced there. For other finite $t$, use a uniform perfect matching inside each shortest circuit and reveal the matched pair with probability $\lambda=\min(1,2e(t-1)/(t-2))$, otherwise reveal the phase. A uniform choice among the $t-1$ XOR matchings in a local indexing suffices. Pick a fair endpoint. The test has even parity on the circuit, so differs at at most $t-2$ possible partners. For full rank use fixed pairs and $\lambda=2e$. Each random choice can be retained. The clean basis copy under a fixed seed has matched return $s/N$ for uniform block size $s$. This proves simultaneous attainment.

Under **Boolean closure**, singleton tests enforce support at most two and error at most $e$ for the estimate. The pair construction gives $(1+2e)/N$. For just the $k$ phase bits and their parities the whole cube is an allowed affine hull. Averaging all nonzero parities gives phase error at most $2(1-1/N)e$. Mixing a complete report with a fully blank one in proportions $1-2e,2e$ gives $[1+2e(N-1)]/N$ by the same argument with $b=N$.

## 4. The 512-phase test

For the 265-dimensional installation $r=264,t=4$. The four-sets are exactly
$$
       \{a,a+256,b,b+256\},\quad 0\le a<b<256,\quad a\equiv b\pmod {16}.
$$
Both low points must agree on every high-bit multiplier from index 0 to 8, equivalent to matching their four lowest bits. There are 1,920 such sets. Pair $a$ with $a+128\bmod256$ to obtain 128 blocks. These are cosets modulo 128, so the receipt advances by a permutation of its own labels. A representative can also advance by one modulo 512, preserving its conditional uniform law. This serves each fixed future lag with the same guarantee. A challenge selected after seeing the private error is a stronger contract.

At $e=1/5$ the sharp values are $11/2560$ on the installed bank and $7/2560$ under Boolean closure. The 511-dimensional installation has $t=512$, hence only pairs survive. With uniform matching the unordered pair and guessed endpoint alone suffice. Increment both entries. The rank here is binary. All 129 signed preparations separately have real cyclic span 511 by [Report 33](../exchange/Orbit.md).

The minimum number of released records at the 265-dimensional interior optimum, **when the guess is a deterministic function of the record**, is 1,024. Equality forces only singleton and four-set posteriors, no outside guesses and phase error $3e/2$ at every input. For fixed true $i$, mistakes are its vertical mate or one of the two positions over other low points. All low-point flips together cost at most $e$. For high plus a low function one can target the more frequent side separately at each different low point. Thus vertical error is $e/2$ and total other error $e$, with equal mass on both sides at each other point. Every vertical mate must be guessed, requiring 512 distinct four-set records by their guesses. The mass of correct four-set guesses for $i$ equals the mass of vertical errors conditional on its mate as true input, since the same posterior weights them equally. Hence singleton mass is $1-2e>0$ everywhere. The coset construction with the guess stored meets the bound. With a fresh guess on demand the 512 singles and 128 cosets suffice.

## 5. Where rationality enters

Even for real posteriors, order dividing 512 for every linear test forces at most two occupied low points. For a proper nonempty split its mean is a cosine of a multiple of $2\pi/512$ excluding $\pm1$. The normalized field trace over the cyclotomic field is zero by summing the odd conjugates. Thus every such event has probability with normalized trace $1/2$. Three disjoint such events cannot partition the support. Grouping the low points into three parts would do so. Three distinct binary columns with first coordinate one are independent, so three-point support is impossible too. Four points require a circuit. Weights need not be uniform. A pair with probabilities $(1\pm\cos(2\pi/512))/2$ already violates uniformity. The next sections solve this additional case.

## 6. Exact recurrence with unrestricted real masses

There is a stronger result. Let $q$ be the posterior error of guessing a most likely phase. For $b=2,4$ define
$$
 H_b(q)=(\sqrt{1-q}+\sqrt{(b-1)q})^2,\quad
 x_j=(1-1/b)(1-\cos(2\pi j/N)),\quad 0\le j\le N/4.
$$
Let $J_b$ interpolate the points $(x_j,H_b(x_j))$ by straight lines. Put $q_*=\min\{1-1/b,e(t-1)/(t-2)\}$. With arbitrary real posterior masses, the **sharp coherent optimum** is
$$
                   NF_{\rm real}=J_b(q_*) .
$$
This formula holds for pairs at every dyadic size and for four-sets at every dyadic size through 512. The finite upper hull below is exact for four-sets of any dyadic size. For retained classical randomization the optimum remains $1+bq_*$ in these scaled units at every size. Thus the same order constraint has two different resource laws. At every interior node $H_b(q)>1+bq$ by strict concavity.

**Proof.** The trace argument of `5 works for every dyadic order. With at most two points every nonconstant test gives their split and the allowed posterior errors are $x_j$ for $b=2$. For four, label the most probable phase zero and order the others arbitrarily. Every linear test restricts to a constant or a two-versus-two split on a circuit. All three splits occur because the columns have rank three. A pair or singleton can also be padded with zeros for this argument. Write $c_l$ for the mean of the split putting zero and $l$ on the positive side. Then
$$
 a_l=1-c_l,\qquad q=(a_1+a_2+a_3)/4,\qquad
 p_0=1-q,\qquad p_l=q-a_l/2 .
$$
Each $c_l$ belongs to the full cosine grid. Sort $a_1\le a_2\le a_3$. The only constraints are $a_3\le a_1+a_2$ and $a_2+a_3\le2$ by nonnegativity and maximality. Take the upper concave hull of all points $(q,(\sum\sqrt{p_i})^2)$ given this way. This hull is increasing since it ends at the absolute maximum four. It bounds $NF$ at $q_*$ by the posterior inequality and the average error bound of `2, which remains true if the supplied guess is worse than the most likely label.

Conversely take a partition into shortest circuits. On each four-set use a uniformly permuted copy of any such posterior and reveal the permutation, guessing the image of zero. This defines a uniform prior on phases by averaging. Use Bayes' rule for its forward channel and the clean square-root realization. At each input the wrong guesses are uniform on its three rivals, so each split costs $2q/3$. For $t>4$ use `3's matchings on each circuit and symmetrize the two weights on each pair. Under full rank use fixed pairs. The error per test is bounded by $q(t-2)/(t-1)$. Mixing two adjacent hull vertices attains the full upper bound. For classical tapes a fine outcome still has uniform posterior on its support, even if the published posterior is irrational. The fine support lies within the published support. Thus `3's inequality applies to the fine outcome, and the rational-posterior construction already attains it. This argument also covers registered stabilizer branches as in [Access](Access.md).

## 7. Why the exact 512-step hull needs only 129 points

The symmetric triples give $x_j,H_4(x_j)$. Every other feasible triple lies **strictly** below their polygon for $N=4,8,\ldots,512$. This finite lemma uses [integer bounds](angles.py) with [source data](angles.json) and [transcript](angles.log). The following specifies the entire proof by enumeration.

Enclose each cosine in integer units $1/M$, $M=10^{30}$. Reduce by sign and reflection to the first quadrant. There halve the doubled angle using the positive square root of $(1+c)/2$, rounding down at the lower endpoint and rounding down plus one at the upper endpoint. The axes are exact. Denote the resulting bounds for $M a_i$ by $l_i,u_i$. Exhaust every sorted triple apart from three identical indices. Reject only if $l_3>u_1+u_2$ or $l_2+l_3>2M$, using monotonicity. This includes every feasible case, even at the boundary. For $x=\sum l_i$ use
$$
  4Mp_0\le 4M-x,\qquad 4Mp_i\le u_j+u_k-l_i,\quad \{i,j,k\}=\{1,2,3\}.
$$
Take upper integer roots after multiplying each right side by $M$, add and square. Compare this upper bound with the lower chord evaluated at $x$ in units $4Mq,4M^2 H$. For the latter move each node right to its upper abscissa, down to its lower ordinate, then round interpolation down. The monotone chord can only fall. All **109,166** surviving nonsymmetric triples at 512 pass strictly. Smaller dyadic orders pass independently. This proves the claimed hull by strict concavity of $H_4$. No floating comparison or guess about continuum extrema enters the proof.

At $e=1/5$ the nodes are 75 and 76, with $q_*=3/10$. The angle at 75 has exact order 512, the other 128. The same enclosures give
$$
 3.187390744490773 < 512 F_{\rm real} < 3.187390744490774 .
$$
In contrast $512F_{\rm per}=11/5$. A finite irrational apparatus can obey exact signed recurrence even where rational masses pay a strict penalty. Its existence does not supply an issuer of those amplitudes.

## 8. Minimal release at the real optimum

At rank 265, $0<e<1/2$, a minimum release has **512 labels per occupied angle**. Thus it costs 1,024 labels between nodes and 512 at an interior node. Require the estimate to be determined by the release. Indeed strictness in `7 forces adjoining symmetric posteriors only, possibly the singleton node. Each input has error $3e/2$ by `2 and saturation of the increasing curve. As in `4 the vertical error is $e/2$. For a fixed guess $i$, let $w_{ij}$ be 512 times the total probability of records naming it at node $j$. Comparing its correct probability and the vertical error on its mate gives
$$
 \sum_j w_{ij}(1-x_j)=1-3e/2,\qquad
 \sum_j w_{ij} x_j/3=e/2.
$$
Every positive nonsingleton column naming $i$ also contains its vertical mate. These equations force the same interpolation weights at every guess, proving necessity.

For each occupied node use any directed gap of [the covariant construction](Geometry.md), with a separate label per guess. Given the true phase, choose the node by its interpolation weight, then the correct guess with probability $1-x_j$ and each of the three other incident guesses with probability $x_j/3$. Their four-set is a circuit, so each test costs at most $2x_j/3$ there. The posterior on a released block has exactly these weights. Use the clean square-root isometry without extra path evidence. On a singleton omit the three zero probabilities. This meets every fixed-lag guarantee and attains the minimum with a label permutation advancing the release. A physical phase permutation, the signed rotation on conditional rows and the ability to perform this isometry are three distinct requirements.
