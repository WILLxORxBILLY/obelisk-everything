# Certification, the sharp probability and the exact two-channel obstruction

[Overview](README.md) · [Native current-shot tests](Contact.md) · [Catalogue](data/excess.json) · [Exact optimizer](excess.py)

## 1. Three decision problems

Assume one symmetric binary trilinear $C$ on the public orthonormal chart, with diagonal calibration and unit $u=\mathbf1$. Thus $M_xy=x*y$, $x*x=x$ and $M_u=I$. Define $K_x=M_x^2+M_x$. Our [previous Lean proof](source/Reuse.lean) identifies the frame precisely when all $K_x$ vanish.

* Learning a promised frame has a quadratic scalar price. [Split](Split.md) and [Noise](Noise.md) use that promise.
* The [certification-gap proof](source/packet/Certification-gap.md) allows all such calibrated tensors. Subtracting reference AND gives the affine defect space of dimension $d=\binom{r-1}3$ on the quotient by $u$. Fix the coins on the common probability-one set and the path of a valid input. The affine equations asked on this path leave dimension at least $d-q$ even when later triples depend on earlier replies. Every member induces the identical path. Exact identification with refusal requires dimension zero, hence exactly $d$ worst-case queries by reading quotient coordinates. Validity alone needs at least $d-\lfloor\log_2 M_r\rfloor$ on acceptance. With no calibrations a completely unrestricted ordered trilinear table has $r^3$ coordinates.
* A structural channel bound is different evidence. [OBL 17.6](source/obl/STRUCTURE.md) proves quadratic exact identification with refusal at fixed excess even for untied linear factors via a rank bound and recursive mixed rectangles. Here we obtain the exact obstruction for two **tied odd** extra channels, all-rank panel criteria and the finite optimum for actual positive port menus. These need a physical or architectural bound on the whole population.

All comparisons here require common answers across the calls they combine. Two changing, valid products can fail reuse when composed. [Contact](Contact.md) also shows how changing products can pass an entire acquisition history.

## 2. Reconciling the rejection rates

[Our basis-conditioned result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6f95c3d986176a3e70dc7fa84e260a01eb521373/new/reuse-rigidity/Theory.md) used $K_{e_i}=0$ to remove overlap terms in a four-axis slice. The [OBL proof](source/obl/SHARP.md) removes that hypothesis. Its **unconditional** bound is over the stable calibrated class above. It still uses the unit, diagonal, trilinearity, symmetry and separated metric. It improves the packet's $3/16$ guarantee. Its probability experiment differs from a single random scalar.

Here is the audit. $K_x$ is self-adjoint alternating since $g(M_xy,M_xy)=g(u,M_xy)=g(x,y)$. Polarizing gives $T_x(y)=[M_x,M_y]$, with $T_x(y)x=K_xy$ and $K_xx=0$. The common commuting centre $H$ consists of good selectors. Their operators multiply under the product, so $H$ is a Boolean algebra and $K$ descends to its cosets. Central atoms yield orthogonal nondegenerate ideals with a single central unit line each. The unit represents the norm in each ideal, giving nonalternating metrics. Through dimension four all calibrated forms are frames (in four, the sole nonzero quotient defect is the complementary-four change). An invalid ideal thus has dimension at least five and $N=|V/H|\ge16$.

