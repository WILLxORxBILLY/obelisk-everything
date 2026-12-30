# 12 · Real measures strictly improve on the pair proof threshold

[Report 11](README.md) gives a sharp obstruction to positive kernels on single shells. The theorem here uses the potential on an entire support, information missing from the harmonic relaxation.

**Theorem.** For some $\delta>0$ the words uniquely minimize $S+\kappa T$ among all common balanced shells in dimension four for $1/16-\delta\le\kappa<1/6$. More precisely put $l=1-2/a$. Uniformly for $0\le\alpha=4\kappa\le2/3$, the minimum on the single shell as $l\downarrow0$ is
$$
 \alpha(a-1)^2+(1+\alpha)\frac{4a}{10}+O(l^2)
$$
in $64S+\alpha\,16T$ units. Its right derivative in l at zero is $4\alpha+(1+\alpha)4/5$. The minimum is over all probability measures on all orientations. The $\delta$ here is existential. A radius varying from point to point remains outside this result.

## Localization

Take a sequence $l\downarrow0$, passing to a convergent subsequence of multipliers. Use trace-one points by the reweighting in [Report 11](README.md). Write the pair cost as a constant $\alpha(a-1)^2$ plus $g(U,V)\ge0$. The [formula](README.md#the-angular-minorant) gives
$$
 g(U,U)=b=(1+\alpha)4a,\qquad
 g(U,V)\ge c_0\,(\lambda_{\max}(\{U,V\}/2)-l)_+
$$
for an absolute $c_0>0$ near $l=0$. Indeed the larger block cosine contributes $(1+x)(x-l)_+$ with positive coefficient. Within a small neighborhood of the diagonal, $g(U,V)\ge b-C\|U-V\|^2$ since $I-\{U,V\}/2=(U-V)^2/2$ and both blocks are above the clipping threshold. All norms here can be matrix operator norms.

Shell minimizers exist by compactness and continuity. Their excess energies $\iint g$ are at most $b/10$ by using the ten directions themselves at the changed radius. Every weak limit is a word optimum by uniform convergence, hence is W up to conjugation by the [orbit theorem](../../kernel/README.md). For a minimizer the potential $\int g(U,V)d\mu(V)$ is at least its mean for every U by first variation and equals its mean on the support by continuity. These potentials converge uniformly along the subsequence, by compactness and continuity.

At $l=0$ only the ten directions give minimum cross cost against W. Remove clipping in the mean square as in Report 11. The linear term integrates to zero, the centered second Gram term integrates to zero, and the remaining positive multiple of $d^2$ forces both block cosines to agree against every axis. Clipping must then be exact against both signs, so the common cosine is zero or ±1 for each axis. A probe cannot anticommute with all five, and absolute cosine one forces the corresponding signed generator. Thus no support points can stay outside arbitrarily small neighborhoods of the ten words. All ten neighborhoods are occupied and their masses converge to $1/10$.

## A first-order constraint on entire supports

Let e be the least over unitaries of the maximum distance of any support point from its nearest signed generator in the rotated frame. Compactness gives attainment. Conjugate to use that minimizing frame, passing to subsequences as needed. Each cluster still has mass tending to $1/10$, since the weak limit in these coordinates is supported on the ten words and attains their unique weights. We show $e=O(l)$.

Otherwise take $e>0$ with $l/e\to0$. For each cluster with center $\sigma\Gamma_i$, carry its conditional law to $A=(U-\sigma\Gamma_i)/e$ in the closed unit ball. Take weak limits for all ten conditional laws, denoting their means by $A_{i,\sigma}$. Every subsequential support displacement, even one of negligible mass, satisfies $\{A,\Gamma_i\}=0$ by squaring U. For any U in cluster I of mass $p_I$ the potential bound gives
$$
 b/10\ge p_I(b-O(e^2))+\int_{\text{other clusters}}g(U,V)\,d\mu(V).
$$
Summing the ten mass bounds first gives $p_I=1/10+O(e^2)$ for each I. Every indicated integral is therefore $O(e^2)$ uniformly over the support.

For distinct axes i and j, let A be any limiting displacement of support points in cluster $(i,\sigma)$. Taking the other cluster $(j,\tau)$, dividing by e and passing to the limit gives
$$
 \{A,\tau\Gamma_j\}+\{\sigma\Gamma_i,A_{j,\tau}\}\preceq0.
$$
Indeed the largest positive eigenvalue of the scaled anticommutator has integral tending to zero by $l/e\to0$. Every unit-vector quadratic form of its mean is bounded by this integral. The inequality holds for the limiting means too by averaging first.

For the means sum over both signs of each axis. The four negative semidefinite matrices sum to zero, hence each vanishes. Adding the two sign equations for i shows $A_{i,+}+A_{i,-}$ anticommutes with all the other generators, and it already anticommutes with $\Gamma_i$. It vanishes since the product of all five is a nonzero scalar. Return to any support displacement A. The two inequalities for $\tau=\pm1$ are now opposites, hence equalities. Subtracting the mean equation proves $A=A_{i,\sigma}$ by the same argument. Compactness makes this collapse uniform over the whole support, including vanishing-mass outliers.

## Infinitesimal rigidity

Put $B_i=A_{i,+}$. Then $\{\Gamma_i,B_j\}+\{B_i,\Gamma_j\}=0$ including $i=j$. These equations are precisely the linearized involution and anticommutation relations. Over the dual numbers with $\varepsilon^2=0$ the matrices $\Gamma_i+\varepsilon B_i$ represent the finite group generated by five involutions commuting up to a central sign of order two. The group has at most 64 elements by sorting the letters. Send the central sign to $-I$.

Write the deformed representation as $(I+\varepsilon D_g)U_g$. Unitarity to first order makes $D_g$ anti-Hermitian, and $D_{gh}=D_g+U_gD_hU_g^*$. Average in h. With K the mean of the $D_h$, we obtain $D_g=K-U_gKU_g^*$, hence $B_i=[K,\Gamma_i]$. Conjugate the original signed frame by $\exp(eK)$. Every support point is now at distance $o(e)$ from its corresponding generator, contradicting minimality of e. This proves the uniform $O(l)$ estimate.

Within clusters integrate the diagonal lower estimate and use $\sum p_I^2\ge1/10$. This proves the claimed expansion, with the upper bound given by the ten directions. Its strictly positive first derivative makes W strictly better than every sufficiently close larger shell, uniformly in the stated multiplier range. Smaller shells are settled by strict concavity in Report 11. For $\alpha$ near $1/4$, sufficiently large a lose by the constant $\alpha(a-1)^2$ alone. On the intervening compact set of larger radii outside the small neighborhood, continuity of the minimum and strictness in Report 11 at $1/4$ give a uniform open interval of strictness. This proves the theorem.

The compactness and infinitesimal argument is a written proof. There is no numerical estimate of $\delta$ from this argument, and no claim that $7/172$ is sharp for the class of all common shells.
