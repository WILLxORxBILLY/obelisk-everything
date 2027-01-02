# 230 · A uniform compression bound on every active support

[Compact price 72](../../consistency/charge/README.md) · [Determinant 63](../../bridge/adj/README.md) · [First spectral break 83](../../survivors/adaptive/README.md) · [Sign error and deletion 117](../../partners/reduce/README.md) · [Optimized support 223](../../exterior33/response/README.md) · [Resonance 224](../../exterior33/collision/README.md) · [Twenty rows 227](../../exterior33/extend/README.md)

## 1. The theorem

At $\kappa=7/172$ use compact shapes z as in 72 with $\tau z^2=1,\ t_z=\tau z\ge0$, $\tau=\operatorname{tr}/4$ and at most two eigenvalues of each strict sign. Write
$$
 K(z,w)=.215\sum|\lambda_j|^2-.045(\sum|\lambda_j|)^2-.94t_z^2t_w^2,
 \quad k(z,w)=\frac{K(z,w)}{\sqrt{K(z,z)K(w,w)}},
$$
where the four product eigenvalues count multiplicity. Every price of a population here includes all diagonals and uses independent draws.

Call a support active here if it carries a probability with that support and nonpositive K potential throughout it. This includes the supports of minimizing k laws of nonpositive value, after tilting the probability by $1/\sqrt{K(z,z)}$. It includes the union of both parts of the optimizing [222](../../packet32/response/README.md) law when $\beta\le0$, since active free rows have value zero and active marked rows have value $\beta$ before normalization. The next statements hold more generally on the whole closed set
$$
 \mathcal D=\{z:\sqrt{\det z}\le157t_z^2\}.
$$
For $n,N\ge10^{60}$ we prove the following uniform estimates.

* Every probability on $\mathcal D$ compresses to at most N original support points at increase of K price at most $4\cdot10^{20} N^{-9/7}$. It can preserve one arbitrary continuous real statistic and all 100 real symmetric-square coordinates exactly. For k one can instead preserve one continuous statistic and obtain $4\cdot10^{21}N^{-9/7}$.
* Any inclusion-minimal strict defeat of size n has optimized compact saving at most $4\cdot10^{20}n^{-16/7}$.
* On the positive branch of 223, every n-site optimum on the offending support obeys
$$
 T\ge n^{16/7}/(4\cdot10^{21}),\qquad
 0<e\le 4\cdot10^{21}n^{-9/7}.
$$
If the minimizing support law has k value $c\le0$, the mass on probes y with $k(q,y)<e$ is at least $(e-c)\sqrt{T/(1-e)}$. This last bound works at every size $n\ge2$ and is sharp even as a joint necessary test on actual matrix rows.

Here $e,q,T$ are defined precisely in §6. The estimates are uniform in spectra, rank, and orientation dependence within one draw. In particular the optimized exterior satisfies
$$
 0\le\beta_N-\beta\le4\cdot10^{20}N^{-9/7}\qquad(\beta\le0).
$$
Indeed compress just its unit marked mass, preserving the single interaction with the entire free response. Take the same response in the finite trial and then reoptimize. The sign hypothesis matters for the spectral constraint. Report 224 gives an unconditional little-o bound. Its quartic compression on compact separated collision strata had the same $9/7$ exponent but no uniform control as arbitrary gaps collapse. Here the constants are explicit and extremely large. At modest budgets use 117 instead. **This is not a proof of the unrestricted sign.**

To see activity implies membership in $\mathcal D$, put $A=E t^2$. Then $A>0$ by nonnegativity of the uncorrected price, its positive diagonal and continuity. Reweight positive traces by $t^2/A$ and use trace-four shapes $z/t$. The mean price and every active shape row are at most $.94$ by homogeneity and by dropping zero-trace interactions. Report 63 gives mean determinant root greater than $.043$, so the AM–GM price floor gives $\sqrt{\det z}<157 t_z^2$ at all positive traces. A trace-zero site in the support would have positive potential because all its costs are nonnegative and its diagonal is positive. The same closed spectral bound therefore holds for limits of active lists. In particular it holds at each atom of a minimal strict defeat after minimizing its weights.

## 2. Why two angular scales suffice

In descending order of absolute eigenvalues, pad the four signs to two of each kind. Denote the magnitudes by $a_i$ and the sign matrix by J. Every member of $\mathcal D$ has some adjacent break
$$
 a_j-a_{j+1}>1/25 .
