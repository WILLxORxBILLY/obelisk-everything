# 136 · Exact kernel factors, sharp reserve, and two failed binary substitutions

[Pinned FOURTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md) · [Source directory](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen) · [Independent angular proof](../../kernel/README.md) · [Domain and trace transfer](../../geometry/README.md)

**Verdict.** Both exact input kernels have the required six positive Gram levels after subtracting the word baseline. Their contact values and forced spectral jets are exact. The uniform quantitative reserve of $10^{-6}$ from the older audit **cannot be carried over unchanged** to the new high-price scalar block. We find its sharp replacement. And even before a single floating-point product is evaluated, replacing the exact coefficients by the numbers read by the C checker destroys a load-bearing inequality at each endpoint. The source uses a separate local argument. These failures of substitution do not identify a falsely accepted leaf or a cheaper population.

## 1. Directed audit of the executable inputs

Fix $p=\kappa$ in $\{23/200,3/20\}$. Use the [domain of ordered shapes](../../geometry/README.md). For a positive-trace input of trace t write $x=(tN/4)A$, $A=X+wI/2$, $N=2/w$, $\operatorname{tr}X=0$, $\operatorname{tr}X^2=1$. Use $d$ for the split offset, $\xi$ for the ordered gap, $m=m_2$ and
$$
 a=2\xi=1-w^2-2d^2+2wd-4m.
$$
The JSON gives symmetric bilinear forms on $a^i d^j w^k$. The C program reads forms on $a^i d^j(w-1/2)^k$. [prepare.py](prepare.py) expands **each source entry** by the binomial theorem in both arguments in $\mathbb Q(\sqrt2)$. For an exact coefficient $z=(x+y\sqrt2)/n$ with integers $n>0$, multiply the numerator by $D=2^{128}$ and use integer square root of $2(Dy)^2$ to floor the radical, reversing for negative y. This gives $[\lfloor Dz\rfloor,\lceil Dz\rceil]/D$. An independent sign test compares squared rational magnitudes. [intervals.csv](intervals.csv) also gives the adjacent binary64 bounds as hexadecimal floats, with identical endpoints for representable entries. The last column is the actual nearest candidate parsed from the archived text generator. Each candidate must lie in its exact midpoint rounding cell. A possible tie allows either nearest endpoint.

The program hashes both input JSON files and the reviewed sources prepbulk.py, q2.py, bulk.c. It invokes the first two only to extract the candidate text, in a temporary directory. Every label and dimension in the text is compared against the raw input. The caps 64 for feature count, 8 and 8 for the first two exponent arrays and 12 for the last suffice. Channel R has **30** features at $23/200$, **6** at $3/20$. The header includes the two radius cutoffs, the two slope cutoffs and the price. At the low endpoint the binary price exceeds the target by $9/1801439850948198400$ while the C value of $.75+p$ falls short by $1/112589990684262400$. At the high endpoint those signed errors are $-1/180143985094819840$ and $1/45035996273704960$. [Preparation log](prepare.log).

[replay.py](replay.py) reconstructs the forms instead by exact rational matrix multiplication $H^\top M H$ separately on the two rational components. Each saved dyadic and binary enclosure must contain the resulting 512-bit directed enclosure. [shift.csv](shift.csv) gives the form errors due exclusively to rounding the prepared entries, using $|a|,|d|\le1$, $|w-1/2|\le1/2$ on the actual domain. The first inequality follows from $a=2hz$ and $h^2+z^2+d^2=1$ in the domain coordinates. With $r_i$ the four product moduli at $AA'$, $\sum r_i\le\|A\|_{HS}\|A'\|_{HS}\le2$ by triangularization and trace Cauchy. Each degree-three Schur trace in the three channels has magnitude at most 8, and each quadratic at most 4, by its polynomial coefficients bounded by the corresponding multinomial coefficients. The remaining traces are bounded by one, since $\|X\|_{HS}=1$ and $\|X^2-I/4\|_{HS}^2=\operatorname{tr}X^4-1/4\le3/4$. Thus the true-pair kernel error from coefficient substitution alone is at most $4289\cdot10^{-15}$ and $3679\cdot10^{-15}$ respectively.

