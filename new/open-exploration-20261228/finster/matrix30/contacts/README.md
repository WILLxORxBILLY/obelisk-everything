# 206 · Exactly four additional contacts to repair the matrix-dual obstruction

[Twenty actual matrices 200](../operator/README.md) · [Matrix test 42](../../triple/caps/README.md) · [Exact certificates](check.py) · [Lean](Repair.lean) · [Plate 236](../graph/atlas/236.png)

## 1. Result with all sampling weights free

Keep the true diagonal, within-twin price and determinant floor of Report 200. For every selected **undirected pair of specific marked sites on distinct unsigned axes**, retain its true price, or just its certified lower bound $.14+1.8\epsilon$ from the shifted determinant there. On all unselected pairs outside the twin blocks use the floor. No match is drawn in place of independent sampling. This defines a one-sided lower price table for the actual iid model. A 'contact' in the count below means one such selected entry and its symmetric mate. It is a unit of mathematical price information, without an assumed primitive or physical query implementation.

Group the twenty sites into ten signed labels $(i,s)$, each with two possible marks. A **compatible cover** of the selected contacts deletes at most one mark per label and hits every selected edge. Let k be the fewest deletions, infinite if impossible. For $0<\epsilon\le1/100$ put $l=\epsilon^2$, $S=1-6l+l^2$.

* The retained table certifies $L>.94$ for every weighting **if and only if $k\ge4$**.
* For finite k its exact minimum, independent of the precise retained costs above the stated bound, is
$$
 B_k=.14S+\left(\frac{k}{8+12l}+\frac{10-k}{8+6l}\right)^{-1} .
$$
* Thus **four** is the least possible number of extra entries. At the critical value $k=4$ the excess is exactly
$$ B_4-.94=\frac{l^2(4+21l)}{25(5+6l)} . $$
It is fourth order, even though the true uniformly weighted gap is linear. The opposite signs on the same unsigned axis need never be repriced.

If marks are discarded inconsistently at two occurrences of a label, the combinatorial criterion is lost. This theorem concerns the sharp repair of this relaxation. Report 199 already rules out cheaper actual laws on the five planes without measuring these four entries.

## 2. General two-mark inequality for arbitrary populations

The next inequality applies to arbitrary orientations, split spectra, traces after normalization, and even continuous components. Use any partition into labels i with positive masses $P_i$ and binary marks at each. Let $t_{ia}$ denote the conditional probability of mark a. Suppose the true iid price is bounded below by
$$
 B(P)+\sum_i \gamma_i P_i^2(t_{i0}-t_{i1})^2+
 2\sum_{ia,jb\in E} d_{ia,jb}P_i P_j t_{ia}t_{jb} .\tag{1}
$$
The last sum is over unordered edges between different labels. All $\gamma_i,d_e$ are positive. Such a bound follows by taking conditional pair lower bounds on the two marked sets, a common baseline matrix and an additional $2\gamma_i$ on equal marks within label i (absorbing $\gamma_iP_i^2$ in B). No conditional independence inside a site is needed. Subtraction for any omitted overlaps is required before declaring (1).

Keep any edges satisfying
$$ d_e P_iP_j>4\max(\gamma_i P_i^2,\gamma_j P_j^2). \tag{2} $$
Drop the other edges. In excess of B the price is at least
$$
 \min\left\{\tfrac12\min_e d_e P_iP_j,\quad
 \min_{\text{compatible covers }D}\sum_{ia\in D}\gamma_iP_i^2\right\} .\tag{3}
$$
Use infinity for an empty minimization. Whenever the second alternative is no larger than the first, it is the exact infimum of the retained expression with the marks free. In particular this is an applicable unrestricted test only when its **pair lower bounds** are proved for the given population. There is no claim that every support admits a useful partition.

**Proof.** At each label designate a majority mark, breaking ties arbitrarily. Write $x_i\in[0,1/2]$ for the minority mass fraction, $c_i=\gamma_iP_i^2$, $w_e=d_eP_iP_j$. An edge with two majority marks pays at least $w_e/2$. Otherwise relax each majority factor on edges to $1/2$ and minimize the remaining polynomial on the closed box of x. Every minority incident to a majority must be zero at this minimum, since the added slope $w_e$ exceeds the largest possible negative slope $4c_i$ and all remaining edge derivatives are nonnegative.

On a minority-minority edge both endpoints cannot be positive. If either is $1/2$, the derivative at the other is positive, again by (2). At two interior endpoints the two-variable Hessian has diagonal $8c_i,8c_j$ and off-diagonal $2w_e$, hence strictly negative determinant. This contradicts minimality on that face. Thus every edge has a zero endpoint. Paying the corresponding $c_i$ proves (3). Conversely zero the selected marks of any compatible cover and split all untouched labels evenly. All edge products vanish and the remaining cost is exactly the cover cost. This also proves sharpness in the stated regime.

## 3. Applying the inequality

In 200 subtract $.14 S$ everywhere. Inside each signed label the diagonal is $8+12l$, twin entry 8. In (1) take
$$
 B(P)=.14S+(8+6l)\sum_i P_i^2,\quad \gamma_i=6l,\qquad d_e\ge1.8\epsilon\ge180l.
$$
If any $|P_i-.1|\ge.01$, then $B(P)\ge B_0+8(.01)^2>B_{10}$. Otherwise (2) holds, and the majority-majority bound is at least $90(.09)^2l>.6l=B_{10}-B_0$. Thus in the absence of a compatible cover the minimum exceeds $B_{10}$. For a given cover forcing k labels, the residual unshifted quadratic plus cover cost has coefficients $8+12l$ on these labels and $8+6l$ elsewhere. Weighted Cauchy gives $B_k$, increasing strictly with k. Choose the masses proportional to inverse coefficients and the cover marks as in §2 for attainment. This proves the formula. For $k\le3$, even uniform label masses with those marks give excess at most $(-.24+.18)l+.14l^2<0$. This is a false saving on the retained table only.

At most three selected edges always have a compatible cover of size at most three. Independently choose one deletion at each label by a fair abstract bit. Each edge is missed with probability $1/4$, so some assignment hits them all by the union bound. Delete only one hitting endpoint per edge from that assignment. Conversely four disjoint pairs on eight distinct signed labels need four deletions and suffice. Four entries between a single pair of signed labels are incompatible and suffice too. Four entries sharing one common marked endpoint can be covered by one and do not suffice.

For a finite graph one can enumerate $3^m$ choices to price the second term of (3) on m labels, scanning the edges per choice. The optimization with a free threshold includes minimum vertex cover by using only one designated mark at each label. Feasibility of a compatible cover alone is a two-literal Boolean satisfiability problem. With threshold four one need only check through three deletions. The ten-label control uses no search over spectral roots beyond the proved entries of 200.

## 4. What remains

The complete graph of certified cross-axis prices gives much more than four entries. Their leading cost is quantified by the sharp inverse in 200b. A general cheaper law would have to defeat (3) on every admissible partition with actual prices. The unsolved step is forcing sufficient coverage from matrix geometry when the marks are not supplied in twin pairs, especially for laws on which neither of the spectral tests in 198 and 202 applies. The theorem does not extrapolate a finite number of measurements from this fixed family to arbitrary supports.
