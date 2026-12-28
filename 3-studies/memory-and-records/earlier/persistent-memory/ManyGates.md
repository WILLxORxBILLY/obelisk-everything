# The Hamming Ball Theorem

One backup must work at any of $h$ possible recovery horizons. The decoder learns the horizon after the backup is made. On the family of $2^h$ starts constructed below, **each horizon separately needs at most one bit, while a shared backup needs $h-\log_2 h+O_L(1)$ bits** for every fixed exchange budget $L\ge2$.

The lower bound allows all four live wires, arbitrary real constants and reuse of every earlier wire. Three exchanges suffice for the upper bound using ordinary Hamming balls. Two suffice for the same asymptotic bound by keeping only some neighbors of each center.

## The model

A real projective direction is an angle modulo $\pi$, with addition in radians. Write $Jx=x+\pi/2$. In column coordinates a direction is $[a:b]=[\cos x:\sin x]$ up to nonzero scale. For representatives $A,B,C$ put $\Delta(A,B)=\det(A,B)$. A ternary exchange $S_{A,B}(C)$ returns $C$ when the anchors agree. Otherwise it returns the direction of

$$
\Delta(C,B)A+\Delta(C,A)B.
$$

This formula negates the second coordinate in the basis $A,B$. It fixes both anchors and commutes with a simultaneous projective change of coordinates. Rotation by $y$ therefore transports the exchange at $0,J0$ to

$$
S_{y,Jy}(z)=2y-z.
$$

Use the start $s(x)=(x,Jx,-x,J(-x))$. In a simultaneous round each old pair supplies the anchors acting on the other old pair. The formula above gives $s(x)\mapsto s(-3x)$, so at horizon $n$ the record is $s(u)$ with $u=(-3)^n x$.

Before the horizon is selected, assign each start one of at most $2^b$ labels. For every horizon and label, the decoder may choose its own straight-line program of at most $L$ exchanges. It starts with the four record wires and arbitrary fixed real directions. Each exchange adds one wire. Copies and reuse are free. The answer must be an available wire equal to the original $x$. There is no further input-dependent branching beyond the rule for coincident anchors. A **cell** consists of all starts carrying one label.

## Encoding the horizons

Let $h\ge1$. Index the starts by words $w\in\{0,1\}^h$. Choose pairwise distinct odd primes $p_w$ and set

$$
m_w=\frac{3^{p_w}-1}{2},\qquad
v_w\ne0,\qquad m_w v_w=0\pmod\pi,\qquad x_w=3v_w.
$$

Any such $v_w$ works. For instance, take $v_w=\pi/m_w$. Let $t_w$ be its additive order. Since $m_w$ is odd and prime to three, the directions $v_w,x_w,3x_w$ all have the same odd order $t_w>1$. The multiplicative order of $3$ modulo $t_w$ divides $p_w$ and cannot be one, since then $t_w$ would divide two. Hence it is exactly $p_w$. In particular distinct words have distinct orders, and $v_w\ne x_w$.

For coordinate $i$ choose a positive even horizon $n_i$ satisfying

$$
n_i\equiv
\begin{cases}
0\pmod{p_w}& w_i=0,\\
-1\pmod{p_w}& w_i=1.
\end{cases}
$$

These simultaneous congruences are possible. With $M=2\prod_w p_w$, the number $q_w=M/p_w$ is even, vanishes modulo all other chosen primes and is invertible modulo $p_w$. Choose $a_w$ with $a_w q_w\equiv1\pmod{p_w}$. Then $-\sum_w w_i a_w q_w$ satisfies the required congruences. Add a multiple of $M$ to make the result positive. The horizons are distinct because different coordinates disagree on some word.

Since $n_i$ is even, $u=3^{n_i+1}v_w$. The record obeys

| Word bit | First record wire | Correct answer |
|---|---|---|
| $w_i=0$ | $u=x_w$ | $u$ |
| $w_i=1$ | $u=v_w$ | $3u=S_{u,Ju}(-u)$ |