Even on **fictitious corners** of the original ambient bulk mesh, $0\le w\le1$, $0\le m\le1/4$, $-7/16\le d\le5/8$, one has
$$
 |a|\le289/128,\qquad |\partial_i a|,\ |\partial_{ii}a|\le4 .
$$
Indeed $a=1-(w-d)^2-d^2-4m$. The convex sum of squares takes its maximum at a corner. [envelope.py](envelope.py) propagates absolute value, first and second pure derivative bounds by the product rule through each monomial and multiplies by the absolute input error. [debit.csv](debit.csv) gives all 16 triples rounded upward in units of $10^{-15}$, with either side differentiated by symmetry. These bound only the eight coefficient forms. The cutoffs, selection of the branch, subsequent arithmetic, curvature of the entire expression and analytic hypotheses require their own enclosures.

### Two exact negative controls

Let $K_{64}$ be the **real polynomial** with exactly the prepared binary coefficients. For the same, opposite and distinct-axis pairs, the triples $(s,e_2,e_3)$ of signed trace and elementary symmetric functions at $AA'$ are respectively
$$
 (3/2,19/32,3/128),\quad(-1/2,3/32,-1/128),\quad(1/2,3/32,1/128).
$$
Evaluate the channels in order A,B,C,D,E,F,G,R as
$$
 (s^3-2se_2+e_3,\ se_2-e_3,\ e_3,\ s^2-e_2,\ e_2,\ s-1/2,\ 1,\ 0).
$$
Each normalized true price is $L_p=(3/4+p)s^2-2e_2$ here. Take $w=w'=1/\sqrt2$, all other monomial inputs zero. Exact multiplication and weighting the three cases by $1/10,1/10,8/10$ on W give
$$
 1267<10^{20}(K_{64}-L_{23/200})(y,y)<1268,\qquad
 -971<10^{20}\left(\iint K_{64}\,dW\,dW -V_{3/20}/64\right)<-970
$$
where the second kernel uses the high-price coefficients, $V_p=(16+144p)/5$, and y is any word. The second strict inequality rules out positivity after the **exact** baseline is subtracted from that rounded kernel. The [independent reader](replay.py) checks the resulting two exact radical values against the constants in [Kernel.lean](Kernel.lean), which proves the enclosures from those constants. The conversion of the table to those constants is a finite arithmetic check outside Lean. This demonstrates why exact contact cancellation is needed despite the small absolute errors.

## 2. Exact angular positivity and sharp scalar loss

[check.py](check.py) reads the raw JSON, checks every identity in the low-price mixture $(4K_{9/80}+K_{1/8})/5$ after aligning by monomials and zero padding, and runs the earlier independent [Pauli polynomial expansion](../../kernel/check.py). The parent at $9/80$ is an input, with no assumption of a valid global comparison there. Rebuilding all angular identities, including the shared degree-two/three field, gives ranks 84,20,84,300,265 for the component Gram tests UU, WW, UV joint, YY and ZZ. At trace norm one the cubic scalar is $\operatorname{tr}X^3=3ad/2$. The earlier definitions use $X^3-X/4-(\operatorname{tr}X^3)I/4$ as cubic traceless field. No positivity assertion from the originating code is used.

