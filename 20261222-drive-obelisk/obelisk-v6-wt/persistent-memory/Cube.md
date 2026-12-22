# The Independent Horizons Theorem

**For every $h\ge1$ there is one explicit set of $2^{h+1}$ starts and $h$ distinct positive horizons such that every selection of $r$ horizons requires exactly $2^r$ shared backup labels, hence precisely $r$ fixed bits.** This holds simultaneously for $0\le r\le h$. Each single horizon costs one bit. Adding any one of the remaining constructed horizons increases the minimum by one bit.

The decoder learns which horizon is requested, and may use all four record wires, arbitrary fixed real projective ports, and **at most one exchange**. The encoder knows the set of possible horizons but must choose its label before the requested horizon is revealed. The same label must work in every case, using only the record at the requested horizon. The cost excludes the program bank, the precision of its constants and the encoding computation.

The construction uses a finite selection of points in the **real** projective line. The direction orders and the horizons can be extremely large. The theorem concerns exact recovery under a stated operation budget, with no assumption that physical time or the number of physical storage bits is proportional to these indices.

## 1. The exchange and the tuple

Write directions as angles modulo $\pi$, represented by columns $[a:b]$ up to nonzero scaling. Put $Jx=x+\pi/2$. For column representatives and $\Delta(A,B)=\det(A,B)$, define

$$
S_{A,B}(C)=
\begin{cases}
C & A=B\text{ as projective points},\\
[\Delta(C,B)A+\Delta(C,A)B] & A\ne B.
\end{cases}
$$

Brackets in the second case take the direction of the column. In the basis $A,B$ the map negates one coordinate. It is an involution with exactly those two fixed points when they are distinct. Every invertible linear change of coordinates carries the exchange to the exchange at the changed anchors, since both determinants gain the same factor. In particular $S_{y,Jy}(z)=2y-z$ by rotation from $y=0$.

Use the start $s(x)=(x,Jx,-x,J(-x))$. In a simultaneous round the first pair gives the anchors acting on the second, and the second gives the anchors acting on the first. Both pairs use the old values. Therefore the round sends $s(x)$ to $s(-3x)$. After $n$ rounds the record is $s(u)$ for $u=(-3)^n x$. The required output is $x$. A program returns one wire, one constant, or one exchange using any three slots drawn with repetition from wires and constants.

Index the starts by $i=(w,b)$ with $w\in\{0,1\}^h$ and $b\in\{0,1\}$. Give every index a different odd prime $p_i\ge23$. For a deterministic choice, use lexicographic order of the indices and the consecutive primes beginning at 23. Set

$$
m_i=\frac{3^{p_i}-1}{2},\qquad
v_i=\frac{a_i\pi}{m_i}\pmod\pi,\qquad
\gcd(a_i,m_i)=1,\qquad x_i=3v_i.
$$

Taking all $a_i=1$ works. In fact every choice of primitive directions works. There are two different starts per word.

Each $m_i$ is odd since $3^{p_i}\equiv3\pmod4$, and $3\nmid m_i$. The $m_i$ are pairwise coprime. Indeed the Euclidean algorithm on exponents gives $\gcd(3^a-1,3^b-1)=3^{\gcd(a,b)}-1$, which is 2 here for different indices. Both $v_i$ and $x_i$ have order $m_i>1$, so starts of different indices are distinct.

## 2. Making one observation per coordinate

For coordinate $j$ choose a positive even integer $n_j$ satisfying

$$
n_j\equiv-w_j\pmod{p_i}\qquad\text{for each }i=(w,b).
$$

For an explicit choice put $P=2\prod_i p_i$, $q_i=P/p_i$ and choose $c_i q_i\equiv1\pmod{p_i}$. Take the least positive representative modulo $P$ of $-\sum_i w_j c_i q_i$. Each $q_i$ is even and divisible by the other primes, so this works. The horizons are distinct because two different coordinates differ in some word.

At horizon $n_j$, $u=3^{n_j+1}v_i$ and $3^{p_i}\equiv1\pmod{m_i}$. Thus the two cases are

| Bit $w_j$ | First record wire | Desired answer | Program |
|---|---|---|---|
| 0 | $u=3v_i$ | $u$ | Return the first wire |
| 1 | $u=v_i$ | $3u$ | Return $S_{u,Ju}(-u)$ |

Keeping the selected $r$ bits suffices. To prove necessity we will show that **no program can answer three distinct starts at one horizon if both bit values occur among the three**. The argument has two parts. First the arithmetic of these directions limits what can be fitted using two real constants. Then we check the exceptional situations in which a formula agrees identically with one of the two desired answers.

