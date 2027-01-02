# Triple axes and an alternating obstruction

[Six-cell reduction](../../price25/EXACT.md) · [Disjoint recovery](../../price25/CODES.md) · [All-depth pair bound](../../price25/PAIR.md) · [Tensor degree](../../rigid30/cap/Overlap.md) · [Ten positions](../fraction/README.md)

## 1. What is priced

Keep the four-turn contract, full joint bank W, rank bill L and measured nonzero column types h of the linked sources. Work over the binary field. Let N be the number of distinct types occurring at least three times and g their column rank. Costs count shared binary products. We prove the following.

1. **Arbitrary free operands in the sign stage.** If a list of products of members of the pure span P, followed by linear combinations with P, recovers the baseline rows, its excess dimension d over the baseline and P satisfies $g\le {d\choose2}$. This includes products mixing sites even within a single type. It permits arbitrary ranks, multiplicities and linear dependencies. For independent types with multiplicity at most three, the minimum stage excess is exactly the least d with that inequality and $d\ge1$ if a pair occurs. The old color construction attains it. The same bound holds for programs whose projections admit such free-product generators modulo the free readings and whose projected excess is at most d.
2. **Arbitrary depth inside local degree two.** In a full program costing $L+t$ suppose the retained products on the axes defined below have tensor degree at most two there. If $t\le3$ then $N\le14$. Thus the six-vertex example with a loop and sixteen triple types has exact excess **four** in this model, including reuse of earlier paid products. The matching implementation needs only degree two on these axes. For arbitrary t the proof gives a bound in terms of the residual ranks on the individual axes.
3. **Unrestricted test.** Any program has $g\le {t\choose2}+e$, where e is the rank of the explicit defect vectors in §3. Thus a saving to three on those sixteen triple types requires at least three independent defect directions on every choice of six independent axes. It must also use a retained product of tensor degree **above two** on at least two of the sixteen axes through every common anchor. The two tests differ. Section 6 proves the exact threshold for a nonzero defect at degree two, namely **three paid products**.

These are lower bounds on the stated programs. On their own they leave the unrestricted price of this example between three and four excess products. No assumption about access to past executions enters any step.

## 2. Actual projection, force and coefficients

Use three independently variable sites of each selected type, fixing every other site at cell zero even when its type is selected. On each of the three sites use the cells $(0,5,13,12,14,10)$ with linear labels $x=(0,1,2,4,8,15)$ in that order. This is the [invertible basis change](../../price25/derivative/PROBES.md) on the four readings. The true sign is $q=[z=13]$. On one axis only the three sites of one type vary. The axes have a common origin. There are $1+215N$ points in the union over all N types.

On each axis write E for the constant and all sums of local readings, and $\Omega=q_1+q_2+q_3$. On the union, take E independently on the axes with one common constant. The pure span P restricts to E. Every W column on each axis belongs to $E+\langle\Omega\rangle$, since any tensor occupying one site of that type carries quotient factors vanishing in coefficient on that type. The public coefficient of a baseline row u is $u\cdot h$. These are the unrepaired sign answers. Identifying two types would lose a joint answer because some u distinguishes their columns. In fact the **whole** W projects modulo E onto every vector of N independent coefficients, even for dependent h. Products of baseline rows realize every Boolean function f of their value, and the coefficient vector is $(f(h)+f(0))_h$. The h are distinct and nonzero. Counting only g public directions for this full projection would be incorrect.

As in [25.1](../../price25/PAIR.md), cost $L+t$ leaves at most t dimensions beyond W. Project onto the union and remove dependent outputs chronologically over E. Constants in both operands can be normalized to zero at the common origin since the changes to the product are affine in its operands. The compressed space modulo E has dimension $N+d$ with $0\le d\le t$. Its public subspace consists of the separate copies of $\Omega$. Choose arbitrary lifts $G_1,\ldots,G_d$ of a basis of the residual quotient D. Every retained wire or operand F has a unique decomposition modulo E

$$F|_h = \lambda_h(F)\Omega + \sum_a \gamma_a(F) G_a|_h.$$

Here the residual coordinate $\gamma(F)\in D$ is common to all axes. The coefficients $\lambda$ are linear. For a stage recovering just the baseline rows, choose those rows as public subspace and take lifts in the stage span instead. The same decomposition holds with the public coefficient vector restricted to the row space of rank g. The stage excess can only drop on restriction if measured relative to P and the baseline. The full-bank and stage conventions are used separately below.

## 3. A quadratic test on the six labels

