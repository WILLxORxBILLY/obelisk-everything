# The Linear Exception Theorem

**Written theorem.** Let $L,h,B\ge1$ be integers. Use the explicit real projective construction below with $B$ distinct starts for each of the $2^h$ bit words. For **every** one of the $h$ horizons and **every** fixed decoder using at most $L$ exchanges, there is a preferred bit $c_*\in\{0,1\}$ such that

$$
\boxed{\#\{i:\ \text{decoder recovers }x_i\text{ at horizon }n_j,\ w_j(i)\ne c_*\}\le 2L.}
$$

The bound counts starts, including their multiplicities within words. The bit may depend on the decoder and the horizon. It need not be unique. The result is simultaneous over choices of programs and their real constants, including choices made with knowledge of the entire finite family. A fixed backup label at a fixed horizon selects one such program.

## Construction and rules

Use directions modulo $\pi$ and $Jx=x+\pi/2$. For projective columns $A,B',C$ write $\Delta(A,B')=\det(A,B')$. At distinct anchors an exchange returns the direction of

$$
\Delta(C,B')A+\Delta(C,A)B'.
$$

At equal anchors it returns $C$. The non-skipped formula acts by negating one coordinate in the anchor basis. In particular it never gives a zero column on valid inputs with distinct anchors. The decoder may use all four record wires, arbitrary fixed real projective ports, free copying and reuse of earlier results. Each ternary exchange adds one wire. The output is a wire or a constant. There are no other input-dependent operations.

Choose these integers **before** choosing the directions.

$$
s=2L+1,\qquad H=3^L,\qquad D=4H,\qquad M=D^s(sH)^{s-1}.
$$

Index the starts by $i=(w,b)$ where $w\in\{0,1\}^h$ and $1\le b\le B$. Choose a different odd prime $p_i$ for each index, subject to

$$
3^{p_i}>2M^2+1 .
$$

For example take the first $B2^h$ odd primes satisfying this inequality in increasing order and assign them in lexicographic index order. Put

$$
m_i=(3^{p_i}-1)/2,\qquad
v_i=a_i\pi/m_i\pmod\pi,\qquad
\gcd(a_i,m_i)=1,\qquad x_i=3v_i.
$$

All primitive choices work, including $a_i=1$ throughout. The $m_i$ are odd, prime to three, and pairwise coprime since $\gcd(3^{p_i}-1,3^{p_k}-1)=2$ for distinct indices. The points $x_i$ are distinct because their orders $m_i$ are distinct and greater than one.

For each coordinate $j$, choose the least positive even $n_j$ with $n_j\equiv-w_j(i)\pmod{p_i}$ at every index. These congruences have a simultaneous solution by coprimality with each other and with 2. The [projective construction and horizon calculation](Cube.md#1-the-exchange-and-the-tuple) apply unchanged with $B$ copies. Starting from $(x_i,Jx_i,-x_i,J(-x_i))$, a simultaneous round uses each old pair as anchors acting on the other old pair. Since $S_{y,Jy}(z)=2y-z$, the record at $n_j$ is $(u,Ju,-u,J(-u))$ with $u=(-3)^{n_j}x_i$. In particular

| Bit | Input $u$ | Required output |
|---|---|---|
| $0$ | $3v_i$ | $u$ |
| $1$ | $v_i$ | $3u$ |

These cases use $3^{p_i}\equiv1\pmod{m_i}$ and the evenness of $n_j$. The answers $u$ and $3u$ disagree at every allowed $u$ because its order is odd and greater than one.

## 1. The slopes have bounded-degree independence

Put $t_i=\tan v_i$. These slopes are finite since the directions have odd order. For any $s$ distinct indices, relabel the slopes $t_1,\ldots,t_s$. The $(M+1)^s$ numbers

$$
\prod_{i=1}^s t_i^{e_i},\qquad 0\le e_i\le M,
$$

are linearly independent over $\mathbb Q$. This is the bounded-degree property used in [the three-point argument](Cube.md#3-a-finite-independence-property-of-the-slopes), now with $s$ variables.

Indeed, over $K=\mathbb Q(\mathrm i)$ adjoining $t_i$ is equivalent to adjoining the primitive $m_i$th root $\zeta_i=(1+\mathrm i t_i)/(1-\mathrm i t_i)$. The inverse is $t_i=(\zeta_i-1)/(\mathrm i(\zeta_i+1))$. Since the orders $4,m_1,\ldots,m_s$ are pairwise coprime, the product of primitive roots for any subset has the product order and each factor is a power of that product. The [cyclotomic degree theorem, Keith Conrad, Theorem 2.5](https://kconrad.math.uconn.edu/blurbs/galoistheory/cyclotomic.pdf#page=4) and multiplicativity of $\varphi$ show that the degree of $t_i$ over $K$ with all preceding slopes adjoined is $\varphi(m_i)$. For each odd prime power $q^a$ one has $\varphi(q^a)^2/q^a=q^{a-2}(q-1)^2\ge1$. Multiplication gives $\varphi(m_i)\ge\sqrt{m_i}>M$. Successively applying the definition of degree from the last variable to the first proves the independence.

## 2. Count the constants that can affect the answer

Remove gates whose outputs do not reach the answer and replace every computation using only constants by its resulting constant. These changes preserve actual execution, including skips. A constant answer can recover at most one start since the $x_i$ are distinct. A direct record projection uses no parameters.

Otherwise let $g\in[1,L]$ be the remaining gate count. Of its $3g$ input slots, at least $g-1$ read earlier gate outputs, since every gate except the last must be used. At least one slot reads an initial live wire. Hence there are at most $2g\le2L$ constant slots. Represent a finite constant slope by $[1:\lambda]$ and infinity by $[0:1]$. The number $c$ of real parameters therefore obeys $c\le2L=s-1$. Repeated references may use the same parameter. This counts only constants that reach the specified output, even if the original program had an arbitrarily large library of constants.

## 3. Each opposite-bit success gives a nonzero equation

Fix the decoder, including its actual parameter values. Treat $u$ as a projective variable. Form its **ordinary execution** successively. If the two current anchors agree identically as rational projective functions, keep the target. Otherwise take the non-skipped trilinear formula. Keep raw polynomial pairs without dividing by common factors. At each step the pair is nonzero as a pair of rational functions, since on an ordinary input with different anchors the operation is invertible on its target. Denote the ordinary answer by $R(u)$.

Choose $c_*=0$ if $R(u)=u$ identically, and $c_*=1$ otherwise. This $c_*$ will be the preferred bit. We show that for each successful start of the other bit there is a polynomial equation

$$
F_i(\lambda_1,\ldots,\lambda_c,t_i)=0
$$

whose coefficients are rational, whose degree in the last variable is at most $D$, and whose coefficients as polynomials in the parameters have total degree at most $H$. Crucially, at the fixed parameter values $F_i$ must be **nonzero as a polynomial in the last variable**.

For this calculation use the formal slope $t=\tan v$. The columns for $v$ and $3v$ are $[1:t]$ and $[1-3t^2:3t-t^3]$. All four live inputs come from one of those columns by fixed rational linear maps. Both choices $u=v$ and $u=3v$ preserve nonidentity of projective rational functions under substitution, since both maps onto the direction line are surjective. Restricting $v$ to finite slope omits at most one input.

**If an actual gate first departs from its ordinary skip decision**, use the determinant of its two ordinary anchor columns as $F_i$, after substituting the correct bit's input. Up to that gate the raw columns are nonzero at the successful input and represent the actual wires. This follows by induction because an agreed skip keeps its target and a non-skip at distinct anchors gives a nonzero column. Thus identically equal anchors cannot have been the first disagreement. The first departure is a skip at two ordinarily different anchors, and their determinant vanishes at this start without being identically zero. No later gate is needed in the equation.

**If all decisions agree**, the evaluated ordinary answer is valid at the input. When $c_*=0$, the opposite bit requires $3u$ and the ordinary identity returns $u$. Such an input cannot be a success. When $c_*=1$, the opposite bit requires $u=3v$. Use the determinant of the ordinary answer with this input column. It vanishes at a success and is not identically zero because $R$ differs from the identity. This includes the zero-gate projection case.

In forming each equation, choose the ordinary gate decisions at the actual parameters and then use those chosen formulas with the parameter symbols. No uniform formula across different parameter values is required. Original columns have degree at most three in $t$ and at most one in all parameters together. After $k$ gates the bounds for each wire are $3\cdot3^k$ and $3^k$ respectively, by trilinearity and the skip formula. The determinant of the two anchors at a gate uses two wires from at most $L-1$ previous steps, so its bounds are $6\cdot3^{L-1}$ and $2\cdot3^{L-1}$. The determinant of the final answer against a parameter-free input has bounds $3\cdot3^L+3$ and $3^L$. For $L\ge1$ all of these fit $D=4\cdot3^L$ and $H=3^L$.

## 4. The dimension contradiction

If fewer than $s$ starts are available in the opposite bit, the conclusion is immediate. Otherwise assume there are $s$ distinct opposite-bit successes. For each, take the nonzero equation from Section 3 and write $d_i$ for its degree in $t$ after fixing the parameters. It satisfies $1\le d_i\le D$ because the equation has a root. Let $A_i(\lambda)$ be the coefficient of that power, nonzero at the parameter tuple in use. Discard any higher terms that vanish at that tuple.

Multiply all the monomials in Section 1 by the same nonzero number $\prod_{i=1}^s A_i(\lambda)^M$. For each $i$, substitute from the equation for $t_i^{d_i}$ until its exponent is below $d_i$. Each substitution decreases that exponent by at least one and consumes one leading factor from the common multiplier. Along every resulting term each variable consumes at most $M$ such factors, with any unused factors still present. The substituted and unused coefficients all have parameter degree at most $H$. Hence the scaled monomials lie in the rational span of

$$
\lambda^\alpha\prod_{i=1}^s t_i^{j_i},\qquad |\alpha|\le sHM,\qquad 0\le j_i<d_i .
$$

Its dimension is at most $D^s(sHM+1)^c$, with the parameter factor equal to one when $c=0$. This is too small, since

$$
D^s(sHM+1)^c
\le D^s(sH)^{s-1}(M+1)^{s-1}
=M(M+1)^{s-1}<(M+1)^s.
$$

Multiplication by a common nonzero number preserves the rational linear independence of Section 1. This contradiction excludes $s=2L+1$ opposite-bit successes and proves the bound.
