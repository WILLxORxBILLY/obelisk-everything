# Recovering the full measure without numerical anchors

[Report 27](README.md) · [Tests](recover.py) · [Exact masks and witnesses](recover.json) · [Results](recover.log) · [Formal scope](lean/Lean.md)

## 1. A finite if-and-only-if test

Keep the [same input set and positive law](Free.md) throughout. Allow the original sign slide and its reverse, prescribed advance and the three address displacements, and grant comparison access to the retained indexed names. Distinguish reading a sign from requiring the resulting comparison to lie on the shell. **The new premise is crossing at the following specified readings.** Neither numerical mass, sampling uniformity nor invariance of a measure is assumed.

1. At delay zero keep the four-slide answer. In calculating its defect pool the active addresses into one cell, keeping all flat names. Use 286 alternative flat sign lists. List $i$ gives minus to the 17 names starting at $i$ modulo 286 and plus to the rest. List 269 is the actual mixed-block sign. For lists 269 and 0 also test the complement on the active part only. Require zero crossing error in each case.
2. Use the original flat signs and original 294 names. Require zero **mean** crossing error of the four-slide answers over the 512 delays.
3. Make one further test at delay zero with original flat signs. Keep the same four-slide answer on the same start. Replace the conditioning address $A$ by the address $A'$ in section 3. Require zero crossing error.

**Theorem.** These conditions hold exactly for the full counted measure on all 4,382 raw words. They also work with every delayed crossing required separately in step 2.

