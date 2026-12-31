# 70 · A direct exterior charge for the upper endpoint

[Report 65](../../bridge/endpoint/README.md) · [Exterior and slice audit](../../bridge/slice/Audit.md) · [Previous bulk proof](../../residual/proof/README.md) · [Lean](Charge.lean) · [Native comparison](bound.h) · [Replay](replay.cpp)

## One signed pole can use the reserve at the other

The problem here is the independent endpoint check at $\kappa=7/50$, separate from the $7/172$ crossing. Keep the polynomial kernel, ordered spectral variables, Taylor arithmetic and cost of Report 65. Its remaining list specifies 6,283 **unordered box pairs**, many with rank-deficient faces. The method below uses no real-root computation, and no interpolation along a fixed product interval of the kind that failed in [61A](../../bridge/slice/Audit.md).

Use $s$ for the sum of the four product eigenvalue moduli, $E_j$ for their elementary symmetric functions and $e_j$ for those of the signed or complex eigenvalues. Fix $\sigma=\pm1$ and absorb this sign in $A,B,C$. Write
$$
 z=\sigma e_1/s,\quad w_\pm=(1\pm z)/2,\quad M=2A-B,\quad g=A-B+C,\quad h=2-D+E,\quad P=h-Ms .
$$
Here $w_\pm$ are interpolation weights, distinct from the radial coordinates $w,w'$. We use the exterior charge only for $s>0$. By [the pairing theorem](../../geometry/README.md), the same-sign or conjugate pairs have products $p\ge u\ge0$, with $p\le U$, $pu=UV=Z$ and therefore $u\ge V$. Their magnitude sums $a,b$ satisfy $a+b=s$, $a\ge 2\sqrt p$, $b\ge 2\sqrt u$. Throughout,
$$
 E_2=p+u+ab,\qquad E_3=pb+ua.
$$
Let $C_\sigma$ be the exterior-cube upper bound for $\sigma e_3$ in [61A](../../bridge/slice/Audit.md). We can replace each product $rr'$ in that formula by $(\lambda r^2+(r')^2/\lambda)/2$ with a positive dyadic $\lambda$ fixed over the shape box. [core.h](core.h) uses this polynomial version, its interval jets and its evaluations at the very same corners. Choosing the weight from approximate central values is harmless because every positive weight works.

