# One live wire can recover at most four ordinary starts

**Written result.** Let the initial port be any rational projective point $x$. Take any positive number $n$ of the simultaneous rounds on the restricted family. Write $u=x^{(-3)^n}$ using projective complex multiplication. The four returned ports are $u,Ju,u^{-1},J(u^{-1})$.

For each fixed auxiliary label, a decoder starts with **one** of these wires. In each of at most $L$ exchanges it replaces its current wire $v$ by $S_{a,b}v$ or $S_{a,v}b$ with fixed rational ports $a,b$. The anchor order is immaterial. Constants and the program can depend on the label. The argument also covers a constant decoder. The required answer is $x$.

For every such program, independently of $n$,

$$
\#\{x\text{ decoded correctly}\}\ \le\ L+4.
$$

On the class of slopes congruent to zero modulo 17 the bound improves to $L+2$ for odd $n$. The first bound applies to the entire rational line. Both concern one live occurrence of the data per step. A gate combining two data-dependent wires, or reusing an earlier data-dependent value as another operand, need not satisfy the proof.

## From a program to one fractional linear map

The four starting choices are fractional linear in $u$, with determinants $1$ or $-1$ up to nonzero rational squares. A fixed exchange is a conjugate of negation, or the identity if the anchors agree. If $a=b$, the step $S_{a,v}b$ is constant, so all subsequent answers are constant. Otherwise, in coordinates sending $a$ to infinity and $b$ to zero, that step sends every finite $v$ to $2v$. At infinity the coincident anchors return zero.

It follows by induction that a nonconstant program agrees with a fractional linear map $M$ except at at most $L$ initial values of $u$. Each new moving-anchor gate adds at most the one preimage of its exceptional point under the preceding fractional linear map. The determinant of $M$ is $\pm2^k$ times a nonzero rational square for some integer $k\ge0$. A fixed label can recover at most one start per exceptional $u$.

Call a solution of $M(u)=x$ an ordinary success. In the slope coordinate $r$, one forward round is

$$
T(r)=\frac{r^3-3r}{1-3r^2}.
$$

For $n=1$, the ordinary success equation has projective degree at most four and is nonzero since a cubic map cannot be the inverse of a fractional linear map. The argument below proves the same cap for every $n\ge1$. It uses only arithmetic on rational numbers.

## Why five ordinary successes are impossible

For a nonzero rational number $z$, let $v_3(z)$ be the exponent of 3 in its numerator minus the exponent in its denominator. Use projective representatives with integer coordinates, at least one prime to 3. Their reductions lie in the four-element projective line over the field with three elements. For distinct ports $x,y$ write

$$
\delta(x,y)=v_3(\det[x\ y]).
$$

Changing between the indicated representatives leaves this number unchanged. It is positive exactly when the reductions agree. Multiplication by any one projective point preserves it since the determinant of the multiplication matrix is $a^2+b^2$, a unit modulo 3 for every such representative $[a:b]$.

**One round increases $\delta$ by one for a pair in the same residue class, and leaves it zero for a pair in different classes.** In homogeneous coordinates $[a:b]$ the forward map reduces to $[a^3:b^3]=[a:b]$ modulo 3. For equal reductions, divide both inputs by the first using projective multiplication. The forward power map respects products, so the normalized calculation suffices. The pair becomes $[1:0],[1:r]$ with $v_3(r)>0$. In $T(r)$ the denominator is a unit and $v_3(r^2-3)=1$. This proves the assertion and hence its iteration.

Suppose $M(u_i)=x_i$ for several distinct starts. Let $H$ be a rational matrix for $M^{-1}$. For normalized representatives write $H x_i=\lambda_i u_i$. Taking determinants gives

$$
n\,\mathbf{1}_{x_i\equiv x_j\pmod 3}
=\delta(u_i,u_j)-\delta(x_i,x_j)
=h_i+h_j,\qquad
h_i=\tfrac12 v_3(\det H)-v_3(\lambda_i).
$$

If three residue classes occur, the three pair sums across their representatives are zero. These three $h_i$ are therefore zero and comparison to another class forces every other $h_i$ to vanish. No class can repeat. If two classes each occur at least twice, adding two within-class pairs gives $2n$, while adding two cross-class pairs on the same four points gives zero. Thus **five successes require four in a single class**. For odd $n$ this is already impossible, since the $h_i$ are integers for these chains and three successes in one class would force $h_i=n/2$.

### Four successes in one class are impossible even for an arbitrary rational fractional linear map

