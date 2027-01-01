# 25.4 · The exact unrestricted price for arbitrary multiplicities

[Report](REPORT.md) · [Transducer](price.py) · [Lean criterion](Closure.lean) · [Controls](checks.log) · [Native lift](Lift.obl) · [Original bank](../bank24/FOUR.md)

## 1. Inputs and answer

Use a validated two-call route including its terminal. Use independently attainable local inputs, four original actors, one symbolically specified future per site common to all factors of a joint question, the complete squarefree output bank, affine input and output operations and unit charge per shared binary product. In particular all sites in a repeated class still vary independently. Work over the binary field.

Let H be the matrix calibrated from the route as in [24.5](../bank24/FUTURES.md), in any row basis. It has m nonzero columns with rank r. Group equal columns, retaining the distinct column types c, their dependencies and their positive multiplicities $k_c$. For J ranging over **independent sets of types**, including the empty set, compute
$$
B_b=\sum_J 2^{r-|J|}b^{|J|}\prod_{c\in J}k_c,\qquad B=B_{13},\quad D=B_4,\quad L=B-1-4m.
$$

Here is one finite formula using just binary linear algebra and coordinate products. It determines the minimum even when a program can reuse arbitrary earlier mixed products. It can be very large. The short formulas in [25.3](SLICE.md) avoid evaluating it on their families.

* Take the **six actual cells** $\Gamma=(0,5,13,12,14,10)$ at each site. Work in $F=\mathbb F_2^{\Gamma^m}$. Use the four coordinate readings as local labels. Use $q=[z=13]$ on these cells. Form the r baseline functions $Q=H(q_i)_i$.
* P is the span of 1 and all tensors with one coordinate per site of an independent support I. W consists of the span of those same tensors multiplied by arbitrary squarefree products of a basis of row combinations of Q vanishing **in their coefficients** on I. Choose this basis separately for each I. Thus $P\le W\le F$, $\dim W=D$. Vanishing on I does not require a row to have zero value on all the other sites.
* For each subspace Z of $F/W$, let C be its entire inverse image in F. Start X at P. Repeatedly adjoin to X every pointwise product $uv\in C$ with $u,v\in X$, taking the linear span, until stable. Write $b(Z)=1$ if **some** Q row is still missing, otherwise zero. Only available operands may be multiplied.
* Put $U=[\max k_c>1]+\sum_c(k_c-2)_+$. The **exact price** is
$$
\boxed{\quad S=L+\sum_{j=0}^{U-1}\ \prod_{\substack{Z\le F/W\\\dim Z=j}} b(Z).\quad}
$$
The outer operations here are ordinary integer arithmetic. This is an exact rank formula with no quantified expressions, gate orderings, unknown matrices or oracle for optimal circuits. It is exponential or worse as a function of succinct input length. Neither a general elementary closed form in the multiplicities nor optimality of the diagonal code in unrestricted circuits follows.

## 2. Why these six cells suffice, exactly

On sixteen cells the local contrast space V consists of all functions zero at zero with even parity on the five nonzero star cells and even parity on the other ten. See [the measured contrasts](../bank24/core/atlas/README.md). On the six cells its restriction has dimension four. The four raw coordinates restrict to a basis because the five labels XOR to zero and any four are independent. The old and restricted W are precisely the two instances of [the independent-support decomposition](../bank24/FOUR.md). In particular a product spanning W with I empty may be a nonlinear function of all the baseline rows. The restricted demand equals the image of the original one by restriction. Each pure tensor of positive degree is constructed from shorter ones by adding a final factor, using one product for each new independent direction. On sixteen cells first construct the thirteen local directions from four by nine gates per site.

Write $S_6$ for the six-cell price with just the four readings per site and unit supplied. We claim
$$
S-L=S_6-(D-1-4m).
$$
For one inequality restrict a full program and discard dependent products in chronological order. Its span contains the full demand before restriction. The restricted demand has rank D and the rank of the excess modulo demand cannot increase. This gives the inequality from right to left, $S_6-D\le S-B$.

