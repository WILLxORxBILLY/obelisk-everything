# Adaptive recovery under an unknown error set

[Native tests](README.md) · [Report 08 feature spans](../../propose/SPAN.md) · [Probe traces](fixtures.json)

## 1. A sufficient condition without a supplied projection

Fix a total binary circuit on $n$ seed bits and a correct bit. Write $E$ for the unknown set of wrong tapes. For a disclosed feature map $\phi$ into $\mathbb F_2^R$ assume the rows on the cube span the whole space. Include a constant feature. For any tape subset $A$ write
$$
 C(A)=\{x:\phi(x)\in\operatorname{span}\phi(A)\}.
$$
Suppose for every nonzero linear functional $q$, some $x\notin C(E)$ has $q\phi(x)=1$. Equivalently the feature rows **outside the closure of the errors** span the entire space. Further suppose there is a deterministic polynomial-time routine which, given two linear functionals, finds a tape where both evaluate to one or reports that none exists. Require uniform polynomial-time construction and evaluation of the features and polynomial $R,n$ in true input length, with polynomial clocks on all strings.

**Then the bit can be found deterministically in at most $R+\operatorname{rank}\phi(E)\le 2R-1$ circuit evaluations.** This needs neither the error set nor a promise oracle.

Maintain the spans of observed rows separately for the two answer bits. Stop with a colour when its span is full. The error span stays proper by hypothesis. Until stopping, there is a linear functional $q$ vanishing on the observed correct rows and nonzero somewhere. Take a tape as promised above. Its row is outside both current spans, so some functional vanishing on the observed errors also evaluates to one there. To find such a tape without knowing the correct colour, try all pairs from the two annihilator bases. At the witnessing tape some basis member from each must evaluate to one. A successful pair produces a row outside both current spans, hence gains one rank whichever bit occurs. The rank bound follows. On invalid inputs stop with a default if no pair succeeds. There are at most $R^2$ pair tests per round. Blanks would invalidate the guaranteed rank gain.

This condition is exact for requiring all subsets of $C(E)$ to leave full correct rank, since the largest such error set leaves the smallest correct span. It need not be necessary for a given circuit. In particular if only $E$ itself is small, its closure may be the entire cube.

## 2. Concrete instances and a sharp cutoff

Use all squarefree tape monomials up to fixed degree $d\ge1$, with $R=\sum_{j\le d}\binom nj$. To test two functionals, search all tapes of Hamming weight at most $2d$. Their product has degree at most $2d$ after multilinearization. If it vanishes on this ball, each coefficient vanishes by induction on its monomial support, evaluating at that support. Thus the pair test is uniform. The circuit evaluation bound counts actual probes only, with polynomial arithmetic overhead.

It suffices that $|C(E)|/2^n<2^{-d}$. A nonzero degree-at-most-$d$ multilinear polynomial has support fraction at least $2^{-d}$. For a top monomial of size $j$, fix any assignment to all other variables. Its coefficient stays one. At least one of the $2^j$ assignments on that monomial makes the function one. Strict inequality is sharp for the full-rank test when $n\ge d$. The codimension-$d$ flat fixing the first $d$ bits to one is closed and its indicator is a degree-$d$ polynomial vanishing on every correct tape if the flat is the entire error set. Equality here only defeats this test.

In particular if errors lie inside $t\le d$ unknown affine flats of codimension at least $k$ with $t2^{-k}<2^{-d}$, the same algorithm works. At a point outside the union choose one affine equation per flat vanishing on the flat and evaluating to one at the point. Their product separates that point from $E$. Thus $C(E)$ lies in the union. This is the product-of-separators argument from [Report 08 §1.2](../../propose/SPAN.md#12-joint-features) applied to errors. The four-bit replay uses $d=1$ and exhausts all nonzero affine forms for convenience. The 120 lines take five, six or seven probes on 55, 50 and 15 instances respectively.

## 3. Syntax and obstruction

One may evaluate these same features **after** a synchronously supplied invertible change of tape coordinates whose forward and inverse programs have polynomial clocks. Search in transformed coordinates and invert only the selected tape. The promise now concerns the transformed error closure. For example, rank words from zero by weight and then lexicographically. Binomial counts rank and unrank in polynomial time using $O(n)$-bit integers. An error set consisting of all words of weight at most $\lfloor\sqrt n\rfloor$ occupies $2^{O(\sqrt n\log n)}$ of $2^n$ tapes. In rank coordinates it lies inside the first quarter of words for sufficiently large $n$, hence inside a codimension-two flat. Degree one works there. In raw coordinates the same errors span every fixed-degree feature space once $\lfloor\sqrt n\rfloor\ge d$, by the ball argument above. This is a polynomial-size circuit family via counting and comparison. An extra disclosed transformation can therefore strictly change this test's applicability. No mechanism has been given to choose a successful transformation from arbitrary syntax.

More generally any fixed full-rank feature map independent of the input circuit admits a defeating list of $R$ basis tapes. If the pair test and the map are uniformly available from $n$ alone, find a basis by querying a nonzero annihilator of the current span paired with itself. A disclosed equality list for just these tapes uses $O(nR)$ gates and $O(nR\log(nR+2))$ source bits. Its error mass $R/2^n$ tends to zero for polynomial $R$, while the error closure is the whole cube. This rules out automatically obtaining the stated condition from density for one such map. The argument says nothing against a map that adapts to the actual circuit, or any general implication from $D_m$.

The general statements here are written proofs. The finite rank increment audit is [in Python](verify.py), separate from the [Lean three-vote theorem](Pure.lean).
