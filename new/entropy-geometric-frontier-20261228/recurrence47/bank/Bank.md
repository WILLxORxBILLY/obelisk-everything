# One matched rim supplies both gains

## A four-product theorem at every size

Use the paired frame $k=4$, legally reusable real unit rim inputs, ordered products and exactly the [recovered cap](../../complement/Source.md). Allow previously generated expressions as fixed sides. All permissions in this paragraph are premises. Radius is never divided out. Suppose a finite bank of distinct rim inputs admits even one matching of legal outgoing to incoming contacts. This is a support hypothesis, independent of which contacts occur or how often.

**Then some cone ray in the bank admits both a strict contraction and a strict expansion from three seeds with at most four distinct preparatory products in total.** The expansion may only be applied to inputs that fit after expansion. The four-product guarantee is optimal. Three distinct seeds are necessary by the [two-ray contraction argument](../../complement/Source.md), including at arbitrary generation depth.

Write $\alpha=2\arcsin(1/8)$. By the [gap test](../../complement/Geometry.md) every clockwise gap is at most $\alpha$. In fact a matching has equal positive winding over each gap, and the first-successor permutation works conversely. Choose an arc $X\to B$ with separation $\delta$ in $[\alpha/2,\alpha]$. Take one gap if possible, otherwise accumulate short gaps until the lower threshold is first reached. Put
$$
 M=K(X,B),\qquad K(M,B)=bB,\qquad b=32\sin^2(\delta/2).
$$
Here $1/8\le b\le1/2$ by the half-angle formula. Use $j=1$ if $b\le1/4$, otherwise $j=2$. Repeated use of M gives $T=sB$ with $s=b^j\in[1/16,1/4]$. For another preceding direction A at clockwise separation $0<\theta<\pi$ from B, put $D=K(A,T)$. By direct expansion
$$
 r_D=8s\sin(\theta/2),\qquad K(D,B)=aB,\qquad a=32s\sin^2(\theta/2).
$$
The last display describes the coefficient, without attempting an over-cap product. D has positive depth $4s\sin\theta$ and is exterior. Exactly the following conditions make it capped and expansive
$$
 1/\sqrt{32s}<\sin(\theta/2)\le\min(1,1/(8s)).
$$
For $s\le1/8$ this gives angular width at least $\pi/2$. Above $1/8$ the width decreases. Indeed $u=1/(8s)>v=1/\sqrt{32s}$ and $-u'>-v'>0$, so $\arcsin u-\arcsin v$ decreases. At $s=1/4$ the width has cosine $(3+\sqrt{21})/8<31/32=\cos\alpha$. The open interval already contains a bank point. This A is distinct from X because the lower threshold exceeds $\sin(\alpha/2)$. On input $yB$, M always fits for $0<y\le1$ and D fits exactly for $0<y\le1/a$. Thus an actual legal expansion is possible after sufficiently many contractions. The theorem gives access to factors, without ranking competing actions.

## Propagation to the whole bank

Suppose further that the rim positions are rational Cartesian points. Then both a and b have strictly positive exponent of two. Indeed every reduced denominator is odd, and $32\sin^2(\theta/2)$ is eight times the squared chord. Thus no positive powers of a and b multiply to one. In particular $\log a/|\log b|$ is irrational.

All positive scales up to one on B are now limits of generated scales. For any desired negative log-scale take nonnegative integers $m,n$ with $m\log a+n\log b$ approaching it, by density of irrational rotation modulo $|\log b|$ using arbitrarily large m. Apply n contractions first, then m expansions. The final bound controls every expansion. This proof selects finite words separately. It does not stipulate an infinite process.

For another bank direction P, let $u$ be half its chord from B. If $1/4\le u<1$, crossing $yB$ with P and the result again with P gives scale $32yu^2$ on P, ordering each product positively. The first radius is $8yu$. For any desired final scale strictly between zero and one the required $y$ is strictly below one and the first radius is strictly below one. Approximation from the generated scales therefore transfers density. Every pair of bank positions has a common bridge of this kind. Exclude arcs within $\pi/6$ of either and their exact antipodes. The remaining length is at least $4\pi/3$ in at most four intervals, one wider than $\alpha$. This suffices since $\sin(\pi/12)>1/4$.

Consequently every original role also admits both factors, possibly after more preparation. Pick a preceding bank point at separation between $\pi/3$ and $2\pi/3$. For $u=\sin(\theta/2)$ the interval $1/(32u^2)<s<1/(8u)$ is open and nonempty. Generated scales on that role give expansive sides from inside it and contractions below it. This dense support coexists with [exact nonreturn](../../complement/lean/Lean.md).

## Exact finite costs

On the [four reconstructed banks](../../complement/contacts.json) the least joint preparatory costs are respectively **4, 4, 3, 3** for sizes 24, 26, 50, 52, for every choice of target role. Use the same construction with X one position before B, A respectively 3, 4, 12, 13 positions before B and $j=2,2,1,1$. For size 24 at positions 0 and 12 use the opposite offsets and reverse all products. That bank lacks a matching, so matching is sufficient and unnecessary for this result.

For the lower bound, any fixed expanding side must have $16(r_D^2-d_D^2)>1$. Rotate the cone ray to $(1,1,0)$ to see that D has first two coordinates equal and the absolute gain is four times the absolute third. Leaves therefore fail. With one gate test all leaf pairs. With two test a first result against a leaf. At three gates the final two inputs are either two first results, a second result and a leaf, or a second result and its own first ancestor. Equal inputs vanish. The [census](bank.json) gives the number of legal candidates and largest squared gain in each family in this order, counting construction paths. All lower-cost families have maxima strictly below one. The [checker](bank.py) uses rational arithmetic, verifies all 152 constructions, both action thresholds, reversed orientation failures and common bridge counts. Run `bash verify.sh` in this folder.

The four-gate lower bound persists at arbitrarily large sizes. For the 26 bank even allowing $d=0$, repetitions and both orders at zero depth leaves all these strict gain bounds intact. This is the closed census in the data. If arbitrarily small perturbations into clusters about those positions permitted cheaper expansion, pass to a subsequence with fixed gate pattern and fixed limiting leaf positions. Continuity and the closed cap give a limiting candidate with squared gain at least one, a contradiction. Replace each point by any equal number of nearby distinct rational rotations, retaining antipodes. All original gaps are strictly below the cap. For sufficiently small clusters of size at least two even all double gaps fit. Richer local support alone need not lower preparation cost.
