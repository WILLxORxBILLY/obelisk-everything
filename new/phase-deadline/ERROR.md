# A uniform ten-contact error floor

Use the [same physical model and game](README.md). Require an output by the cap. Count any flagged failure as a miss, or fill it with a paired default output for the lower bound. For every controller there is a stationary unitary tuple for which even with the maximally mixed hidden qubit the probability of missing the known cat is at least

$$2^{-62}\simeq2.17\times10^{-19}.$$

This is a mathematical separation at a small scale. It also lower bounds the worst-case half diamond distance of a comparison instrument from the ideal one. The two Bell input blocks followed by report-dependent correction and a binary cat test constitute one admissible distinguishing experiment in the distance definition. The test is a mathematical witness and need not be a free operation. Some pure initial memory also incurs at least the same error on the witnessing tuple.

## Count the simulated loss

Fix coins. Use the paired simulation even though physical success is no longer assumed. At ten calls declare phases good by exactly the same **table** rule. The implication now reads

$$t\text{ good and }L_t(b)\ne0\quad\Longrightarrow\quad P_b\text{ is a nonzero polynomial}.$$

Indeed otherwise the kernel implication and the dead-prefix zeros apply. This uses the full transcript for $b$ including all later free refinements. Good phases can be determined before those refinements.

At a winning node with $n$ calls used and $a=|A|$, the conditional simulated probability mass of eventually being on a selected winning path, good at ten and then missing the cat, is at least

$$B(n,a)=\frac{1}{2a\,4^{10-n}}.$$

At the terminal, the total cat probability across all phases is at most half. Strict majority forces at least $1/(2a)$ mass of misses on good phases. Include all final free outcomes. Work backwards on the actual finite controller. On a free split select a winning half of probability $1/2$ and size $a/2$. This preserves the bound. On a nonsplit free read keep every outcome. A raw step has a winning successor of probability at least $1/2$ and size at most $2a$, so the factor four suffices. Before the first call this yields at least $2^{-21}$. No bound on the number of free operations enters the estimate.

## Price each contributing amplitude

Use one index $b$ per complete refined outcome with forbidden basis bra, keeping distinct transcripts distinct even when the coefficient vectors coincide. For a nonzero vector write $b=c u$ with nonzero $u_h$ fourth roots of unity. This is where the discrete free gates matter. A transcript with $m$ independently sampled signs contributes

$$2^{-m}\sum_{t\text{ selected and good}} |L_t(b)|^2\ \le\ 2^{20}|c|^2.$$

There are at most $2^m$ possible sampled assignments, and the unnormalized amplitudes already include every measurement projector. Choices of open slots depend only on the public and refined transcript so far, never on a privately sampled sign. Thus there is no multiplication by the number of controller branches. Every positive contributor has a nonzero memory polynomial. Over these contributors

$$\sum_b |c_b|^2\ge 2^{-41}.$$

In any nonzero entry of $P_b/c_b$ at least one monomial coefficient is a nonzero Gaussian integer. Integrate all sixteen complex entries independently on circles of radius $1/2$. Distinct monomials are orthogonal, and the padded degree is ten. Hence

$$\mathbb E\,\tfrac12\|P_b(M)\|_F^2\ \ge\ 2^{-21}|c_b|^2.$$

The leading half prices the maximally mixed two-dimensional input. Summing gives at least $2^{-62}$ on average. Other forbidden terms have nonnegative contribution.

## Return to physical devices

Each matrix on those circles is a contraction by its Frobenius norm. To obtain a common physical ensemble, write each as $U\operatorname{diag}(s_1,s_2)V^*$ and replace the singular values by independent circle variables $z_j$ with $\mathbb E z_j^k=s_j^k$ for nonnegative integers $k$. For $s<1$ take $z=(s+w)/(1+sw)$ with $w$ uniform on the unit circle. The mean value property gives the moments. Use $z=1$ for $s=1$. Choose one tuple once and keep it fixed across calls. Conditional expectation recovers every holomorphic polynomial entry simultaneously. Jensen's inequality therefore preserves the lower bound on expected squared norms. This ensemble is independent of the compiler.

On the resulting unitaries the sum over all forbidden refined outcomes is precisely physical infidelity for maximally mixed initial memory. Average over any independent controller randomization by nonnegativity. At least one common tuple reaches the claimed bound. This argument avoids selecting separate witnesses for different paths or coins. A device ensemble resampled at each contact would invalidate the polynomial model.

More generally, if this same majority game wins at length $L$ on a hidden qubit with the same stabilizer hypothesis, the three factors are $2^{-2L-1}$, $2^{-2L}$ and $2^{-2L-1}$. The resulting infidelity floor is $2^{-6L-2}$. This implication does not predict which further lengths have a winning root.
