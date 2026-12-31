# 65 · Two endpoint audit, with an explicit debit for missing comparisons

[Pinned THIRTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Hashes of the 134 pinned files](source.sha256) · [Independent tests](independent.log) · [Exterior-cube and slab audit](../slice/Audit.md) · [Global lower replay](lower.log) · [Partial upper replay](upper.log) · [All radii](radii.log)

**Verdict.** I independently confirm the unrestricted $1/8$ theorem, the upper kernel positivity and contact identities, the two-endpoint interpolation, and the entire interval $[1/8,7/50]$ on the class below. The unrestricted $7/50$ conclusion remains **unverified here**. I found counterexamples to two intermediate bounding inferences. Neither is a demonstrated failed acceptance in the archived calculation. I found no cheaper iid population.

## An independently verified interval theorem

Use the [positive-trace coordinates](../../geometry/README.md) $x=tNA/4$, $A=wI/2+X$, $\operatorname{tr}X=0,\operatorname{tr}X^2=1$, $w=2/N$, $t=\operatorname{tr}x>0$. Put $Q=(w-1/\sqrt2)^2+4\xi^2+d^2$. Fix the mean trace at one as in THIRTEEN. Use the original sign restriction of at most two positive and two negative eigenvalues.

The following sufficient condition allows arbitrary orientations, masses and dependence. For almost every independently drawn positive-trace pair, at least one must hold:

1. Both spectra are in the all-radius band
$$\max(\xi,|d|)\le 2^{-18}(1-w^2)+2^{-56}.$$
2. Both satisfy $|w-1/\sqrt2|\le .01,\ \xi\le .01$ as in the [local theorem](../../cells/README.md).
3. They lie in a certified pair of the [734 closed boxes](ledger/boxes1024.csv), endpoints divided by 1024 in coordinates $(w,m_2,d)$. The [exceptions](ledger/open.txt) use zero-based lexicographic order $0\le i\le j<734$. There are 413 boxes whose tests against **every** box passed. A label on a shared face may use any valid covering box.

Then for $1/8\le\kappa\le7/50$ the **unique minimum** up to common unitary is the ten equal words W, with
$$
 S+\kappa T\ge (1/80+9\kappa/80)\left(\int t_+^2\,d\mu\right)^2
 +\frac{10^{-6}}{256}\left(\int_{t>0}t^2 N^2 Q\,d\mu\right)^2.\tag{1}
$$
At the lower price the sufficient condition can be deleted. The original $T\le9/80$ conclusion follows from that endpoint alone.

### Why these checks suffice

Use the two source kernels separately. Their exact constants V are $34/5$ and $904/125$ in trace-four units. [adapt.py](adapt.py) specializes the earlier [independent Gram reduction](../../kernel/check.py) to the pinned upper data. The six residual levels have ranks 64,100,27,50,22,22 with reserve $10^{-6}[Q]$ extracted from level zero. Each specialized comparison is
$$
 \sum r_i^2-(1/4-\kappa)(\sum r_i)^2
 \ge K(A,A')=(V/16)w^2(w')^2+10^{-6} QQ'+\sum_j\langle\Phi_j,\Phi'_j\rangle .
$$
Here the r are eigenvalue moduli of $AA'$. The Gram side is exact algebra over $\mathbb Q(\sqrt2)$ with directed positive-definiteness tests. The price term in the moduli-sum formulation changes from $7/8$ to $89/100$. For the contact and radial programs we set their explicit shift to $3/200$ on an otherwise identical temporary copy of the upper coefficient table. For the bulk checker the two occurrences are replaced with a directed enclosure. No shift is applied to the archived files.


The [local verification](../../cells/README.md) includes the middle strips. At the upper price the same, opposite and other tests accept 10,684, 6,658 and 4,923 leaves respectively, with all three worst upper bounds below $-2^{-17}$. Both slope signs pass on 36 boxes. The [all-radius proof](../../band/README.md) with the upper table ends at subdivision 1024 with no unresolved square, including the corners as $w$ tends to zero. This uses exact or outward-rounded arithmetic, the [ordered pairing theorem](../../geometry/README.md) and the same sign argument, not the original root estimate.

The [bulk proof](../../residual/README.md) uses the [determinant chord and product bounds](../../residual/analytic/README.md), directed Taylor bounds, and complete subdivision trees. The endpoint specializations use the same product argument. At $1/8$ the full old ledger passes again. At $7/50$ we independently constructed [new trees](ledger/trees.bin.zst), with a [per-pair ledger](ledger/summary.csv.zst). The weaker comparison used by these trees omits the new exterior slices, so failures to close are unsurprising. [ledger.py](ledger.py) skips only explicitly empty trees during partial replay, counts them and returns failure on any gap. [coverage.sh](coverage.sh) also requires exact output agreement.

