# What a centre can remember

## Two different questions before entropy

Fix an ordered finite set $X$, record $R$, sign $\sigma$ and named partial deterministic continuations. A failed continuation is visible. Include any state-changing refusal as a genuine transition with its status. A future row $F(x)$ gives, for every word including the empty one, the record or failure. For observable edge outputs include those too, e.g. as prefix labels. Equality of rows refines $R$, and derivatives under prepending a common letter are well defined. Induction on the word forces every reusable refinement to separate unequal rows. For a cyclic advance the same result holds with both directions, since the inverse is already a power.

**Repair theorem.** Fix an integer charge $w_x$, with no sign or normalization constraint. An extra alphabet of size $k$ can make the old record reusable while keeping zero net charge over every attained refined cell exactly if
$$
 k\ge K=\max_y |\{F(x):R(x)=y\}|,\qquad
 \sum_{F(x)=f}w_x=0\quad\text{for every attained } f .
$$
Count the required distinct symbols locally. Each future row is a union of final cells, so summing their charges proves necessity. Number the attained rows locally over each old value for sufficiency. This uses $|F|-|R|$ additional independent indicator directions over the rationals, since disjoint nonempty indicators are independent. The alphabet measures a joint code, with old and supplement both available to the update. Separate autonomous updates, or an actual apparatus to acquire that code, require further tests. See the [kernel-checked statement](lean/Lean.md).

The case question asks whether the sign is fixed. One opposite pair in a cell obstructs every decoder. In contrast, to read a rational linear total $t n$ from a list of totals $M n$ for **every** nonnegative integer inventory $n$, the exact test is $t$ in the rational row span of $M$. Indeed, otherwise clear denominators on a null vector detected by $t$, and split into its two positive inventories, adding the same positive stock to both if necessary. For a partition matrix this specializes to the case test. General panels can hide trades without hiding a single pair. No inner product or probability enters this argument.

For each suffix and output take the indicator of that event, including failure. Let $V_j$ be the rational span of products of at most $j$ such indicators on **one case**, including the unit for total stock. Then $V_\infty$ is precisely the span of future-row indicators. Intersections separate each row from finitely many rivals. Equality at consecutive orders is permanent by multiplication. Thus the second condition in the theorem says exactly that the charge vanishes when tested against this algebra. Individual tests suffice iff $V_1=V_\infty$ for arbitrary charges. The number of missing scalar totals for full recovery is the rank difference. The product tests require access to the same occurrence. Totalling two separate lists and then multiplying includes cross terms.

## A sharp two-reading result for every dyadic tape

Let $X$ be one cycle of length $2^n$ with advance. Let $p$ be the least period of any finite reading along it. Equal future rows are precisely equal residues modulo $p$, since the shifts preserving a word form a subgroup. Collapse to those $p$ positions for calculating ranks. Use all translates of each cell indicator, with mass known. For each divisor $d=2,4,\ldots,p$, flag it if some indicator has unequal sums on two residues $j,j+d/2$ modulo $d$. Then
$$
 \dim V_1=1+\sum_{\text{flagged }d}d/2,\qquad V_2=V_\infty .
$$
For $p=1$ this is immediate. Otherwise encode the vectors as polynomials modulo $z^p-1$. Translates span an ideal. Its components under the Chinese remainder decomposition are the constant block and the fields modulo $z^{d/2}+1$ (substitute $z+1$ and use Eisenstein at 2). The remainders are exactly the differences in the test. Any nonzero remainder generates its whole block. At $p$ some indicator differs under half advance by minimality of period. The top block therefore contains every $e_i-e_{i+p/2}$, since those vectors vanish on the other blocks and span dimension $p/2$. Their pointwise squares give every $e_i+e_{i+p/2}$. Addition and division by two now recover each point. These squares expand into same-case pairs of available indicators. For a longer original tape the recovered quantities are fibre totals. This proves the result for nonlinear and multivalued readings too.

**One comparison type suffices for an antipodal bit.** Suppose signs $A_{i+q}=-A_i$ with $q=p/2$. The bit plus mass has rank $q+1$. For $q>1$ take any odd delay $s$ and record $B_i=A_i A_{i+s}$ by `other` on the underlying bits. It repeats after $q$. The product of $q$ consecutive $B$ values is $(-1)^s$, by cancelling the overlapping $A$ terms, or by telescoping unit delays. The negative indicator has odd stock in a period. Equal paired residue counts at any nontrivial divisor would force even stock. All lower blocks appear. Modulo constants the $q$ rotations have rank $q-1$ and their sole relation is the sum. **Any $q-1$** of these totals repair the population record, and no fewer scalar linear totals can do so. For $q=1$ nothing is missing. This does not price contact with a second phase.

