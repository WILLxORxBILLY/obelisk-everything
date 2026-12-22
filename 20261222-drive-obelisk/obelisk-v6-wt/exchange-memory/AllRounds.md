# A recovery bound independent of the number of rounds

**Written theorem.** Fix $n\ge1$ and any $2^{64}$ distinct rational starting ports in the restricted family. Allow a separate decoder per backup label, arbitrary fixed rational constants, the four final wires, free copying and reuse, and at most ten ternary exchanges with the coincident-anchor rule. A single label can recover the starting port correctly on at most **4,076** starts. Exact recovery thus requires **at least 53 fixed backup bits** for every positive round count.

The statement uses the simultaneous round and straight-line decoder of [Uniform.md](Uniform.md). The proof uses two bounds established there on the decoder as a function of its input port $u$. Its ordinary output is a rational projective function of degree at most $416$. At most $728$ values of $u$ can differ from that formula. Both bounds concern the decoder alone, so they apply unchanged to later rounds. Here the additional task is to count solutions of the ordinary recovery equation without a bound growing like $3^n$.

## A sparse equation in one complex coordinate

Multiply rational projective ports as complex numbers modulo rational rescaling. Put $J[a:b]=[-b:a]$. The record after $n$ rounds on the restricted family is

$$
(u,Ju,u^{-1},J(u^{-1})),\qquad u=x^e,\qquad e=(-3)^n.
$$

Indeed the first port becomes $x^{-3}$ and the other ports keep this same form at every round. Use the fractional linear coordinate

$$
z=\phi([a:b])=\frac{a+ib}{a-ib},\qquad i^2=-1.
$$

The coordinate is injective, finite and nonzero on the entire rational projective line, including $[0:1]$. It takes multiplication to ordinary multiplication in $\mathbb Q(i)$. In these coordinates the ordinary decoder is a fraction $P/Q$ with coefficients in $\mathbb Q(i)$ and both polynomial degrees at most $D=416$. This follows by composing on both sides with invertible fractional linear maps, or directly by substituting linear forms in its homogeneous representation. The image of a rational input port is a rational port, so the denominator in this coordinate is not identically zero.

Each ordinary success satisfies

$$
P(z^e)-zQ(z^e)=0.
$$

Multiply by a suitable power of $z$ to clear negative exponents. The resulting polynomial $f$ is nonzero. Before the common shift, its exponents have the forms $ej$ and $ej+1$ for $0\le j\le D$, two disjoint sets because $|e|\ge3$. It has at most $K=2D+2=834$ nonzero terms, independently of $n$.

## Four residue classes

For a nonzero rational $r$ let $v_3(r)$ be the exponent of 3 in the numerator minus that in the denominator, and set $v_3(0)=+\infty$. On $\mathbb Q(i)$ put

$$
v(a+ib)=\min(v_3(a),v_3(b)),\qquad
\mathcal O=\{c:v(c)\ge0\}.
$$

Reduction of both components modulo 3 is defined on $\mathcal O$. It gives a field of nine residues because $t^2+1$ has no root modulo 3. Factoring out the largest power of 3 from each nonzero factor before multiplication shows $v(cd)=v(c)+v(d)$, since the two nonzero reductions have a nonzero product. Addition never decreases the smaller valuation.

Choose integer coordinates $a,b$ for a starting port with at least one coordinate prime to 3. Both $a+ib$ and $a-ib$ have valuation zero, so $z$ is a unit. Its conjugate is $1/z$, and its residue has norm one. The solutions of $A^2+B^2=1$ modulo 3 are exactly $(\pm1,0)$ and $(0,\pm1)$. Every starting coordinate is therefore uniquely of the form

$$
z=z_0(1+3s),\qquad z_0\in\{1,-1,i,-i\},\quad s\in\mathcal O .
$$

## At most 837 roots in each class

Fix $z_0$. Write $f(z)=\sum_{j=1}^k c_j z^{a_j}$ with $1\le k\le834$ distinct nonnegative integer exponents and nonzero coefficients. For every integer $r\ge0$ put

$$
m_r=\sum_j c_j z_0^{a_j}a_j^r,\qquad
b_r=\sum_j c_j z_0^{a_j}a_j(a_j-1)\cdots(a_j-r+1).
$$

At $r=0$ both factors depending on $r$ are one. The first $k$ ordinary moments $m_0,\ldots,m_{k-1}$ cannot all vanish. Their coefficient matrix is Vandermonde on the distinct exponents in characteristic zero. Put $h=\min_{0\le r<k}v(m_r)$.

* Every $m_r$ has valuation at least $h$. In fact the monic integer polynomial $\prod_j(T-a_j)$ supplies an integer linear recurrence of order $k$ for the moments by evaluating it at each $a_j$, multiplying by $c_j z_0^{a_j}a_j^r$, and summing.
* Every $b_r$ also has valuation at least $h$, and equality holds for some $r<k$. The falling products are monic integer polynomials of degree $r$. Thus each $b_r$ is $m_r$ plus an integer combination of lower moments. The triangular change of basis has an integer inverse by successive substitution.

By the finite binomial expansion, the coefficient of $s^r$ in $f(z_0(1+3s))$ is $3^r b_r/r!$. Define

$$
w(r)=r-v_3(r!)=r-\sum_{j\ge1}\lfloor r/3^j\rfloor.
$$

The sum counts the multiples of each power of 3 in the factorial. Some coefficient with $r<k$ has valuation at most $h+420$, whereas every coefficient with $r\ge838$ has valuation strictly greater than $h+420$. Here are the integer checks behind those cutoffs.

* $\max_{0\le r\le833}w(r)=420$, reached at $r=833$.
* For $r=834,\ldots,840$ the values are $420,421,422,420,421,422,422$.
* For $r\ge841$ the geometric sum gives $w(r)\ge r/2>420$.

A direct reproduction of the finite part in Python uses only integer arithmetic.

~~~python
def weight(r):
    result = r
    while r:
        r //= 3
        result -= r
    return result

assert max(weight(r) for r in range(834)) == weight(833) == 420
assert [weight(r) for r in range(834,841)] == [420,421,422,420,421,422,422]
~~~

Divide the polynomial in $s$ by 3 raised to its smallest coefficient valuation. The coefficients now belong to $\mathcal O$, and reduction modulo 3 gives a nonzero polynomial of degree at most 837. To count original roots, factor out each distinct root $s_j\in\mathcal O$ by monic division in $\mathcal O[s]$. After each division all remaining distinct roots are still roots of the quotient because the ring has no zero divisors. The resulting product of monic linear factors retains its full degree after reduction, even if roots coincide there. It divides the nonzero reduced polynomial. Hence there were at most 837 distinct roots in this residue class.

## Count labels

The four classes permit at most $4\cdot837=3{,}348$ ordinary starts. Each exceptional value of $u$ permits at most one further successful start for a fixed label, since $u$ fixes the entire decoder input. Thus the number of successes per label is at most

$$
3{,}348+728=4{,}076<4{,}096=2^{12}.
$$

With 52 backup bits this covers strictly fewer than $2^{64}$ starts. The count is uniform over all positive round numbers. The one-round argument in [Uniform.md](Uniform.md) gives a stronger bound when $n=1$. The proof here needs rational starts and rational decoder constants. It makes no claim about arbitrary real ports, approximation, or the cost of preparing constants.
