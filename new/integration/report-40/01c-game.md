# 40.1C · Seven late questions have a price

## What is forced

Choose any seven independent Pauli labels in an aligned chart. In each game supply the two normalized input sign projectors with equal priors. One sender must satisfy the original exact experiment. The decoder sees the message, learns which question, and may use a different measurement for each. Then some question has error at least
$$
 \begin{cases}
 3/71680 &\text{if the span contains no real nontrivial single-slot word},\\
 (3.60859\cdot10^{-10})/49 &\text{otherwise}.
 \end{cases}
$$
No simultaneous measurement assumption. The inputs and prior are diagnostics as in §40.3. No path owner participates.

## What is supplied

Use §40.1B with $S$ the nine-dimensional annihilator of the seven labels, $P$ still the full sum, and $O$ the sum of $f$ outside $S$. Unlike $H$, this nine-space need not contain the response support.

## Minimum repair and proof

**Stability of the common bit.** In the first case the projection complements of $S$ are anisotropic. We claim $O/P\ge3/640$. Otherwise $P-O>63.7$ since $P\ge64$. Restrict $f$ to $S$. Its character weights are still positive and sum to one. The local signed sums there obey
$$
 s_{A,\mathrm{in}}+s_{B,\mathrm{in}}\le4-7P/8+2O<-51 .
$$
The dimension-eight estimate becomes $-32+(P-O)/8>-25$, or $-16+(P-O)/8>-9$ for a singular line. The other bounds are unchanged. Every analytic exclusion in §40.1B still holds, as even two bounds of $-25$ suffice. On each of the 17 remaining tests the two sign sums can now be as low as $-9O$ since the pointwise magnitude is at most nine. [The same bank](shared.py) checks that nine times their combined coefficient is at most $d$. Hence $-d O\le u-d(P-O-1)$ and $P-O<317/5+O$. But $P-2O>(317/320)P\ge317/5$, impossible.

**From support to decisions.** For a challenged label $w$ set $\theta_w=\sum_{\omega(v,w)=1}f(v)/P$. By Fourier inversion $m_w=k(1-2\theta_w)$. The two message states are $\rho_\pm=L(I\pm P_w)/D$, so
$$
 \operatorname{Tr}\rho_+\rho_-=2k\theta_w/D,\qquad
 \|\rho_\pm\|_\infty\le2Q/D .
$$
The last bound follows by summing $VV^*\le I$ over the retained dimension $r\le Q$. For an optimal projective decision insert its two projections between the square roots of the states. The squared Frobenius norm of the product is at most twice the sum of the two squared norms. Each term is at most $2Q/D$ times the corresponding conditional error. Thus $2k\theta_w\le8Qe_w$, or $\theta_w\le16e_w$. Every address outside $S$ anticommutes with at least one challenge. Sum and divide by seven.

**Real combination.** For the second case choose optimal message reflections $U_i$ separately. Then
$$
 \|(I\otimes U_i)V-VP_i\|_F^2=4D e_i
$$
by expanding the trace. Telescope a product of at most seven factors, including the scalar phase that makes the input product the real local Pauli. Its message product is unitary. Its Hermitian part is a contraction giving an admissible binary measurement, with error the squared intertwining distance divided by $4D$ by the same expansion. This error is at most $49\max e_i$ by the triangle inequality. Apply [39.4](../report-39/04-error.md) on a real eigenbasis split into equal halves.

## Next irreducible reduction

The lower bounds test a single sender and charge the whole message. They do not force seven questions to be easily answered in the first place. That missing converse matters even for a square sender since a transported matrix algebra can avoid the chosen Pauli axes.
