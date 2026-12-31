# B · A staircase bound and its arithmetic obstruction

**Theorem.** For all $Q\ge4$,
$$
  K(Q)\le 4\lfloor Q/2\rfloor .
$$
Thus neither the old $2Q+2$ endpoint nor the odd endpoint $2Q$ survives. This is an upper envelope. It does not imply a four-unit jump at every even mass. The proof uses [08 A](../08/Orders.md) through its four-atom theorem and [A](Five.md). It is a written argument.

Cancel common cells and write $q$ for either remaining mass. Take $r=2\lfloor q/2\rfloor$ and suppose all tests through $2r$ vanish, with $q\ge6$. For a cell put $h=xy,\ s=x^2+y^2$. The available moments include $h^j s^l$ whenever $j+l+(j\bmod2)\le r$. Thus the product multisets agree by Newton through $q-1$ and their total product. There are $t$ distinct products. At each product write $D_l(h)$ for the difference of the two local $l$th power sums in $s$.

## Only one repeat can matter

Let $P(X)=\prod_h(X-h)$ over **distinct** products. Orthogonality of $D_l$ to $1,h,\ldots,h^b$ is equivalent to
$$
 D_l(h)=A_l(h)/P'(h),\qquad \deg A_l\le t-b-2
$$
when $b\le t-1$, with negative degree meaning zero. This is Lagrange interpolation and a dimension count. More moments can only strengthen it.

For $l=1,2$ use $b=r-2$. If $t<r$ then $D_1=0$. A singleton product is impossible, since $h,s$ determine the triangular atom. In general if $D_1=0$, recover higher powers in increasing order. At step $l$ groups of multiplicity below $l$ are already determined, leaving at most $\lfloor q/l\rfloor$ unknowns. The required $j$ end at $\lfloor q/l\rfloor-1$ and fit the budget for $2\le l\le q-2$ since $l+\lfloor q/l\rfloor\le q-1$ for $q\ge6$. At $l=q-1,q$ the only remaining possibility has one product, which already determines the cells given the row labels. Equivalently, as soon as a group is recovered it contradicts disjointness. Hence $t=r$ or $t=q=r+1$.

## The quadratic constraint

At a singleton write $v=s_+-s_-\ne0,\ u=s_++s_-$. When $t=r$, $A_1$ is a nonzero constant and $A_2$ constant. Put $U=A_2/A_1$. The margins give
$$
 \sum_h D_1(h)/h^2=0,\qquad \sum_h D_2(h)/h^4=0 ,
$$
by summing inverse squares and fourth powers of endpoints, using matched products. Here $U>0$ by any singleton. Expanding $1/P(X)$ at zero in partial fractions gives $p_1=p_3=0$ for $p_j=\sum_h h^{-j}$. Indeed the coefficients of $X$ and $X^3$ vanish and the complete homogeneous cubic is $(p_1^3+3p_1p_2+2p_3)/6$.

In fact $16\mid t$. Write $1/h=1+4a_h$ in $\mathbb Z_2$. Then $\sum a_h=-t/4$ and
$$0=p_3=-2t+48\sum a_h^2+64\sum a_h^3.$$
First $8\mid t$ by reduction modulo 16. Then $\sum a_h^2$ is even, giving $16\mid t$. In particular the following interpolation has ample nodes.

Center $s$ at $U/2$. At singletons the two values are opposites. For centered powers $l=3,4,5$ the interpolants have degrees at most $2,2,4$ respectively, by $b=r-4,r-4,r-6$. On the singletons, dividing by $D_1$, these three centered differences are $R(h)/4,0,R(h)^2/16$ for a rational polynomial $R$ of degree at most two, with $R(h)=v^2$. These identities also hold at a possible double group by interpolation from $t-1$ singletons.

At that group the centered squares agree as multisets by powers two and four. Disjointness forces positive values $a,b$ and negative values $-a,-b$, all nonzero, $a+b\ne0$. The cubic and fifth identities imply
$$ (a^5+b^5)(a+b)-(a^3+b^3)^2=ab(a-b)^2(a+b)^2=0 .$$
Hence $a=b$. The only possible repeat is an exact duplicate on each side, with $v^2=R(h)$ still true **per copy**.

