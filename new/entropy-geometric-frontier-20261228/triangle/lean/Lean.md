# A sharp interval for the action defect at a fixed meridian

[Report 26](../README.md) · [Lean source](Bridge.lean) · [Script](replay.sh) · [Transcript](lean.log) · [Prior equivalences](../../action/lean/Scope.md)

## 1. All words and one sign

[The total turn](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) on an alternating binary comparison space is $T_a x=x+B(a,x)a$. Keep all probes in a seed set and permit any word in a specified bank. `Pairing.closure` proves that two starts have equal answers to every future seed probe exactly when they agree on the additive span enlarged recursively by every bank actor hitting a retained probe. The comparison formed after one hit is the XOR of the old comparison and the actuator comparison. Forward induction proves sufficiency. For necessity the two answers, before and after the hit test, recover that actuator comparison. Reading them after each possible prefix proves the result for every generated probe. `all_names` obtains the entire space from one nonradical seed and the full bank. No weights enter. The theorem compares two starts and remains exact on restricted start sets, where some generated readings may be redundant.

Fix a cell of the old record, let $s$ be the sign of the actuator test and let $m$ be its conditional mean. `Pairing.vector_formula` gives a fixed record displacement on a hit. Hence any new record function takes values $b$ on a miss and $c$ on a hit within this cell. `Fibre.average`, `residual` and `covariance` give
$$
 f(T_a x)-E[f(T_a x)\mid R]=(b-c)(s(x)-m)/2.
$$
The covariance with a second function having values $d,e$ is $(b-c)(d-e)(1-m^2)/4$. This is the local bilinear form of the action loss. In particular `Pairing.cell_loss` gives exactly the signed actuator loss on each recorded sign that the actor hits, and zero on the others. Full support turns zero loss into an exact constancy test (`Fibre.zero_iff`). No invariance of the weights is needed up to here.

## 2. The paired spectral block

Now suppose the old record displacement is nonzero and the turn preserves the supplied measure. Work on one pair of exchanged labels with masses $u,v>0$ and transferred mass $t$ in each direction, $0\le t\le\min(u,v)$. The compressed action on the two values of a function has rows $(1-t/u,t/u)$ and $(t/v,1-t/v)$. Let
$$
 \rho=(u-v)/(u+v),\qquad \lambda=1-t/u-t/v.
$$
`Block.basis`, `on_constant`, `on_ray` and `mode_defect` split the block into a constant and the contrast $(v,-u)$, with action defect eigenvalues zero and $1-\lambda^2$. The special masses $(2m-1,2m,m)$ give the exceptional defect $1-1/(4(2m-1)^2)$ by `puncture`. The proof of the multiplicity count from comparison fibres is separate.

Use $d$ for the signed mean of the actuator sign, $U$ for its unresolved variance and $V=1-d^2-U$, all conditioned on the pair. The two cell biases are $b,c=\lambda\pm\rho(1-\lambda)$. `weighted_law`, `parameter`, `coordinates` and `invert` yield
$$
\begin{aligned}
 d&=\rho^2+(1-\rho^2)\lambda,\\
 U&=(1-\rho^2)(1-\lambda^2)=(1-d)(1+\lambda),\\
 V&=\rho^2(1-\rho^2)(1-\lambda)^2 .
\end{aligned}
$$
So for $d<1$ the meridian recovers $\lambda=U/(1-d)-1$ and $\rho^2=(d-\lambda)/(1-\lambda)$. The orientation convention for the hit sign is essential. `upper_locus` proves $b^2=c^2$ iff $\lambda=0$ or $\rho=0$ or $\lambda=1$.

At $-1<d<1$, `region` and `physical` give exactly
$$
 2(1-d^2)\le U(3+d),\qquad U\le 1-d^2 .
$$
The first slack is $(1-d)(1+b)(1+c)$ by `boundary`. For the converse take the positive square root for $\rho$ and normalize the masses to $(1+\rho)/2,(1-\rho)/2$ with transfer $(1-d)/4$. Lean checks every mass bound. `unequal` and `counted_impossible` exclude equal variance and the December counted point for a single such pair. These are statements about possible mass tables. Realizing a table by a given packet or named action requires a separate construction.

