# 07 · A dimension-independent stability bound for the price

The endpoint exclusion in 04 has a quantitative version. Put $g=C-\eta-\Delta\ge0$ in bits. There exists a finite constant $K$ depending only on the two fixed output qubits and their four target matrices such that, in **every** row,
$$
 1-I(L;M\mid r\text{ fixed})\ \le\
 h_2\!\left(\min\{1/2,K g^{1/16}\}\right).
$$
Consequently for some $c>0$ the closed boundary satisfies
$$
 F(\eta)\ \ge\ \Delta+\eta+
 c\, [h_2^{-1}(1-\eta)]^{16}
$$
where the inverse takes values in $[0,1/2]$. The power is a stability estimate, not asserted sharp. No numerical improvement to the zero-price bracket is claimed from the unspecified constant.

## Why the small-channel step loses no power

If a fixed finite tuple $Y_j$ of matrices on a fixed space has identity as its unique fixing channel, then for every channel $\Phi$ on that space
$$
 \|\Phi-\mathrm{id}\|_\diamond\le K_0\max_j\|\Phi(Y_j)-Y_j\|_1 .
$$
Otherwise normalize differences to diamond norm one and extract a convergent subsequence with limit $L$ annihilating the tuple. For each normalized difference $(\Phi-\mathrm{id})/d$ its exponential at time $t\ge0$ is a Poisson mixture of powers of $\Phi$ with mean $t/d$, hence a channel. Passing to the limit shows $\exp(tL)$ is a channel fixing the tuple for every $t$. Differentiating at zero contradicts $\|L\|_\diamond=1$. This is a fixed-space norm estimate, independent of the physical dimensions. It applies to both tuples in 04.

## Tracking distances through Theorem 6

All implicit constants below are uniform in the environment. It suffices to consider small $g$.

1. The recovered four row blocks have purified distance $O(\sqrt g)$ from the true blocks. Indeed their average root fidelity is at least $2^{-g/2}$ and all four weights are $1/4$. The output marginal channel therefore has residual $O(\sqrt g)$ on the tuple of 04, hence diamond distance $O(\sqrt g)$ to identity. For its joint normalized Choi state the failure probability of projection onto the maximally entangled output-reference ray is $O(\sqrt g)$. On purification the normalized projected vector is within Euclidean distance $O(g^{1/4})$. Contracting its reference with an input vector multiplies this distance by at most the square root of the fixed input dimension. Both evaluated vectors are normalized because both the true and projected Choi states have maximally mixed reference. The same estimate holds on mixed inputs by using a purification. Thus the true row states have purified distance $O(g^{1/4})$ to the products with one common $\xi$.
2. This implies **square-root** Hilbert–Schmidt distance $O(g^{1/4})$, without a further square-root loss. Indeed root fidelity squared is at most $\operatorname{Tr}\sqrt\rho\sqrt\sigma$ by Schatten Hölder with exponents $4,2,4$ on $\rho^{1/4}(\rho^{1/4}\sigma^{1/4})\sigma^{1/4}$. Therefore the replacement errors in the half states, their marginal tests and the cross product of 04 are all $O(g^{1/4})$ in trace norm.
3. The weighted sum of three positive defects in 04 is $O(g^{1/4})$. The complement errors in $|\cdot|_\xi$ are $O(g^{1/8})$. Transferring to all four signs, commuting through $G$ and rounding the first projection therefore give $\|H G H^*-G\|_1=O(g^{1/8})$ for each $G$. The second small-channel estimate gives diamond error $O(g^{1/8})$ for the marginal action of $H$. The matrix-unit estimates then give $|H-I\otimes W|_\xi=O(g^{1/16})$ after rounding, since each **squared** block norm or defect used there costs $O(g^{1/8})$. The original effects satisfy $|P-K|_\xi=O(g^{1/16})$ for the corresponding environment projections, and $\|W\xi W^*-\xi\|_1=O(g^{1/16})$.
4. Bound the **wrong outcome probability** directly. Replacing a true component by $2\sqrt R K\sqrt R$ has trace-norm cost $O(g^{1/16})$ by the half-state and weighted estimates. Its probability mass on the wrong projection is
$$
 2\|(I-K)\sqrt R K\|_2^2
 \ \le\ 2\|[\sqrt R,K]\|_2^2
 \ \le\ \tfrac12\|\xi-W\xi W^*\|_1 .
$$
Here $K=I_Q\otimes(I\pm W)/2$. The last inequality is Powers–Størmer and $\operatorname{Tr}A_a=1$. The other origin has the same estimate. Thus every row admits a binary proof test with error at most $K_1g^{1/16}$. Binary Fano, using a fair guess if better, gives the bound after increasing the constant for larger $g$.

For fixed $\eta$ average the four row inequalities and invert on $[0,1/2]$. Continuity gives the closed-region version. The same reasoning applies to the sequential mean via the time-and-destination direct sum and vanishing correction in Report 03. In particular for signed price $-1+s$ with $s\downarrow0$ every minimizer satisfies $g\le s(1-\eta)$ by comparison with the parity endpoint. Using $h_2(x)=O(x^{1/2})$ gives the explicit order
$$
 1-\eta=O(s^{1/31}),\qquad
 \frac{J_{-1+s}}{\ln 2}=\Delta+s-O(s^{32/31}).
$$
This controls the approach to the exposed point with growing encoders. It gives no reason to truncate their dimension at any interior price.