For the reverse use this retraction with entries in increasing input order from 0 to 15.

```text
0 13 13 0 13 5 5 12 13 14 10 13 12 13 14 10
```

It fixes the six cells. The true sign on all sixteen is **exactly** the pullback of $[z=13]$. Each nonzero star label occurs an odd number of times in the image list on the ten internal cells. Hence every restricted coordinate pulls back into V. The naive retraction of every internal cell to zero fails this sign test even modulo V. Each of the six test cells matters to the local rank obstruction. Omitting any one leaves at most five affinely independent points and every bit on those remaining points has an affine extension.

Extend the four pulled-back coordinates to an ordered basis of V. The implementation takes the masks [recorded here](checks.log) on the original thirteen wires. A basis change is free. In this basis the pulled-back demand is the **subset of basis indices** using just the first four choices at every occupied site, with any admissible quotient mask. It meets the full pure span precisely in the pulled-back pure span. Pay for the full pure span, replay the restricted computation beyond its pure span on pulled-back inputs, and append every missing quotient product on the other indices by removing its last quotient factor. Every intermediate in this last operation is already a demand. This uses $B-D$ additional products at most. In this accounting one may always form the pure span first at rank cost. For a minimum program adjoin that span at the start, then remove dependent products as one scans. Since the span is required at the end, the added rank is recovered exactly by the removals.

This argument also explains an invariance. Any other local alphabet with the same restricted instance, a sign-preserving retraction taking its four contrast readings into the full local contrast space, a direct-sum decomposition as above and rank-cost local completion has the **same excess** after substituting its local dimension in L. The retraction acts on truth functions of the original inputs. It supplies no extra physical reading and need never be executed as a table.

## 3. Proof of the formula

Consider a program for the restricted demand. Its final span contains W, hence is a C as above. If it uses $D-1-4m+t$ products then $\dim Z\le t$. Every product wire is in the closure for that C by induction. Conversely, stable containment of Q implies containment of W. Multiply each pure tensor by admissible quotient coordinates one at a time, all intermediates belonging to W. A successful closure computation can be realized by retaining just linearly independent additions, paying exactly one product each. Their number beyond the free inputs is at most $\dim C-1-4m$. These two directions give the exact excess as the first successful dimension. Extending C cannot spoil success. [The known construction](../bank24/FOUR.md) bounds the first success by U. Thus the summands count exactly the failed dimensions before success.

[Lean](Closure.lean) proves `exact_test` for a general binary operation on a finite-dimensional vector space with linear combinations free. Its `Reaches` formulation says every relatively stable intermediate subspace contains the target. The proof builds a program by induction on a rank budget and proves necessity including dependent gates. Specializing to the bit vectors, identifying the two banks, the retraction, the formula and the implementation use the written arguments here.

## 4. Produce a minimum program without listing all Z

[The implementation](price.py) first uses the lower and constructive upper bills in Reports 24 and 25. On coincidence it emits the corresponding diagonal program. Otherwise it searches increasing excess budgets, stopping at the constructive upper bill at latest.

For a candidate C start with P. Try basis pairs first. If stalled, for each $u\in X$ form the map
$$ X\longrightarrow F/C,\quad v\longmapsto uv+C. $$
Gaussian elimination finds its kernel. It suffices to try products by a basis of this kernel, by linearity in v. Resume whenever the span grows. This extra step matters. For three raw bits a,b,c and target $a(b+c)$, a basis of $1,a,b,c$ supplies no new legal basis-pair product in the five-dimensional target span. One multiplication by the sum succeeds. [Tests](checks.py) compare kernel and exhaustive pair closure on **all 67** caps above this raw span in the eight-dimensional truth space.

If still missing Q and budget remains, branch on adding to C one nonzero residue $uv+C$, for any $u,v$ in the stable X, then recompute from P. The list may have repetitions. To see completeness, take a successful extension $C'$ and a witnessing program. Its first product outside C has operands in X. Its residue is among these choices and remains inside $C'/C$. Induct on the remaining budget. This uses no information from an unknown program in the algorithm.