Thus a backup prepared for one known horizon can store just its bit. The individual cost is exactly one bit for all sufficiently large $h$ at fixed $L$, as proved below.

## Quantitative statement

Write $b_L(h)$ for the minimum fixed bits shared by the $h$ horizons for any one choice of the data above. Define

$$
D_{-2}=D_{-1}=D_0=1,\qquad
D_j=D_{j-1}+D_{j-2}+D_{j-3}\quad(j\ge1),
$$

$$
E_L=\sum_{j=1}^L (D_{j-1}+D_{j-2}),\qquad C_L=D_L+1+E_L.
$$

For every allowed choice and every $L\ge2$,

$$
\boxed{
\max\{0,h-\lfloor\log_2(1+h C_L)\rfloor\}
\ \le\ b_L(h)\ \le\
\begin{cases}
\min\{h,h-\lfloor\log_2 h\rfloor+4\}, & L=2,\\
h-\lfloor\log_2(h+1)\rfloor, & L\ge3.
\end{cases}}
$$

For example, with $h=15$ and $L=3$ we have $D_3=9$, $E_3=14$ and $C_3=24$. Each horizon separately costs one bit. The shared backup requires between seven and eleven bits.

<a id="cell-bound"></a>

## Why a shared cell contains at most $1+h C_L$ words

Fix one program and regard its input $u$ as a projective variable. A generic wire is represented by two coprime homogeneous polynomials of the same degree. Use the skip rule if the two generic anchors agree identically. Otherwise use the exchange formula and cancel common factors. At a real projective point a reduced pair cannot vanish together, since that would give a common linear factor.

The four record wires have degree one, since $J$ and angle negation act by invertible linear maps on representatives. Constants have degree zero. A gate has degree at most the sum of its three input degrees. If any two generic inputs agree, the answer is an existing generic wire by the skip or fixed-anchor rule. Thus a genuinely new function requires three distinct functions. The three largest degrees among distinct functions are bounded after gate $j$ by $D_j,D_{j-1},D_{j-2}$, by induction from $1,1,1$. This argument permits unlimited copying.

Outside points already counted, two generically distinct anchors at gate $j$ can agree only at zeros of their determinant, a nonzero homogeneous polynomial of degree at most $D_{j-1}+D_{j-2}$. A homogeneous polynomial of degree $d$ in two variables has at most $d$ distinct projective zeros unless identically zero, since each such zero supplies a distinct linear factor. Add these points to the exceptional set. If the anchors agree identically, the generic skip already gives the actual result outside earlier exceptions. Induction therefore gives an ordinary rational output $R(u)$ of degree at most $D_L$ and at most $E_L$ exceptional inputs. Every exceptional $u$ can contribute at most one correct start because it fixes all four wires.

Now fix a cell and a coordinate $i$. Choose a comparison bit $c_i$ from its decoder.

* If $R$ is the identity, put $c_i=0$. Every word with $w_i=1$ in this cell requires an exception, because $v_w\ne x_w$. There are at most $E_L$ such words.
* Otherwise put $c_i=1$. Every ordinary success with $w_i=0$ requires $R(u)=u$. Taking the determinant against the input gives a nonzero homogeneous polynomial of degree at most $D_L+1$. Including exceptions, at most $C_L$ words in the cell have $w_i=0$.

At most one word equals $c=(c_1,\ldots,c_h)$. Every other word differs in some coordinate. Summing the mismatch counts proves the cell bound, and $2^h\le2^b(1+hC_L)$ gives the claimed lower bound. Also, at a single horizon there are $2^{h-1}$ words of each type. If $2^{h-1}>C_L$, one program cannot cover the entire set. This proves the individual one-bit claim in that range.

<a id="correcting-a-single-value-in-two-exchanges"></a>

## The Two-Exchange Correction Theorem

