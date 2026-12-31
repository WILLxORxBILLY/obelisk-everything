# 102 · Thirty actual price readings and one common law

[Compact reduction, 72](../../consistency/charge/README.md) · [Finite fixed means, 80](../../realization/controlled/README.md) · [Signed product tables, 89](../../population/lift/README.md) · [Fifteen settings, 98](../../assembly/six/README.md) · [Curve](curve.csv) · [Exact deletions](deletions.csv)

**Theorem.** Thirty admissible pure references separate every trace-four Hermitian shape by its actual pair prices at the crossing. The same list works on the entire compact domain of 72 up to sign at zero trace. Every deletion fails, even on invertible inertia $(2,2)$ shapes of trace four. This is minimality under deletion for the specified list. We do not claim optimality among all instruments.

The references, shared basis and ability to price a retained shape are **declared observations**. They are much richer than the scalar bit settings of 98. Numerical conditioning of this explicit exact construction is poor.

## 1. A separating reference family

On trace-four representatives X let $Y=4vv^*/\|v\|^2$. The physical matrices are $X/4,Y/4$. Use the homogeneous C of 72 on either trace-four or compact arguments. The product has at most one nonzero eigenvalue, including algebraic multiplicity, so
$$
 C(X,Y)=\frac{68}{25}\left(\frac{v^*Xv}{\|v\|^2}\right)^2 .
$$
This remains true for a nilpotent product. For $j=1,\ldots,30$ use $t_j=j/2^{17}$. Form $v(t)$ by taking successive rows of the curve as coefficients of $t^0,\ldots,t^8$, first four entries real, last four imaginary. The first real component stays nonzero by bounding its nonconstant terms by $70888/(4096-1)$.

Coordinates x list the four real diagonals followed by real and imaginary parts of upper triangular entries in lexicographic order. Let $P_X(t)=v(t)^*Xv(t)$, of degree at most sixteen. Its coefficients of orders zero through fifteen form $T x$, its last coefficient is $D T x$ for a row D. Exact arithmetic gives
$$
 \det T\ne0,\quad \|D\|_{\max}\le1/3,\quad
 \|90882048\,T^{-1}\|_{\max}\le5,\quad
 -90882048\,T^{-1} e_{15}=H=\operatorname{diag}(-1,-1,1,4)
$$
in the indicated coordinates, numbering from zero. The [generator](check.py) convolves coefficients. The [second reader](replay.py) interpolates at unrelated points and uses cofactors.

Every monic product q of up to sixteen factors $t-t_j$ differs from its leading monomial in coefficient one-norm by at most $(1+1/4096)^{16}-1<1/200$. Hence a nonzero $P_X$ cannot vanish at sixteen nodes, since its leading coefficient would have to be at most $1/600$ times itself in absolute value. Every sixteen unsquared readings are independent.

For fifteen nodes, take q to be their degree-fifteen product. The unique normal line of matrices vanishing there has a representative given by the polynomial
$$
 -90882048(1+d t)q,\qquad
 d=\frac{D [q]}{1-D[t q]} ,
$$
where brackets retain coefficients through degree fifteen. Indeed $|D[t q]|<1/600$ and $|D[q]|<(1+1/200)/3$, so $|d|<1/2$. Its matrix differs from H in coordinate maximum norm by less than $5(1+1/2)/200$. Frobenius norm is at most six times coordinate maximum. Thus **all** the normals admit representatives within $1/4$ of H in Frobenius norm. Every such representative has positive trace, two eigenvalues of each sign and all absolute eigenvalues at least $3/4$. Any two have positive Frobenius pairing by expanding around $\|H\|_F=\sqrt{19}$.

Suppose X and Z have the same answers. Each node kills either $X-Z$ or $X+Z$. Unless the shapes agree up to sign, exactly fifteen nodes must kill each, with no overlap. On trace-four shapes $X-Z$ would be a traceless normal. On equal-norm shapes the two normals would be orthogonal. Both are impossible. Positive trace fixes the sign and C is invariant under either sign at zero trace.

## 2. Deleting one probe can lose the price

Omit j, putting the first fifteen remaining indices into A and the last fourteen into B. Write N for the normal on a fifteen-set, normalized to trace four. Set
$$
 X=N(A),\qquad Y=\left(N(B\cup\{j\})-N(B\cup\{\min A\})\right)/8 .
$$
All thirty rational checks give $\|Y\|_{\max}<1/100$, so $X\pm Y$ are admissible and distinct. Indeed X's smallest absolute eigenvalue is at least $4(3/4)/(3+1/2)$ by the trace bound. The records agree on A by sign reversal, on B by equality. At j both linear factors are nonzero by sixteen-node independence. [The ledger](deletions.csv) gives the signed rational difference of the two actual prices, and base-ten floors of the coordinate amplitude and absolute price gap. The second reader instead solves independent linear systems.

