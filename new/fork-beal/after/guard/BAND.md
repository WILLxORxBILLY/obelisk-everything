# 2 · Even a small share of sound witnesses can require exponential rank

[Lean proof of the minor](Triangular.lean) · [Exact source and tests](band.py) · [Data](band.json) · [Independent modular construction](RESIDUE.md)

## 2.1 Quantifiers

For an enable predicate $E$ on the raw seed cube, let a **sound route** be any Boolean $g\le E$. Count its raw mass, $\Pr[g=1]$ under uniform seeds. The theorem also works for any field-valued function vanishing off $E$ by counting its nonzero support and permitting nonzero diagonal entries. Normalize the selected rows by their diagonal entries in that version. A raw cut matrix uses all assignments on one side as rows and all assignments on the other as columns.

**Theorem.** There is a uniform exact-half family with $n+1$ seed bits, $H=\Theta(n\log n)$ circuit bits and tagged CNF bit length $\Theta(n\log n)$ with the following property. Suppose each of $J$ sound routes has **some** cut splitting the $n$ data bits between one quarter and three quarters with rank at most $R$. Cuts and even fields may differ between routes. Then
$$
 \Pr[\text{some route passes}]\le 2^{-\Omega(n)}
$$
for $\log_2(J(R+1))=o(n)$. The result still holds with this term bounded by a sufficiently small constant times $n$. Thus a polynomial family of polynomial-width Report 09 computations, in unrelated raw orders or binary trees, cannot cover even an inverse-polynomial fraction of actual witnesses. The lower bound uses no clock restriction on finding these routes. It also applies to a list of unguarded proposals if their **verified images** satisfy these support and rank hypotheses. The rank of a pre-verification candidate set alone would not suffice.

This gives a strict improvement over requiring exact suffix support. Each route may discard arbitrary passing assignments, and even a subexponential number of differently organized routes cannot jointly retain much. A single verified witness is still possible. The zero seed passes and has a singleton test of rank one in every order.

## 2.2 Construction and constants

Use a simple graph with $n$ vertices, $u$ edges and maximum degree eight. Take data $X$ and one bit $z$. Count cut edges as an **integer**
$$
 C(X)=\sum_{\{a,b\}\in G}(X_a\oplus X_b),\qquad L=\lfloor u/2\rfloor,\qquad
 E(X,z)=[C(X)\le L]\oplus z .
$$
Payload is constant one. Each data assignment has exactly one successful completion. The selector bit gives an independent easy solution. The proof controls how many of these successes have a common small representation in the original coordinates.

