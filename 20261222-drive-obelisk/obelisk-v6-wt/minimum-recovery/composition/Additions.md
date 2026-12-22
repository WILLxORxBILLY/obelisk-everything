# Four fixed additions recover the whole record

Take the [comparison score](../local-reversal/README.md) on four named bins in order 00, 01, 10, 11. Let the unknown record $p$ and the known reference $b$ have positive integer entries. Write $t=\sum p_i$, $s=\sum b_i$, and

$$
Q(x)=(\textstyle\sum x_i)^2-\sum x_i^2,\qquad
K(p,b)=1+\frac{2Q(p-b)}{3ts}.
$$

An experiment specifies a nonnegative integer vector $c$ and returns the exact score $K(p+c,b)$. Each query uses the same original $p$. These are comparisons of sums. No time parameter, update rule or trajectory enters.

**The minimum is four scores** when all additions are chosen in advance, the reference stays fixed and the unknown record may be arbitrarily large. The same result holds with positive real records and real additions. Consequently two records agree under every such addition exactly when they are equal.

## What the extra token reveals

For $b=(12,4,1,1)$ the records $p_+=(30,4,1,1)$ and $p_-=(6,4,1,1)$ both score 1. Each difference from $b$ occupies just bin 00, so its $Q$ vanishes. An added 01 token creates two ordered cross terms. They sum to $36$ for the excess and $-12$ for the deficit. The new scores are $115/111$ and $113/117$.

Single tokens do not always suffice in the real model. For the same reference, $b$ and $b-\frac12\mathbf 1$ both score 1 under each of the four single-token additions.

## A fixed panel and its inverse

Let $e_i$ be the unit vector of bin $i$. Add $s$ tokens to that bin and take the four readings $k_i=K(p+s e_i,b)$. In the example they are $(1,13/9,13/9,13/9)$ and $(1,11/15,11/15,11/15)$.

Write $T=t+s$, $d=p-b$, $\bar k=\frac14\sum k_i$ and $z_i=k_i-\bar k$. All four denominators coincide. Expanding $Q(d+s e_i)=Q(d)+2s(t-s-d_i)$ and averaging gives

$$
\frac{3sT}{2}\bar k=Q(d)+3ts=Q(p)+Q(b)+ts+2p\cdot b>0,
\qquad z_i=-\frac{4}{3T}\left(d_i-\frac{t-s}{4}\right).
$$

Substitute the centered differences into $Q(d)=\frac34(t-s)^2-\sum_i(d_i-(t-s)/4)^2$. This gives $T(1-\frac34\sum z_i^2)=2s\bar k>0$. Thus the inverse is everywhere defined.

$$
T=\frac{2s\bar k}{1-\frac34\sum z_i^2},
\qquad p_i=b_i+\frac{T-2s}{4}-\frac{3T}{4}z_i.
$$

## Every three fixed additions fail

For arbitrary $c_1,c_2,c_3$, choose a nonzero $v$ perpendicular to $\mathbf 1,c_2-c_1,c_3-c_1$. Three homogeneous linear equations in four unknowns admit such a vector. For integer additions, solve over the rationals and clear denominators.

Set $p_\pm=b-c_1+L\mathbf 1\pm v$ for a large enough integer $L$ to make both records positive. They have equal total. For each $j$, put $g=L\mathbf 1+c_j-c_1$. Then

$$
Q(g+v)-Q(g-v)=4\left[(\textstyle\sum g_i)(\textstyle\sum v_i)-g\cdot v\right]=0.
$$

Hence both records give identical replies to all three queries. Repeating a query covers panels with fewer readings.

The result assumes the ability to combine records by binwise addition and identify the same bin across experiments. It supplies no reason why nature would implement these operations. The minimum concerns the number of fixed readings. Token cost, adaptive experiments, bounded populations and measurement error are separate questions.

## Checks

Run `python3 -B additions.py` here with SymPy 1.14.0. The [checker](additions.py) expands the polynomial identities, exercises the inverse on 6,561 integer records, and constructs collisions for 680 small panels and all four deletions. The unrestricted lower bound uses the linear argument above. [Saved output](additions.log)
