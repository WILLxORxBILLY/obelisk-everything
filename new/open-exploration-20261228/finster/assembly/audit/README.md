# 95 · Exact positive assembly of scalar cubic readings

[Focus](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md) · [Reuse proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md) · [Aperture](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md) · [Independent reader](replay.py) · [Output and event table](replay.log)

**Result.** In the unrestricted rank-five scalar cubic experiment, any two mean readings can have a common frame law for that pair yet fail to have one global nonnegative law. Three settings per test are necessary and sufficient. This is the smallest unresolved rank with this obstruction. If second moments are also supplied, a global linear budget plus a Gram condition and the disjointness zeroes characterize exactly the feasible joint tables. The reconstruction prices an explicitly encoded six-point Finster population.

## 1. Independent audit

In [Dynamics](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md), the first and last turns through v must occur **in the same unresolved lane**. Let $B$ be the known nondegenerate alternating form and $L=FF^\top B$ with an invertible binary frame F. The direct construction returns $Y(x,y)=\sum_v B(v,x) B(v,y)v$. In the through-going version $T_v(y)=y+B(v,y)v$. Writing $a=B(v,x),b=B(v,y),c=B(x,y)$, the three-turn difference is $(c+ab)x+(ac+ab)v$. On summing, the first coefficient uses only the number of lanes, c and $B(Lx,y)$. The second contributes $cLx+Y(x,y)$. This calculation does not hold with unrelated first and last recipients.

One coordinate conversion matters. With $g=(LB^{-1})^{-1}$ the calibrated aggregate product is
$$
 u*w=Y(L^{-1}u,L^{-1}w),\qquad
 C(u,w,z)=B(L^{-1}z,Y(L^{-1}u,L^{-1}w)).
$$
Indeed $BL^{-1}=g$. In raw launch coordinates the repeated-leg form is $B(z,Lx)$. The product expressed in aggregate coordinates is diagonal in F. Binary symmetry, trilinearity, nondegenerate g and diagonal calibration suffice for the reuse proof. Expanding pair-sum idempotence forces commuting multipliers in characteristic two. Commutativity of the product then gives associativity. A finite associative idempotent binary algebra has its own unit by finite joins. Minimal nonzero elements split it into orthogonal lines by multiplication and metric invariance. The unit condition in the enumeration is a restriction on the pretest candidate class, automatic on actual frame products. Mean answer probabilities are real. They cannot be substituted as a new binary trilinear tensor.

The [independent reader](replay.py) generates frames by orthogonal involutions and counts all orthogonal cliques to check completeness. It builds calibrated defects by adding tetrahedron boundaries with a shared vertex. The pair incidences cancel, enforcing the unit, and each free triangle occurs in just one boundary. The remaining triangles at the vertex are fixed by the unit. Symmetry allows testing projectors by row Grams. The passing tables are compared **as sets** with actual frame products. The rank-six counts 1,024 / 52 / 32 and 255 minimum three-test panels survive. The aperture mask bound uses stable full-operator masks selectable on actual slots. A signature block of size four admits the orthogonal change $I+J_4$, and size at most three admits only permutations. Changing physical alignment is outside the sufficiency claim. The replay checks all 768 fixed-size one-scalar obstructions, 1,344 separating triples, the adaptive and fixed small-rank scalar panels, and the [six- and eight-site fixtures](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/data/frames.json) with their actual matrix rows. The echo values are 0/12 and 97/109.

The [receipt bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md) uses disjoint occupied cells with protected reference and one retained output measurement. With these hypotheses the sector norm bounds sum to at most $2\sqrt{\epsilon(1-\epsilon)}$ on opposite answers, giving the stated leakage. Neither an authenticated connection nor an actual next call is supplied by these checks.

## 2. Smallest positive-law obstruction

Assume the reference orthonormal basis, quotient launch freedom and exact scalar-setting probabilities of Aperture §4. A single latent frame is drawn from a fixed distribution. When a joint reading is specified, the same frame is retained. A mean specifies only one event probability. Ranks here count unpinned factors. Odd unresolved rank can be embedded by adjoining a pin to give even total dimension. No restriction to a particular physical graph class is presumed.

At rank five the frame codes in the reference four cubic coordinates, ordered by integer value, are $0,1,2,4,8,15$. Any scalar setting gives a linear functional on these defect codes plus a known constant. All nonzero linear functionals occur. Indeed every nonzero exterior three-vector of a four-space is decomposable, by identifying it with a covector through a volume form and taking a basis of the covector's kernel. A word of weight k on the four coordinate bits gives exactly $k+(k\bmod 2)$ hits among the six codes. Up to complement every nonconstant read therefore isolates a **pair** of frames. Distinct functionals cannot give the same pair up to complement, since all vanish on zero and the codes span. This gives exactly the 15 edges of the complete graph on the six frames. Representatives using the four low input bits are in [the ledger](replay.log). Repeated settings, constants and complements must first be checked for consistency.