$$
Otherwise the width is at most $.12$, the minimum at least $.88$ by the norm, and $t\le.06$, so $\sqrt{\det z}\ge.88^2>157(.06)^2$. Fix the first such break, splitting the ordered basis into high and low blocks. For two shapes with matching signs and break, let U be their relative eigenbasis, let a and b denote their respective absolute eigenvalues and set
$$
 V=\operatorname{diag}(\sqrt a)\,U\,\operatorname{diag}(\sqrt b).
$$
The product roots are the roots of $JVJV^*$ by cyclic permutation, also at rank defects. Our key operation is to **remove mixing between the two blocks exactly** by transformations preserving the indefinite forms. The within-block error this incurs is quadratic in the original cross-block amplitude.

Use $0<r\le1$, $\alpha=10^{-5}$ and $\gamma=10^{-3}$. We will construct common events of probability at least
$$
 \mu=10^{-56}r^{14}/36
$$
on which every pair has the following bounds. Write
$$
 F=.215\operatorname{tr}((zw)^2)-.045(\operatorname{tr}(zw))^2-.94t_z^2t_w^2.
$$
Then
$$
 |K-F|\le50 r^4 . \tag{1}
$$
This uses no regularity of the product roots. The power fourteen comes from the following counts, with a complex coordinate counting twice.

| Spectral break | Coarse complex coordinates, scale r | Fine complex coordinates, scale $r^2$ | Free |
|---|---:|---:|---:|
| $1+3$ or $3+1$ | 3 | 2 | 1 |
| $2+2$ | 5 | 1 | 0 |

The four complex coordinates of a single sign plane at scale $r^2$ in 117 would cost a power sixteen. The break permits a saving even though some ordered eigenlines now have to be specified.

### Common events

For $j=2$ and both blocks mixed, call one block coarse and the other fine. Choose a coarse block having relative gap $(a_i-a_{i+1})/a_i\ge r/10$ if available, with high preferred and $0/0=0$. If neither qualifies choose **low** as coarse. If signs are constant within each block either choice works, say high. The labels consist of sign word, break and, for mixed pairs at break 2, one of three cases (high qualifies, only low qualifies, neither). This gives $12+3\cdot4+2=26$ labels among 36 equiprobable possibilities including unused ones.

Choose a Haar reference ordered basis, with columns taken in the following order. Compare it with a given shape's ordered basis by sequentially aligning the next line after all preceding lines agree. Equivalently start with the given basis and generate the reference one column at a time. Conditional on previous columns take the first component of the next unit vector nonnegative by rephasing. In dimension d the remaining $d-1$ squared absolute coordinates have constant density $(d-1)!$ on the simplex, by normalized complex Gaussians. A shortest rotation aligning this line is
$$
 \begin{pmatrix}c&-v^*\\ v&I-vv^*/(1+c)\end{pmatrix},
 \qquad c=\sqrt{1-\|v\|^2}.
$$
Use that rotated basis for the next step, leaving aligned columns fixed. The events below only use absolute coordinates so phases on already chosen lines do not matter.

* For a singleton and triple take the singleton first and require each of the three remaining components to have modulus at most $\alpha r$. Next take the lone sign of the triple and bound each of its other components by $\gamma r^2$. Leave the last two lines unconstrained, with the same sign.
* For two pairs take high and then low in order. Require each cross-block component to be at most $\alpha r$, the one internal coarse component at most $\alpha r$, and the one internal fine component at most $\gamma r^2$.

The conditional boxes are inside their simplices. The respective probabilities conditional on labels are at least $\alpha^6\gamma^4 r^{14}$ and $\alpha^{10}\gamma^2 r^{14}$. Either exceeds or equals $10^{-56}r^{14}$. Thin each event to the same probability $\mu$ by an extra independent uniform coordinate if needed.

Two sites in the same event match through the same reference. Their relative U is a product of at most six such rotations or inverses, up to phases and arbitrary unitary transformations at the two ends on the two free same-sign lines in the triple. Those end transformations preserve operator bounds on the subblocks between groups. In particular the following estimates are uniform.

1. Both cross-block norms are at most $24\alpha r$. In one rotation each cross block has norm at most $4\alpha r$, from the cross components of v and the rank-one correction. The norms add under multiplication of unitaries by the block product formula.
2. Within each diagonal block the distance to a unitary is at most $.004r^2$ if we compare with the polar unitary. Indeed the singular values lie between $\sqrt{1-(24\alpha r)^2}$ and one.
3. In a triple the internal opposite-sign subblock has norm at most $.004r^2$. In the fine pair the internal off-diagonal entries have modulus at most $.004r^2$. In the coarse pair the entire difference from a diagonal unitary is at most $.0004r$. For these estimates linearize each rotation by keeping identity and the skew off-diagonal entries involving v. The remainder per rotation is at most $3\gamma^2r^2$ and the distance from identity at most $4\gamma r$. The sum of six remainders and all higher product terms is at most
$$
 18\gamma^2 r^2+\sum_{l=2}^6 {6\choose l}(4\gamma r)^l<300\gamma^2 r^2 .
