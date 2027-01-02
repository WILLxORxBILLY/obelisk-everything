# The complete asymmetric tradeoff

## A sharp operating characteristic

In the [same experiment](Memory.md), let $s$ be the minimum true-positive probability on all singleton questions and $f$ the maximum false-positive probability. At a required detection rate $s\in[0,1]$, the least possible $f$ is as follows. Use $1\le d<h-1$ and denote the previous crossing parameter by $b_*$, keeping $l,u$ fixed. Define
$$
 p=(d-1)l^2,\quad L_b=u^2+p/b,\quad
 s_b=L_b^2/u^2,\qquad f_b=\frac{1+p/(u^2 b^2)-s_b}{h-1}.
$$
The lower frontier consists, in increasing order of detection, of

1. the line $f=s/(h-1)^2$ to $(s_1,f_1)$,
2. the arc $(s_b,f_b)$ for $b$ decreasing from 1 to $b_*$,
3. the segment from $(s_{b_*},f_{b_*})$ to $(1,1/[d(h-1)])$.

For $p>0$ the arc has equation
$$
 (h-1)f=1-s+(\sqrt s-u)^2/p.
$$
For $d=1$ it shrinks to a point. For $d\ge h-1$ use only the first line over the whole interval, by scaling the full simplex test. The symmetric minimax value in [Memory](Memory.md) comes from the last segment by intersecting $1-s=f$. In particular the minimum false alarm with **no misses** is exactly $1/[d(h-1)]$ up to saturation.

## Proof and synthesis

For $b_*\le b<1$, repeat the spectral argument with $a=1-b$. The two endpoints in the concavity proof now give two upper bounds on the Rayleigh quotient at those endpoints, respectively $L_b$ and $d/(d+b)$. Hence the overall bound is their maximum. The first wins throughout this interval since $(d+b)(b u^2+p)-db$ is an upward quadratic vanishing at its larger root $b_*$. Therefore
$$
 (1-bL_b)s\le L_b[1-b+b(h-1)f].
$$
The inequality holds for worst-case specifications by averaging. Its left coefficient is positive since $bL_b\le u^2+p=1-1/h$. At $b=1$ it is the zero-sum Cauchy bound.

Use the second instrument from [the endpoint construction](Memory.md#why-exactly-two-constructions-suffice) with $t=bu/l$. Its small Gram eigenvalue stays positive because $t\ge t_*>d-1$. The two eigenvalues of $aI+bW$ are still $k/u,1/u$ on their respective subspaces, and the diagonal Rayleigh response is $L_b$. Indeed $N=u^2$, $T=u^2+p/b^2$ and $A=L_b^2$ by the same calculation. Substitution gives precisely $(s_b,f_b)$ with equality in the displayed support. This also works at $b=1$ since the active square matrix there is invertible. When $p>0$ both coordinates decrease strictly as $b$ increases, with
$$
 \frac{df_b}{db}=\frac{2p(bL_b-1)}{(h-1)u^2 b^3}<0 .
$$

Mix with unconditional rejection on the first segment. Mix with the active simplex on the last segment. Each segment saturates the corresponding linear bound at its endpoints and thus on the entire segment. All mixtures are chosen before the question and pair-averaged as before. This gives the converse at every rate. No additional known-state samples or interrogation of the hidden bank are needed.

The relevant loss is conditional on a correctly acquired grade under a perfect-grade promise. A protocol permitted to sacrifice the grade or adaptively call the bank after the question is outside this result. Neither this experiment nor the signed-word extremum identifies an authenticated observation at an actual positive encounter.
