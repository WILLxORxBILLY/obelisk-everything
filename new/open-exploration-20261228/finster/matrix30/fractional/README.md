# 204 · Fractional covers of a common population

[Conditional rows 203](../profiles/README.md) · [Five-plane collision 199](../counter/README.md) · [Exact twenty-site control](check.py) · [Lean](Cover.lean)

## 1. The support need not be partitioned

Use the sign, normalization and finite-moment assumptions of 203. Call a subset good when **every** probability on it with finite second moment satisfies the two row tests at the end of 203 §3, including $V\ge4(1+G)$. This is a hereditary condition. For example, any ordered sign plane at fixed radius is good. More generally it suffices for two points on one ordered plane to obey
$$ (R-R')^2\le |v_\pm-v'_\pm|^2 $$
for both blocks throughout the subset, by integrating with independent conditional draws. The sets in §3 below have genuinely different planes inside each set.

**Fractional theorem.** On the normalized support suppose there is a finite family of good measurable sets B and nonnegative coefficients $a_B$ with
$$
 \sum_{B\ni X} a_B=1,\qquad N=\sum_B a_B\le10 .
$$
Coverage almost surely suffices. Then $S\ge1/80$ and W uniquely minimizes throughout $0\le\kappa\le1/8$ whenever available, in the sense of the inequalities and equality classification in 203. More generally it suffices that **every finite list** in a full-measure set have such a cover, with no common cover required. The fractional theorem is a restriction on a candidate for unrestricted improvement, independent of orientation or splitting assumptions in any particular way of proving goodness.

For a finite list minimize pure s over all weights as in 203. Assume $s\le.8$. Restrict the cover to active sites, discarding empty sets. With $p_B$ their current probabilities, use the actual conditional law on each B. Nonnegative interactions and equal active rows give
$$ p_B V_B\le s .$$
The coverage identity gives $\sum a_B p_B=1$, $\sum a_B p_B G_B=G_*$, and
$$4(1+G_*)\le\sum a_B p_B V_B\le N s\le8.$$
For the nonnegative kernel $k(X,Y)=s(X,Y)-d(X,Y)/2+g(X)g(Y)/2$ of 23,
$$
 \sum_B a_B p_B^2 K_B=
 E k(X,Y)\sum_{B\ni X,Y}a_B\ \le\ E k(X,Y)
$$
where the summation is inside the expectation. **Intersect the same cover at both draws.** The coefficient cannot exceed one. Sum the row tests with coefficients $a_B$ and take the same convex combination as 203. This gives
$$ s-d/2\ge .3+.08(1+G_*)(10-N)+.1G_*(1-G_*). $$
The unrestricted higher supporting line now proves the finite assertion. With one given measurable cover, equality of the pure action for an arbitrary law gives constant pure rows almost surely by bounded weight variation, after the inequality is established by approximation. The same proof then forces W.

For the assertion allowing unrelated finite covers approximate by iid empirical measures on bounded restrictions, then exhaust the law. For the lower bound alone the expected empirical action converges since the diagonal is bounded on each restriction. For equality **at every positive multiplier** interpolate pure s with the global $1/8$ comparison. For pure equality with only finite covers, the following compactness argument supplies the missing common cover in integral form.

## 2. No loss of pure equality in the limit

Choose finite probabilities converging weakly with second moments to the equality law, supported in the given full-measure set. For each use its fractional cover. Record a finite measure of mass at most ten on pairs $(p_B,P_B)$ consisting of the mass and conditional law, with coefficient $a_B$. Include zero-mass placeholders up to total ten using one fixed point for the conditional law. The issue of arbitrarily small $p_B$ is avoided by storing **subprobabilities** $m_B=p_B P_B$ instead. These are dominated by the finite approximating probabilities. They all lie in a common relatively compact set for weak convergence with second moments by uniform integrability of the squared norm and tightness. Pass to a weak limit of the mass-ten measures on its compact closure. Write $\eta$ for the resulting measure on subprobabilities m. The barycenter is the original law $\mu$ by bounded continuous tests. Every m is dominated by $\mu$ almost surely, by closedness of domination along the approximants. Hence
$$ \int m\otimes m\,d\eta\ \le\ \mu\otimes\mu $$
by first comparing $m\otimes m$ with $m\otimes\mu$. For positive mass $p=m(1)$, the conditional law $m/p$ passes the two row tests by continuity. Indeed the integrands for V and D are continuous of growth at most a constant times $\|X\|^2\|Y\|^2$, hence uniformly integrable under independent products of second-moment convergent laws. G is continuous in the same topology. All test inequalities are closed since the varying right endpoint $.8/V$ is positive continuous on $V\ge4$.

At equality the pure row is $.8$ almost surely under $\mu$, hence under each dominated m. This gives the needed cap $pV\le.8$. The finite proof now integrates with respect to $\eta$, dropping zero masses. It forces equality of the higher supporting line. This argument shows exactly why a fractional cover may be used for the diagonal payment. It does not assert that two iid draws share a retained component.

## 3. An actual twenty-site separation

Use three Pauli matrices $\sigma$ and a second spin with Pauli Z. Choose four unit vectors $e_i\in\mathbb R^3$ at the vertices of a regular tetrahedron. In the perpendicular plane to each choose a regular unit pentagon $v_{ij}$. Form
$$
 u_{ij}=\sqrt{1-b}\,e_i+\sqrt b\,v_{ij},\quad b=4/625,\qquad
 X(u)=I+\tfrac32 (u\cdot\sigma)\otimes I+\tfrac1{20} I\otimes Z .
$$
Thus $R=3/2,\ p=n=1/20$, with twenty distinct ordered sign planes. Put $a=R^2,\ t=1/20,\ z=a-1-t^2,\ g=\sqrt{z^2-4t^2}$. In the two blocks of the second spin the product half-traces are $h_\pm=(1\pm t)^2+a c$ and determinants $(z\mp2t)^2$ for $c=u\cdot u'$. Each block has mean modulus $\max(|h_\pm|,z\mp2t)$. Across pentagons
$$ c\le-(1-b)/3+2\sqrt b+b<1-2(1+t)^2/a, $$
so both blocks are on the constant branch. Within a pentagon $c\ge1-2b>1-2(1-t)^2/a$, so both are on the real positive branch. The two block means differ by $4t$ in magnitude in either case. Direct root averaging gives
$$
 d=g^2,\qquad
 s=\begin{cases}
 4t^2&\text{across pentagons},\\
 (1+t^2+a c)^2+4t^2-z^2&\text{within}.
 \end{cases}
$$
In particular all pair K values equal s, and $V_*=s(1)=9.0325$. For a pair of vertices, its minimum V over weights is $(V_*+s_{12})/2$. Since $K=V$, the two tests are satisfied for every weighting if and only if this number is at least $4(1+g)$, by 23 §2 for $K\ge4(1+g)$.

The exact comparisons in [check.py](check.py) show that the passing distinct pairs are precisely the adjacent pentagon edges. Their minimum exceeds the threshold and the diagonals of the pentagons fall strictly short. Thus every good set has size at most two. An ordinary cover costs at least **twelve** sets, attained by three per cycle. The fractional cost is exactly **ten**, attained by giving every edge coefficient one half and bounded below by counting incidences. This proves a strict expansion of the hereditary cover criterion. It does not claim that all other tests fail on this law.

Both the pure and crossing matrices have positive index twenty. On each circle the pure entries including the diagonal are $f(\theta)=(A+B\cos\theta)^2+4t^2-z^2$, with $A=1+t^2+a(1-b)$ and $B=ab$. Both nonconstant cosine coefficients are positive. These give positive eigenvalues in all four nonconstant pentagon modes by Fourier orthogonality. Cross blocks are constant. On the four block constants, each row within a block sums to more than $5(4t^2)$, and each cross row sums to exactly $5(4t^2)$. This gives the remaining positive eigenvalues. The crossing adds a positive constant matrix. Uniform weights therefore uniquely minimize both prices on this list, by the constant rows. The displayed exact iid values are far above the target.

## 4. Search consequence

For a finite candidate, take a hypergraph of certified good subsets. Fractional covering by them is a linear program, with a constraint at each site. Using coverage at least one gives the same optimum when subsets can be shrunk, by splitting excess coefficient and deleting a vertex where needed. A separation certificate against the **full** cover test consists of nonnegative site weights summing to more than ten with weight at most one on every good set, by finite linear programming duality. A dual witness against just the supplied subsets only diagnoses that restricted catalogue. Listing all subsets may be exponential. The proof introduces no efficient general oracle.

Any actual strict iid counterpopulation admits a finite defeat, by bounded restriction and empirical approximation. Its full good-set cover number must exceed ten. In particular, among any eleven positive-weight sites forming a defeated law, **no pair** can even pass the hereditary two-site test, or it and nine singletons suffice. The fictitious eleven-label obstruction of 203 is an example of what the cover requirement alone leaves. D still survives the crossing test. Its pure action is below the W value and the conclusion cannot follow from covering its support by this method.