Divide the four inputs by the first. The output normalizes by the corresponding power of that same first input. These two fixed changes of chart preserve the existence of a fractional linear fit. All input slopes $r_i$ now reduce to zero modulo 3 and are distinct. Their forward slopes are finite.

Write $r_i=3z_i$ so that each $z_i$ has a denominator prime to 3. Set

$$g_n(z)=\frac{T^{\circ n}(3z)}{3(-3)^n}=\frac{P_n(z)}{Q_n(z)},\qquad P_0=z,\ Q_0=1.$$

Direct substitution gives

$$
P_{n+1}=P_n\big(Q_n^2-3^{2n+1}P_n^2\big),\qquad
Q_{n+1}=Q_n\big(Q_n^2-3^{2n+3}P_n^2\big).
$$

These are integer polynomials. The first step gives $P_1=z-3z^3$ and $Q_1=1-27z^2$. For every $n\ge1$ the same reductions $P_n\equiv z-3z^3$ and $Q_n\equiv1$ hold modulo 9 by induction. In particular no denominator vanishes here.

A fractional linear fit to the four pairs $(z_i,g_n(z_i))$ forces the determinant $D$ with columns $Q,zQ,P,zP$ evaluated at the four arguments to vanish. This follows by clearing the linear denominator in the fit. With $V=\prod_{i<j}(z_j-z_i)$, the polynomial identity modulo 9 gives

$$
D\equiv\det(1,z,z-3z^3,z^2-3z^4)\equiv 3 V\pmod{9}.
$$

Subtract the second column from the third and interchange the last two columns to see the sign. Importantly, $(D-3V)/9$ is an alternating **integer polynomial**. Every difference $z_j-z_i$ divides it. These are pairwise nonassociate prime factors, so $V$ divides it over the integers. Consequently $D=V(3+9H)$ for an integer polynomial $H$. At the four distinct arguments $V\ne0$ and $H$ has denominator prime to 3, so the second factor cannot vanish. This proves the contradiction even when two of the $z_i$ reduce to the same residue.

The cap on ordinary successes is attained. In the full rational line, $0,\infty,1,-1$ in slope coordinates are all fixed by $T$. Thus the identity decoder alone succeeds at four starts in every positive round count.

## A sharper restriction modulo 17

Suppose $n$ is odd and choose starts with a common projective residue modulo 17, using representatives primitive at 17. The simple family $x=[1:17j]$ for distinct integers $j$ suffices for the following statement. More generally require the common projective residue to have $a^2+b^2\ne0$ modulo 17. Such an input can be normalized to $[1:0]$ by division by one representative. This operation and the corresponding output division multiply the determinant of the candidate fractional linear map by a square class of one, since the exponent $(-3)^n$ is odd. Concretely the ratio of the two multiplication determinants is a power of $a^2+b^2$ with even exponent, up to a rational square.

In the normalized chart all starting slopes vanish modulo 17. The forward divided difference $(T(r)-T(s))/(r-s)$ is $-3$ modulo 17 on every distinct pair, by clearing the unit denominators and cancelling $r-s$ before reducing. The slopes stay zero modulo 17. Consequently each iterated divided difference reduces to $(-3)^n$, a nonsquare unit as $-3=14$ is nonsquare modulo 17.

For any three distinct inputs on which a fractional linear transformation $H$ fits the forward outputs, the product of the three divided differences has the square class of $\det H$. This follows by writing each difference quotient as the determinant divided by two linear denominators, each of which appears twice in the product. Here $H$ is the inverse of the chain's ordinary fractional linear map. Its determinant is a rational square times $\pm 2^k$ or its reciprocal. Both $-1$ and $2$ are squares modulo 17, with roots $4$ and $6$. Therefore a product of valuation zero at 17 must reduce to a square. The three nonsquare divided differences contradict this. There are at most two ordinary successes on the specified residue class.

## Consequence for the backup budget

For $2^{64}$ distinct rational starts and ten exchanges, $2^{60}$ labels can cover at most $14\cdot2^{60}<2^{64}$ starts. Thus 61 bits are necessary for a one-wire chain at every positive round count. The companion interpolation construction in [README.md](README.md) supplies the matching upper bound by processing up to ten inputs per label. The result measures fixed-length auxiliary labels with arbitrary program constants prepared separately for each label.

The first reduction uses the same moving-anchor convention as [the single-occurrence proof](/Users/will/Developer/obelisk-v6-wt/forcing/composition/Fiber.lean). The rational projective representation is specified in [the recurrence study](/Users/will/Developer/obelisk-v6-wt/forcing/recursion/README.md#L55). The determinant arguments above are written proofs.