On the [actual tape](law.log), mask 9 and its delay two, mask 36, are antipodal. Each has first rank 257 including mass. The adjacent comparison has sum $-388$ and supplies the missing 255 directions. Delay two also works here by the residue test on mask 45, whose sum is 320. Delay 256 would be constant. Masks 9 and 35 separately give a fair current four-slide question under one lap and the same 512 future rows. Their first ranks are 257 and 512. Hence even the full future partition and the present conditional maximum together do not price pooled reconstruction.

## A literal four-direction test of the 05:47 centre

The [packet](../marked/packet.csv) supplies the phase order. At an active name put $x_i$ equal to the six parity bits of the archived raw ranks at lags $(0,4,2,8,6,10)$, low bit first. Write $\chi_t(i)=(-1)^{\operatorname{popcount}(t\mathbin{\&}x_i)}$. Use
$$
 \sigma=\chi_{51},\quad A=\chi_9,\quad B=\chi_{36},\quad
 AB=\chi_{45},\quad \sigma A=\chi_{58},\quad \sigma B=\chi_{23}.
$$
The original rank sign is $\chi_1$. These are distinct questions. All products here are binary otherness in sign notation. The relation $\sigma A$ with $A$ determines $\sigma$. The relation alone has the collision $(0,5)$. This is a two-input identity even if neither marginal gives a decoder.

Now **choose** to plot the existing pair $(A,B)$ at $((A+B)/2,(A-B)/2)$. This is a four-direction realization of the historical cancellation test. It is an additional representation. Total stock and two coordinates give rank three and nullity 509 over the 512 labels. At every translated chart the centre is zero exactly when $n_i=n_{i+256}$ for all $i$, since the translates of $A$ span the anti-half block and $B$ is a translate. Even the whole set of these centres plus stock has nullity 255.

Use the actual direction shares $13/32,13/32,3/32,3/32$ in opposite pairs and zero sign total on each axis, all true of the archived lap. Impose the above translated cancellations. The four sign means now have form $a,-a,b,-b$ with $A=+1$ first on each axis. **The entire square** $[-1,1]^2$ is possible with divisible mass, its rational points with integer repetitions after scaling. Indeed, use the four pairs beginning at $0,21,1,16$ and ending 256 later. Give each member respectively
$$
 104(1-a),\quad104(1+a),\quad24(1-b),\quad24(1+b)
$$
credits. They have the required directions and signs by [direct substitution](native/Trade.obl) and [full tape verification](law.py). Strict positivity on all phases is possible throughout the interior by mixing in a sufficiently small full lap and rescaling the desired means. With integer counts totalling 512, necessity and sufficiency are $a=i/104,b=j/24$ by integrality of each directional split and the same construction.

**Smallest full-support separation.** Start with two of every label. Move one copy each from $0,256$ to $21,277$. Every translated centre, all current directional counts and both axis sign totals persist. So do support, force verdicts, available functions and future partition. Yet $(a,b)$ moves from zero to $(1/208,0)$ and conditional residual drops from 1 to $53247/53248$. Any nonzero mass-preserving invisible move needs two changed half-pairs, hence at least four labels. The [native trade](native/receipts/Trade.obl0.json) also tests binary cancellation. Its passing parity judgment alone would not prove integer cancellation.

For this constrained family **two** more rational scalar linear totals are necessary and sufficient to certify cancellation inside all directional cells. The normalized readings of masks 58 and 23 are $(13a+3b)/16$ and $(13a-3b)/16$. Conversely a single rational linear total restricted to the displayed affine two-parameter inventories has a rational null direction, usable about the centre even after adding full support. This lower bound quantifies over all inventory scales. A bounded table, irrational digit packing or a nonlinear zero-test is a different cost model.

## Restoring the exact entropy ledger

The recovered 05:27 text uses the two forms $-uv,v^2-u^2$ and a shared-port determinant. With its convention the derivative determinant is $-2(u^2+v^2)$. Reading this projective unit as the trace-one $I/2$ imports that state chart. Under the trace pairing it annihilates **differences** by normalization, while its pairing with each normalized state is $1/2$. The unique trace-one annihilator follows if the differences span the traceless directions in the selected chart. Missing directions can leave multiple annihilators. The 05:47 normalized rim centre requires weighted directional cancellation. Opposite directions present in support do not fix their coefficients. See [provenance](Replay.md).