| Price | Certified / total base pairs | Accepted leaves | Excluded | Local | Least positive directed margin |
|---|---:|---:|---:|---:|---|
| $1/8$ | 269745 / 269745 | 12081937 | 667516 | 34837 | 0x1.01c0ad1cp-35 |
| $7/50$ | 263462 / 269745 | 1882393 | 90307 | 0 | 0x1.5d033a9p-34 |

These figures count proof objects, not measure or volume. The upper open list contains 6,283 pairs including 258 diagonal pairs. Every endpoint formula is non-strict. For arbitrary Borel laws truncate to $t\ge1/R,\|x\|_{HS}\le R$ without renormalizing, multiply by $t^2N^2(t')^2(N')^2/256$ and integrate. The Gram terms become squared norms. Monotone convergence for the displayed nonnegative terms and the original price proves (1), since $Nw=2$. At equality $t=1$ and $Q=0$ almost surely. On that spectrum, the two-angle price minus kernel in units of 64 has 58 strictly positive bicubic Bernstein coefficients and six corner zeros across four closed pieces, at each endpoint. For the upper check the increment over the original cost expression is $(3/50)(u+v)^2$ with the clipped u,v of [the fixed-spectrum check](../../kernel/check.py). The optional short rational comparison printed by the program refers only to the lower endpoint. Consequently the only zero pairs have both principal cosines equal and in $\{-1,0,1\}$. Continuity extends this to the entire support. The [anticommutation argument](../../geometry/README.md) permits at most five signed axes. At the upper endpoint the same and distinct raw costs are $1304/25,56/25$, so equality forces ten equal masses. Affine interpolation finishes. The preexisting lower theorem and its rigidity proof are unchanged.

## A computable condition even with open pairs

Choose measurable covering labels i and let $D_i$ be the last column of [debit.csv](debit.csv) divided by 1000. Put $d\nu=t^2N^2\,d\mu$ on the positive part, $B=\int Q\,d\nu$. Define
$$
 H=\iint_{\rm uncovered} D_iD_j\,d\nu\,d\nu'
$$
on pairs satisfying none of the three conditions (one can overestimate this by using the open label pairs). For finite $\nu$ and $0\le\theta=(\kappa-1/8)/(3/200)\le1$, **subtracting $\theta H/256$ on the right of (1) makes it unconditional**. In particular $\theta H<10^{-6}B^2$ guarantees a strict loss, and $H=0$ recovers (1). This is a sufficient estimate, generally conservative. It prices simultaneous mass on unverified pairs, allowing arbitrarily many ranks and orientations. The weight of the boxes with at least one open neighbor, squared and multiplied by 2.313441, also bounds H.

Indeed $|K(A,A')|\le\sqrt{K(A,A)K(A',A')}$ by the checked PSD decomposition. [defect.py](defect.py) bounds these norms on every closed box. To reconstruct the diagonal, let $e,h,Z$ be $e_2(A),e_3(A),\det A$. Then
$$
 e=(3w^2-1)/2,\quad h=(w^3-w)/2+d\xi,\quad Z=m(m+\xi-wd).
$$
The first three coefficients of $A^2$ are $1+w^2,e^2-4wh+2Z,h^2-2eZ$ by multiplying the characteristic polynomials at opposite arguments. The R feature is $\xi^2+d^2-d^4$. Substitute, collect the polynomial, and translate it by the binomial theorem about dyadic centers. Bound every nonconstant term in absolute value with Arb and verify the proposed rational ceilings by squaring. Retaining only cost nonnegativity on uncovered pairs proves the claimed debit at $7/50$. The lower endpoint has no debit.

## What I could and could not validate in the pinned computation

The exterior-cube identity, same-sign correction, small-product slice and big-product convex endpoint argument are reviewed in [61](../slice/Audit.md). The verified Lean sources include Worst, Limit, Slab, Big and Bound (32 axiom reports). All 43 native relations from ELEVEN through THIRTEEN passed and each deliberately reversed relation failed. These controls do not certify floating-point code.

* The [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/bulk.c#L67-L77) uses a Newton value inflated by $1+10^{-9}$ as an upper root in a bound. At $s=31/32,Z=7932984984338431/2305843009213693952$ this gives $r=4362862144919033/18014398509481984>s/4$, yet $3r^4-sr^3+Z<0$. This is a one-ulp decrement of the maximal determinant. [roots.py](roots.py) checks the actual subroutine with strict compilation and rational signs. There are 527 failures among 4,080 near-degenerate probes under the stated filter. For an upper bound one can bisect on $[s/4,s/3]$ with directed polynomial signs or avoid the root as above.
* For a frozen type-7 p interval one must account for the possible interior extremum of $p+Z/p$. A rational counterexample and repair are in [61](../slice/Audit.md). A separate family with a moving boundary need not have the same supporting multipliers.
* Neither probe asserts a violation on a realized proof leaf. Agreement on selected tests in higher precision does not prove a uniform rounding bound. I do not count the claimed 108,048,455 archived cells as independently certified.
