# 2 · One circuit defeats all fixed raw splits

[Compiler and margin](COMPILE.md) · [Different obstruction for suffix support](SHIFT.md) · [Correlation source](../replace/SLICE.md#44-a-disclosed-obstruction-to-the-success-set-route)

**Theorem 4.** A uniform exact-half family with constant payload has all of the following properties for sufficiently large parameters.

1. For **every** partition into tested raw positions $Y$ and compiled raw positions $Z$, even allowing any order or binary tree on $Z$ dependent on $y$, the single-route criterion of Theorem 3 fails for the original enable function and raw cut-rank compiler. This holds for every fixed degree and polynomial norm, margin denominator and rank cap. The failure uses the function of the final wire alone.
2. A polynomial-time pass over the syntax extracts a polylogarithmic number of guarded computations, each with polynomial gatewise rank in its own raw order. Their disjunction is exactly enable. Search is deterministic, including after arbitrary raw bit fixings. It can even preserve every original seed on its correct branch.
3. This is a method obstruction. A shortcut such as guessing the data word and solving the last bit is possible here. Neither a lower bound for seed search nor a bound against arbitrary reparametrization follows.

### 2.1 The source

Let $n=2^l$ and $r$ the largest power of two at most $l/4$, taking $l\ge16$. Consecutive aligned blocks of $r$ data bits $X_i$ give $G=\bigoplus_{j<n/r}\prod_{i\in j}X_i$. Here $i\in j$ means a position in block $j$. Make a list of shifts in the binary group of order $n$. For $L_0$ the least power of two at least $512lr^2$, enumerate all $q=L_0^2$ pairs $a,b$ in the field of order $L_0$. The shift has bits $\langle b,a^i\rangle$ for $0\le i<l$ in a fixed binary basis. Repetition is allowed. The nontrivial character averages are bounded by $\epsilon=l/L_0$ by the univariate root bound. Use the field construction of [Report 07 §4.2](../replace/SLICE.md). All parameters and the shift list are uniform in $n$.

For a nonzero shift $d$, take the perfect matching of $i$ with $i\oplus d$. Write $C_d(X)$ for the integer count of edges with both endpoints one. Take $C_0=0$. With weight $w=\sum_i X_i$, list entries $d_j$ indexed from zero and one independent bit $z$, set
$$
 M=[C_{d_{w\bmod q}}(X)=0\bmod 3],\qquad E=z\oplus G\oplus M .
$$
The extra bit gives exact half. Use the following literal layout to remove any circuit discovery assumption.

* Start one-hot registers at residue zero. A new bit $x$ updates every residue by $(\neg x\land s_i)\lor(x\land s_{i-1})$, indices cyclic. With the AND/NOT OR macro and no sharing of $\neg x$, per residue this is 3 AND and 4 NOT. Compute weight modulo $q$ once.
* For each list entry count its edges modulo three by the same update after each pair product. AND residue zero with the corresponding weight guard. XOR the guarded bits into an accumulator from zero. Form $G$ by left products and XOR from zero. Two final XORs finish enable. An XOR macro has three AND and four NOT.
* Put $b_0=n/r$, $u=$ total edges counting repetitions and $J=nq+3u$. Then
$$
 A=3J+u+4q+b_0(r-1)+3b_0+6,\qquad T=4(J+q+b_0+2).
$$
An explicit shared-product upper bound is $J+u+q+b_0(r-1)$ using $s_i+x(s_{i-1}+s_i)$ and free XOR. This is no minimality claim. The source has $H=O(nq\log(nq))$ bits and tagged formula size $L=O(nq\log(nq))$ by [§1.4](COMPILE.md). Both are at least linear in $n$. Generate the canonical layout and compare it literally to the input before applying the rewrite, or parse an explicit list and verify its matchings and guards. Neither equivalence testing nor advice is necessary.

### 2.2 If fewer than $n/(2r)$ data bits go to $Z$

Fix *any* $Z$. At least $m=n/(2r)$ complete blocks remain in $Y$. Freeze other data and the extra bit. View the free rectangle as $r$ groups of $m$ independent bits, one group per within-block position. For any degree $D<r$ sign on $Y$, the absolute correlation with the sign of enable (either sign convention) is at most
$$
 3q^2 (1-2^{1-r})^{m/2^r}.
$$

Indeed expand $(-1)^M$ as a sum over $j$ of the weight guard times $(-1)^{[C_{d_j}=0\bmod3]}$. Fourier-expand the guard on the cyclic group of size $q$ and the other factor on the group of size three. There are at most $3q^2$ terms with coefficient magnitudes at most one. Each phase factors into unit complex functions on individual bits and on pairs. Each misses a group. The degree-$D$ sign also factors over monomials missing a group. The only remaining full interaction is $(-1)^G$.

For completeness, assign each factor to one group it misses. To take a square, average first in that group, remove its outside factor by absolute value and apply Cauchy–Schwarz to the remaining variables. Expand the squared inner average using two independent copies and complex conjugation. All factors assigned to later groups still miss those groups. Repeat for each group. The $2^r$-th power is bounded by the box average of the GIP sign. Its exponent reduces modulo two to the sum over blocks of the products of the $r$ bit differences. The products are independent with mean $2^{-r}$, giving the displayed bound. This is the [Babai–Nisan–Szegedy argument as presented by Viola and Wigderson §3.3](https://www.math.ias.edu/~avi/PUBLICATIONS/MYPAPERS/VW07/vw07.journal.pdf), applied also to the cyclic phases. Averaging frozen bits preserves the bound.

Since $4^r\le\sqrt n$, the bound is $\exp(-\Omega(\sqrt n/r))$. For a minorant $h_z\le J\le E$, pointwise $h_z\le(2E-1)h_z$ since $h_z\le0$ on failure. Here the subscript denotes a fixed assignment of the whole compiled part. Even polynomial norm gives negligible mean, uniformly in that assignment. Thus there is no inverse-polynomial margin, including with arbitrary blanks.

### 2.3 Otherwise the compiled part is too large

Fix *any* $Y$. A prefix cut bisects the compiled data to within one bit. In a binary tree descend through a child containing more than two thirds of the compiled data as long as possible, then take its heavier child. Either way choose a cut with compiled data sets $A,B$ of size at least $n/(6r)$ on opposite sides.

**Find a matching.** Under uniform list index the expected crossing count is at least
$$
 |A||B|/n-\epsilon n.
$$
Indeed the averaging operator on translations has eigenvalue one on constants and absolute eigenvalues at most $\epsilon$ on all other characters. Apply Cauchy–Schwarz to the centered indicator vectors with unnormalized Euclidean norms at most $\sqrt n$. Disjointness makes the scalar product count each crossing edge once. Some nonzero list entry $d_j$ has at least $n/(40r^2)$ crossings.

**Keep the selector fixed.** Set $k=\lfloor n/(1024r^2)\rfloor$. Retain $k+2$ crossing edges. For each of their $2(k+2)$ endpoints choose one extra data bit on the **same** side from a fresh matching edge touching none of the previously used edges. This is possible greedily since at most $6(k+2)$ positions are excluded at any step. Set each such bit to its endpoint's complement and freeze its partner. The total weight of each endpoint and copy is one for every row and column. At least $n/(2r)-6(k+2)$ free compiled data positions remain, more than $q$ eventually. Fix them once to force residue $j$, including all previously fixed bits. Any still free $z$ is fixed too. This restriction uses only independent choices of rows on one side and columns on the other.

The selected count modulo three now has one term $x_i y_i$ per retained edge, plus unary functions and a constant. Each of the last two edges can contribute at least two distinct residues because its mixed difference is one modulo three. Two subsets of size at least two in the three-element group sum to the whole group. Thus three settings of those control edges give all residue tests of the remaining
$$
 S(x,y)=\sum_{i=1}^k x_i y_i + U(x)+V(y)
$$
on the same $2^k$ by $2^k$ grid. Unary contributions from compensators cause no problem.

**Force rank.** Over $\mathbb F_4$ let $\omega$ have order three. The three indicator matrices of $S$'s residues combine with coefficients $1,\omega,\omega^2$ to form $(\omega^{S(x,y)})$. Apart from nonzero row and column scales this is the $k$-fold tensor power of the matrix with rows $(1,1)$ and $(1,\omega)$. It is invertible. At least one indicator has rank $\ge2^k/3$. A binary matrix has the same rank over this extension, by minors. On each restriction $G+z$ has binary degree at most $r$, since copies used only affine substitutions. Its matrix rank is at most $\sum_{i=0}^r\binom ki=2^{o(k)}$ by grouping row monomials. Rank subadditivity gives an actual enable submatrix of rank at least
$$
 2^k/3-2^{o(k)} .
$$
This beats every polynomial in the encoded length, uniformly over orders, trees and fixed $Y$ values. Together §§2.2–2.3 exclude all fixed raw mixed splits for the stated criterion.

### 2.4 Recover by changing the order on guarded branches

Route $j$ recomputes just the weight guard, $G$, the selected matching and the test $z+G+[C_{d_j}=0\bmod3]=1$ on that guard. Zero shifts use the constant test one. Each seed satisfies exactly the guard for its weight. The diagram of blocks has a special property. Translation by XOR sends each entire aligned block to another entire block or to itself. Order the positions by these orbits of one or two blocks, then read $z$. Process counts and XORs in that order, which is legal by associativity of modular addition and XOR. Re-evaluate the **source** on a returned seed to fill every omitted wire.

For any fixed route wire, scan retaining weight modulo $q$, matching count modulo three, running parity and at most $2r$ bits of the current orbit. Within an orbit all local gate values are determined by these and the known scan position. Record the selected wire when computed and keep it until the end. The same argument covers the final AND/NOT macros. Hence the number of distinct rows for that wire at any cut is $O(q2^{2r})$, polynomial in $H$. This bounds the rank. The routes have $O(nq)$ gates each and there are $q$ routes. Fixing raw variables can only restrict the matrices. The construction therefore solves even sparse restrictions without relying on density or treating any invalid exclusion reply as evidence.

The splitting argument is exact at the level of seed support. It does not give low-degree traces retaining a random start. The converse obstruction concerns one raw split of **the original function**. It says nothing against other rewrites, circuit-specific coordinates, approximate retention or a solver reading the payload.