If the two point populations already have different self prices, use them. Otherwise mix each half and half with the same omitted pure reference. Their record laws on the retained settings agree and their iid prices differ by half the nonzero cross-price difference. For the compact norm version use the same A normal and a nonzero vector in the kernel of B orthogonal to it. That kernel is two-dimensional and the line orthogonal to the A normal cannot also kill j by the positive pairing of normals. Scale the perturbation small and divide the two matrices by their common norm. Again every deletion fails.

## 3. Complete population certificate

On the compact norm sphere $\operatorname{tr}(z^2)=4$ with allowed inertia and nonnegative trace, identify opposite zero-trace representatives. Write $R(z)$ for the thirty readings, and $\Omega$ for their image. It is a compact semialgebraic set. The inverse on the quotient is continuous by compactness and injectivity. For membership take the first sixteen square roots with arbitrary signs and known normalization factors, solve the unique linear system, check all thirty prices, the norm, trace and inertia, and accept iff one sign choice passes. Treat global reversal at the end. This costs at most $2^{15}$ systems per record. The trace-four version replaces the norm test by the fixed trace.

A proposed **joint** record law is realized by a single positive shape population iff it is concentrated on $\Omega$. Pull it back by the inverse. A sign at zero trace can be chosen by making the first nonzero coordinate positive. For a proposed pair record law of iid samples require the product of the same one-record marginal, including diagonal events. The exact compact excess is the integral of
$$
 \mathcal K(r,s)=K(R^{-1}r,R^{-1}s)
$$
against this product. This is a genuine matrix price on all spectra, including defective products. The trace-four inverse is Borel by compact exhaustion. For raw physical matrices of variable trace supply the signed trace jointly and check its mean, or work in 72's reweighted sign test. Given the trace, the kernel argument resolves the sign for nonzero trace and excludes the fifteen-versus-fifteen alternative at zero trace too. The price cannot see the sign of a traceless point.

**Separate local data.** Let $f_i:\Omega\to Y_i$ be continuous readings to compact metric spaces with proposed marginal laws $\mu_i$. These can include overlapping subsets of probe coordinates. A common population exists iff for every finite set of indices and continuous real test functions $g_i$,
$$
 \boxed{\quad \sum_i\int g_i\,d\mu_i
 \ \ge\ \min_{r\in\Omega}\sum_i g_i(f_i(r)).\quad} \tag{1}
$$
Indeed push all probabilities on $\Omega$ into the product of the spaces of signed measures in weak topology. The image is compact convex. A separating continuous functional would use just finitely many coordinates and violate (1). The converse follows by integration. Adjoin legal finite labels to the records to treat hard wires. When the labels are checkpoint 10 one-hot choices with edge agreement and only edge marginals are prescribed, the minimum on the right is exactly minimum-weight perfect matching, provided the allowed labels have nonempty record fibres. Extra observed constraints can require more tests. [101](../bank/README.md) gives the sharp odd-cut failure even with every rank-six test at each vertex.

**Adding price without a reference sample from the proposed population.** Seek one real linear functional l on polynomials in the thirty coordinates, with $l(1)=1$ and $l(P)\ge0$ whenever $P\ge0$ on $\Omega$. The norm bound $|l(P)|\le\max_\Omega|P|$ extends it by polynomial density to continuous functions. Require all marginal equalities $l(g_i\circ f_i)=\int g_i\,d\mu_i$. For a desired excess c require
$$
 |(l\otimes l)(B_j)-c|\le2^{-j},\qquad j\ge1,
$$
where $B_j(r,s)$ are polynomials uniformly within $2^{-j}$ of $\mathcal K$ on $\Omega^2$. Such rational polynomials exist by Stone–Weierstrass and can be found by enumeration and real closed field tests of the error using the actual product roots. Each tensor value multiplies moments of the **same** l. By positive representation on a compact space this is necessary and sufficient, including equality. A functional on the two-slot algebra without common products would allow dependent draws. [The price dual](../cone/README.md) gives another route without constructing these polynomials.

Thirty concerns simultaneous real readings on one matrix. Fifteen in 98 concerns local consistency of a table of **means** on the binary family. Neither bounds network size or proves execution. Even the full demicube image leaves the sixteen complementary frame imbalances invisible.

[Primary log](check.log) · [Second log](replay.log). This is exact arithmetic and written mathematics. The construction deliberately uses tightly clustered real nodes. Single-deletion price gaps can be of order $10^{-133}$. No practical noise robustness follows.
