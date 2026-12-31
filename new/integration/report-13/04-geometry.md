# 04 · Determining the extremal geometries for every residue

## Theorem 3 · Finite convex selection, with a uniform error bound

For each $r,k,j$ of Chapter 01 there is a finite rule returning **all** maximizing reduced shapes up to relabeling, including ties. Use the bounded ordinary pieces and exceptional vertices of [12 §05](../report-12/05-all.md), with the sharper list of Chapter 01 when $j=2$. Retain unreplaced ordinary shapes if all ties matter. Perfect padding is determined by the unused cases. The result concerns forest reductions with exactly $k$ savings. A device saving more can be reduced to this test as in [11 §04](../report-11/04-bands.md).

The key quantitative assertion is independent of algebraic root separation. At offset $w\ge.63$, $w+\epsilon\le1$, $0<\epsilon\le.01$, each shape has a list of
$$
            (Cj/\epsilon)^{O(j^2)}
$$
ordinary convex Gram tests of order at most $3k-2$ over the complex numbers. The count is independent of $r$ and $k$. Each positive result supplies an actual readout at $w$. If the shape works at $w+\epsilon$, one test has a **strict, quantitatively interior** solution at $w$. In particular a negative result excludes the shape at $w+\epsilon$. The full list of shapes costs $k^{O(j)}$ for $k\ge2$, or $O(k^{11})$ at $j=2$. This gives polynomial work at fixed residue and fixed or inverse-polynomial precision, including arbitrarily large degree given in binary. The final exact separation rule may require far more precision. There is no claim of a polynomial exact algorithm.

The improvement over enumerating local relations directly is uniform control even at degenerating relations, unbounded degree and arbitrarily long ordinary segments. Rounding an arbitrary basis of a nullspace in the previous test would not on its own prove such a bound. The convex tests below have no rank decisions or unspecified directions left.

### 1. Choose physical coordinates only at exceptional vertices

Use private compression from [10 §04](../report-10/04-certificate.md). For internal degree $l$, saving $s$, total degree $d$ let
$$
 a=d-l,\quad b=(a-s)_+,\quad h=d-s-b,\quad u=a-b,\quad
 \delta(v)=a p(v)-b,\quad p(v)=1-1/(r-1+v).
$$
The hub and opposite bank dimensions are $h\le l$ and $u\le s$. Their bank block needs squared Hilbert–Schmidt norm at least $\delta$. Restore $b$ matched directions before execution. If $l=0$, simply check $sv\le1+\lambda$ by scalar arithmetic. For every remaining ordinary hub use its one-relation slots from [12 §03](../report-12/03-path.md), with $l-1$ independent slots for the $l$ links when there is no bank. With a bank, use $l$ independent slots and the negative sum on the private incidence, and one opposite bank slot. For each exceptional hub use an orthogonal basis of $h$ slots and an orthogonal basis of $u$ bank slots. All $h+u$ squared lengths here equal one variable $T_i\ge1$.

Write $G$ for the Hermitian Gram on all slots, positive semidefinite with distinct same-color vertex spaces orthogonal, treating each bank as a separate vertex. Its order is at most $\sum(l+s)\le3k-2$. Choose a unit coordinate vector at the exceptional end of each internal incidence by the mesh below. At each exceptional bank with $\delta(w)>0$ choose one $h\times u$ coordinate matrix $F$ of Frobenius norm one. For exceptional hub-to-bank Gram block $C_i$, require
$$
 \Re\operatorname{tr}(F^* C_i)\ge \sqrt{\delta(w)}T_i .                \tag{5}
$$
If $u=0$ then $\delta=0$. No test is needed for nonpositive demand. Internal links with their chosen endpoint combinations $x,y$ use
$$
 2\Re\langle x,y\rangle\ge\sqrt{p(w)}(\|x\|^2+\|y\|^2).
$$
Ordinary bank edges use the same inequality with $\sqrt{\delta(w)}$. Require all incidence squared norms at least one. These are linear inequalities in $G$. For sufficiency normalize the exceptional bases and apply Cauchy–Schwarz to (5), and normalize both endpoints of each other link separately. Orthonormal bases of the local spans give a single cross Gram contraction of the charged dimensions. No chosen mesh index, testing coordinate or optimization ancilla survives the compilation.

### 2. A small coordinate mesh at every degree