**Which distinctions enter?** On an indexed cover the flat indicators are the firing bits of the 269 copies of $012$ and 17 copies of $015$ meeting $E_0$ [as shown in the weight study](../weight/README.md#pullback). Exactly one is present on a flat, none on an early history. Alternate flags use only XOR of these singleton readings. They can also be computed on the retained name. These are additional questions, and they differ from the original mixed-block predicate. The windows are a static list for a certificate. There is no cyclic reuse of input histories. If only passive counter totals are retained, these tests are unavailable. Reversing the active sign uses the [actual complementary displacement](native/Native.md). Pooling changes the conditional projection used to cost the answer. One may compute the address difference first and then forget the original address.

## 2. Eliminate the unknown scale and orientation

At the pooled reading the active mean is $u=u_0$, so its second moment is $u^2$. For flat total $L$ and negative-window mass $s_i$, put $b_i=L-2s_i$. The two disjoint windows at 269 and 0 leave positive mass outside. At least one $b_i$ there is nonzero. Subtracting the two residuals at that list gives
$$
 24ab_i u\big(b_i^2+a^2u^2+a(1-u^2)\big)=0 .
$$
Thus $u=0$. It follows that all $3(b_i^2+a)^2=64a$, so the squared signed contributions agree. This does not assume their orientations.

The masses of the windows must all coincide. Otherwise they take two values $z,L-z$ with $z\le17L/286<L/3$. At a rise between consecutive windows the entering weight is at least $L-2z>z$. Every window containing it must be large. There are 17 such windows. Their total together with the others is at least $17(L-z)+269z>17L$, impossible by double counting. Subtracting consecutive equal sums now gives $x_{i+17}=x_i$. Since $\gcd(17,286)=1$, every flat has the same mass. [Lean](lean/Mass.lean) verifies the argument from the incidence and transitivity hypotheses. The same proof works for width $k$ on $n>3k$ positive weights when $\gcd(n,k)=1$. Without coprimality a positive nonconstant periodic perturbation of period $\gcd(n,k)$ and mean zero escapes.

We now have $b=(126/143)(1-a)$ and a zero baseline $F$ for the original flags. The strictly decreasing equation in [the free-mass result](Free.md) gives $a=4/147$ and $b=6/7$, so every flat weighs $1/294$. Step 2 and the sum of squares then force every conditional phase law uniform. Up to this point the eight positive address weights $w_A$ are completely arbitrary.

## 3. One change of conditioning address detects all seven missing modes

Write $h(i)=(1-f(i))/2$ for the four-slide bit, and take
$$
 g(i)=(h(i+1),h(i+3),h(i+5)),\qquad A'=A+g(i).
$$
All addresses use binary addition. Each coordinate can be written with the original slide in its own direction at its four prescribed times, conjugated by delays and undo. This is a fixed reversible word. It restores phase. The test compares the old sign with the **newly retained** address, not with a record containing both addresses. It is a different observation of the same prepared input. Each sign may be computed in a separate script on the common input law. No online measurement of a probability is needed to define it.

At this stage the joint active law is $w_A/512$. For each newly retained $y$, the signed numerator of its active mean is
$$
 n_y=\frac1{512}\sum_i f(i)w_{y+g(i)} .
$$
The overall active mean is zero. At $F=0$ crossing holds iff the second moment vanishes, equivalently all $n_y=0$. Write $\widehat w_\lambda=\sum_y(-1)^{\lambda\cdot y}w_y$. The binary character transform gives
$$
 512\widehat n_\lambda=C_\lambda\widehat w_\lambda,\qquad
 C_\lambda=\sum_i f(i)(-1)^{\lambda\cdot g(i)} .
$$
For the selected readings, in low-bit-first order 0 through 7, the [exact sums](recover.log) are
$$
 (0,16,44,-4,20,4,8,-8).
$$
Every nonconstant component must therefore vanish. Character inversion forces $w_A=1/8$. The active atom mass is $1/150528$. Conversely under those masses the conditional phases are uniform in both records by translation, all alternate flag lists have the same depth and every required crossing holds.

This gives the necessary and sufficient condition for **any** list of such routing tests. Each nonzero mode must occur with nonzero coefficient in at least one test. Otherwise perturb the uniform weights by a small multiple of the missing character. The old observations pass and all requested $n_y$ stay zero. Within one test built from fixed-direction binary slides at least three independent directions are necessary. A character annihilating their span has zero coefficient by balance. The offsets $1,3,5$ achieve that bound and the earliest final offset among three writes of shifted four-slide bits with nonnegative delays. The [search](recover.py) checks every shorter triple. Using individual original sign bits instead, offsets $1,2,4$ work. No claim of minimal total physical word length is needed.

**Stability at this stage.** Let $p_y$ be the mass of the new address conditional on activity. Then $v'=\sum n_y^2/p_y$. Since $p_y\le1$, Parseval gives $v'\ge(4/512)^2\|w-1/8\|_2^2$. The routed residual is at least $58a v'$. This estimate assumes the first two stages have held exactly.

## 4. Sharp cost of flat identification

In a family of tests with pure flat labels, no movement of flats, and balanced active responses inside every displayed active cell at the counted law, let $B$ be the matrix of flat sign rows. Every row that passes at the target has 17 or 269 minus signs. Negate a row for the following linear algebra if necessary, so $B1=252\,1$. This orientation choice is used solely on alternatives with uniform active law.

**Full column rank is necessary even locally.** Suppose $Bz=0$ for nonzero $z$. If $\sum z_i=0$, perturb the flat masses by a sufficiently small multiple of $z$. Otherwise move to a nearby rational point $(a,b)$ on the [uniform-phase curve](lean/Lean.md) and set
$$
 x=\frac b{252}1+
 \frac{1-a-286 b/252}{\sum z_i}z .
$$
These masses sum to $1-a$, are positive near the old law and every requested squared contribution is $b^2$. All such readings cross. This proves that at least **286 distinct flat sign directions**, including the original, are needed in this class. It applies even if every active control in the class is tested. The window family attains the bound. [The explicit kernel](recover.json) misses only window zero, and rotation moves that omission to any desired list. This is a bound on distinct flat sign directions, not on the number of gates, sessions or scalar statistics in other experiments.

Full rank alone can fail for unsigned crossings. Give every positive flat relative weight 4 and every negative one 67. The original signed total is $-63$ in these units. **Every** one-for-one interchange of opposite signs gives $+63$. Normalize the flat proportions and solve the unique positive shell equation for the active mass, using uniform active phase and address. Even all 4,573 such interchanges then pass. Their differences span the zero-sum space by connectedness and the original row has nonzero sum. A double interchange gives $189$ and breaks the equality. This explains the need for the unsigned window proof. With the original fair signs already supplied, the 286 flat tests alone suffice and the same lower bound applies.