If $m$ cosets are good, count ordered good pairs by sum. At zero there are $m$. A nonzero good sum gives at most $N/4$ since a nonzero cross term between its two eigenspaces forces a two-dimensional image of $T_x$. Explicitly, choose $a,b$ on one side and $c$ on the other with $C(a,b,c)=1$. The repeated terms with $c$ vanish by calibration and orthogonality. Evaluating $T_x(a),T_x(b)$ on $(a,c),(b,c)$ gives the exchange matrix. A bad sum admitting a pair has $K_x\ne0$ in the image of $T_x$. Evaluation at $x$ kills this element but maps that image onto the image of $K_x$ of rank at least two. Such a sum therefore has at most $N/8$ pairs. Consequently
$$m^2\le m+(m-1)N/4+(N-m)N/8,\qquad m/N\le7/16.$$
The last step follows by expanding $(16m-7N)(16m+5N-16)+3N(N-16)\le0$. [OBL's Lean file](source/obl/Audit.lean) was recompiled, including its stated reduced hypotheses. The central decomposition and equality classification also require the written steps.

| Uniform independent inputs | Sharp rejection on an invalid calibrated product |
|---|---:|
| Whole selector, $K_x\ne0$ | $9/16$ |
| Product difference, $K_xy\ne0$ | $27/64$ |
| One **residual** bit, $g(z,K_xy)=1$ | $27/128$ |

Indeed a bad alternating matrix has rank at least two and a fresh linear reader sees a nonzero vector half the time. The five-dimensional equality case in OBL and ordinary lines attain all three. It has no five-axis all-good basis since the rank-five basis census has no false survivors. In six dimensions the same obstruction can admit a good basis. Our old equality slice describes those coordinates. OBL identifies the underlying ideal. On six axes 320 of the 992 invalid tensors attain the minimum, including the 20 basis survivors. The one-bit native residual below is a different menu. When only raw $C$ is available, the short OBL vector test uses at most $2r-7$ scalar calls on $u,x,y$ independent, omitting guaranteed agreements. A residual measured after native reuse instead needs both products and a reader. A random trial is never a certificate of global completion.

## 3. Classification for two excess channels

Assume one list $W$ of $m$ nonzero odd columns and $WW^t=I_r$. Its actual tied operation is $M_x=W\operatorname{diag}(W^t x)W^t$. [Origin 47](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1b55ff4aff1cacda7c334b8e086d3852c6af5b1e/new/relational-origin/REPORT-47.md) prices a single complementary pair of maps at $r+\operatorname{rank}K_x$ exclusive rank-one contributions. Indeed their images sum to the space and intersect in $\operatorname{im}K_x$. That result allows the terms to depend on the split. We classify the **common list** with $m\le r+2$.

The kernel of $W$ is nondegenerate, and alternating since $W^tu$ is all ones. Thus the only excesses here are zero and two. At zero the product is a frame. At two choose any hyperbolic pair $k,l$ spanning the kernel. Label positions by the two membership bits of $k,l$. Let $A,B,C$ be the three nonzero classes and $Z$ the zero class. Each nonzero class is odd in size because $k,l$ are even and meet in odd cardinality. The order of $A,B,C$ is immaterial. The image of $W^t$ consists exactly of words $v$ whose three block parities agree, with $Z$ free.

**Exact law.** A selector fails precisely when $v=W^tx$ is nonconstant on **at least two** of the three blocks. Every failure has rank two. In fact for $D=\operatorname{diag}(v)$,
$$K_x=WD(kl^t+lk^t)DW^t.$$
It vanishes iff the two vectors $WDk,WDl$ are dependent, equivalently $Dh\in\ker W$ for some nonzero kernel word $h$. Its support is the union of two of the three blocks. The only kernel words supported there are zero and $h$, so the two blocks must be constant with the same value. Their odd sizes and equal parity make the latter agreement automatic. This proves both directions.

Conditional on common parity, each block independently has nonconstant probability $p_i=1-2^{1-|i|}$. Therefore the vector rejection probability is exactly
$$\tfrac34 (p_Ap_B+p_Ap_C+p_Bp_C-2p_Ap_Bp_C).$$
The product is invalid iff two blocks have size at least three. The minimum is attained exactly at sizes $1,3,3$ up to order, with arbitrary zero-labelled positions. This gives an independent route to $27/64$ inside this class. The active core occupies seven lanes, of data dimension five. A separated alternating physical bank needs even rank, so six is the first relevant rank here.

**Exact selector criterion, any rank.** Inside the lane space, take the even subspaces supported on each block. They are nondegenerate alternating and mutually orthogonal, and $W$ is isometric on them. Nonconstancy on a block means a nonzero pairing with its even subspace. Therefore a panel detects all false products of excess at most two iff for every two orthogonal nondegenerate alternating planes in the public chart some selector pairs nontrivially with both. For sufficiency choose one plane from each of two large blocks. For necessity take $1,3,3$ blocks plus ordinary positions. Quotienting by the kernel means using its orthogonal complement, with the two even planes of the triples and the norm-one line of the common all-ones word on the seven positions. Map the planes onto the desired planes. The remaining orthogonal complement in the target contains the nonzero characteristic vector and is nondegenerate nonalternating, so orthonormalize it. This is an isometry of the lane complement to the chart. Extend it by zero on the kernel to construct $W$. Every column is odd since the lane characteristic vector is preserved. Thus every missed plane pair has a genuine tied realization. This construction makes no positive-bank claim.

**After basis success** the even subspaces of different blocks have disjoint coordinate supports. Otherwise a shared coordinate would expose both. Each nonzero one needs at least three coordinates since its vectors are even and it contains a plane. A pair sum fails exactly when its two vertices hit different nonzero supports. Consequently in this class the exact all-rank minimum additional reference-pair cost is
$$\binom r2-\operatorname{ex}(r,K_{3,3}).$$
Indeed the failure graph contains that biclique, and every such biclique occurs alone by choosing the even planes of its two triples. Adaptive all-pass histories give the same lower bound. More generally the plane criterion now restricts to disjoint supports. The previous unrestricted census established the biclique criterion only through nine. This extension uses the bounded list essentially.

## 4. Exact positive costs, without pretesting the basis

Use the 5-edge rank-six bank $B$ with rows $(36,20,11,4,2,1)$. Its 36 positive profiles contain 20 of odd weight. [excess.py](excess.py) meets two 10-bit subset lists on the matrix identity $WW^t=I$, retaining 32 different calibrated products. Duplicated slots cancel modulo two, so this covers every odd tied list below each cost cap. All 32 reduced lists regenerate the bank. The first ten are the two true frames and eight eight-lane lists, all eight with block sizes $1,3,3$. Only codes 656 and 800 also pass the basis.

A direct bit has physical positive launches and reader $a,b,c$, evaluating $C(Ba,Bb,Bc)$. A residual bit evaluates $g(Bc,K_{Ba}Bb)$ with a computed intermediate relaunch. All prices below are worst-case counts of the specified answers. **No basis-test results are supplied.**

| Excess cap | Products | Validity, raw | Identify frame or refuse, raw | Identify exact tensor, raw | Residual bit tests for validity | Vector / whole-selector verdicts for validity |
|---:|---:|---:|---:|---:|---:|---:|
| 0 or 1 | 2 | 0 | 1 | 1 | 0 | 0 |
| 2 or 3 | 10 | **1** | 2 | 4 | 1 | 1 |
| 4 or 5 | 22 | 3 | 4 | 5 | 2 | 2 |
| 6 or 7 | 30 | 3 | 4 | 5 | 3 | 2 |
| 8 or more | 32 | 4 | 5 | 5 | 3 | 2 |

Every raw question gives one of 26 bipartitions including the constant one. For each objective, the decision-tree recurrence on remaining set $S$ stops exactly at a monochromatic set and otherwise minimizes one plus the larger child depth over all proper splits. [Data](data/excess.json) gives witnesses with the smaller integer answer mask used as canonical polarity. Validity also has fixed panels at the same prices. For residual tests the true answers are all zero. The exact problem is to cover the false inputs by nonzero masks, so even adaptive policies need that many queries along the valid path. The implementation exhausts all $36^3$ direct and residual triples, including all $36^2$ vector and 36 whole-selector verdicts by grouping. Vector and operator verdicts release only whether some difference exists. They cost more than a scalar to produce.

In particular **one ordinary positive bit $(1,2,52)$** vanishes on both true frames and equals one on all eight failures under excess two. The one residual $(57,12,18)$ has the same split. Zero cannot work because both classes occur. This strengthens a basis-conditioned one-bit statement for this menu. With up to $T$ arbitrary answer flips, validity in this binary case costs **exactly $2T+1$** direct reads. Repetition suffices. For any two opposite instances an online common history of length $2T$ can alternate which side pays at disagreements. At no prefix does either exceed budget. No guarantee concerns changing the source between reads.

[Active.obl](native/Active.obl) executes every winning fixed direct and scalar residual panel for each list. The larger menus are exhausted arithmetically. Physical contact costs, including the price of omissions on these redundant lists, are in [Contact](Contact.md).