For the completeness direction fix a true realization at $v=w+\epsilon$, put $q=1-p(v)$ and use top singular pairs. The target internal directions at each exceptional hub are the columns of an $h\times l$ matrix $X$. The opposite directions are orthonormal. Projecting them to this hub gives the columns of $X$ scaled by corresponding singular values. The complementary Gram gives
$$
 |(X^*X)_{ij}|\le q/p(v)\le2q\qquad(i\ne j).
$$
When $lq<1/4$ this implies full rank, hence $h=l$. Choose the basis by polar decomposition so $X=(X^*X)^{1/2}$ and $\|X-I\|\le2lq$. Otherwise use any basis and center at zero. In either case every target column belongs to a ball of radius $4lq$ around its specified center. This localization is essential at high degree.

Use a mesh of unit columns of Euclidean error at most
$$
                 \eta=q\sqrt\epsilon/16 .
$$
For definiteness round in the surrounding real cube of radius $4lq$ in each real and imaginary coordinate with spacing $\eta/(2\sqrt{2h})$, including the neighboring grid points. Discard zero and normalize. Normalization at most doubles the error relative to a unit target. Use the same construction on the full unit ball of the bank matrices with tolerance
$$
                 \eta_B=\sqrt\epsilon/(8l).
$$
The target there is the normalized actual bank block. The total exceptional degree is bounded by $12(j-1)$ in the internal forest and total exceptional savings by $4(j-1)$ using [12 §05](../report-12/05-all.md). Thus the product of these mesh counts has the asserted bound. In particular the ratio $4lq/\eta$ has **no degree factor**. For $j=2$ the only continuous choices in the former reduction had $s=2$ or $3$ and $l\le6$ or $5$ respectively. The new meshes cover them at every precision.

### 3. Why the perturbation costs only second order

Start all true internal pairs and ordinary private pairs with unit endpoints of positive real overlap. Scale both ends of each link by the same nonzero complex number to put every ordinary relation in sum-zero form. At an exceptional hub simply propagate its incoming scale to all its basis and bank vectors and all incident links. To ensure equal scales at an exceptional-to-exceptional link root each tree once and propagate outward. A tree has no return constraint. After this change, alter only the unit coordinate columns at exceptional vertices.

If $x,y$ were a singular pair of the true block with value $\rho$, replacing them by unit vectors $x',y'$ within $\eta$ loses at most $2\eta^2$ of real overlap. Expand bilinearly. Each linear term is $-\rho$ times half of its squared displacement by the singular equations, and the cross term costs at most $\eta^2$. An unchanged ordinary end has zero displacement. On the other hand $\sqrt{p(v)}-\sqrt{p(w)}\ge\epsilon q^2/2$. Hence the internal tests are strict.

For (5) rounding loses at most the fraction $\eta_B^2/2$ of the Frobenius norm. For positive lower demand, $\delta(v)\le lq$ by the hub trace after serving the internal edges. Also $aq\ge1/(2l)$. Indeed if $lq\ge1/2$ use $a\ge1$. Otherwise $aq=s+(1+\lambda-sv-l)q\ge s-lq$. Thus
$$
 1-\sqrt{\delta(w)/\delta(v)}
 \ge \frac{a\epsilon q^2}{2\delta(v)}
 \ge \frac{\epsilon}{4l^2}.
$$
Every ordinary private demand also falls strictly since its bank has $a\ge1$. These estimates prove completeness, even for singular original readouts.

### 4. Finite convex decisions and their conditioning

Here are explicit bounds to avoid assuming a solver can decide weak feasibility. At an ordinary hub the unit witnesses of any all-but-one subset have smallest singular value at least $\sqrt{vq}$. Indeed their columns scaled by their actual projection lengths have Gram at most identity, and the trace is at least the subset size minus $1-vq$ by the compressed degrees. Undoing diagonal scalings at most one preserves the lower bound. A unit relation therefore has each coefficient of modulus at least $\sqrt{vq/(1+vq)}\ge\sqrt{q/4}$. This also proves that a full relation exists with no zero entries. Along at most $k$ ordinary vertices the scale ratios are controlled. Rescale each component so the smallest incidence length is two. The largest is at most $2(4/q)^{2k}$. Every independent slot is an incidence or an exceptional basis or bank vector at that scale.

