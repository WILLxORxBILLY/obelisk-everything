# The numerical coincidence is the return equation

## A necessary and sufficient relation on the installed chart

Use [the first possible stationary stock](../contact51/Return.md), reached at cut six on an allowed error history. This is an existential test. At zero error from the specified startup there is **no** such repeated cut. Freeze the actual box 141 words `aC*abC*aB****` and `aaCbC****aB**` and take exact products from then on. The identities below concern repeated use of those words where permitted. They make no assertion that a feedback controller keeps them when a wall changes.

On each axis i modulo three take positive null radii $H_i,L_i$. Work in the original signed coordinates
$$
 M(x)_i=\sum_jx_j-x_i,\quad K(x,y)=2M(x)\times M(y),
 \quad d=\sum_i x_i,\quad r^2=\sum_i(x_i^2-x_ix_{i-1}).
$$
For every used hit require $0<d\le r\le1$ and $r>1/8$. The latter is a safety floor, never an extra detector. On the [six used rays](../present50/Null.md) multiply radii with factors 4 for two distinct nulls, 2 for an incident null and tangent and 2 for two different tangents, taking the prescribed positive order. Use lower-case letters below for radii of jobs. With $p=i-1$, $j=i+1$, the [actual ordered operands](../attach52/seal.json) give
$$
 x_i=4H_p L_i,\quad y_i=4L_j H_p,\quad z_i=4L_i H_j,\quad
 u_i=2z_i y_i,\quad v_i=4L_i u_i,\quad w_i=2x_i v_i .
$$
The six low radii are $y_i$, $s_i=2H_p y_i$, $t_i=4L_i s_i$, $o_i=2L_i t_i$, $z_i$, $2o_i z_i$. Consequently
$$
 H'_i=w_i=1024 H_p^2 H_j L_i^3 L_j,\qquad L'_i=w_i/2.
$$

Compare the full ordered operand and result vectors at $u_i$ and $w_j$. They have identical respective directions by the axis product rules. Gate 3 and gate 17 on axis zero are the [first explicit example](../attach52/Twins.md). The componentwise scale ratios, later block over earlier, are
$$
 (S_i,R_i,S_iR_i),\qquad
 S_i=\frac{x_j}{z_i}=\frac{H_i L_j}{L_i H_j},\qquad
 R_i=\frac{v_j}{y_i}=32H_i L_j L_p .
$$
The roles require steps $-1$ and 0. Both arguments matter. Off the proportional stock even $R_i=1$ need not give equality. The [anisotropic control](stationary.log) with all lows $1/4$ has $R_1=1$ and $S_1=51/50$.

**Return theorem.** After one generation, or initially whenever $L_i=H_i/2$ for every i, put $Q=8H_0H_1H_2$. Substitution gives
$$
 S_i=1,\quad R_i=Q,\quad H'_i=Q^2H_i,\quad L'_i=Q^2L_i,\quad Q'=Q^7 .
$$
Thus equality of **one** of these pairs of calls is equivalent to equality of all three and to exact stock return. Every periodic positive stock for these fixed words is stationary. Periodicity first forces proportionality, then $Q^{7^n}=Q$ for some $n>0$, hence $Q=1$. Even an infinite run with fixed words between the two detector limits requires $Q=1$ on the proportional tail, by iteration. This obstruction is a surface, including $(51/100,1/2,25/51)$ with proportional lows. The same dependency orders give the same invisible pair exchange at every admissible point on it. Different physical role, same true operands, same result. No later experiment on those numerical handles alone can recover the role.

## How distinguishing the calls becomes expensive

Specialize to $H_i=\lambda/2$, $L_i=\lambda/4$. The two calls have radii
$$
       (\lambda^2,\lambda^2,\lambda^4)/2,\qquad
       (\lambda^2,\lambda^5,\lambda^7)/2.
$$
Suppose the reader knows this pair of alternatives, has only the three actual nonconsuming handles A,B,N of the call, can try K and observe cap acceptance or refusal, and retains successful outputs. The inputs are otherwise opaque. The positive ordered products on these directions are precisely $K(A,B),K(A,N),K(N,B)$, all on the N ray. Two copies of that ray give zero. This follows by [direct substitution](stationary.py). For $\lambda\le1$ within the safety domain, every positive product remains at most $1/2$. A probe unsafe in either possible world is forbidden. Induction therefore gives equal transcripts even when the values differ.

For $1<\lambda\le 2^{1/7}$, assuming these handles are available, the earliest possible distinguishing attempt for **known** $\lambda$ is
$$
          \min\{n\ge1:\lambda^{7+5n}>2\}.
$$
Each new N can increase the largest exponent by at most five. Until overflow no direction or cap answer can differ. Starting from N, keep multiplying on the right by B. At attempt n the larger exponent is $7+5n$, the other $4+2n\le7+5(n-1)$, so the first refusal separates them. The required length diverges as the stock approaches return. Even without knowing $\lambda>1$, run until the first refusal n. For $n=1$ this identifies w. Otherwise try n left products by A from the held original N. At u the same attempt fails. At w the exponent $7+2n\le7+5(n-1)$ fits. This uses further calls and retention. It gives no deadline at equality, and it does not test whether any actual use occurred.
