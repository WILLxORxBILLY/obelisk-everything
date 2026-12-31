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

Even for real posteriors, order dividing 512 for every linear test forces at most two occupied low points. For a proper nonempty split its mean is a cosine of a multiple of $2\pi/512$ excluding $\pm1$. The normalized field trace over the cyclotomic field is zero by summing the odd conjugates. Thus every such event has probability with normalized trace $1/2$. Three disjoint such events cannot partition the support. Grouping the low points into three parts would do so. Three distinct binary columns with first coordinate one are independent, so three-point support is impossible too. Four points require a circuit. Weights need not be uniform. A pair with probabilities $(1\pm\cos(2\pi/512))/2$ already violates uniformity. The rational price above is deliberately scoped.