Only now supply positive credits on the attained support. Normalize them to an accounting law, with no inference about experienced frequency. For a sign cell of stock $n$ and discrepancy $c$, let $m=c/n$. Put $g(t)=h_2((1+t)/2)$ and $f(x)=g(\sqrt x)$. Define
$$
 d=|E\sigma|,\quad U=E(1-m^2),\quad V=\operatorname{Var}(m),\quad
 r^2=d^2+U=1-V .
$$
Thus the repair theorem applied to $w_x=n_x\sigma_x$ characterizes the joint attainability of reuse and $U=C=1$, where $C=E g(m)$. A mixed fibre permits **some** balanced positive integer assignment by cross-multiplying its two sign populations. No nonempty cell is balanced for every positive inventory, since one more copy changes the discrepancy. A declared involution preserving the record and reversing sign suffices if its mates are credited equally. On finite occurrence tokens it exists exactly at balance by matching. Admission of that exchange is a separate constraint, tested on actual routes in [the signed experiment](hinge/Hinge.md).

In the supplied weighted function representation, let $T$ multiply by the sign, $P$ average on the record and $L=(I-P)TP$. On the range of $P$,
$$
 D=PT(I-P)TP=L^*L=I-(PTP)^2 .
$$
Each normalized fibre indicator $e$ gives $PTPe=me$ and $De=(1-m^2)e$. The residual has squared length $1-m^2$, rank one per mixed cell. For $|m|<1$, in the basis of $e$ and its normalized residual the matrix of $T$ has rows $(m,\sqrt{1-m^2}),(\sqrt{1-m^2},-m)$. Thus $(2P-I)T$ rotates through a right angle exactly at $m=0$. $T$ itself is an involution. The expectation of $D$ on the constant unit vector is $U$. Neither its rank nor its unweighted trace equals that reading in general. Refining the record costs exactly $E(m'-m)^2$ in $U$ by expanding squares. A fair opposite-pair test of a collision always has one bit, independent of this panel.

The cone feet are $(d,1-d),(r,1-r)$ and the right-angle corner is $(r,1-d)$. The annulus folds to radius $\sqrt U$ by $s\,ds=r\,dr$ at fixed depth, hence area $\pi U$. At $r=1$ the unit sphere and cylinder bands each have element $|dd|\,d\theta$. None of these area identities assigns tokens. Axial entropy is $g(d)$, spectral entropy of the historical two-level reading is $S=g(r)$, joint entropy is $H(R)+C$. The normalized four-direction centre can have one bit of state entropy while the historical $S$ is zero.

The [original inequalities](../gate/Geometry.md) follow by integrating the binary logarithmic derivative,
$$
 f(x)=1-\frac1{\ln2}\sum_{j\ge1}\frac{x^j}{2j(2j-1)},\qquad
 U\le C\le f(1-U),\qquad S+C\le 2f((1+d^2)/2).
$$
Strict concavity gives lower chord equality precisely for pure or fair cells. Upper sum equality requires constant $|m|$ and $r^2=(1+d^2)/2$. The absolute circle has $d=0,r^2=1/2,|m|=1/\sqrt2$. In the finite rational panel no refinement attains this sum bound at zero depth, by irrationality. For the exact cyclic test with general masses see [the residue theorem](Pulse.md). The conditional maximum needs only vanishing charges and the exact alphabet bound proved above.

In the directional square,
$$
 r^2=U=1-(13a^2+3b^2)/16,\qquad C=(13g(a)+3g(b))/16 .
$$
Even the radius $1/2$ in squared units is impossible here with rational means. Clearing denominators gives $13A^2+3B^2=8D^2$. Modulo three this forces $A,D$ divisible by three, then $B$ too, contradicting primitivity. The best 512-credit joint score has $(|i|,|j|)=(74,17)$, $U=19751/39936$, score $1.2017351575722\ldots$ bits. Closest squared radius instead gives $(77,13)$ at distance $1/2496$. This is a competing occurrence experiment allowing repetitions. A single chronological lap of the unedited tape gives $(0,0)$.

Finally keep each name and credit it 512 times, including each inactive flat. There are 269 positive flats, 17 negative flats and eight active names of zero net bias. Write $\bar U$ for the active average. Then
$$
 d=6/7,\qquad U_{\rm all}=4\bar U/147,\qquad
 r^2=36/49+4\bar U/147 .
$$
At $k=4/\sqrt3$ the crossing $4k^2(r^2-d^2)=r^4$ has residual $3r^4-64U_{\rm all}$ strictly decreasing on this segment as $6r^2-64<0$. Its unique zero is $r^2=16/21$, exactly when every active fibre is fair. Consequently **the repair theorem is a necessary and sufficient crossing test** under this calibration. A single credit on each of the 4,382 rows would already change the depth to $252/4382$. The signs and the operation tables furnish no flat multiplier.