Write $F_+,F_-$ for the two raw upper expressions for **kernel minus cost** at the chosen pole and the opposite pole, with the common $|R|ee'$ majorant. At the chosen pole this is
$$
 G+F(\sigma s-ww')+(D-89/100)s^2+A s^3+|R|ee'+PE_2+gE_3 .
$$
The sign identity of [61A](../../bridge/slice/Audit.md) bounds actual kernel minus cost by
$$
 w_+F_+ + w_-F_- -(1-z^2)s^2 d(z)/2 ,
$$
where
$$
 d(z)=\min\{2D+2Asz,\ D+E+Bsz-\delta\},\qquad
 \delta\ge |g|(p-u)/s.
$$
Indeed $|\sigma e_3-zE_3|\le (p-u)Y/s$ there. Use $(p-u)/s\le(\sqrt U-\sqrt V)/2$ or $p/s\le q$ with $q=\min(U/s,s/4)$, taking uniform upper bounds where necessary. We have the independent exterior inequality $E_3-C_\sigma\le p s(1-z)$.

**Reserve lemma.** Suppose $\mu\ge0$ and the chosen pole satisfies
$$
 F_+ -\mu(E_3-C_\sigma)\le-\varepsilon .
$$
It suffices that the opposite unshifted pole satisfies $F_-\le -\varepsilon -t$ where
$$
 t\ge \max_{-1\le z\le1}(1+z)s^2(\mu q-d(z)).
$$
Multiply the exterior inequality by $w_+\mu$ and use $w_+(1-z)=w_-(1+z)$. [UpperSupplement.reserve](Charge.lean) checks the scalar step. Conversely, if $d(z)-\mu q\ge m\ge0$ uniformly, the chosen test may itself spend $m s(s-s_{\rm tr})_+$, where $\sigma e_1\le s_{\rm tr}=\min(H,1+\sigma ww')$. Indeed $s^2(1-z)\ge s(s-s_{\rm tr})_+$. This latter test only needs the opposite unshifted bound $-\varepsilon$.

The [checker](bound.h) uses either the opposite test on the same interval, including the same slice when applicable, or a zero-spend rule with exterior charging enabled on just one sign at that value of $s$. In particular, for stage 2 the negative pole never uses the zero-spend shortcut. For stage 3 the chosen sign depends only on the shape box. At stages 4 and later the two shortcuts on a high box require respectively $s<0.80$ and $s\ge0.80$. All other sign tests are the [original unshifted scalar bounds](../../residual/proof/README.md), including their nonnegative loss. Thus no pair can spend a reserve twice.

When $g\ge0$ there is a useful sharpening. Put $W=\sigma e_3-zE_3$. Since $E_3\le ps$ we have both $E_3-C_\sigma\le ps(1-z)$ and $E_3-C_\sigma+W\le ps(1-z)$. Distinguish $W\le0$ from $W>0$ to get
$$
 w_+\mu(E_3-C_\sigma)+gW
 \le w_+\mu ps(1-z)+\max(0,g-w_+\mu)qY .
$$
[UpperSupplement.skew](Charge.lean) proves this step. Hence for the reserve we can also replace $\delta$ by $q\max(0,g-w_+\mu)$. The resulting upper bound is nondecreasing in $\mu$, since $\mu+\max(0,g-w_+\mu)$ is. Either method reduces to maximizing $(1+z)(c-fz)$ on $[-1,1]$. The maximum is convex in $f$, so checking both endpoints of its interval suffices. Evaluate at both ends of the z interval and include $(c+f)^2/(4f)$ when $f>0$ and the vertex can be interior. The guards $c+f>0$, $3f-c\ge0$ use upper rounding. A stationary point at $-1$ costs zero.

## Three ways to discharge the shifted penalty

For the standard tests put $g'=g-\mu$ and add $\mu C_\sigma$ to the constant. Check $P+g's/2>0$ wherever using the [determinant chord or free vertex](../../residual/analytic/README.md). The determinant slope may be **negative** here. The chord in $Z$ permits either sign. The inverse term in $s$ is still convex at each admissible shape, since its second derivative has the sign of
$$
 864h+(176g'-288M)s=576h+288P+176g's\ge576h-64P>0.
$$
Both unshifted pole tests check $P>0$, whence $P<2h$. No constant bound using the equal-magnitudes formula is needed for the shifted expression.

**Slicing the larger product.** Take $\theta=\sqrt p/s$. On $0\le\theta\le b_0$ we may use $q\le b_0^2s$ in the sense of replacing the bound on $p/s$ by its minimum with $b_0^2s$. On $0.30\le l\le\theta\le b_0\le1/2$ there is a stronger test. Set $x=a/s\ge2\theta$, $v=u/s^2\le\theta^2$. The shifted penalty divided by $s^2$ is
$$
 P(x(1-x)+\theta^2+v)+g's(\theta^2(1-x)+vx).
$$
Its derivative at $2\theta$ is at most $P(1-4\theta+2\theta^2)<0$. By concavity take $x=2\theta$. The part independent of $v$ then has derivative $2(1-3\theta)(P+g's\theta)$. Evaluate at $y=\operatorname{clamp}(1/3,l,b_0)$. With $s\in[s_0,s_1]$, this gives the upper bound
$$
 Ps^2(2y-3y^2)+g's^3 y^2(1-2y)+
 Z\,\frac{\max(0,\sup(P+2g's\theta))}{(l s_0)^2}.
$$
Mode 4 uses the displayed bound. The partitions start with $[0,39/128]$ and cover the rest by five slices of width $5/128$, with optional dyadic quarters. A subinterval can be skipped only when $l s_0>\sqrt U$ is certified throughout. The group with $l=0$ uses the previous determinant chord.

**Beyond the small-multiplier condition.** This removes the need for any moving-product corner optimization on large $s$. If
$$
 k\ge 1+k^2U/s^2,
 \qquad \mu=g+2kP/s\ge0 ,
$$
then
$$
 PE_2+(g-\mu)E_3\le Ps^2/4 .
$$
To see this write $X=a-s/2$. Divide the difference by $P$ and multiply by $s^2$. It becomes
$$
 -(sX-k(p-u))^2+k^2(p-u)^2-(k-1)s^2(p+u)\le0
$$
since $(p-u)^2\le p(p+u)$. [UpperSupplement.beyond](Charge.lean) checks this, including $u=0$. Mode 5 chooses $k$ by a heuristic followed by the explicit directed check. It uses the upper endpoint of $\mu$ for the reserve and the variable $\mu$ in the shape calculation. The additional term $(g-2kM)C_+ +2khC_+/s$ is convex in $s$ on the actual admissible shape. The pure derivative jets and corner intervals include its dependence on shape.


## Differentiating on the determinant boundary

A second reduction matters in the boxes near the balanced contact. In mode 1 write
$$
 d_2=(2D+E+2-3\cdot89/100)/3,\quad d_3=(10A+8B+C)/27,\quad
 a_2=32h/3,\quad a_1=176g/27-32M/3 .
$$
The unshifted scalar bound, omitting constants, is
$$
 f(s)=\sigma Fs+d_2s^2+d_3s^3+Z(a_2/s^2+a_1/s).
$$
On a slab meeting the lower end $L=4Z^{1/4}$, `lowend` verifies positive individual products, zero sign losses and
$$
 \sigma F+2d_2s+3d_3s^2-Z(2a_2+a_1s)/s^3\le0
$$
by directed intervals over the entire enlarged range from the box lower bound on L to the upper slab endpoint. Hence we need only check $s=L$ **at each shape**. If a particular shape has $L$ above that endpoint it contributes no case. At this boundary the exact excess to check is
$$
 G-Fww'+\sigma FL+q_2L^2+q_3L^3+|R|ee',
 \qquad q_2=(5D+3E)/8+3/4-89/100,\qquad
 q_3=(5A+5B+C)/16.
$$
Interpolating this single function retains cancellations that are lost when extending $s$ below its allowed range. Write $t=(1-w^2)/2-d^2-m$ and $q=mt$ on one side, so $Z=qq'$. For a pure derivative along either spectrum set $x=(\partial q)/q$, $y=(\partial^2 q)/(2q)$. In $(w,m,d)$ order the triples are
$$
 x=(-w/t,(t-m)/q,-2d/t),\qquad y=(-1/(2t),-1/q,-1/t).
$$
Then $\partial L=Lx/4$ and $\partial^2L/2=L(y/4-3x^2/32)$. Apply the product rule, with a factor of the coordinate radius for each differentiation. This is exactly the jet calculation in [lowend](bound.h). At all 64 corners the nested square roots are evaluated with both directions of rounding.

## Certificate and scope

The [ledger](ledger/summary.csv.zst) uses [the original tree encoding](../../residual/proof/README.md). Each [preorder tree](ledger/trees.bin.zst) covers the whole shape box pair crossed with its allowed spectral interval. A computational leaf gives the dyadic lower bound $2^{16-\mathrm{tag}}$ on normalized slack. Delegation means the proved contact neighborhood applies, with no uniform positive margin asserted there. The least recorded bound on computed leaves is $2^{-35}$, deliberately capped there whenever an exterior test succeeds. The supplementary count is 9,818,861 nodes, comprising 4,188,625 computational leaves, 299,441 exclusions, 6,325 local delegations, and the internal splits and Taylor refreshes. There is no inference from counts to spectral volume.

For deterministic reverse-sign replay the units digit of `mode` selects the original derivative policy, 1 for retry and 2 for tight retry. The tens digit fixes the test menu, so a different successful test cannot invalidate the recorded hexadecimal margin by stopping earlier. Stage 0 uses the original comparison. Stage 1 permits a positive exterior charge. Stage 2 adds negative charges and slices. Stage 3 introduces the direct allowance and narrower slices. Stage 4 also slices the opposite reserve. Stage 5 uses the skew sharpening. Stage 6 adds multiplier choices. Stages 7 and 8 add the determinant boundary calculation and the large multiplier bound. The [searcher](run.cpp) is provided for inspection. Tree replay checks every accepted box without trusting its split policy.

[replay.sh](replay.sh) takes the full path to the pinned [finster-20261230](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230) directory. It regenerates the coefficient enclosures by [Report 65's adapter](../../bridge/endpoint/adapt.py), including the hash and rational checks. The [preparer](ledger.py) verifies that the supplied IDs are precisely the former exceptions, checks tree topology and summaries, then provides explicit empty entries only outside this supplement. The [native reader](replay.cpp) rebuilds the grid, replays the indicated subdivisions and shape exclusions, verifies both poles from the opposite initial sign to the search, checks the individual dyadic slack exponents and every pair's exact hexadecimal minimum, and exits unsuccessfully for a missing tree. It requires binary64, x86-64 with AVX-512, GCC, OpenMP, Python and zstandard. The [build](../../residual/proof/build) enables dynamic rounding and disables contraction and fast math. Threads check the rounding mode and exceptional status. The [Lean lemmas](Charge.lean) use Lean and Mathlib 4.36.0. The machine arithmetic and traversal are computer-assisted, with no claim of an end-to-end Lean implementation.

The previous [partial upper replay](../../bridge/endpoint/upper.log) and the new [supplement](replay.log) concern disjoint IDs in the very same grid. The old replay intentionally returns failure for the holes it reports. Its source and logs stand unchanged. The corrected proof uses neither the archived fixed-product corner inference nor the suspect real-root enclosure.

## Consequence for arbitrary measures

The [combined manifest](coverage.csv) partitions all $269745$ unordered box pairs, including all $734$ diagonal pairs. [coverage.py](coverage.py) checks the two disjoint lists against the triangular ID formula as well as the exact angular breakpoints and the endpoint coefficient identities. Together these are $6071018$ computed leaves, $389748$ exclusions and $6325$ contact delegations. The coverage hypothesis of [Report 65, equation (1)](../../bridge/endpoint/README.md) can therefore be deleted.

In its coordinates, with $t=\operatorname{tr}x$, $Nw=2$, $Q=(w-1/\sqrt2)^2+4\xi^2+d^2$, every admissible probability law of mean trace one satisfies
$$
 S+\kappa T\ \ge\ \frac{1+9\kappa}{80}\left(\int t_+^2\,d\mu\right)^2
 +\frac{10^{-6}}{256}\left(\int_{t>0}t^2N^2Q\,d\mu\right)^2,
 \qquad 1/8\le\kappa\le7/50 .
$$
Indeed at each endpoint integrate the pointwise comparison on the bounded positive-trace restrictions of Report 65. Independence makes each Gram integral a squared norm. The cost is nonnegative, so exhaustion and monotone convergence give the stated terms even for unbounded laws. Mean trace one gives $\int t_+^2\ge1$. For the minimum this forces $t=1$ almost surely, and the second displayed term forces $Q=0$. The [fixed-spectrum check](../../bridge/endpoint/README.md) and [anticommutation bound](../../geometry/README.md) then permit at most ten words. At $7/50$ the price in units of $1/256$ is $56/25+(1248/25)\sum p_i^2$ there. Its minimum is $904/125$ exactly when there are ten equal masses. This is attained by W. The lower endpoint already has the same equality case. Interpolation is affine, hence the minimizer on the interval is unique up to common unitary. The argument gives no extrapolation below $1/8$ and changes no primitive or supplied objective.