For $k\ge2$ all nontrivial inequality slacks in this true construction at the lower test exceed $\mu=\epsilon q^2/(100k^2)$. For the bank test this follows also in absolute units by using $\sqrt{\delta(v)}-\sqrt{\delta(w)}\ge a\epsilon q^2/(2\sqrt{\delta(v)})$ and retaining at least half the gap. Add $\mu I/(100k^2)$ to $G$. This preserves the block equalities and gives strict positive definiteness. Each incidence has coefficient norm at most $\sqrt k$ and each bank functional has Frobenius norm one. It follows by the triangle inequality that the feasible set in the linear equality space contains a Frobenius ball of radius $\mu/(1000k^2)$. The outer bound $\|G\|_F\le100k(4/q)^{5k}$ contains that ball. The equality space has simple coordinates obtained by identifying repeated diagonals and setting the required entries to zero. No facial reduction hypothesis is needed.

One may test with the ordinary ellipsoid feasibility algorithm for a convex set with these inner and outer radii. For clarity, round the coefficients of each linear inequality **inward** so on the outer ball its slack drops by between $\mu/16$ and $\mu/8$, using rational approximations and a constant shift. The constructed inner ball still has this much slack in every linear inequality. Use a rational bounding box containing the outer ball, reducing the coefficient rounding error for that box. Rational PSD separation uses a negative quadratic direction from symmetric elimination, or accepts the matrix. The standard bounded weak feasibility version of the ellipsoid method then finds a feasible point or excludes a ball of the stated radius. Its bit cost is polynomial in order, input bit lengths and the logarithm of the ratio of radii. Alternatively enumerate a rational lattice fine enough to meet the inner ball in equality coordinates for a finite slower rule. Accept only points passing the inward tests. Absence of the promised ball excludes feasibility at the **higher** target. This avoids treating solver failure as a dual certificate.

### 5. Forcing every winner and tie

List the shapes once using the baseline exclusions at $v_0(r)$ of Report 12, including all allowed standalone trees. These exclusions apply to all winners because an ordinary path with perfect padding works strictly above $v_0(r)$. One can use the larger list without the optional exclusions at higher offsets. Label exceptional vertices, specify their savings and excesses, select the bounded list of ordinary pieces with lengths and attachment positions, and join them in all acyclic ways meeting the counts. The link bound gives $O(j)$ integers in $[0,O(k)]$ and finite type choices per piece. In particular this is an explicit bounded enumeration for every residue. All uncompressed step scores are monotone.

At a desired tolerance $\xi\le.01$, bracket the global maximum to width $\xi$ by bisection with the preceding tests at one quarter of the current interval width or $.01$, whichever is smaller. Use the midpoint for $w$, accept if any test passes and retain $w$ as the new lower bound. On rejection retain $w+\epsilon$ as the new upper bound. Start at $[.636,1]$ with a known path at the lower end. For $\epsilon$ larger than the first mesh cap use the cap throughout. Width shrinks by at least a factor $3/4$ on each iteration. The same method brackets individual shapes after an initial test at $.63$ if needed.

For exact geometry use this finite stopping rule. For every candidate form the [Report 11 §04](../report-11/04-bands.md) integer sign polynomials of **that compressed diagram** after substitution $p=1-1/(r-1+v)$ and clearing positive denominators. Keep the real roots in $[.63,1]$ of all nonzero coefficient polynomials entering those signs. Include $.63$ and $1$, remove duplicates, and isolate the distinct roots. Signs are constant on each open gap. Thus every candidate endpoint in the interval is on the list. Equivalently use the isolated roots of [10 §02](../report-10/02-algebra.md) transformed to offsets. Take a positive rational $\gamma\le.001$ smaller than one eighth the minimum adjacent spacing. Bracket the maximum to width $\gamma$ by the small convex tests. The unique listed root in the bracket is the exact maximum. For **each** candidate run the tests at the bracket's lower endpoint minus $2\gamma$ with $\epsilon=\gamma$. All maximizers pass by strict completeness. A passing competitor is within $3\gamma$ of the maximum, hence also attains it. This forces the full set of maximizing reduced geometries without a continuous choice of local relations or equality testing by floating point. An exact realization at the isolated root can be extracted by real algebraic sampling of the winning compressed diagram. Its existence follows already from compactness.

This last separation step can be very large. The polynomial-size statement concerns a prescribed precision for fixed residue. We have not proved a single named topology or an elementary formula selecting all arm lengths at every residue. The price of compiling a test or finding coefficients is separate from the physical dimension $2n-k$.