## 3. Exact interval when the pair names are hidden

Take an arbitrary finite collection of disjoint blocks with positive totals $w_i$ summing to one. Use the subscripts $i$ for pair quantities above and $d,U$ for their averages with weights $w_i$. For $-1<d<1$ and $U>0$ define
$$
 \alpha_i=\frac{w_i(1-d_i)}{1-d},\qquad
 z=\frac{U}{1-d}-1,\qquad k=\frac{U}{1+d}.
$$
These $\alpha_i$ are the fractions of the actual hit mass on each pair. The following is the **exact attainable interval** for the hit-weighted mean contrast defect over such freely specified mass tables.
$$
 \boxed{\quad \frac{U^2}{1-d^2}\ \le\
 \sum_i\alpha_i(1-\lambda_i^2)\ \le\ 1-z^2 .\quad}
$$
In particular at the counted meridian it is $[16/5733,152/441]$. This is a conditional mean of spectral values with an explicitly named weighting. It need not be the normalized trace.

**Upper end.** `aggregate` gives $\sum\alpha_i\lambda_i=z$. The exact upper slack is the variance $\sum\alpha_i(\lambda_i-z)^2$. By `dispersion` and `sharp`, equality requires and suffices that every pair of positive hit mass has the same $\lambda$. Idle pairs are free.

**Lower end.** `gap`, `gap_zero` and `lower` give the exact nonnegative remainder. Suppress the pair index on the right. For each block,
$$
\begin{aligned}
 &(1-d_i)(1-\lambda^2)-2kU_i+k^2(1+d_i)\\
 &\qquad=(1-\rho^2)(1+\lambda)(1-\lambda-k)^2+2k^2\rho^2 .
\end{aligned}
$$
Sum with weights $w_i$ and divide by $1-d$. Equality is equivalent to balanced cell masses in every pair and $\lambda\in\{-1,1-k\}$ throughout.

**Attainment.** For $0<U\le1-d^2$, `endpoints` uses only balanced pairs. Put mass $(1+d)/(2-k)$ on eigenvalue $1-k$ and the rest on $-1$ for the lower end. For the upper end put mass $(1-d)/(1-z)$ on $z$ and the rest on $1$. Omit any zero-mass pair. A disjoint mixture of these two tables preserves $d,U$ and interpolates the defect linearly. At $U=0$ every positive pair has $|\lambda|=1$, giving zero when the hit mass is positive. The no-hit endpoint has no hit-conditioned law.

**What extra datum fixes the mean?** The return hierarchy determines the bias law. Under hit weighting the two ends of each pair occur equally often, by `hits` and `returns`. Thus for the gate mean $m$ at the observed end,
$$
 E_{\rm hit}m=z,\qquad E_{\rm hit}m^2=b_1/(1-d)-z .
$$
This follows directly from $(1-m)m^2=(1-m^2)m-(1-m)m$. Here $b_1$ is the first signed return of this gate. By `cross`,
$$
 E_{\rm hit}(1-\lambda^2)
 =1-\tfrac12\big(E_{\rm hit}m^2+E_{\rm hit}(bc)\big).
$$
The product $bc$ uses the two matched cells. Given the marginal returns, this one additional scalar is necessary and sufficient in the sense of mutual determination with the requested mean. A full labeled transition table poses a stronger identification problem.

## 4. Scope of verification

`Bridge.lean` imports the existing [Action.lean](../../action/lean/Action.lean). The [driver](replay.sh) also compiles [the area theorem](Area.lean) and [the scalar crossing](Crossing.lean) and copies all four files into a fresh build directory. Set `MATHLIB` to the prepared Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and `WORKDIR` to a scratch directory. In this directory run `set -o pipefail` and `bash replay.sh | diff -u lean.log -`. All four compiles used Lean 4.36.0, disabled implicit creation and fatal warnings, and exited zero. The transcript reports 22 earlier, 37 bridge, four area and four crossing axiom checks, each using a subset of `propext`, `Classical.choice` and `Quot.sound`. The new files contain no admitted proofs or extra axioms. The finite pairing counts, signed entropy interpretation, disjoint interpolation and packet-specific physical executors are separate written or executable arguments.
