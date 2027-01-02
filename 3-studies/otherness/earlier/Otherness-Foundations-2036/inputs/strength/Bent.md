# Nine bits with a usable answer to every question

## The Bent Sign Theorem

For eight generators, fix any two-dimensional menu subspace $H$ of parity questions. A four-bit record on the left and a five-bit record on the right achieve the following strengths on each row. All writing randomness disappears before the question arrives.

| Questions | Number | Strength | Probability of a correct parity |
|---|---:|---:|---:|
| Nonzero menu masks | 3 | $1$ | $1$ |
| Stronger outside masks | 36 | $1/9$ | $5/9$ |
| Remaining masks | 216 | $1/18$ | $19/36$ |

Thus **nine total classical bits are optimal** at every required floor $0<\eta\le 1/18$ under the public clock and the three-question probability cap $\lambda_2=1/3+1/1378$, or any looser cap. The minimum run costs $9\cdot175927=1583343$ reserved bit uses. These claims include the optional requirement of strictly positive selection probability for every mask. The largest attainable floor at nine bits is left open.

### Why nine lines help

Choose coordinates on the mask space $H\oplus W$, with $H=\mathbf F_2^2$ and $W=\mathbf F_8^2$. The nine one-dimensional spaces over $\mathbf F_8$ partition the 63 nonzero vectors of $W$ into sevens. Each row secretly picks one line uniformly. The right record can carry all three binary coordinates of that line alongside two menu bits. The left record has only two extra bits. One of their three parity signs carries a linear character exactly. A quadratic sign with flat Fourier magnitudes on a plane, called a bent sign, supplies the other two signs together with its product with the first. Across them the six remaining line questions each have magnitude $1/2$.

There is a further constraint. The reader has no line label. The finite construction below arranges that exactly one writing branch contributes to each outside answer. Averaging over the nine branches then gives $1/9$ and $1/18$.

### Coordinates and certificate

Use $\mathbf F_8=\mathbf F_2[X]/(X^3+X+1)$ with coefficient bits in increasing degree order. Label the nine line maps by $L_i(a)=(a,ia)$ for $i=0,\ldots,7$ and $L_8(a)=(0,a)$. The integer notation represents binary coordinate vectors, with the low bit first. Every outside mask is uniquely $(h,L_i(a))$ with $a\ne0$.

For an input $x$ write $u(x)\in\mathbf F_2^2$ and $v_i(x)\in\mathbf F_2^3$ for its evaluations on the menu basis and line basis. In particular the mask $(h,L_i(a))$ acts by $h\cdot u(x)+a\cdot v_i(x)$ modulo two. Write $\chi_b(v)=(-1)^{b\cdot v}$.

The following certificate supplies one row per line. The last two columns list the images of the standard basis for binary linear maps $B_i:\mathbf F_2^2\to H$ and $C_i:\mathbf F_2^3\to H$.

| $i$ | $\ell$ | $w$ | $(r,s,t)$ | $B_i$ | $C_i$ |
|---:|---:|---:|---|---|---|
| 0 | 3 | 1 | 3,2,1 | 2,0 | 0,1,3 |
| 1 | 7 | 2 | 1,2,3 | 1,2 | 2,0,0 |
| 2 | 4 | 4 | 1,2,3 | 3,1 | 2,3,1 |
| 3 | 3 | 6 | 3,2,1 | 2,2 | 3,3,1 |
| 4 | 3 | 1 | 3,1,2 | 1,2 | 0,1,1 |
| 5 | 2 | 7 | 2,1,3 | 2,3 | 0,3,1 |
| 6 | 3 | 5 | 2,3,1 | 2,1 | 2,2,3 |
| 7 | 5 | 4 | 3,1,2 | 1,0 | 2,3,0 |
| 8 | 6 | 2 | 1,3,2 | 0,3 | 1,0,2 |

Within row $i$, we have $w\cdot\ell=1$ and $r,s,t=r+s$ are all the nonzero two-bit labels. Take $p,q$ to be the first two nonzero members of $w^\perp$ in increasing integer order. They form a basis of this plane. Define the two-bit function $F_i$ by
$$
r\cdot F_i(v)=\ell\cdot v,\qquad
s\cdot F_i(v)=(p\cdot v)(q\cdot v).
$$
For each output label $z$ put $f_{i,z}(v)=\chi_z(F_i(v))$. The identity
$$
(-1)^{ab}=\frac{1+(-1)^a+(-1)^b-(-1)^{a+b}}{2}
$$
shows the Walsh supports and magnitudes of $f_{i,r},f_{i,s},f_{i,t}$ are respectively $\{\ell\}$ at one, $w^\perp$ at one half, and $\ell+w^\perp$ at one half. For $a\ne0$ choose $z_i(a)=r$ if $a=\ell$, otherwise $t$ if $w\cdot a=1$, and $s$ in the remaining case. The only unchosen nonzero coefficient at a nonzero input frequency is the one at $a=\ell$ in $f_{i,t}$.

### Encoding, decoding and cancellation

On a hidden uniform line $k$ draw fresh common independent uniform pads $P,Q$ of two and three bits. Each station computes $U=u(x)+P$, $V=v_k(x)+Q$ on its own input. The two records, evaluated respectively at the left and right inputs, are
$$
\big(U,F_k(V)+B_k^\mathsf{T}U\big),\qquad
\big(U,V+C_k^\mathsf{T}U\big).
$$
Their first two bits answer all menu questions perfectly by taking the indicated parity at each station and multiplying the signs. For an outside mask $(h,L_i(a))$ let $z=z_i(a)$. Apply the two local parity labels
$$
(h+B_i z,z),\qquad (h+C_i a,a).
$$
Multiply one sign by the sign of the known Fourier coefficient $\widehat f_{i,z}(a)=2^{-3}\sum_v f_{i,z}(v)\chi_a(v)$.

Averaging the product over $P$ gives zero unless
$$
B_k z+C_k a=B_i z+C_i a .
$$
Averaging over $Q$ contributes $\widehat f_{k,z}(a)\chi_a(v_k(x)+v_k(y))$. To check that the wrong branches disappear, fix $a\in\{1,\ldots,7\}$. The nine pairs
$$
\big(z_i(a), B_i z_i(a)+C_i a\big)
$$
are distinct, and none equals $(t_k,B_k t_k+C_k a)$ for any row $k$ with $\ell_k=a$. Both claims are direct finite checks of the table. [Bent.py](Bent.py) verifies all seven cases and independently evaluates the two stored records for every mask and input difference. Thus $k=i$ alone survives. Its menu factor is exactly $\chi_h(u(x)+u(y))$. After sign correction the desired parity has coefficient $|\widehat f_{i,z}(a)|/9$. Each line gives four choices of $h$ at $a=\ell$ and 24 other masks, proving the counts.

### Storage and decisions

Use these records after a basis change on each row of the [three-question schedule](Ladder.md). The questions in that schedule all receive strength one. The balanced column totals and the [unequal vote bound](Clock.md) therefore attain the clean 95% count. If positive probability for every question is required, replace each draw by a uniform one with probability $10^{-13}$. The total chance of any replacement is at most $175927\cdot10^{-13}$, below the certified clean success slack in the schedule proof. This leaves every individual strength unchanged. Finally the [rank and trial bounds](Clock.md) require at least nine total classical bits and at least 175,927 rows even when the strength floor is arbitrarily small and positive. This proves the stated optimum. $\square$