Now take $t=q=r+1$ odd. $A_1,A_2$ have degree at most one. $A_1$ cannot be constant, by the same reciprocal-square equation since $p_1$ is odd. $A_3,A_4,A_5$ have degree at most $3,3,5$. These are uncentered. At each node,
$$ A_4 A_1^2=2A_2 A_3 A_1-A_2^3 .$$
Both sides have degree at most five, so this holds identically. At the root of $A_1$ it forces $A_2=0$. Thus $u=U$ is constant. Center as before, denoting the new interpolants by $C_l$. The singleton identity $C_3^2=C_5 A_1$ holds globally by degree six and $q\ge7$. Thus $A_1$ divides $C_3$ and again $v^2=R(h)=4C_3(h)/A_1(h)$ is quadratic or lower.

Write $A_1(X)=c(1-p_1X)$ by the inverse-square equation (expand $A_1/P$ at zero). The inverse-fourth equation gives $p_3=p_1^3$ by the same cubic formula. Expanding $1/h=1+4a_h$ shows $q^3=q\bmod 32$. The linear contribution to $p_3-p_1^3$ is $12(1-q^2)\sum a_h$, and the quadratic difference is divisible by 32 since $\sum a_h^2\equiv q(\sum a_h)^2\bmod2$. Hence $q\equiv\pm1\bmod16$. In particular $q=7$ is excluded.

## From a quadratic to four terms

In every remaining case we have $q$ copies counting multiplicities, with
$$ \sum_i v_i h_i^j=0\quad(0\le j\le r-2),\qquad v_i^2=R(h_i).$$
For even $q$ all products are distinct. At the first two sorted products $|v_2|>|v_1|$ by the reciprocal derivatives, and the analogous strict inequality holds from the other end. Thus $R$ is strictly concave. For odd $q$ a constant or linear $R$ would kill all odd power sums of $v$ through $q$ by substitution, impossible by Newton since the odd number of nonzero values would be symmetric under negation.

Write $R(h)=A(h-b)^2+C$ with $A\ne0$. If $A>0$, the two real lists $h-b\pm v/\sqrt A$ have equal power sums through $r-1$ by binomial expansion and product per pair $-C/A$. If $C=0$, each pair has exactly one nonzero entry. Neither list can have just one nonzero entry, since equality of powers two and four would force the other list to have just one as well. Both have nonzero entries by the second moment. Thus at most $q-2$ nonzero entries per list remain. Pad by zeros and use Newton. Equality is impossible since $q$ is odd.


For $C\ne0$ the two lists are related by scaled reciprocation. Their monic polynomials agree in the leading coefficients down to degree $q-r+1$. If their constants agree, reciprocation gives equality everywhere. This is impossible because the pair of reciprocal entries determines $h$ and repeated copies have the same orientation. Otherwise every shared intermediate coefficient whose reciprocal partner also agrees must vanish, by the formula for elementary functions of inverses. Thus the polynomial has terms only at $q,q-1,1,0$. Descartes' rule in the two signs permits at most six real nonzero roots counted with multiplicity.

For $A<0$ take instead $z_i=h_i-b+v_i/\sqrt A$ in an imaginary quadratic field. They all have the same positive squared radius $-C/A$, with conjugates as reciprocal partners. The same proof applies, including impossibility of equality. For even $q$ the only terms are at $q,0$. The regular polygon would have distinct rational real parts. The recurrence on three consecutive real parts makes $2\cos(2\pi/q)$ rational (choose nonzero middle term), hence integral as an algebraic integer. This is impossible for $q\ge16$.

## Odd mass and the local root count

The only remaining case has $q\equiv\pm1\bmod16$, and a monic polynomial with exponents among $0,1,q-1,q$ split completely in a quadratic field. Its roots have common complex modulus. The first $q-2$ power sums are real and equal to the corresponding powers of their sum $S$, by the missing intermediate coefficients. In particular the coefficient of degree one is determined by the constant and the conjugate sum via scaled reciprocation.