## 3. A finite independence property of the slopes

Write $t_i=\tan v_i$, finite since $v_i$ has odd order. For any three distinct indices, relabel their slopes $t_1,t_2,t_3$. Put $M=100000$. We claim that the numbers

$$
t_1^{e_1}t_2^{e_2}t_3^{e_3},\qquad 0\le e_1,e_2,e_3\le M,
$$

are linearly independent over $\mathbb Q$. This is a bounded-degree statement. All three slopes are algebraic.

To prove it let $\mathrm i^2=-1$, $K=\mathbb Q(\mathrm i)$ and $\zeta_i=\exp(2\mathrm i v_i)$, a primitive $m_i$th root of unity. The transformations

$$
\zeta_i=\frac{1+\mathrm i t_i}{1-\mathrm i t_i},\qquad
t_i=\frac{\zeta_i-1}{\mathrm i(\zeta_i+1)}
$$

are inverse to each other, with nonvanishing denominators. Therefore adjoining a slope or its root of unity gives the same field over $K$.

The cyclotomic degree formula $[\mathbb Q(\zeta_m):\mathbb Q]=\varphi(m)$ for a primitive $m$th root follows from [Keith Conrad, *Cyclotomic Extensions*, Theorem 2.5, page 4](https://kconrad.math.uconn.edu/blurbs/galoistheory/cyclotomic.pdf#page=4). The orders $4,m_1,m_2,m_3$ are pairwise coprime. For any subset of the three indices, multiplying the corresponding primitive roots together with $\mathrm i$ yields a primitive root of the product order. Conversely each factor is a power of that product by the Chinese remainder theorem. The compositum thus has degree $2\prod_i\varphi(m_i)$ over $\mathbb Q$ for that subset, using multiplicativity of the number of invertible residues under coprime products. Consequently each slope has degree $\varphi(m_i)$ over $K$ with any of the other slopes already adjoined.

For odd prime powers $q^a$,

$$
\varphi(q^a)^2/q^a=q^{a-2}(q-1)^2\ge1.
$$

Multiplying gives $\varphi(m_i)\ge\sqrt{m_i}$. The smallest allowed $m_i$ is $(3^{23}-1)/2=47{,}071{,}589{,}413>M^2$. Hence all three successive degrees exceed $M$. Applying the definition of degree successively to the last variable, then the second, then the first proves the stated linear independence, even over $K$.

## 4. What two program constants can fit

At fixed horizon $j$, view the program as a function of the first record direction $u$. Where anchors agree identically, use the skip rule. For other anchors use the non-skipped polynomial expression and disregard isolated coincidences for now. This defines its ordinary rational projective output $R(u)$.

If the output ignores all record wires it is constant and cannot fit three different desired answers. Otherwise there are at most two fixed projective constants in the output expression. Represent them in finite slope charts $[1:p]$, $[1:q]$, with infinity handled separately as the fixed column $[0:1]$. Unused parameters may be set to zero. This permits arbitrary real parameters, even values chosen after seeing every start.

Suppose $R(u)$ is identically neither $u$ nor $3u$. Each successful start supplies an equation in $t=\tan v$ with these properties:

* It is a nonzero polynomial in $t$ at the program's actual parameter values.
* It has degree at most 12 in $t$.
* Its coefficients are polynomials in $p,q$ with rational coefficients of total degree at most two.

Here is the construction. The column for $v$ is $[1:t]$ and that for $3v$ is $[1-3t^2:3t-t^3]$. The live wires come from either of these by fixed rational linear maps. A non-skipped exchange is trilinear in its columns, hence its determinant against the desired output $3v$ has degree at most $3\cdot3+3=12$ in $t$. A projection or an identically skipped exchange uses the corresponding single output column instead. The determinant cannot vanish identically, since the bit-zero equation would imply $R(3v)=3v$ identically, and tripling is surjective, while the bit-one equation would imply $R(v)=3v$ identically. If two ordinarily distinct anchors happen to agree at the input, take the anchor determinant instead. It is nonzero as a polynomial by the same surjectivity argument and has degree at most six. At most two constant slots appear in all these formulas, proving the parameter bound.

For completeness, the following reduction gives a quantitative instance of the [polynomial obstruction argument](../exchange-memory/Generic.md). Suppose three starts are successes. Choose the three equations just established, and for each use its actual degree $1\le d_i\le12$ after fixing $p,q$. Write $A_i(p,q)$ for the resulting leading coefficient, which is nonzero at those parameters.

For every monomial in Section 3, multiply by the **same nonzero number** $\prod_{i=1}^3 A_i(p,q)^M$. Reduce powers of each $t_i$ of degree at least $d_i$ using its equation. Each substitution reduces that exponent by at least one and consumes one leading-coefficient factor to clear the denominator. There are at most $M$ such substitutions per variable along any term. Unused leading factors are retained. Each substituted or retained coefficient has total parameter degree at most two. Thus all the scaled monomials lie in the rational span of

$$
p^a q^b t_1^{j_1}t_2^{j_2}t_3^{j_3},
\quad a+b\le6M,\quad 0\le j_i<d_i.
$$

This space has dimension at most $12^3(6M+1)^2$. Yet multiplication by a common nonzero scalar preserves rational linear independence, and

$$
(M+1)^3=1{,}000{,}030{,}000{,}300{,}001
>
622{,}082{,}073{,}601{,}728=12^3(6M+1)^2 .
$$

This contradiction rules out three successes for any program whose ordinary output is neither required function.

## 5. Ruling out a hidden correction at one exchange

It remains to check programs whose ordinary output is exactly $u$ or $3u$. These directions disagree at every permitted $u$ because $u$ has odd order greater than one. We prove that no skipped input can patch the wrong case.

Write $I(u)=u$ and let $g,f$ denote any of the four live functions $u,Ju,-u,J(-u)$. These are projective involutions or the identity. At every allowed $u$ the four values are distinct, since a collision would require $2u=0$ or $2u=\pi/2$ modulo $\pi$, or a direction equal to its partner. All are impossible at odd order greater than one.

With two constant anchors the skip decision is independent of $u$. With two live anchors it is also constant on the allowed inputs, since different wires never coincide there. A projection has no skip. Thus the only possible problem is one fixed anchor $a$ and one live anchor $g(u)$.

* **Fixed target $b$.** If $a=b$ the output is constant. Otherwise in coordinates sending $a$ to infinity and $b$ to zero, the ordinary map $z\mapsto S_{a,z}b$ doubles the slope. It has infinite order. Its composition with $g$ cannot equal $I$, since that would make the doubling map in this chart conjugate to an involution or the identity. Nor can the composition equal the degree-three tripling map, since it is fractional linear.
* **Live target $f(u)$.** The ordinary degree is at most two by trilinearity with one constant, so it cannot equal tripling. Indeed the two cubic coordinates of $3u$ given above have no common projective factor. If $f=g$, the answer always equals $f$, including on a skip. If $g=I$, ordinary equality with $I$ forces $f=I$ since each non-skipped exchange is injective and fixes that anchor. If $f=I$ and $g\ne I$, the fixed-point rule would require $u=a$ or $u=g(u)$ identically on ordinary inputs, which is impossible.
* **Remaining identity case.** If $f,g,I$ are all distinct, the equality $S_{a,g(u)} f(u)=u$ would imply $a=S_{u,f(u)}g(u)$ on ordinary inputs. This is harmonic reciprocity. In coordinates taking the original anchors to zero and infinity the swapped pair is $z,-z$, and its exchange trades zero with infinity. The right-hand side commutes with $J$ because each of $I,f,g$ commutes with $J$ and the exchange transports under $J$. A constant value would have to equal its partner, impossible on the real projective line.

When no exceptional correction is possible, the ordinary identity program fails on every bit-one input, and an ordinary tripling program fails on every bit-zero input. Together with Section 4, this proves that **any three starts answered by one program at a horizon must have the same bit there**.

## 6. The cost of any selected subset

Select $r$ of the $h$ horizons. Every pattern of the selected bits occurs on exactly $2^{h-r+1}$ starts. Any label assigned to three or more starts must be constant in the selected bits across those starts by the preceding result, applied at each selected horizon. A label assigned to only one or two starts also covers at most $2^{h-r+1}$ starts, because each full word was represented twice.

The total number of labels is at least $2^{h+1}/2^{h-r+1}=2^r$. Storing the selected bits attains the bound by the two programs of Section 2. This includes $r=0$, when one empty label suffices.

The proof is a written result for a one-exchange decoder on an explicit real projective family. The separate [rational four-start certificate](Crossing/README.md) uses small orbit data. The [many-exchange analysis](ManyGates.md) considers a different family with one start per word and a larger operation budget.