Use the local basis $1,x_1,x_2,x_3,x_4,q$ of degrees $0,1,1,1,1,2$. The tensor basis on three sites is unique. Degree is subadditive under multiplication. Denote the homogeneous degree-two component by H. Its coefficients consist of three scalars $s_i$ for the local signs and one $4\times4$ matrix $C_{ij}$ for each pair of sites $i<j$. Write

$$p(H)=\sum_{i<j}\big(s_i s_j + \textstyle\sum\text{ all two-row two-column minors of } C_{ij}\big).$$

Let b be the bilinear polar of p. The sign sum has $p(\Omega)=1$ and $b(\Omega,H)=0$ for every H, since every site has two partners. We identify $\Omega$ with its degree-two component in this notation.

**Free factors.** For local slopes u,v the sign coefficient of their product is the XOR of its six values, hence $u\cdot v+(\sum u)(\sum v)$, the sum of all $u_i v_j+u_jv_i$ for $i<j$. For a product of two E readings the cross matrix on sites i,j is $u_i v_j^T+v_i u_j^T$, now indexing slopes by site. Each two-row two-column minor is the product of the corresponding alternating two-coordinate determinants on i and j. Summing gives $s_i s_j$. Thus $p(H)=0$ for every free product, including arbitrary mixing between all sites. This is a contracted four-coordinate Pfaffian identity.

**Any depth.** Shift each lift by public sign sums so $p(H(G_a|_h))=0$ on every axis. For the complete bank this is possible by §2. In a stage with fewer public rows, simply use independent formal shifts on the restrictions, changing $\lambda$ by the same linear function of $\gamma$. One may also choose the stage lifts among the free products and skip the shift. Pure public vectors keep their coefficients. Put $B_{h,ab}=b(H(G_a|_h),H(G_b|_h))$ for $a<b$. Then every F satisfies

$$\lambda_h(F) = p(H(F|_h))+\sum_{a<b}B_{h,ab}\gamma_a(F)\gamma_b(F). \tag{1}$$

This uses only a linear projection to coefficients, even when higher degrees are present. Define the defect vector of a product F by $(p(H(F|_h)))_h$. If the product vectors span all required rows modulo E, the rank of those rows is at most the rank e of the defect vectors plus $\binom d2$. This gives the first and third bounds, using only a basis of independent types if desired. In the complete-bank projection on all N axes the stronger $N\le\binom d2+e$ holds, but e then also counts extra public products. In particular $N=16,d=3$ requires at least thirteen such directions in that projection.

The pair surcharge in §1 follows from the one-class bound in [Report 24](../../bank24/FOUR.md). For the independent triple stage, assign a distinct unordered pair of colors to each triple, one color to each double and none to a singleton. The diagonal recovery in [25.2 §3](../../price25/CODES.md) achieves the matching d. This proves exactness for unboundedly many independent triples **within this stage**.

## 4. How paid reuse changes the argument

For the rest of the proof use the whole W and assume degree at most two on the chosen axes. Write $m(A,C)$ for the degree-four part of the product of two pure degree-two components. It is alternating bilinear by idempotence. There are two useful elementary facts.

* The sum of coefficients at the three sign pairs in $m(A,C)$ is $b(A,C)$. Sign-sign terms give the scalar part of b. To make two signs out of two cross terms requires the same pair of sites, and the two local pairings from §3 give precisely the polar of the sum of minors.
* $m(\Omega,H)=0$ implies H is a scalar multiple of $\Omega$. The two-sign coefficients give $s_i+s_j=0$. The coefficient at any cross term with a sign on the remaining site is exactly that cross coefficient. Likewise the degree-three component of $\Omega$ times a free sum detects every nonconstant free coefficient by inserting a sign on another site.

Let $\rho_h:D\to H_2/\langle\Omega\rangle$ be the degree-two lift map at h, modulo the local sign sum. Here $H_2$ denotes the space of degree-two components. Call h faithful when this map is injective, only a statement of linear independence. We claim

$$\#\{h:\rho_h\text{ injective}\} \le 2^{\binom d2}-1. \tag{2}$$

Assume at least one faithful axis, and restrict attention to those axes. Denote the shifted degree-two lift by $A_h(u)=\sum u_aH(G_a|_h)$. The linear map $T_h(u)=m(\Omega,A_h(u))$ is injective by the second fact. Define $M_h(u\wedge v)=m(A_h(u),A_h(v))$ on $\Lambda^2 D$, using binary alternating products $u_a v_b+u_b v_a$. Its sign-pair sum is the functional $B_h$ of (1).

Take any retained gate $F=UV$ with at least one operand of nonzero residual, say $a=\gamma(U)\ne0$. Put $f=\gamma(F)$. The exact identity $FU=F$ forces the degree-four term to vanish. Hence

