# Edge variables, the lost diagonal and a sharp constant

[Results](README.md) · [Actual scalar construction](paired.py) · [Exact finite counts](data/paired.json)

## All triples

Use Integration [19 `7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19/07-pairs.md). Pair $2m$ axes, with unprimed representatives $e_i$ and sums $u_i=e_i+e'_i$ forming the columns of U. Let A be symmetric with zero diagonal. The columns of $I+UAU^t$ are a genuine frame, since $U^tU=0$. The transformations add under multiplication and no nonzero change is a permutation. Any spare axis stays put. The family size is $2^k$, $k=\binom m2$. In a scalar difference relative to the original chart, degree-three terms in A cancel in pairs because the two columns have the same increment. Every scalar has degree at most two even if all argument masks are unrestricted.

Consequently the earlier exact clean verification price $1+\lfloor k/2\rfloor$ and its noisy lower bound $2T+1+\lfloor k/2\rfloor$ apply. The earlier proof uses the constant derivative along the all-edge change as well as degree. For identification we get the following stronger explicit adaptive lower bounds. For a class of M different frames and deadline q,

$$
 2^q \ge M \sum_{i=0}^T {q\choose i},
 \qquad q\ge \lceil\log_2 M\rceil+3T \quad(M\ge3).
$$

Pad after stopping. The first bound follows by recovering the unique flip set on any path for a given input. For the second keep the larger clean class through $\lceil\log_2 M\rceil-2$ answers, then keep three of its members. Assign each $T+1$ lives. Majority burns at most one life per question until one candidate is eliminated. Then balance the last two, burning at most one until both have only one life, with one further question necessary. This is the three-candidate argument of Integration 19 `4 applied after an information prefix. Thus $k+3T$ holds even for the unrestricted scalar menu on this family when $m\ge3$. For $m=2$ the answer is $2T+1$. For the complete orbit take $M=M_r$. The bound also applies to a tree with a finite deadline that must succeed for every random tape.

## An exact linear experiment on the whole paired family

Write $d=m-1,\ N=2^d$. Zero-extend $s,t\in\mathbb F_2^d$ by a last zero. Issue just the triple
$$
 (\sum_{i=1}^m e_i,\ Us,\ \sum_{i=1}^m t_i e_i).
$$
Subtract its known reference bit. The result is
$$
 \sum_{i<j} a_{ij}(s_i+s_j)(t_i+t_j)=s^t B t,\qquad
 B=(A+\operatorname{diag}(A\mathbf1))_{1:d,1:d}.
$$
Indeed $Us$ is fixed. In pair i the other two legs gain respectively the degree parity and $(At)_i$ at **each** position. Summing the two products leaves the two linear terms and the reference. Dropping the degree term would give a false oracle for overlapping masks. Every symmetric B occurs uniquely. Its off-diagonal entries give all edges avoiding the last vertex. Its row parities give the remaining edges.

Reading the upper triangle costs exactly k clean. For arbitrary T encode both d-axes by the binary code of [`4](Algorithm.md), query the actual combinations above, and decode the product as one box. For axis length L and strict threshold h, $L^2(2\lceil(T+1)/h^2\rceil-1)$ calls suffice. This gives deterministic polynomial-time $\Theta(k+T)$ including the crossover. A consistent decoded B determines the frame. An extra tape check is optional. This conclusion requires the paired promise. Other scalar triples may be nonlinear in B.

## Sharp fixed-list separation in this menu

Consider only this bilinear experiment and $d\ge2$. For any fixed q calls the minimum Hamming distance between two clean words is at most $p_d q$, where

$$
 p_d=\frac{3N^2}{2(N-1)(5N-4)} .
$$

For a fraction $\lambda$ of independent ordered argument pairs and the rest diagonal, average over a uniform nonzero rank-one symmetric difference $vv^t$. These two types see a one with probabilities $a=N/[4(N-1)]$ and $2a$. Zero arguments can only hurt. A uniform rank-two alternating difference $vw^t+wv^t$ from ordered independent v,w gives probabilities $c=3N^2/[8(N-1)(N-2)]$ and zero. Indeed the two projected two-bit vectors must form an ordered basis, six possibilities out of sixteen before conditioning. The smaller of $a(2-\lambda)$ and $c\lambda$ is maximized at $\lambda=4(N-2)/(5N-4)$, giving $p_d$.

Attainment is exact at length $L_0=(N-1)(5N-4)$. Take four copies of every independent ordered pair and $N+4$ copies of every nonzero diagonal. Equivalently take four full nonzero squares plus N extra diagonals. The weight at rank h is
$$
 4(N-N/2^h)N/2 + [B\text{ nonalternating}]N^2/2.
$$
Every nonzero alternating matrix has rank at least two. The minimum $D_0=3N^2/2$ is attained by both hard types. The **fixed** identification and verification prices in this menu are therefore at least $\lceil(2T+1)/p_d\rceil$ and at most $L_0\lceil(2T+1)/D_0\rceil$. At a distance target exactly divisible by $D_0$ the distance bound is exact (for integer T, the odd target may preclude equality). For fixed d the limiting coefficient of T is $2/p_d$, tending to $20/3$ as d grows. These are count statements. The full lists can be exponentially large in d.

Even for adaptive identification or adaptive two-sided verification in this menu,
$$
 q\ge \lfloor T/p_d\rfloor + T+1.
$$
On that many initial clean zero answers with length $\lfloor T/p_d\rfloor$ some nonzero alternative has at most T contradictions by the same averaging. That prefix must exist since the argument works for every shorter one. Give the alternative's answers for T more positions. Both remain feasible. No equality of adaptive and fixed constants follows.

## Polynomial decoding at the fixed leading constant

The next argument avoids enumerating symmetric matrices. For each fixed $\eta>0$, a deterministic polynomial construction uses at most $(20/3+\eta)T+O_\eta(d^2)$ observations in this menu. Thus the fixed leading coefficient in the joint limit $d\to\infty,\ T/d^2\to\infty$ is exact. This is a theoretical construction with large constants. The replay implements the shorter product recipe and checks the complete design through $d=5$.

Take a binary linear code with L rows $s_i$ on d bits, length $O_\delta(d)$, all nonzero relative weights in $1/2\pm\delta$ and polynomial list decoding up to fraction $0.4$ with a constant list bound. Take $\delta\le 1/1000$ as small as needed. An elementary construction is below. Use four full squares of these rows and L extra copies of their diagonal, a panel of length $5L^2$. For rank h the fraction of rows with $Bs_i=0$ is at most $2^{-h}+2\delta$, by expanding the indicator of h independent equations in binary characters. Nonzero row messages have weight at least $1/2-\delta$. The diagonal of a nonalternating difference produces a nonzero linear word. Thus the minimum fraction is at least
$$
 p_*=\min\{(4/5)(3/4-2\delta)(1/2-\delta),\
 ((4/5)(1/2-2\delta)+1/5)(1/2-\delta)\}.
$$
Repeat the panel $\lceil(2T+1)/(5L^2p_*)\rceil$ times. This yields the stated upper bound as $p_*\to3/10$.

Here is the efficient unique decoder. Among all complete squares in the transmission at least one has flip fraction below $3/16$, since $T$ is below $3/20$ of total length. Try each square. In a good square the correct row messages $v_i=Bs_i$ occur in their lists on a set G of fraction at least $1-(3/16)/0.4=17/32$. Guess a constant number H of indices from G, with replacement, and their correct list entries. Implement guessing by exhaustive loops. Retain an entry w at row i only if for every guessed pair $(j,v_j)$,
$$ s_j^tw=s_i^tv_j .$$
Every correct entry survives by symmetry. For any wrong w a uniform j in G passes with probability at most $(1/2+\delta)/(17/32)<1$. With list bound K choose constant H such that K times this ratio to the H is below $1/200$. By averaging there is a guess with fewer than $L/200$ surviving false entries in all. Retain only singleton lists. At least $17L/32-L/200$ are correct and fewer than $L/200$ wrong. For each output bit the known entries form an erased linear word. Fill all erasures once with zeros and once with ones. At least one completion has at most $L/200+(1-17/32+1/200)L/2<0.25L$ errors. List decode both and retain the column with fewest disagreements on known entries. The correct column is unique because even after all erasures the minimum distance exceeds twice the number of wrong entries. Rebuild B, check symmetry and count mismatches on the entire panel. Only the true B can pass. The power of L in this decoder is large but fixed.

### Elementary list-code details

Choose a small constant $\rho<\delta/4$. Use a binary inner linear code on b bits with all relative nonzero weights within $\rho$ of half and length $O_\rho(b)$. Independent uniform generator rows work by a binomial tail and union bound. Choose each row to minimize the conditional expected number of bad words, summing binomial tails for the remaining rows over $2^b-1$ messages. This is deterministic polynomial in $2^b$. For any received block at most $K= \lceil 1/(0.1^2-2\rho)\rceil$ messages are within 0.45. Indeed the normalized sign vectors each correlate at least 0.1 with the received word and have pairwise inner products at most $2\rho$. Apply Cauchy–Schwarz to their sum. Take $\rho<0.001$.

Encode d bits as $k'=\lceil d/b\rceil$ field coefficients, zero padding, evaluated at $n=Ck'$ distinct elements of a binary field of size $2^b$, b the least width permitting this. Choose a sufficiently large fixed integer C. Then $b=O_\delta(\log(d+2))$, and $nb=O_\delta(d)$. At most $1/C$ of outer blocks vanish on a nonzero message, giving the required balance. Enumerate inner lists. At 0.4 total error the correct field symbol occurs at at least $n/9$ points. Interpolate a nonzero polynomial $P(X,Y)$ vanishing on all listed pairs with degrees $\deg_X\le\lfloor n/36\rfloor,\ \deg_Y\le J$ for fixed $J>36K$. There are more coefficients than equations. With $C>36J$ the degree after substituting a message polynomial is below $n/9$, so the substitution is identically zero. Find all such roots coefficient by coefficient. Strip the common power of X from P, try each root a of $P(0,Y)$, replace Y by $a+XY$, strip again and recurse to depth $k'$. At a root of multiplicity h the stripped specialization has degree at most h since the term of degree h in the new Y already has X-order h. Thus at most J active branches per depth. Verify the final words. This is the elementary interpolation list-decoding argument, with no claim of novelty for the coding tools.
