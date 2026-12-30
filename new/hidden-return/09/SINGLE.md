# Appendix A · How many exceptional comparisons?

## A1 · Exact count

**Theorem 09.1.** At a single recurrent entrance with fair binary probes, one wait permutation, genuine silent restoration, full pair cells and a constant tail from two, the smallest number of exceptional positive-delay **ordered pairs** admitting recursively enumerable completeness is **one**. One deterministic agreement on a pair of distinct names suffices. One self pair, of any agreement probability, always admits a two-date test. The alphabet is fixed in the hard family. Its numerical input can vary on the same rational polynomial curve as in [08 A8](../08/REDUCTION.md).

An exceptional pair here has a delay-one obligation beyond the saturated tail. Missing early requests provide no additional power. Indeed in a finite device we can add a multiple of its wait order to either endpoint while preserving the physical point. Every tail pair applies to every ordered pair of dates in the whole table, including equality. This uses legal forward scripts, with the name roles fixed. Check conflicts immediately. Without extra step constraints, repeat one complete column. With only self steps, take two consecutive columns of an actual solution and repeat them. The joint law of two fair signs is symmetric, so even the return seam is correct. The same proof works for any number of self steps and any prescribed symmetric step matrix. The converse is implementation by periodic tables. Enumerate all tables of the indicated length and solve the rational weight equations.

A stronger statement for a single deterministic cross step concerns the endpoints themselves. Its imposition identifies a time translate of two names. Eliminating one of the names by substitution can turn local or step tests on it into tests at other delays. It must still be counted.

The lower side allows arbitrary alphabets. The upper side uses [Report 08](../08/REDUCTION.md) and the following transformation. No new choice of legal first dates, post-undo residues or released outcomes is involved.

<!-- page -->

## A2 · Combining two copies

Write all output signs as actual pre-action functions of one point, including when considered under alternative legal commands. Suppose two desired equations are
$$a_i=b_{i+1},\qquad c_i=d_{i+1}.$$
Use a new persistent fair reference $R$ and a second persistent fair sign $F$ with zero product mean against $R$. Persistence uses self tails. Put $z=FR$. The two classes $z=\pm1$ each have mass one half. Use local comparisons to impose
$$
(U,V)=\begin{cases}(a,b)&z=1,\\(c,d)&z=-1,\end{cases}
\qquad B=zb,\qquad D=-zd.
$$
Implementation of these formulas is in A3. Ask only the new step $U_i=V_{i+1}$. Ask for two all-delay product means
$$E[a_i B_{i+j}]=E[c_i D_{i+j}]=0.$$

On $z=1$, the step forces $a_i=b_{i+1}$. At delay one the first zero therefore gives
$$E[1-a_i b_{i+1}]=E[a_i z b_{i+1}]-E[z]=0.$$
The integrand is nonnegative. The claimed identity holds pointwise because $a_i b_{i+1}=1$ on the positive class. Thus the first old equation holds on *all* positive seeds. Exchange classes for the second. [Lean](proof/Merge.lean) checks the transfer and support argument. The hidden selector need not be independent in this direction.

Conversely keep the old solution, draw independent fair signs $R,F$ once and freeze them. All the formulas then hold and both products vanish at every delay by independence. All new signs are fair. The same construction preserves exact open horizons.

**Failure without the first transfer.** On the positive class make all four old signs equal to one common fair sign. On the negative class reverse only $b$. Then the gate and second transfer hold forever, yet $a_i b_{i+1}$ averages to zero. All old signs remain fair, independently of the class.

<!-- page -->

## A3 · Compiling the gate with fair pairs

Use bits $x=[h=R]$ for any of the four old signs. For the first branch take $t=[F=R]$, for the second take $t=[F\ne R]$. The variables in these formulas are mathematical readings of the returned signs. A new bit $k$ is implemented as the new sign $R(2k-1)$. Use $y$ for the corresponding output bit of $U$ or $V$. Prescribe
$$E[x]=E[t]=E[y]=1/2,\quad E[k]=E[tk]=E[xk]=E[yk]=E[tx]=E[ty]=1/4.$$
Each expectation is a single comparison with $R$ or determined by two marginal pins and one pair comparison. For example $E[xy]=(E[(2x-1)(2y-1)]-1+2E[x]+2E[y])/4$. Thus $k$ is the exact intersection of $t$ with either $x$ or $y$. Equality on the selected class follows.

