# 154 · Why a small exterior multiplier fails even at an actual self-pair

At κ = 23/200 use the exact [FOURTEEN kernel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/kernel_23_200.json). All references below are in [this pinned directory](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230). We isolate a limitation of the small-multiplier comparison and certify a repair. The general large-multiplier technique already appears in THIRTEEN and thirteen/Big.lean. The new ingredients here are an explicit necessity witness for leaving the small range and a uniform correction usable without slicing.

## Exact witness

In the normalization of fourteen/allfloat.py, take identical sites with
$$
(w,m,d)=(.941,.0233265,.08),\quad
t=(1-w^2)/2-d^2-m,\quad \xi=t-m+wd.
$$
Write $v_1=w+d,v_2=w-d$, $m_1=t,m_2=m$ and $r_i=v_i^2+4m_i$. Take eigenvalues $a_i,-b_i$ with $a_i=(\sqrt{r_i}+v_i)/2$, $b_i=(\sqrt{r_i}-v_i)/2$. Both products are positive and $\sqrt{r_1}-\sqrt{r_2}>2d$ by squaring twice. Thus both pairs are ordered. The trace is $2w$, and the traceless part has squared Hilbert–Schmidt length one. Dividing by $2w$ yields an admissible trace-one site.

Here S denotes the sum of product moduli, L the pair price before that final rescaling. Set
$$
s_i=v_i^2+2m_i,\quad S=s_1+s_2=1+w^2,\quad U=t^2,\quad Y=m^2,\quad c=U s_2+Y s_1 .
$$
The actual self-product has $e_2=U+Y+s_1s_2$, $e_3=c$. Its last kernel feature is $e^2=\xi^2+d^2-d^4$ by eleven/AllPoints.lean. Evaluate A through R on the feature lists $(2\xi)^i d^j w^k$. Define
$$
H=G+F+(D-.865)S^2+AS^3+R e^2,\quad
P=2-D+E-(2A-B)S,\quad g=A-B+C .
$$
Here $R,P,g>0$. Since $L=.865 S^2-2e_2$, expansion gives $K-L=H+P e_2+g e_3$. The [exact check](witness.py) yields
$$
 .03302658790336<L-K<.03302658790337 .
$$

## Obstruction and correction

At the positive pole allow the paired sizes of thirteen/Big.lean with products $p,q\in[0,U]$, $pq=UY$, pair sums $S/2+x,S/2-x$. Then $T=p+q\in[2\sqrt{UY},U+Y]$, $|p-q|\le U-Y$. The upper endpoint follows from $(U-p)(U-q)\ge0$, including $U=0$ directly. The exterior multiplier test asks for
$$
 H+P(S^2/4+T-x^2)+(g-\mu)(ST/2-x(p-q))+\mu c\le0.
$$
For $p=q=tm,x=0$ the two sums admit real positive sizes since $S^2/4>4tm$. The expression decreases in μ because $c-S tm<0$. Even at $\mu=g+2P/S$ it is
$$
 H+PS^2/4+(g+2P/S)c>34/10^6.
$$
Thus **no** nonnegative multiplier with $P+(g-\mu)S/2\ge0$ can pass this relaxation, even with exact maximization. The fabricated sizes violate the exterior limit, precisely what a larger multiplier must detect. This obstruction concerns a restricted dual test only.

For $P>0$, any $\mu\ge0$ and $J=P+(g-\mu)S/2$, completing the square in x gives the uniform upper bound
$$
 H+PS^2/4+\mu c+J(U+Y)
 +\frac{(g-\mu)^2(U-Y)^2}{4P}
 -(-J)_+(\sqrt U-\sqrt Y)^2 .
$$
Indeed use the upper T endpoint for $J\ge0$ and the lower one otherwise. Thus an existing upper-end calculation can deduct a uniform lower bound on the final nonnegative charge over the entire box and S slab. No new S curvature estimate is needed if the deduction is constant. At μ = 8 this bound is below $-60/10^6$.

The sign payment is available as well. The negative pole has residual below $-1/2$ by reversing A,B,C and the S term of F, using $e_2\le S^2/4+U+Y$ and dropping $-g e_3$. For trace $z\in[-S,S]$, the pole identity in nine/Forced2.lean and its cross bound give a remainder at least $.1(S^2-z^2)$ after dividing by S. Indeed $D-AS>.1$, $D+E-BS-gt>.2$ and $|p-q|/S\le U/S<t$. The third invariant of sizes exceeds the signed one by at most $U(S-z)$ by thirteen/Limit.lean, away'. The signed one is at most c by the exterior trace bound in THIRTEEN. Weighting the positive-pole error by $(S+z)/(2S)$ thus costs at most $8U(S^2-z^2)/(2S)$, covered since $8U<S/5$. This check is for the displayed sites and S. Global cell coverage is separate.

## Replay

Run `sh replay.sh | cmp replay.log -` here or supply the kernel JSON as the script's sole argument. The script pins its SHA-256, uses rational decimals, and encloses √2 between consecutive multiples of $10^{-60}$ by integer square root. All comparisons are rational and all printed thresholds are asserted. The proof uses the given invariant kernels and paired-size hypotheses. There is no floating safety margin or inferred dynamical law.