For distinct directions $a,b$, the program

$$
P_{a\to b}(z)=S_{a,\,S_{z,b}(a)}(b)
$$

sends $a$ to $b$ and fixes every other input. To verify this, change to a projective slope chart sending $a$ to zero and $b$ to infinity. For finite nonzero $z$ the inner exchange gives $2z$ and the outer gives the midpoint of $0,2z$, namely $z$. At $z=0$ the inner value is zero and the outer gate skips, returning infinity. At $z=\infty$ the inner gate skips and returns zero, so the outer again returns infinity. Transport back to the original chart.

Suppose a cell has a designated center word and in each column at most one word differs from the center. Use $u$ for a zero center bit or $3u$ for a one center bit. If an outlier occurs, let $a$ be its resulting value and $b$ its desired start. They are distinct, because $3v_w\ne v_w$ and $3x_w\ne x_w$. They both have order $t_w$. No other word has that order, so correcting $a$ to $b$ leaves every other answer intact. All needed constants are fixed by the cell and column. This costs at most three exchanges, and at most two if every column with an outlier has center bit zero.

## Three exchanges and full Hamming balls

For $r\ge1$ put $k=2^r-1$. In a block of $k$ coordinates label the positions by all nonzero binary vectors of length $r$. Define the syndrome of a word as the sum modulo two of the labels of its one positions. Take as centers all words with zero syndrome. Every word already has zero syndrome or can acquire it by flipping exactly the position named by its syndrome. The correction is unique. Thus the centers and their one-coordinate neighbors partition the block into balls of size $k+1$.

Take $r=\lfloor\log_2(h+1)\rfloor$ and use the first $k$ positions. Fix each of the other $h-k$ bits separately within each cell. In every column at most one neighbor differs from the center. The preceding decoder works, and the $2^h/(k+1)=2^{h-r}$ cells give the stated upper bound.

## Two exchanges and partial Hamming balls

In a block of length $k=2^s-1$ keep each center and only its neighbors obtained by turning a zero into a one. These partial balls are disjoint. Every varying column has center bit zero, so the two-exchange decoder works. Columns fixed at one use the single exchange for $3u$.

These partial balls cover at least half the block words. For $s=1$ they cover both. For $s\ge2$ the all-ones word has zero syndrome, because each label coordinate is one exactly $2^{s-1}$ times. Complementation therefore pairs centers, so the average center has $k/2$ zeros. The retained fraction is $(1+k/2)/(k+1)>1/2$.

For $h\ge4$ put $r=\lfloor\log_2 h\rfloor-2$. For each $j=0,\ldots,r-1$ choose **two** fresh blocks of length $2^{r-j}-1$. They fit because together they use fewer than $4\cdot2^r\le h$ coordinates. Process one block at a time.

At each pass, fix all coordinates outside the block and form the partial balls on the remaining uncovered words. For any fixed outside assignment either the whole block is available or none of it is, since earlier coverage depends only on earlier disjoint blocks. A pass on $U$ uncovered words uses $U/2^{r-j}$ labels and leaves at most $U/2$ words uncovered. Before pair $j$ at most $2^h4^{-j}$ words remain. The two passes together therefore cost at most

$$
\frac32\,2^{h-r}\,2^{-j}
$$

labels. Use a singleton label for each of at most $2^h4^{-r}$ remaining words. Summing the geometric series gives at most

$$
3\cdot2^{h-r}(1-2^{-r})+2^{h-2r}\le3\cdot2^{h-r}
$$

labels, hence at most $h-\lfloor\log_2 h\rfloor+4$ bits. Singletons always suffice with $h$ bits, including $h<4$. This proves both upper bounds and the claimed asymptotic separation.

The construction allows very large horizons and arbitrarily precise real constants. The cost being compared is the fixed backup length at a fixed exchange budget. It does not charge for choosing the horizons or storing the decoder programs.