For explicit linear-size matchings take $n=d^2$ and the Margulis graph in [Barak's expander notes, Theorem 7.2, p.43](https://www.boazbarak.org/expandercourse/allnotes.pdf#page=43). For every point $(x,y)$ modulo $d$ take the four neighbors
$$
 (x+2y,y),\quad(x+2y+1,y),\quad(x,y+2x),\quad(x,y+2x+1).
$$
Undirected edges include inverse adjacency. The eight-regular multigraph has second adjacency eigenvalue at most $5\sqrt2$. Use this external spectral theorem only for the multigraph. The usual indicator Rayleigh quotient gives at least $(8-5\sqrt2)|A|/2$ crossing edges counted with multiplicity for the smaller side $A$. Remove loops and merge parallel edges, losing at most a factor eight on the cut. A balanced cut therefore has at least $(8-5\sqrt2)n/64$ distinct crossing edges. Greedily select one and discard all edges meeting either endpoint or any neighbor of either. At most $2\cdot9\cdot8=144$ edges disappear per step. The remaining selected edges are an **induced matching** of size at least $m=\lfloor n/12000\rfloor$. Any raw order or binary leaf tree has a balanced cut, by prefix bisection or descending to the heavier child until its data count first falls to at most two thirds.

## 2.3 One matching controls all sound subfunctions

Take a cut with $m$ induced crossing edges and let $w\ge0$ be an integer. An accepted point has slack $L-C$ if $z=0$, and $C-L-1$ otherwise. For one route of rank $R$,
$$
 \Pr[g=1,\ \text{slack}\le w]
 \le R\,4^{-m}\sum_{i=0}^{\min(w,m)}\binom mi 3^{m-i}
 =R\Pr[\operatorname{Bin}(m,1/4)\le w].
$$

**Proof.** Freeze $z$ and the nonmatching vertices. On the remaining $m$ pairs $(x_i,y_i)$, the score is the sum of their disagreements plus row terms, column terms and a constant. This uses the **induced** matching. Group the $4^m$ entries by $v=x\oplus y$. On each group retain as active the $j$ positions with $v_i=z$. Freeze the $m-j$ other row bits, hence their column partners. Each group now gives diagonal positions $(x,x\oplus z\mathbf1)$ on the active coordinates. The unrestrained cross entries are actual matrix entries.

Use oriented score $U=C$ for $z=0$, $U=-C$ for $z=1$, with acceptance cutoffs $B=L,-L-1$ respectively. If $x,x'$ index diagonal positions, then
$$
 U(x,y(x'))=U(x',y(x'))+\phi(x)-\phi(x')+\operatorname{dist}(x,x')
$$
for the signed row contribution $\phi$. Indeed the matched edges start in agreement for $z=0$ and disagreement for $z=1$. The sign compensates exactly. [distanceShift](Triangular.lean) proves this identity on the matched terms.

From the passing diagonal entries with slack at most $w$, greedily take a maximal family with pairwise Hamming distances greater than $w$. Sort by nondecreasing $\phi$. At every strictly lower-triangular entry the score is greater than $B$, since the column's own diagonal score is at least $B-w$. By soundness the route vanishes there. Its diagonal entries are one. The resulting submatrix has full rank over **every field**, hence at most $R$ rows. Maximality covers all original passing diagonal positions within distance $w$ of these rows. This is the [triangle and packed](Triangular.lean) argument. The volume is at most $\sum_{i\le w}\binom ji$ per row, with out-of-range coefficients zero.

There are $\binom mj$ orientation patterns and $2^{m-j}$ frozen rows for that $j$. Summing, reversing the summations, and applying the binomial theorem gives
$$
 \sum_j\binom mj 2^{m-j}\sum_{i\le w}\binom ji
 =\sum_{i\le w}\binom mi 3^{m-i}.
$$
Divide by $4^m$ and average the initial freezes. In particular the bound pays for independent choices of subsets on every orientation.

**Tails.** The common far-from-threshold set has probability at most $2\exp(-w^2/(32n))$. Indeed $\mathbb E C=u/2$. Slack greater than $w$ implies absolute deviation greater than $w$. Revealing one fair data bit changes the conditional expectation between its two possible outcomes by at most eight, by coupling the remaining bits. Each centered martingale increment has conditional moment generating function at most $\cosh(4s)\le\exp(8s^2)$. Multiply these bounds and optimize $s=w/(16n)$ in each tail. This needs no independence of adjacent edge events.

Taking $w=\lfloor m/8\rfloor$ in the matching bound, the binomial tail is at most $\exp(-m/32)$ by Hoeffding. A union of routes with bounds $R_i$ therefore has mass at most
$$
 2\exp(-w^2/(32n))+\exp(-m/32)\sum_{i=1}^J R_i .
$$
Pay the common far tail once. Small parameter values can give vacuous estimates. Conditional on being enabled multiply by two. This proves the theorem.

## 2.4 Stronger controls

* **Adaptive affine guards.** Fix any consistent transcript of rank $a\le t$ and eliminate any pivot bits. Lift a residual route to the full cube by ignoring pivots and multiplying by the cell indicator. Each parity indicator has rank at most two on every cut over every field. In characteristic two this follows from affine expansion. In any characteristic it is a union of two disjoint rectangles indexed by the parity on the row side. Pointwise products multiply rank upper bounds. Repeating rows or columns for omitted coordinates costs nothing. Extend a roughly bisecting free cut to a balanced data cut, e.g. use a one-third to two-thirds cut on free data when $t\le n/4$. Conditional mass is $2^a$ times lifted mass. Thus the preceding bound holds with a factor $2^t$ on the tail and $2^{2t}$ on the rank sum. For $t=o(n)$ the conclusion holds even with polynomially many different residual routes **per transcript**. Average conditional masses over the actual paths. A sufficiently small linear $t$ also works.
* **Edits or fixed labels.** A union of raw mass $\rho$ serves at most $\rho\sum_{i\le e}\binom{n+1}i$ of the uniform starting words under arbitrary changes of at most $e$ positions. If $\rho\le 2^{-cn}$, this is exponentially small even at $e=\lfloor\eta n\rfloor$ for sufficiently small fixed $\eta>0$, by the binary entropy bound. Similarly fixing any $a$ specified bits and preserving a witness for **every attained assignment** to them requires at least the size of that projection. In particular all $2^n$ data labels occur here. If a fixed set of $n-o(n)$ data positions must be preserved, even almost every such label is missed.
* **Scope.** These are restrictions on the image of a computation. A low-rank input guard may send all inputs to one constant answer. A nontrivial decoder may also have a high-rank image. Neither is excluded. Accepting candidates and then checking them is legal, including candidates from unsound guesses. The minor needs zeros of the **verified** relation.

## 2.5 Serialization and a sharp minor

For $u\ge1$ let $k=\lceil\log_2 u\rceil$. Pad the $u$ XORs to $2^k$ leaves and sum by the [balanced tree](LISTS.md#4-paying-for-almost-unanimous-outputs) with $F=2^{k+1}-k-2$ full adders. To compare to $L$, start true and process the $k+1$ sum bits from least significant up. With bit $x$ AND the old result with $\neg x$ if the limit bit is zero, OR it with $\neg x$ if one. Finish by XOR with $z$. With the existing macros the counts are
$$
 A=3u+11F+k+1+3,\qquad T=4u+12F+k+1+3\operatorname{wt}(L)+4.
$$
The paid upper bound is $2F+k+1$ in the original affine bank. The [exact bit formulas](../factor/COMPILE.md#14-cost-and-verification) give the lengths claimed above. Both $u$ and the clause count are linear in $n$ on the expander family.

[band.py](band.py) checks a side-three graph on all 1,024 seeds. A separate exact grid on $6m$ vertices joins each $x_i,y_i$ pair, attaches a zero to the row endpoint and a one to the column endpoint, and includes one additional fixed disagreeing edge per pair. At $z=0$ the count is $2m+\operatorname{dist}(x,y)+|x|-|y|$ with cutoff $2m$. Enable is exactly $x\subseteq y$. Its $2^m$ diagonal witnesses require rank at least their retained number over every field, by triangularity. This is sharp for **every** chosen subset by keeping just those rows. The all-ones candidate has rank one and false positives. For $m=3$ the checks cover every row choice, including empty, and all 64 cross entries. This local test is distinct from the asymptotic expansion argument.