Write $q_{ij}$ for the probability of the event that the frame belongs to $\{i,j\}$. A common law is precisely
$$
 q_{ij}=p_i+p_j,\qquad p_i\ge0,\qquad\sum_i p_i=1.
$$
The complete dual test consists of

* $\sum_{e\in M}q_e=1$ for every perfect matching M,
* $q_{ij}+q_{ik}\ge q_{jk}$ for every distinct i,j,k.

Necessity follows from the event interpretation. Subtract two matching equations that share the complementary edge. This gives $q_{ik}-q_{jk}=q_{il}-q_{jl}$ for all four distinct labels. Consequently $p_i=(q_{ij}+q_{ik}-q_{jk})/2$ is independent of the auxiliary pair, since one index at a time can be changed. These numbers reconstruct each edge, are nonnegative by the triangle tests, and sum to one by any matching. Each test uses just three settings. This proves sufficiency even if different local fits were allowed on every triple.

For sharpness take the signed vector
$$
 p=(-1,1,1,1,1,1)/4.
$$
All matching equations hold. Edges through 0 have mean zero, the others $1/2$. Any two events fit some nonnegative law. The replay checks the 15 laws uniform on two frames against all 105 pairs of events. Yet the triangle through $0,1,2$ forces $p_0=-1/4$. At rank four only two frames occur, and every nonconstant event fixes the entire law after a possible complement. Pair consistency suffices there, and the smaller ranks have no choice of frame.

## 3. Full pair frequencies and the exact Gram condition

Suppose also given second moments $R_{ef}$ of the binary indicators on a retained frame. Use symmetric R with diagonal q. A positive global law exists **if and only if**
$$
 R_{ef}=0\quad(e\cap f=\varnothing),\qquad \sum_e q_e=5,\qquad
 \begin{pmatrix}1&q^\top\\q&R\end{pmatrix}\succeq0 .
$$
Necessity follows by integration. For sufficiency let the Gram vectors be a unit u and $v_e$. For each perfect matching,
$$ \|u-\sum_{e\in M}v_e\|^2=1-\sum_{e\in M}q_e .$$
Summing over all 15 matchings gives zero since each edge occurs three times. Thus every matching partitions u exactly. Fix $e=ij$. Pairing with a partition containing $ik,jl$ for distinct outside labels k,l yields
$$ R_{ij,ik}+R_{ij,jl}=q_{ij}.$$
Changing k while holding an available l fixed shows that the first term is independent of k. Symmetry of R makes it independent also of j. Write this common value as $p_i$. It follows that $q_{ij}=p_i+p_j$ and $R=A\operatorname{diag}(p)A^\top$ with A the edge-by-vertex incidence matrix. Since $A^\top A=4I+J$ is invertible, PSD forces every $p_i\ge0$. The budget gives $\sum_i p_i=1$. The law reproduces all pair frequencies because for two bits their means and joint-one probability suffice.

Local pairwise feasibility and the budget alone fail by §2, choosing any fitting coupling separately for each pair. PSD and the local support constraints alone fail for the all-zero table, which is feasible on any two events by avoiding their four or fewer labels. The linear budget is supplied by the known frame menu. It does not follow from an arbitrary Gram model.

## 4. Sharp correction and a Finster measurement

For any signed reconstruction satisfying matching equations and nonnegative edge means, at most one entry can be negative. If $p_0=-\alpha<0$, all others are at least $\alpha$, hence $\alpha\le1/4$. The nearest positive law in maximum edge error is obtained by setting $p'_0=0$ and subtracting $\alpha/5$ from each other entry. The error is exactly $4\alpha/5$. Indeed $\sum_{j\ne0} q_{0j}=1+4p_0$ must increase by at least $4\alpha$, and the construction distributes that increase equally. For normalized signed vectors the squared Euclidean edge difference is four times the squared mass difference by $A^\top A=4I+J$. The same correction is Euclidean optimal by Cauchy, with squared edge error $24\alpha^2/5$. At the obstruction these errors are $1/5$ and $3/10$ respectively.

Declare the injection of the six codes in increasing order into the W directions $+e_1,\ldots,+e_5,-e_1$. This extra encoding is a measurement convention. On independent draws from the resulting physical trace-one law the [actual balanced pair formula](../../support/codes/README.md) gives $.14+[(1+2m)^2-1]_+$ at $\kappa=7/172$ with m the direction cosine. Distinct labels have m zero or minus one. Hence
$$
 L=.14+8\sum_i p_i^2=2\sum_e q_e^2-93/50 .
$$
The resulting six-point minimum is $221/150$ at uniform masses. The false profile returns the formal value $157/50$ but lacks any positive law reproducing its settings. Its nearest positive replacement gives $87/50$. Computing a scalar price in isolation cannot certify the data that supposedly produced it. If a frame is retained between draws instead, every pair is a diagonal contact and costs $407/50$. No graph-to-physics identity or hidden execution step is required by these conditional formulas.

Run python3 -B replay.py with assertions and compare stdout with [replay.log](replay.log). The finite checks use only the standard library. The universal arguments, including the matching and Gram theorems, are written proofs.