For $b,d$ also use the sign $B,D$ respectively. Relative to $R$ its required sign is $4k-2t-(2x-1)$. Compare it to $R$, the tag sign, the original and the intersection sign using precisely the means on the four equiprobable choices of $(t,x)$. Expanding the mean square of the proposed linear identity gives zero, forcing the identity. All exposed products here are independent of the unknown old joint law. With the independent reference, simultaneous complementation of all old and new signs may be mixed in once to ensure all individual signs are fair. Equivalently each intersection sign is already fair because the particular old marginal is fair and the selector and reference are independent of it.

One level can reuse a single selector on disjoint pairs of equations. Take a fresh selector independent of the previous table for the next level. The same $R$ works throughout if at every level each live endpoint is fair relative to $R$ in the construction. This holds by induction because a new selector chooses either endpoint independently. With $k\ge2$ deterministic copies the entire binary tree adds
$$1+\lceil\log_2 k\rceil+8(k-1)$$
names, counting the reference, selectors, two outputs, four intersections and two transfers per merge. Odd unpaired equations advance unchanged. Decode from the last merge to the first.

<!-- page -->

## A4 · Why the substitution is effective

Replace any step correlation by a fresh copy of the future endpoint and a local test against that copy. In the binary encoding of [08 A7](../08/REDUCTION.md), a required one-step color copy needs only equality of corresponding color flags. Step persistence of the global sign and palette can instead use self tails, because they are already equal at every step. Every number and name in the transformed guard is computable before seeing any realizing period. The original law can be recovered by forgetting the added columns. One chosen action is still followed by its actual inverse before the second release. All comparisons use unnormalized cylinders of that experiment. The new all-delay rows include delay one, with the identical obligation at every other delay.

Thus a solver with one extra ordered step would decide 08.1. Enumeration of finite periods and a rational weight program for each period gives positive semidecision, establishing completeness. In particular no computable flat-window cutoff exists on positive instances even in this one-step family. A finite list of short tests cannot repair the gap. For the family from 08.6 take old realizations valid through the requested dates, and apply the independent construction on those dates, with any required finite extra lookahead for copies. Every finite horizon is still feasible.

<!-- page -->

## A5 · A complete small-menu decision

**Theorem 09.2.** With at most three fair names and at most one exceptional ordered pair, two dates suffice for a *cross* step and a self step. The period bound for the cross case uses the proof below.

Let the step be $A_i B_{i+1}$. If a self tail freezes either endpoint, this step is just a local comparison, so use one date. A tail between the endpoints already saturates the step. Call the remaining name $C$. First average over the finite wait orbit and a global sign reversal. If neither $AC$ nor $BC$ is a tail, we may have to freeze $C$ if it has a self tail. Use two successive values $A_0,A_1$ with $C$ frozen when required. If $C$ is free and there is no cross tail, the full adjacent-column circulation gives a finite test, and the two-date construction below also works.

Suppose $AC$ is a tail, or $C$ is frozen. Then $(A_0,A_1,C_1)$ is exchangeable in the first two entries. Indeed global complement kills odd moments, and $E[A_0 C_1]=E[A_1 C_1]$. Pair moments and the constant determine its law by expanding each atom. Alternate the two $A$ values and hold $C_1$ fixed. For each orientation preassign an answer $B$ by the original conditional law of $B_1$ given this triple with that orientation. Use the second $A$ as the current value. Therefore each local law and the requested step hold in either orientation. The $AC$ tail holds. If $BC$ was also required, the same calculation gives it because $C$ is fixed. For a $BC$ tail only, reverse mathematical indexing first and exchange the endpoint names. This grants no inverse command.

For no cross tail and no frozen $C$, sample $(A_0,A_1,B_1)$ from the original stationary globally symmetric table. Its two $A$ values are exchangeable, by equal margins. Alternate them and conditionally assign $B$ as before. At each date assign $C$ from the original conditional law given current $A,B$. There are no constraints involving $C$ across dates. Both constructions use one initial finite draw. The answers of $A,B,C$ across the two columns form one deterministic plan after preparation.

Enumerate the 64 two-column binary words, enforcing both rotations and every ordered tail comparison by rational mixing. The bound two is sharp already for a fair alternating bit. An absent pair is a promise, not an observed refusal. Extra independent step tests are excluded. For instance requiring both $A_i=B_{i+1}$ and $B_i=-A_{i+1}$ forces period divisible by four and is realized from independent fair initial signs by a quarter turn.