$$
In the triple the lone sign has at most two contributing linear vectors of norms at most $\sqrt2\gamma r^2$. For either pair there are at most two internal linear terms at its own scale.

## 3. Exact elimination by two changes of basis

Write
$$
 V=\begin{pmatrix}P&B\\ C&Q\end{pmatrix},\qquad
 \eta=48\alpha r,\qquad R=.032r .
$$
Thus $\|B\|,\|C\|\le\eta$ and all blocks have norm at most 2. The high block has least singular value at least $\sqrt{a_j b_j}-.008$ by §2. The low block has norm at most $\sqrt{a_{j+1} b_{j+1}}$. The gap between these square roots exceeds $.04$ since $\sqrt{(x+h)(y+h)}\ge\sqrt{xy}+h$ for nonnegative arguments. Therefore
$$
 p=\sigma_{\min}(P)\ge\|Q\|+.03 .
$$

Use $T^\#=J_{\rm in}T^*J_{\rm out}$ for rectangular maps between the signed spaces. This involution preserves the operator norm and reverses multiplication. With high-by-low matrices X and Y set
$$
 M(X)=\begin{pmatrix}I&X\\-X^\#&I\end{pmatrix}.
$$
To make $M(X)V M(Y)$ block diagonal solve
$$
 PY+XQ=-B-XCY,\qquad P^\#X+YQ^\#=C^\#+YB^\# X.
$$
The linear map on the left is invertible in the maximum block norm with inverse norm at most $1/.03$. Indeed take the equation containing the variable of larger norm with left coefficient P or $P^\#$ and apply the reverse triangle inequality. Dimensions agree. Applying this inverse to the right side maps the closed radius-R ball to itself since $\eta(1+R^2)\le.03R$. The Lipschitz constant is at most $2\eta R/.03<1$. The contraction principle gives the solution.

