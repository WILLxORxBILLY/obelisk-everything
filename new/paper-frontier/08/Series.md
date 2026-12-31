# The least price at one prescribed row under a global ceiling

Fix one nonnegative triple $x=(a,b,c)$. An admissible function is symmetric, unchanged by adding zeros, and bounds every nonnegative square permanent by the product of its row values. Require **in addition** $N(u)\le R(u)$ on every input, including all larger supports. We minimize $N(x)$. Call the answer $P_R(x)$. [Nguyen §11 Q5, p.19](https://arxiv.org/pdf/2612.40351v1#page=19) asks a minimality question. This extra extremal problem is ours. See [07](../07/Triple.md) for the distinct unrestricted price.

## An explicit series answer

Here is one exact answer that uses only counts, radicals and the three entries. It trades the continuous optimization and unknown ambient size for an infinite series. The series has no optimization over matrices, no evaluations of $R$ and no unknown parameters. Its finite-size certificates and its convergence as size grows are different statements.

Choose $n\ge3$, $1\le k\le n$ and a positive integer $r$. Make $r$ labelled copies of the column set $[n]$. Use variables $z_{ij}$ for copy $i$ and column $j$, with $z_{ij}^2=0$. For a word $w\in[n]^r$ put $Z_w=\prod_i z_{i,w_i}$, and let $m_j$ count the occurrences of letter $j$. Define
$$
 A(w)=\sum_{f:[3]\hookrightarrow[n]}\prod_{i=1}^r (f_*x)_{w_i},\qquad
 B(w)=\left[\prod_{\pi\in S_d}\prod_{j:m_j>0}
  \left(\frac{m_j}{\sum_{l:\pi(l)\ge\pi(j)}m_l}\right)^{m_j}\right]^{1/d!}.
$$
Here $f_*x$ places the three entries at the three specified positions and zeros elsewhere. In B use only the $d$ occupied letters, with $\pi$ assigning their ranks. Set
$$
 U_{nkr}=[\prod_{ij}z_{ij}]\left(\sum_w A(w)Z_w\right)^k
                   \left(\sum_w B(w)Z_w\right)^{n-k},
\quad
 D_{nkr}= [n(n-1)(n-2)]^k {r+n-1\choose n-1}^{n-k}.
$$
Thus U is a homogeneous polynomial of degree $kr$ in three variables with nonnegative algebraic coefficients. Write
$$
 b_n=\max_{1\le k\le n}(U_{nk,n^4}/D_{nk,n^4})^{1/(k n^4)},\qquad
 s_2=0,\qquad s_n=\max(s_{n-1},b_n).
$$

**Theorem.** The exact minimum, attained even in the class of unconditional norms, is
$$
 \boxed{P_R(x)=\sum_{n=3}^\infty(s_n-s_{n-1})
 =\lim_{n\to\infty}\max_{1\le k\le n}U_{nk,n^4}^{1/(k n^4)}.}
$$
Both approximations converge uniformly on bounded triples. For any proposed positive price p, failure is equivalent to **one finite coefficient inequality** $U_{nk,n^4}>D_{nk,n^4}p^{kn^4}$ for some $n,k$. Evaluating early coefficients is expensive. No effective error rate in the unrestricted dimension is proved. A finite local formula equal to this series would be substantially stronger.

## Why the cap changes the quantifiers

Mark k rows. Place independent permutations of the same padded x there and allow arbitrary ordinary rows of $R$-price at most one elsewhere. Write $M_{nk}$ for the maximum permanent to the power $1/k$, and $M_n=\max_k M_{nk}$. Nonzero admissible prices are positive by completing a positive entry with singleton rows. Thus every admissible price under the cap is at least $M_n$ at x, even when an ordinary row coincides with a mark. Conversely $P=\sup_n M_n\le R(x)$ works by charging P on that orbit and R elsewhere. Normalize only ordinary rows, using homogeneity of R. Purely ordinary tests are [Nguyen Prop. 1.1](https://arxiv.org/pdf/2612.40351v1#page=2). Zero rows cause no problem. Padding by a singleton gives $M_{n+1}\ge M_n$.

To attain P by a norm, take as atoms all signed permutations and paddings of $x/P$ when $x\ne0$, and the entire unconditional R unit ball on finitely supported sequences. Use the infimal sum of absolute coefficients in a finite atomic decomposition. Each atom has bounded supremum norm because $P\ge\max x_j$, $R(u)\ge\max u_j$. Singletons span. The norm is symmetric, zero invariant and bounded above by R. For a square of atoms take absolute values and truncate to the tested columns. A truncated mark in size at least three can be enlarged back to a full mark by filling empty slots. For smaller sizes pad the square first by singleton rows. The tests defining P apply. Multilinearity and the triangle inequality finish the proof. The zero triple just uses R. The norm is chosen for this one orbit.

## Elimination of the continuous variables

By [Nguyen (1.3)–(1.4)](https://arxiv.org/pdf/2612.40351v1#page=2), $B(w)=\exp(-r\Lambda(m/r))$ is precisely the maximum of $\prod_j u_j^{m_j}$ subject to $R(u)\le1$. The definition gives the upper bound. The inverse parametrization [below](Cuts.md) attains it even when some letters are absent. A row maximizing an individual monomial need not maximize the whole polynomial.

Expand a fixed permanent to power r. The top coefficient forces each copy to use each column exactly once. Summing the placements of the marked rows gives the A factors. For the ordinary rows group words by their count vectors and maximize each resulting monomial separately. This gives exactly U. Each term group consists of all words with one fixed placement per marked row and one fixed count vector per ordinary row. The group coefficient includes all matching multiplicities and the marked weights. There are at most D such groups. Every optimized group is bounded by the full sum evaluated at that group's own maximizing ordinary rows. Nonnegativity is essential. Conversely the sum of individual maxima dominates every joint choice. Therefore
$$
 (U_{nkr}/D_{nkr})^{1/(kr)}\le M_{nk}\le U_{nkr}^{1/(kr)}.
$$
This is a two-sided bound **at each fixed size**. [Mixed.sandwich](Mixed.lean) formalizes the sum versus individual maxima step over rational scalars. Rational ordered-field algebra there is separate from the real analysis used here.

With $r=n^4$, $\log D/(kr)=O((\log n)/n^2)$ uniformly in k. Both ends track $M_n$, proving the formula including the finite violation criterion. A strict violation persists at larger sizes by padding. In particular no uniform bound on the proportion of marks was assumed. For uniform convergence, $M_n(x+y)\le M_n(x)+R(y)$ follows by expanding the k marked rows, charging the y choices as ordinary and applying the bound for each remaining number of marks, including zero. Monotonicity gives $|M_n(x)-M_n(y)|\le R(|x-y|)\le\|x-y\|_1$. A finite net now gives uniform convergence on each compact cube, also for the coefficient bounds. Uniform convergence alone supplies no numerical stopping rule for the size limit.

## Computation and limitations

[coefficients.py](coefficients.py) uses r occupied-column masks and quotients by permutation of the copies, keeping transition multiplicities. For d occupied letters the marked coefficient sums injections of those letters into the three slots and multiplies by the number of ways to place the unused slots. It vanishes for $d>3$. Ordinary weights use integer roots with outward rounding on a dyadic grid. The [oracle](coefficients.json) compares this calculation with labelled permutation products and explicit placements, using the same rounding scale and all n letters in the suffix formula. All 75 pairs of intervals matched. Fixed-size precision can be increased independently of n. The defaults are small replay examples, not evaluations at the very expensive diagonal $r=n^4$.

The same reasoning handles several distinct marked orbits by one polynomial factor per orbit. Replace $p^{kr}$ by the product of their proposed prices to the corresponding powers and use the same count D for three-slot marks. Thus compatibility under the cap has a countable family of explicit algebraic tests. Necessity follows by using the proposed prices. For sufficiency pad a violating square, keeping its original marks and using ordinary singleton rows. The same exponential comparison detects it. This does not imply simultaneous attainment of different pointwise minima.

## Getting an actual witness out of a strict inequality

The coefficient test is constructive. Fix any violating indices, set $r=n^4$ and retain the full labelled expansion. Select a group with optimized weight at least U/D. Use its specified placements and take $q=m/r$ separately on each ordinary row, then put $u_j=q_j\exp(-B_j(q))$ on its support and zero elsewhere. Every entry is algebraic for rational x, since suffix masses are rational and the exponents have denominator dividing $n!$. This square violates the proposed price. To avoid comparing ties one can stop at any group whose outward-rounded lower bound exceeds $p^{kr}$. The existence of a strict gap guarantees termination in this finite search for rational data. This prescription also constructs an extremizing sequence by tracking the increasing record terms. The compressed counter only gives the sums. Recovering the placements can cost exponentially more.

Uniform, two-entry and zero triples already have $P_R=R$ by the flat square, reversed pair and zero witnesses. Every other triple has $P_R<R$ by [the earlier simultaneous correction](../07/Audit.md). The series specifies how much improvement is possible at that point while leaving the global ceiling intact.
