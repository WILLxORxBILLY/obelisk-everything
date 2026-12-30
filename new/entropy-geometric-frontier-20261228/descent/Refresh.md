# Common coordinates and the price of one more history

[Main result](README.md) · [Exact checks](refresh.py) · [Source](refresh.json) · [Snapshot](final-heads.txt)

## 1. At which tick does a common basis fail?

[Integration 06 `05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef1402f45a116c960ba42bbe35e7c62300e22e96/new/integration/report-06/05-descent.md) characterizes simultaneous coordinate subspaces by distributivity of the generated lattice. Apply the linear criterion to the **actual orbit lines** $\mathbb R Q^j e$ in their fixed cyclic space, from date zero through $T$. This concerns the given representation. It supplies neither a sequence of perfectly distinguishable readings nor a new terminal request.

Let $R=r_0+r_1$ as in 1.5, and let $P_*$ be the first positive time $Q^{P_*}e=\pm e$, possibly infinite. Precisely
$$
 \boxed{\text{common coordinate basis through } T
 \iff T<R\ \text{or}\ P_*=R.}
$$
Indeed the first $R$ vectors are independent. The next line can only coincide with line zero or be a new line, since a later coincidence would produce a period shorter than $R$. A basis has only $R$ coordinate lines. A return of line zero repeats the whole family thereafter. Equivalently the eigenvalues on the closure must fill the entire set of roots of $x^R-1$ or $x^R+1$ for unbounded common coordinates. The forward implication follows by cyclicity and dimension, the converse by the spectral theorem. With positive pure mass only the plus return is possible. Even without it a projective period would give a genuine period by doubling.

The named version asks for all the **individual** visible unit inputs and their images. Different names have orthogonal invariant blocks. On a mixed block the first two lines are independent. A third line fits only if $m=0$ because the two-step rotation must preserve the first line. Thus simultaneous coordinates for every name through the second tick already require all mixed means zero. Equivalently $AD=0$. The condition is sufficient forever by the quarter turn. It also singles out equality in
$$
 H(X\mid R_{\rm name})\ \ge\ E(1-m^2)
$$
in bits. Indeed $1-h_2((1+m)/2)$ is a positive series in even powers with coefficients $1/[(2j)(2j-1)\ln2]$ for $j\ge1$, summing to one. Compare to $m^2$. At fixed positive defect the literal condition with $d>0$ excludes this equality since $E[m(1-m^2)]=dU$. On the original seven-sphere it singles out the counted pole. **This criterion ties an exact entropy locus to common coordinates without imposing a sampling process.**

For many dates one can allow a larger classical set of lines and forget metric geometry. For a single cyclic list of $N$ distinct lines, a permutation representing their successor with distinct labels needs at least $N$ slots, and a cycle suffices when succession is periodic of period $N$. This weaker task loses the linear relations. The basis result above keeps them.

## 2. Exact stability and separation

When $P_*>R$ the **infimum** worst angular motion of the first $R+1$ lines required to make them simultaneously coordinate in the same dimension is
$$
 \tfrac12\arccos\max_{1\le j\le R}|E\,C_j(m)|.
$$
Two lines must merge, costing at least half the least projective distance by the triangle inequality. Orthogonality of $Q$ and the visible rotation formula give the displayed cosine. Merge a closest pair at a projective midpoint and perturb the resulting $R$ representatives arbitrarily little to independence, possible by density of nonsingular frames. This proves sharpness for unrestricted **line** perturbations. No perturbed rotation is promised. For $P_*=R$ the cost is zero. On a named mixed plane the same formula uses $R=2$ and $\max(|m|,|2m^2-1|)$.

The original counted list has $R=P_*=4$. H=1 first fails at date six and H=13 at date four. Both fail at date two for individual names. Rational literal repairs always fail in finite dimension at the specified cyclic date. Exact recurrence alone would not suffice. The irrational period-twelve example of [report 20](../carrier/README.md) has $R=6$. It too fails at six. Conversely give tiny positive defect shares also to $0,-1/2,-\sqrt3/2$, adjusting the original shares at $\sqrt3/2,1/2$ to preserve sum and mean $d$. By continuity these shares and the two pure masses remain positive. All twelve eigenvalues now occur, $R=P_*=12$, and the cyclic lines fit forever. The individual names still fail at two.

Even when the cyclic basis exists, it cannot be orthogonal here, since $\langle e,Qe\rangle=d=6/7$. With both pure signs, orthogonality for a full period is equivalent to uniform spectral weights by Fourier inversion of the first $R$ scalar moments. No classical or quantum discriminator, inverse action on a probe, or savings in memory follows from abstract linear coordinates alone. Conversely each whole mixed plane is itself an invariant subspace. Asking only for these planes would miss the entire line obstruction.


## 2.1 The fourth turn bounds conditional entropy sharply

A sharper result uses one additional measurable scalar. Keep $0<U<1$, put $s=m^2$ and define
$$
 W=E[s(1-s)]=\|LAe\|^2
 =\tfrac{1}{16}\|Q^4 e-e\|^2
 =\tfrac18(1-\langle e,Q^4 e\rangle).
$$
The last two equalities use $C_4(m)=1-8s(1-s)$. Four conditional signs at one hidden name also recover $W=E m^2-E m^4$. This equivalence is of scalar laws. It supplies no measurement of a coherent turn. In particular $W=0$ exactly when $AD=0$, when the named orbit lines admit a common coordinate basis, and when conditional entropy equals $U$.

Write $g(x)=h_2((1+x)/2)$ and $a=W/U,\ b=1-W/(1-U)$. Variance gives $0\le W\le U(1-U)$, so $0\le a\le b\le1$. Then
$$
 \boxed{\frac{U g(\sqrt a)}{1-a}\le H(X\mid R_{\rm name})
 \le 1-\frac{(1-U)(1-g(\sqrt b))}{b}.}
$$
**Proof.** Give each row weight proportional to $1-s$. The weighted mean of $s$ is $a$. On $[0,1)$ the function $g(\sqrt s)/(1-s)$ is strictly convex and increasing. Indeed divide $\sum_{j\ge1}c_j(1-s^j)$ by $1-s$, with the positive series coefficients above. Jensen gives the lower end. Equality requires $s=a$ on every mixed row, with mass $U/(1-a)$ there and the rest pure. Alternatively weight by $s$, whose resulting weighted mean is $b$. Now $(1-g(\sqrt s))/s=\sum c_j s^{j-1}$ is strictly convex. Jensen applied to the missing entropy gives the upper end. Equality requires every nonzero $s=b$ with total mass $(1-U)/b$, the rest at zero.

Both bounds are attained in the unrestricted weighted experiment, **even at the counted mean and defect**, for every admissible $W$. In each construction $E|m|\ge E m^2=1-U>6/7$ at counted, so splitting the signs of the means attains the desired first moment. These splittings need neither be rational nor respect a fixed partition. For a fixed $d$ elsewhere one must check $|d|\le E|m|$ for the claimed endpoint. This prices conditional entropy at a fixed fourth turn. Spectral and axial entropies are already fixed by $d,U$.

**Literal refinement.** Weighting by defect gives mean $d$ of $m$, forcing $a\ge d^2$. Equality identifies the H=13 posterior law. At counted every $a\in[d^2,1-U]$ attains the lower envelope even under the literal third moment. Split the mixed means $\pm\sqrt a$ to average $d$, and split the pure part to average $d$ when present. For the upper envelope the largest defect-weighted mean on its support is $a/\sqrt b$, because $s=b$ has defect share $a/b$. Thus the upper endpoint requires $d\le a/\sqrt b$. If so choose the average of the two signs on that nonzero row to be $d\sqrt b/a$ in sign units, giving defect mean $d$. The ordinary mean is then $(1-U)d/a$, so the simultaneous **ordinary** mean condition forces $a=1-U$ when $d>0$. Consequently at counted the upper endpoint is strict for every literal repair below maximal $W$. This also follows by compactness of probability measures on the interval with those fixed moments.

For H=1 and H=13 respectively the exact values of $a$ are $d^2+3/4165$ and $d^2$. Both maximize the angular obstruction in `2 among counted repairs at the first dependent date. Indeed the lag-two inner product is already $1-2U=139/147$, so the angular cost can never exceed $\arcsin\sqrt U$. Exact evaluation of the first $R$ inner products in [the certificate](refresh.json) attains this ceiling for both. The counted pole instead returns exactly at tick four. A minimum angle over pairs alone therefore does not determine the entropy.


## 3. Exact mixed Beal budgets

The new [shared F18 report 29](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad2f7e33f4a4f1ba2adc4c35f47e34e8b44e77e2/new/open-exploration-20261228/finster/descent/mark/README.md) distinguishes labelled histories, relation bits and a retained frame. In its two-pair experiment write $x=3/8,y=-1/8,z=5/8$. A fresh $J$ history has span $1,x^t,y^t$. A labelled axis has span $1,z^t$ because its two types have probabilities $(1+2z^t)/15,(1-z^t)/15$. An equality bit $H$ of two additional axes has span $1,z^{2t}$. The count $t$ is shared, all histories are independent conditional on it. No other probes are used.

With $j$ intersection histories, $a$ labelled axes and $b$ equality bits the exact number of nodes is
$$
 n=\binom{j+2}2
 \begin{cases}b+1,&a=0,\\a+2b+1,&a>0.\end{cases}
$$
Indeed multiply the first-level nodes. The exponents of $z$ form $[0,a]+2[0,b]$ in integers. Distinct triples of exponents of $x,y,z$ give distinct nodes by their prime powers. Rank through cap $M$ is $\min(n,M+1)$. This includes the repeated-block law of B and the one-$J$ result of report 29.

Charge each underlying history once, two for an equality bit. If all schedules through $h$ histories are available, the **union span** has exactly
$$
 n=\binom{h+3}{3}
$$
nodes before the cap. Every nonnegative exponent triple with total at most $h$ is directly attainable and every adaptive leaf lies in the span. A single fixed allocation tops out at $\max_{0\le j\le h}\binom{j+2}2(h-j+1)$ since replacing pairs by labelled axes weakly enlarges the span. On twelve counts **three** histories are necessary and sufficient for identification from exact laws. Even all two-history schedules give only ten nodes. Two $J$ and one labelled axis give twelve in one schedule. A block of $J,H$ costs the same three histories yet gives only six. A grant of only the equality bit cannot be silently upgraded to the two labelled samples.

## 4. A converse without a cap promise

For each of these node sets $\mathcal N$ containing $1$, order the $n$ distinct nodes arbitrarily. The functional
$$
 F_t=\sum_{s\in\mathcal N}\frac{s^t}{\prod_{v\in\mathcal N\setminus\{s\}}(s-v)}
$$
vanishes on $0,\ldots,n-2$ and is strictly positive thereafter. Indeed its generating function is $q^{n-1}/\prod_s(1-sq)$ by partial fractions. Each negative node has an odd power of $y$. Reducing that exponent by one pairs it injectively to a positive node eight times its absolute value, still in the set. Each reciprocal pair factor has positive coefficients by a geometric sum. All unpaired factors are positive too. Thus $E F_t=0$ detects precisely support through $n-2$ from available expectations even if larger counts were allowed. All shorter caps follow by inversion on that finite support.

This threshold is sharp. The coefficients of $\prod_s(q-s)$ indexed by $0,\ldots,n$ are a null perturbation with sum zero and last coefficient one. Perturb any strictly positive selector on $0,\ldots,n-1$ by a sufficiently small positive multiple of this vector. Both are indistinguishable, and the second gives positive mass to $n$. When the panel contains $J$ and $n\ge4$, one can meet the exact Beal target throughout. Start with weights $(3,24,64)/91$ at $0,2,3$, giving moments $3/28,1/28$ at $x,y$. Add arbitrarily small positive weights at all other earlier dates and correct those three entries. The matrix of their three moment columns is invertible. The null perturbation preserves both constraints. Thus even on exact selectors the lower bound for two histories is genuine. This extension concerns observation of a conditional count law. [Report 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad2f7e33f4a4f1ba2adc4c35f47e34e8b44e77e2/new/open-exploration-20261228/finster/descent/observer/README.md) removes the addresses in a different geometric experiment. Its five-point unitary test cannot be imported as a packet reading.


## 5. Matching the cost unit of a whole table

The [publication of Report 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/65e2b04c3937ac10de4fda04eb1291b3686505fe/new/open-exploration-20261228/finster/descent/observer/README.md) also prices the three **complete** labelled tables. For the orbit priors in `3.2 of the main report the exact three-preparation TVs are
$$
 \frac6{25}\quad\text{(observer)},\qquad
 \frac{185}{64}\,c^3\quad\text{(active packet)},\qquad
 \left(\frac8{294}\right)^3\frac{185}{64}\,c^3
 \quad\text{(full packet)}.
$$
Here $c=\sqrt{v/5}$ as before. To check the middle value set $L_C(i)=\sum_j x_j(C)\chi_{s_j}(i)$. Condition on the three addresses. Lower-degree terms cancel between orbit mixtures, including all terms involving $u$. The sign expansion leaves just the product character. Internal ranks are independent uniform given sign and address. Thus the coefficient is
$$
 \frac{1}{2\cdot 8^3}\sum_{i,l,r}
 \left|\sum_C (\pi_A-\pi_B)(C)L_C(i)L_C(l)L_C(r)\right|.
$$
The exact sum before division is 2960. Replacing $L_C$ by membership signs on the ten observer edges gives 480 before division by 2000. [Enumeration](refresh.py) evaluates both integer sums. A flat contributes nothing to the difference by equality of all two-preparation mixtures. This explains why the full-word figure is smaller even though the filtration is identical. Costs for passive calls in the main text concern requested **active** words.