$$M_h(f\wedge a)=T_h\big(\lambda_h(F)a+\lambda_h(U)f\big). \tag{3}$$

In particular $B_h(f\wedge a)=0$ for every h. Use one such operand at each applicable gate. Let R be the span of the resulting wedges in chronological order, of rank s. Every $B_h$ annihilates R, so their possible values require at most $\binom d2-s$ binary coordinates per axis. Also $M_h(R)$ lies in the image of $T_h$ and determines a linear map $J_h=T_h^{-1}M_h|_R$. Although this map is vector-valued, only **one** new bit per independent wedge is needed to distinguish axes in the chronological program.

To prove this count, give each faithful axis its $B_h$ and one bit $\lambda_h(F)$ at each gate where a wedge first enlarges R. Induct on the gates. Earlier operand coefficients are determined by their linear combinations of earlier gates. Whenever a wedge is new, the given bit and (3) determine $J_h$ there. For a dependent wedge, linearity gives its $J_h$ from the earlier basis. Equation (3) then uniquely determines $\lambda_h(F)$ because $a\ne0$.

It remains to treat both operand residuals zero. If $f\ne0$, their two public coefficients must both vanish on every faithful axis. Otherwise $FU=F$ or $FV=F$ forces $T_h(f)=0$. Thus the operands are free on these axes and (1) gives the answer from $B_h$. If $f=0$, the public coefficient is the product of the two operand coefficients. Indeed with two free operands the Pfaffian identity excludes a sign sum. If just one operand has a sign, degree three forces the free operand constant, hence zero by normalization. If both have signs, their sum is free and the same argument applied to that sum times either operand makes the sum zero. In that case the product is the common bit by idempotence.

This completes the induction. The all-zero signature would give zero public coefficient at every gate and cannot occur. Equal signatures would give equal public coefficients on every attained output, impossible for two distinct h. There are at most $2^{\binom d2-s}2^s-1$ nonzero signatures, proving (2). No postulated decoder, physical issuer or factorization of an earlier gate was used.

## 5. Counting lost residuals

For any nonempty subset of axes, the effective residual dimension after restriction is d minus the dimension of the intersection of their kernels. This follows by taking the quotient by the independently available public sums. On one axis that dimension is at least two by the three-site product lower bound, after adding the one public sum. For any two axes it is at least three by [25.1](../../price25/PAIR.md). In particular, for $d=3$ each nonfaithful axis has a one-dimensional kernel, and no two can have the same kernel. There are only seven such kernels. The at most seven faithful axes in (2) therefore give $N\le14$. For $d<3$ the pair result allows at most one axis. In all dimensions grouping axes with the same kernel K and applying (2) after restriction yields the upper bound

$$N\le\sum_{K\le D,\ \mathrm{codim}\,K\ge2} \left(2^{\binom{\mathrm{codim}\,K}2}-1\right).$$

At $d=3$ the count improves to $7+(2^{3-s}-1)$ when the rank s of the selected wedges in §4 is positive. Indeed for an axis with a kernel K, its local projected span modulo E has dimension three. Chronological compression yields three products computing the triple sum. By [25.1 rigidity](../../price25/derivative/EQUALITY.md), all three have free operands locally. Thus (1) requires $B_h$ nonzero, or no combination of these products could give the sign sum. Its radical contains K since $b(\Omega,H)=0$ for every H. A nonzero alternating form in dimension three has rank two, so its radical is exactly K. Distinct kernels require distinct nonzero functionals $B_h$ annihilating R. In particular ranks $s=0,1,2,3$ give respective upper bounds $14,10,8,7$. This refinement counts all selected gates when defining R. It also applies if both nonzero operand wedges at a gate are included, since the added basis entries can only repeat its one output bit.

The proof allows an arbitrary common anchor, using independent permutations of the six labels followed by correction of q by an even pattern. The local free space is exactly the even patterns. The tensor filtration is unchanged, since a reordered q differs from q by a free correction. Thus on the sixteen-type example a three-excess program would have to exhibit higher tensor degree on at least **two** axes through **every** common anchor, even allowing different offending axes and wires. Otherwise restrict to the at least fifteen degree-two axes and compress again, contradicting the count. The ten-position construction in the parent study attains four excess within the degree-two model. Its whole bank restricts to degree at most two, and the additional products of pure factors have degree at most two on every one of these axes.

## 6. Exactly three products for the first degree-two defect

Use two of the three sites. Number the four coordinates from zero and put $e_i=1+x_i+y_i$. Compute