Here are details of the local bound. Embed into a completion over 2 with $v(2)=1$. Within a single valuation class, take a root $z_*$ and consider ratios $z/z_*$ satisfying $v(z/z_*-1)>1$. At most **four** roots lie in this ball, counting multiplicity. Indeed choose $\pi$ of least valuation above one (2 or $3/2$ in valuation units). Substitute $z=z_*\exp(\pi T)$, $T$ integral. The logarithm covers the ball and the derivative never vanishes. The new series has coefficient $\pi^j W_j/j!$, with $W_j=\sum_e c_e z_*^e e^j$ over the four exponents, including $0^0=1$. The integral monic recurrence with these four characteristic roots bounds $v(W_j)$ below by the minimum $w$ of the first four valuations, finite by Vandermonde. Some coefficient through degree three has valuation at most $w+3v(\pi)-1$. For $j\ge5$, $jv(\pi)-v(j!)>3v(\pi)-1$ by the binary factorial formula (check 5 and 6 directly). The last index of maximal absolute coefficient is therefore at most four. The root bound follows by division by $T-a$ for each integral root, which decreases this last index by one. This also handles multiplicity.

* In a split completion $\mathbb Q_2$, each valuation has at most two balls, by units modulo four. If several valuations occur, at least $q-2$ roots have the same valuation. Indeed sort valuations increasingly. At each strict break after $j$ roots the $j$th elementary sum has a unique term of minimum valuation, so breaks are possible only at 1 and $q-1$. Hence $q\le10$.
* In a quadratic local field conjugation preserves valuation, so there is just one class. In the ramified case there are four unit classes modulo the cube of the maximal ideal, hence $q\le16$. In the unramified case all ratios have norm one, with three possible residues in $\mathbb F_4^\times$ and at most two lifts per residue modulo four. Indeed a norm-one ratio $1+2u$ requires residue trace zero for $u$. Hence $q\le24$.

This leaves 15 or 17. In either quadratic completion, normalize all roots by $z_*$. Their ratios are units and their sum is a unit too, by the sixth power identity reduced modulo the maximal ideal. In the unramified case every unit has sixth power one modulo four, by cubing then squaring. In the ramified case every unit has fourth power one modulo four, by squaring twice from valuation at least $1/2$ of the difference from one. The corresponding power sum identity therefore gives $q\equiv1\bmod4$, excluding 15. For 17 only the unramified case remains. Normalize again by dividing all original roots by $S$. The sum is one and the common norm is a rational 2-adic unit. Modulo two the polynomial factors as
$$
  (Z+1)(Z^{16}+c)
$$
because the coefficient of $Z$ reduces to the constant by reciprocation. This has at most two distinct residue roots. Each residue allows at most two balls of four roots, giving at most sixteen, a contradiction. This completes the proof.

## A two-way growth reduction

Let $E(m)$ be the maximum ordinary equal-power degree of distinct integer multisets of length $m$, allowing repetition. Then
$$
 2\left\lceil (E(\lfloor Q/2\rfloor)+1)/2\right\rceil+2
 \ \le K(Q)\ \le 2E(Q)+4 .
$$
For the lower bound translate a collision to positive labels, send $i$ to distance $2i+4$, and tensor its difference with the difference of columns 0 and 1. The first surviving row power is at least $E+1$ and the matching column power costs at least two for even rows, three including surcharge for odd rows. For the converse an order $K$ annihilates every polynomial in $h,s$ through total degree $K/2-2$. Project by $s+ch$ injectively on this finite support, avoiding at most $\binom{2Q}{2}$ forbidden integer slopes, and pad lists equally.

Thus the lower and upper logarithmic growth exponents (liminf and limsup separately) coincide with those for ordinary Prouhet–Tarry–Escott collisions. A uniform improvement to the square-root exponent on either side transfers. The [08 counting argument](../08/Orders.md) gives the square-root lower bound. This reduction and the staircase do not determine the growth exponent or a universal offset cutoff.