The consequence in both cases is that
$$
 K_p-\frac{V_p}{16}w^2(w')^2-\lambda_p Q Q'
$$
is a sum of positive semidefinite kernels, with $Q=(w-1/\sqrt2)^2+a^2+d^2$. The baseline in the inherited algebra is adjusted by subtracting an additional $(p-1/8)9/5$ on the scalar $w^2$ diagonal. The table gives the largest multiple of $10^{-14}$ that can be extracted **from the scalar matrix of this decomposition** in this direction.

| Price | $V_p$ | $\lambda_p$ | Remaining ranks at levels 0, 15, 20, 84, 265, 300 |
|---|---|---|---|
| $23/200$ | $814/125$ | $526438826/10^{14}$ | 64,108,27,50,22,22 |
| $3/20$ | $188/25$ | $74424851/10^{14}$ | 64,100,27,50,22,22 |

**Proof of sharpness.** The scalar and level 20 blocks annihilate their exact word evaluation vectors. Delete one row and column corresponding to a nonzero coordinate of that vector. This yields a complement to its span, so positivity on it suffices. On the scalar complement let H be the original block after baseline subtraction and q the coefficient column of Q. The evaluation of Q at the word is zero. The exact rank-one cap is $1/(q^\top H^{-1}q)$ by Cauchy in the H metric, with necessity from the vector $H^{-1}q$. Solve this system in doubled rational coordinates, checking both equations of the product. Enclosing the inverse charge between successive multiples of $10^{-14}$ gives the table.

For each residual reduced matrix after charging $\lambda_p$, specialize the affine radical entries at the rational endpoints bounding $\sqrt2$ on a $2^{-128}$ mesh. After positive integer rescaling both matrices M have all coefficients of $\det(tI+M)$ strictly positive. By symmetry a nonpositive eigenvalue would give a nonnegative real root. Thus both are positive definite, and affine interpolation proves the actual claim. This also establishes the assumed positivity of H. [replay.py](replay.py) rechecks the levels in reverse coordinate order by directed integer LDL at 512 fractional bits. Every update subtracts a product interval divided by a strictly positive pivot interval, rounding downward and upward to the dyadic grid. All retained pivots are positive. Adding $10^{-14}$ to the charge forces a strictly negative pivot at both endpoints. At $3/20$, extracting $10^{-6}$ also gives a negative pivot. This is a sharp obstruction to that particular scalar extraction. Other feature representations are unrestricted.

## 3. Contact and measure scope

Exact dual-number evaluation at the three forced poles checks equality of values and all one-slot partial derivatives in $w,\xi,d$ for the spectral continuations of the inherited [contact calculation](../../kernel/check.py). Symmetry supplies the other slot. Channel R vanishes identically with one endpoint at word spectrum. A repeated or defective root need not admit directional derivatives of the actual modulus function. The tested identities are for the forced formulas.

If the non-strict comparison $L_p\ge K_p$ holds on the relevant positive-trace support pairs, then any admissible Borel probability of integrable trace t, mean one, satisfies
$$
 S+pT\ge \frac{1+9p}{80}\left(\int t_+^2\right)^2+
 \frac{\lambda_p}{256}\left(\int_{t>0} t^2N^2Q\right)^2 .
$$
Indeed drop all other pairs using nonnegativity, restrict to compact positive-trace truncations and multiply the Gram inequality by the two factors $t^2 N^2/16$. Independent sampling converts every feature product to a squared norm. Pass to the increasing limit by monotone convergence of the actual price and the two retained nonnegative terms. Equality at the claimed model value forces trace one almost surely by Cauchy and $Q=0$ almost surely. The [word-orbit argument](../../kernel/README.md) then gives the uniform signed orthogonal axes up to common unitary. If both endpoints hold, interpolation of the full prices also interpolates the displayed reserves. The actual comparison must still be justified on all claimed pairs. Positivity, exact slopes and coefficient enclosures alone do not establish that step.

## 4. Replay and counts

Run `sh verify.sh /absolute/path/to/finster-20261230` here against the pinned tree. Use Python 3.12 with python-flint and Lean 4.36 with matching Mathlib. [Driver](verify.sh) · [Output](verify.log) · [First reader](check.log) · [Independent elimination](replay.log) · [Derivative charges](envelope.log) · [Lean dependencies](lean.log).

There are 9,901 ordered mixture identities, 18,938 ordered transformed entries plus ten headers, 155,312 ordered binomial contributions, two 128-coordinate exact solves, 24 integer characteristic polynomials with 1,180 coefficient signs, and 578 positive pivots in the independent retained-block replay. The two upper cap probes and the two old-reserve probes are additional tests. These count the audit of the supplied inputs. The original floating optimizer's search cost is not recoverable from the JSON.