Normalize on the left by $(M(X)M(X)^\#)^{-1/2}$ and on the right by $(M(Y)^\# M(Y))^{-1/2}$. These are block diagonal, given by the convergent power series at identity, because the diagonal corrections are $XX^\#, X^\# X$ or their Y versions of norm at most $R^2$. The normalizers are self-adjoint for $\#$ and commute with their respective M. Each is within $(1-R^2)^{-1/2}-1\le R^2$ of identity. We obtain
$$
 V'=L V H=\operatorname{diag}(P',Q'),\qquad L^\#L=H^\#H=I .
$$
The product $JV'JV'^*$ is similar to $JVJV^*$ by conjugation with $(L^*)^{-1}$. Thus the product spectrum is preserved **exactly**. Each raw diagonal block differed from its original by at most $2R\eta+2R^2\le2.1R^2$, by expanding the two factors. After normalization the differences satisfy
$$
 \|P'-P\|,\ \|Q'-Q\|\le (1+R^2)^2(2+2.1R^2)-2
 \le10R^2<.011 r^2 .
$$
The bound follows by expanding the difference, retaining the original block with coefficient one. This calculation also covers singular low blocks.

## 4. Only a bounded amount of imaginary spectrum can remain

For any diagonal block D of $V'$ with its inherited signs, the product $J_D D J_D D^*$ contributes real trace $T_D$ and modulus sum $R_D$. Then
$$
 0\le R_D-T_D\le 2\sum_{i,j:\,s_i\ne s_j}|D_{ij}|^2 .
$$
Indeed $R_D\le\|D\|_F^2$ by taking diagonal entries in a unitary Schur basis and applying Cauchy to the two factors. The trace uses the products of signs as coefficients. For blocks with real nonnegative product spectrum use zero on the right instead.

In a triple or fine pair all internal mixed entries after transformation are bounded by $(2\cdot .004+.011)r^2<.02 r^2$. Constant-sign blocks have nonnegative real spectrum. It remains to treat the mixed coarse pair.

If both sites qualify for that coarse gap in §2, let $d_i=\sqrt{a_i b_i}$ in local pair order, so $d_2\le(1-r/10)d_1$. Before the final change the pair is within $.0004 r\,d_1$ of the diagonal with magnitudes $d_i$, by the ordered diagonal factors. If $d_1<r$, after transformation the mixed entries are below $.012r^2$. Otherwise the transformed pair is within $.012 r\,d_1$ of that diagonal. For its entry moduli arranged as $\left(\begin{smallmatrix}u&w\\z&v\end{smallmatrix}\right)$ this gives $u-v\ge w+z$. Thus the signed product trace $u^2+v^2-w^2-z^2$ is at least $2(uv+wz)\ge2|\det D|$. The product determinant is $|\det D|^2$, hence both roots are nonnegative real.

When neither qualifies the coarse pair is low, $t_z\le r/10$ by the two differences of opposite magnitudes at z and $a_2\ge .9$. Also $a_4\ge.9a_3$. Consequently
$$
 .81a_3\le \sqrt{\det z}\le 1.57r^2 ,
$$
including zero slots. The low-block norm is therefore at most $2r^2$ before transformation, using the analogous inequality for w. Its mixed entries after transformation are at most $2.1r^2$.

Over the full product write $R_0=\sum|\lambda_i|,\ T_0=\sum\lambda_i$. By §3 these equal the sums on the transformed blocks, and $R_0\le4$ on the original product by Frobenius Cauchy. There are at most four relevant ordered mixed entries in the two blocks. Hence
$$
 0\le R_0^2-T_0^2\le 16\cdot4(2.1)^2 r^4.
$$
By [117 §1](../../partners/reduce/README.md), conjugate pairing gives $2\sum(\Im\lambda_i)^2\le R_0^2-T_0^2$. Substitution into $K-F=.43\sum(\Im\lambda_i)^2-.045(R_0^2-T_0^2)$ proves (1).

**Why quartic rather than exact real roots.** Before compact rescaling take $D=\operatorname{diag}(2,1,-1,0)$ and $Y=UDU^*$ where $U=R_{12}(3h)R_{13}(h)$ and $R_{ij}(v)$ rotates by $2\arctan v$ in the indicated plane. This mixes only through the spectator to first order. Set $u=h^2$. In the monic characteristic polynomial of the first three product slots substitute $1+w u$ and divide by $u^2$. Its limit is $-3((w-12)^2+144)$ by [check.py](check.py). Thus the two roots near one have imaginary parts $\pm12h^2+O(h^4)$ by the simple roots of the rescaled equation. The last nonzero root stays real positive. Multiply both shapes by $\sqrt{2/3}$ to give compact norm. Then
$$
 K-F=(512/25)h^4+O(h^6).
$$
Indeed each near-one root before rescaling contributes $(12h^2)^2/2+O(h^6)$ to modulus minus real part. This example lies in $\mathcal D$. It verifies the order of the price error for this two-scale local argument, since one may take $h$ a sufficiently small fixed multiple of r. It gives no lower bound on the cost of arbitrary compression.

## 5. Deletion without a spectral cutoff

Take n distinct listed sites in $\mathcal D$ with positive weights p. Use $W=\operatorname{diag}\sqrt p$, $A=W K W$ or $W k W$. On every event of §2 let m be the number of sites incident and l their total probability. Let D project orthogonally onto vectors supported there annihilating, after multiplication by W, the mass, one arbitrary statistic, the price row against the current probability, and the 100 real coordinates of $\operatorname{Sym}^2 z$. For k divide the last 100 coordinates by $\sqrt{K(z,z)}$. The rank is at least $m-103$. As in [117 §2](../../partners/reduce/README.md) the F part is nonpositive on this space by the symmetric-square minus alternating-square identity. The remainder has zero diagonal and weighted Frobenius norm on the event at most $50 H r^4 l$ with $H=1$ for K and $H=8$ for k since $K(z,z)\ge.14$. Subtract the trace on the complement in the event, whose dimension is at most 103. Hence
$$
 \operatorname{tr}(DA)\le 50 H\sqrt{103}\,r^4 l .
$$
Choose $r=(10^{60}/n)^{1/14}$. Averaging $m-103-(n/2)l$ over common events gives $n\mu/2-103>0$. Some event thus has $m>103$ and $l/(m-103)<2/n$. By summing over columns of D use
$$
 \sum_i (D e_i)^\top A (D e_i)=\operatorname{tr}(DA),\qquad
 \sum_{i\text{ in event}} D_{ii}^2/p_i\ge(m-103)^2/l.
$$
Some column with positive diagonal has quadratic price at most $50H\sqrt{103}\,r^4(l/(m-103))^2 D_{ii}^2/p_i$. Move along $p-uW D e_i$ to the first zero weight, reached by $u\le\sqrt{p_i}/D_{ii}$. The linear term vanishes. All retained linear statistics are preserved and the price increases by at most
$$
 4\cdot50 H\sqrt{103}\ r^4/n^2 \le C_H n^{-16/7},\qquad
 C_1=4\cdot10^{20},\ C_8=4\cdot10^{21}.
$$
On a minimal strict defeat a deletion reaches nonnegative price, proving the saving bound. Sum this estimate down to N, using $\int_N^\infty x^{-16/7}dx=(7/9)N^{-9/7}$. On a compact support take finite approximations on the support and a convergent subsequence of the compressed laws. This proves §1 including the exact statistic. The event search on any finite input can equivalently try membership subsets and test the signed remainder and mass inequalities directly. Finitely many subsets suffice, with exponential exhaustive cost and ordinary polynomial linear algebra in the list size once a subset is given. The power bound concerns existence of a compressed list, without claiming computational efficiency.

## 6. How much of the common population has to answer the rows

Work on the positive branch of [223](../../exterior33/response/README.md). On the support of an offending global minimizer P of k with value $c\le0$, take an optimal n-site list X with weights q and positive value e, $n\ge2$, with no nonpositive sublist. Write $A=k(X,X)$ and $J_0$ for the all-ones matrix. Then $Aq=e\mathbf1$, A is positive definite and
$$
 G=A^{-1}-qq^\top/e,\qquad T=\sum_i G_{ii}/q_i.
$$
By compression on P we have $e-c\le C_8 n^{-9/7}$ in the stated range. Also $T$ is the trace of the pseudoinverse of $L=W(A-eJ_0)W$ with $W=\operatorname{diag}\sqrt q$. Indeed $W^{-1}G W^{-1}$ annihilates $\sqrt q$ and its product with L is the orthogonal projection onto $(\sqrt q)^\perp$.

Apply the §5 event projection D to this same list. Its trace estimate applies to L since the mass is among the tests. The range of D is perpendicular to the kernel of L. Put $l'=\sum_{i\text{ in event}} (L^+)_{ii}/T$. Both $l$ and $l'$ have mean $\mu$. Use the event with $m-103>(n/2)(l+l')/2$ obtained by the same averaging. Since the event sum of pseudoinverse diagonals is $l'T$, trace Cauchy on $L^{1/2}D$ and $(L^+)^{1/2}D$ gives
$$
 (m-103)^2\le \operatorname{tr}(DL)\operatorname{tr}(DL^+)\le50H\sqrt{103}\,r^4 l l' T,\qquad
 T\ge n^2/(4\cdot50 H\sqrt{103}\,r^4)\ge n^{16/7}/C_8 .
$$
The product of masses is bounded above by their squared arithmetic mean. No independence between leverage and mass is required.

Now let $B=\{y:k(q,y)<e\}$ on the supported domain. The one-site replacement inequality [223 §3](../../exterior33/response/README.md) bounds each positive deficit by $\sqrt{(1-e)/T}$ there. Integrate **against the common law** using $k(q,P)=c$ to obtain
$$
 \boxed{\quad P(B)\ge (e-c)\sqrt{T/(1-e)}.\quad}
$$
This final inequality also works for any proposed common partner law matching the rows on X at c and passing the same replacements, even without stationarity on all of its own support. It holds at all n with the displayed exact T. The large-n bound forces each positive deficit below $7\cdot10^{10} n^{-8/7}$. The lower bound on the total compensating mass can use the actual inverse trace at every size. Both restrict the set of possible extensions, without asserting its emptiness.

For the [twenty-site obstruction](../../exterior33/extend/README.md) at squared radius 3 let $h=-19/581$ be the common off-diagonal in k. At any $2\le n<20$ selected rows use uniform q, $e=h+(1-h)/n$ and $T=n(n-1)/(1-h)$. Each omitted point has deficit $e-h$ and $(e-h)^2T=1-e$. The stationarity witness with $c=0$ puts $19/600$ on each selected site and shares $1-19n/600$ equally among omitted ones. All replacements pass within this carrier. Thus the mass bound is met exactly, including $239/600$ at nineteen rows. This example is a feasible common response to the selected equations only. The full stationarity contradiction is proved in 227.

## Audit

Run [verify.sh](verify.sh) with the release environment. [check.py](check.py) checks the constants over exact rationals and verifies the symbolic quartic obstruction. [Break.lean](Break.lean) checks six algebraic implications. [Split.obl](Split.obl) uses the [actual native encoder](../../matrix30/graph/Encoder.obl) and the original 32-word dictionary to classify the six padded sign orders. The four mixed $2+2$ and two unmixed words are checked by [native.py](native.py) with ten individual reversals. Ordering spectral magnitudes and measuring the continuous basis are supplied operations. No execution law or physical acquisition is inferred. The block elimination, Haar averaging, support variation and compression arguments are written proofs.