Once Q is available, lift exactly the recorded independent additions, including internal functions which may be outside demand. On basis indices using only the first four labels, use elimination on the restricted truth vectors to skip already available outputs and record the corresponding linear masks. For all other indices use the ordinary recurrence without elimination. These directions are independent of the reached restricted workspace modulo the full pure span. Indeed, if a combination of remaining demand directions lies in the full pure span plus the pullback of some function, the latter pullback lies in the full demand. Restricting it back puts that function in W. Thus it contributes only first-four-label indices. No cancellation of a remaining nonpure direction is possible. This justifies the count without storing a sixteen-cell product table.

**Size.** Let p be the number of distinct types and b the input path length. Calibration, validation and finding the row basis take polynomial work in $b+m$. The class formula needs at most $2^p$ terms, or enumeration by independent supports. Each score has $O(m+1)$ bits. The searchable spaces have dimensions at most $D+U$. Each closure needs at most that many rank increases, and at most $2^{D+U}$ first factors per saturation pass. Each node has at most $2^{2(D+U)}$ children. Depth is at most U. Thus a deterministic bound in bit operations including output is
$$
2^{O((U+1)(D+U))}\,\mathrm{poly}(b+m+6^m+B),
$$
using polynomial space in $b+m+6^m+B$ by depth-first traversal. Vector elimination, ordinal masks and explicit product/output lists all fit those factors. The generated listing uses $O((B+m+U)^2)$ bits, allowing dense operands. On short-form cases the implementation skips all six-cell truth vectors and runs in polynomial time in $b+m+B$, by independent-support enumeration and ordinary indexed arithmetic. The general price already contains Report 24's counting-hard simple images. No polynomial uniform discovery claim follows. For example the short bounds for two classes of five give $L+5$ to $L+6$. The formula decides this integer in principle. We have no practical evaluation here for that case.

**Invariance.** Permuting the sites or changing the output row basis does not change the price. Repeated column counts must be interpreted with their binary dependence data. Even the rank floor for four singletons differs for a routed chain of four independent edges and a four-cycle, which has a dependency. More generally for any direct-sum component of the column representation with zero excess one can delete that component without affecting the excess. Its demand separates as a tensor factor by the product basis. Restricting the component to zero bounds the remaining excess from above by the original excess. In the opposite direction combine the two programs and pay one product per pair of nonconstant basis directions across the split. In particular an independent singleton adds no excess. This argument does not give additivity for two components with positive excess. Two parallel pairs in independent directions are the smallest warning.

## 5. A closed form with a sharp structural boundary

For two independent types of sizes $k\ge\ell$, the [diagonal upper bound](CODES.md) is exact for **every** multiplicity in the following broader class. Compress after restricting to the union of the two axes and giving away the local contrasts as in [25.1](PAIR.md). Suppose the remaining independent product wires on that union can all be formed with free operands, including arbitrary mixing within an axis. This is a condition on the projected computation. The original program can have many layers. In this class the excess is exactly
$$ k+\lceil\ell/2\rceil-2. $$

Indeed write x,y for output masks on the n surviving products computing the two sums modulo free functions. On the A axis both x and $x+y$ require at least k products. On B, y requires at least $\ell$. The sum of the three weights is at most $2n$, by counting each position. Since $n\le 2+S-L$ the claim follows. The diagonal upper construction qualifies. Pure cross terms disappear on the axes, and the remaining quotient products involving both classes vanish there too.

Even without this structural condition, let p now count surviving gates used with nonzero coefficient in any later operand after compression. All other gates have free or previously computed operands and are needed only when selected for an output. Allow the p gates and their inputs for every mask. Then
$$2k+\ell\le 3p+2(n-p)=2n+p.$$
In particular beating the closed form by d products requires at least $2d-(\ell\bmod 2)$ such reused gates. This is a necessary condition. [The slice theorem](SLICE.md) excludes the first improvement completely for $\ell=3,4$, even allowing arbitrary dependencies.
