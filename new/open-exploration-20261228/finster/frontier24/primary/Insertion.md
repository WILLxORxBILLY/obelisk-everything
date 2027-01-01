# 152a · All-spectrum insertion strictly below the coexistence multiplier

[Budget theorem](README.md) · [Report 34, scalar lemmas and certificate method](../../boundary/probe/README.md) · [Tree](insertion.json) · [Integer verifier](check.py) · [Direct Pauli verifier](replay.py) · [Leaf ledger](ledger.csv) · [Lean scalar inequalities](Slope.lean)

For a fixed W in trace-one units let $s(y),t(y)$ be its mean action and boundedness kernels against a trace-one probe y. **Every** admissible y satisfies
$$
 s(y)+(7/222)t(y)\ \ge\ (1+9\cdot 7/222)/80
$$
with equality exactly at the ten sites. This result at $7/222$ is an insertion test, even though the demicube strictly beats W for the global price at this multiplier. All coefficients below differ from the crossing calculation in 34 where appropriate.

## Analytic input

Use [Report 34 §2](../../boundary/probe/README.md#2-spectral-inequalities-and-the-common-bivector), with its parameter $r=1$. In trace-four units use the Hermitian Clifford basis
$$
 X_e=I+\Gamma(e)/\sqrt 2,\qquad
 Y=4y=I+\sqrt 2\Gamma(w)+ i\sum_{j<l} z_{jl}\Gamma_j\Gamma_l,
 \qquad e=\pm2 e_i,\quad 1\le i\le 5.
$$
Write $H_e=1+e\cdot w$, $A=2|w|^2+|z|^2-1$, $g=\sqrt{\det Y}$ and $L_e=\operatorname{tr}((X_eY)^2)/4=2H_e^2-A+2B_e$. Here $B_e$ is the quadratic form
$$
 (4|z|^2-|Ke|^2)/2\ \pm\ z^t D_e z/\sqrt2,
$$
where K is skew with upper entries z, and for edges $ij,kl$ the entry of $D_e$ is $\sum_h\epsilon_{ijklh} e_h$ with the alternating sign tensor. Both signs are checked. A signed permutation sorts w in nonnegative nonincreasing order, permuting the ten rows, transforming K and possibly reversing the common sign. Every Hermitian trace-four Y has this expansion.

For the four moduli of the eigenvalues of $X_eY$ let R be their mean square and M their mean. The input from 34 is
$$
 0\le g\le A,\qquad R\ge M^2\ge\max(H_e^2,g),\qquad
 R\ge L_e,\quad 4M^2-3R\le g,\quad 2M^2-R\le A.
$$
These include zero and multiple roots. The last bound uses the indefinite product pairing and the sign restriction on Y. No angular or splitting independence is imposed. With $\beta=4k/(1+4k)=14/125$, the kernel in units $64/(1+4k)$ is $(111R-97M^2)/125$. Each of the following five rows acting on $(H_e^2,A,g,B_e)$ gives a lower bound by the preceding scalar inequalities, as checked in Lean ($H,M$ there denote $H_e^2,M^2$):
$$
 \frac1{1500}\begin{pmatrix}
 0&0&168&0\\168&0&0&0\\1500&-1332&0&1500\\
 918&-459&-291&918\\612&0&-444&0
 \end{pmatrix}.
$$
Average convex row combinations over e. If the result is $\sum_e a_e H_e^2+b A+c g+\sum_e f_e B_e$, replace $b A+c g$ by $\theta A$ with $\theta\le\min(b,b+c)$. This decreases the expression or leaves it unchanged. Subtract W's value $4/5+\beta=114/125$. It suffices to certify both
$$
 \theta |z|^2+\sum_e f_e B_e(z)\ge |z|^2/10000,
 \qquad
 P(d,w)=\sum_e a_e(d+e\cdot w)^2+\theta(2|w|^2-d^2)-(114/125)d^2\ge0
$$
on the ordered cone with $d\ge0$, taking $d=1$ in the application.

## Exact coverage and verification

The starting rays in coordinates $(d,w)$ are the d-axis followed by the five initial runs of ones in w with $d=0$. The two trees replace ray 0 or 1 by their sum $v=(1,1,0,0,0,0)$. Each internal node $[i,j,p,L,R]$ replaces i or j by the primitive positive ray along $2^p u_i+u_j$. The children cover the entire parent including all faces by comparing the two coefficients in that ratio. At each leaf $[\eta,W']$, each of ten integer rows of $W'$ is divided by $10^8$ and sums to one, ordered by coordinate then sign $+,-$. Use $\theta=\min(b,b+c,\eta/10^{10})$, omitting the last argument for null. Equivalently the integer scale is $1500\cdot10\cdot10^8$ with cap $150\eta$.

For each leaf every polarized entry of P on its six rays is strictly positive except $(v,v)$ if present, where it is zero. A nonnegative combination thus vanishes only on v or at the origin. For the z form the two rational substitutions $\pm70711/100000$ enclose both signs of $1/\sqrt2$ by squaring. Affinity and convexity of positive definiteness make these endpoint tests sufficient. Thus equality requires $z=0$ and a W site. Direct substitution gives equality there.

The [first reader](check.log) uses exact integer contractions, polarized entries and leading principal minors by fraction-free elimination. The [second reader](replay.log) rebuilds the quadratic forms by realified Pauli matrix multiplication, recomputes polars by addition, checks prefix completeness and tests positive coefficients of $\det(xI+M)$ for each symmetric residual matrix M. A nonpositive eigenvalue would give a nonnegative root. They verify **49 leaves, 1,029 polars, 19 contact zeros, 98 matrix tests**. The least other polar after max-norm ray normalization is $7677818213/16000000000000$. The commands are [here](README.md#replay). The search used numerical convex optimization for proposed weights only. The exact integer tree is the witness. Neither discovery accuracy nor an empirical error estimate enters the proof.