$$U=e_0e_1,\qquad V=e_2e_3,\qquad F=UV=[x=y].$$

These three products all have degree at most two. For F, summing along either site gives constant one, excluding every term containing a sign alongside a nonconstant factor. The signs on both sites are present. The two free products have defect zero, while $p(F)=1$.

**Weight identity.** On the two-site alphabet any degree-at-most-two H has constant column and row parities $s_1,s_2$. Its weight is even and

$$p(H)=\mathrm{wt}(H)/2+s_1+s_2\pmod2. \tag{4}$$

Indeed the polar of the half weight is the dot product on all 36 entries, precisely the coefficient at the two signs in the product. This is the polar of p by §4. The two quadratic functions agree on the tensor basis. The weights of the constant, raw coordinate, single sign and mixed coordinate are 36, 12, 6 and 4. This proves (4), including $p(F)=3+1+1=1$ modulo two.

**Lower bound for every such defect.** A second paid gate with the first product in an operand can be put in the form $G=(ab+l)c$ for free $a,b,c,l$, by adding one operand to the other if necessary. To be precise, this normalization may add the **first product** plus a free correction to the original gate. The argument below handles that addition too. If the original gate has degree at most two then $abc$ does as well. Its polar pairing with any product of two free factors **one of which is a, b or c** is zero. Indeed their product with $abc$ has degree at most three by idempotence. For the normalized gate the pairing of $abc$ with $lc$ is zero. If the original used the first product in both operands, its expansion is $abc+ab+uv$ with $c=u+v$, where $u,v$ are free, and $uv=uc+u$. The pairing of $ab$ with $uv$ is then zero too, since $abuc$ has degree at most three. In the one-operand case the original is already normalized. Thus it suffices to show $p(abc)=0$ when $abc$ has degree at most two. This statement concerns individual **product gates**, since XOR of two outputs may itself have nonzero p.

Restrict all but each pair of sites to the origin. The sum of the resulting two-site defects is exactly the original one, since $q(0)=0$ and the raw coordinates vanish there. On two sites write $abc=[f(x)=g(y)]$ for two three-bit words of affine local readings, absorbing the three complements on one side. For either word the XOR of its six values is zero. Its odd-multiplicity support has even size and therefore is empty or an affine plane of four words. Indeed two distinct words cannot XOR to zero, six would leave a complementary pair with zero XOR, and four distinct words of zero XOR form an affine plane.

If one word, say f, has only even fibre sizes, then every column sum is even. The row sums all have the same parity s. Grouping the six rows by f shows the half weight is $3s$ modulo two. Equation (4) gives zero. If both odd supports are planes, constancy of the column sums says **all** g labels belong to one of the two parallel planes cut out by f's odd support. Thus the two odd supports are parallel. Exchanging f and g shows that all f labels lie in the corresponding plane on their side as well. Equality is either impossible or determined by the product of two affine equality bits on that plane. Its defect is zero by §3. This proves the universal two-product exclusion, so the displayed three-gate witness is sharp.

This falsifies extending the free-product vanishing lemma to paid reuse, even within degree two. It does not save a product on a full demand. The proof of (2) uses (3) precisely to avoid that false step. At higher degree, the equation $FU=F$ still holds but the fourth-degree comparison acquires other terms. This is the remaining gap in this lower-bound method.

## 7. Replay

The [truth table](control.json), [native program](Polar.obl), [native receipt](native.json) and [checker](check.py) use every ordered pair of actual labels. The program reconstructs all relabeled coordinates by free XOR from raw cell bits. The goal column appears only in the judgments. Neither U nor V determines equality separately. Both together determine it. All nine judgments pass and all nine reversals fail with the same values and evidence. The execution uses exactly three changes. As an independent check on the specific example the script also rejects **131,072** systems for a two-product output. Any such output has form $l+mv+xyv$ with affine l,m,v and linear x,y by expanding the second gate and absorbing any final first-product correction into v. For each of 512 choices of v and 256 of x the remaining unknowns are linear. This check uses the full affine bank on the two sites. Allowing an unused third site cannot help by fixing it at zero.

Other finite checks cover all 720 permutation tables for (4) at weight six, every one of the 65,536 slope quadruples for the free identity, and all sixteen binary subspaces of the three-dimensional wedge space. Rebuild from this directory with Python 3.12, the native CLI and Lean 4.36.0.

    python3 -IB check.py "$BIN" | diff -u check.log -
    lean -DwarningAsError=true Polar.lean | diff -u lean.log -

The finite checks and the local identities in Lean support the written proof. The dimension, induction, projection and bank-completion arguments above are mathematical proofs.
