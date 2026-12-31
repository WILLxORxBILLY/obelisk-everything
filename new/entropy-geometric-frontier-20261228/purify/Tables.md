# What follows from counting

[Lean](lean/Lean.md) · [Geometric boundary](Drift.md) · [Finite replay](audit.py)

## 1. Strip the assumptions before computing

The [algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a45c65e2/algorithm-20261223/ALGORITHM.md) asks whether two attained cases can agree on what is kept and disagree on a permitted answer. Apply this twice. First ask which future comparison is meant by return. Then ask whether all its terms come from the same joint object. A compulsory total motion, a prior frequency, or a choice of monitored histories follows from neither test.

The binary model pays for a reply by [reversible turns](native/Native.md). A clean output port lets the system and reference return pointwise. A joint observer of the flag now sees more. The data at issue can also be represented as a table of signed amounts, using [43–45 in the language walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1928fbca/obl-20261223/obl/README.md#where-amounts-come-from). This second model asks a specific different question. We spell out the entire bridge.

For a batch of binary answers the net count is the sum of $(-1)^b$. This is forced by unit value for one match, addition and cancellation of opposing replies. Over **all ordered pairs**, including the diagonal, the net XOR sum of two batches is the product of their nets by distributivity. The self-comparison is a square. For a list of disjoint batches, add these squares after comparison. A joint probe $w$ on tables $G_i$ therefore has value $\sum_i\langle w,G_i\rangle^2$. Finite integer weights correspond to repeated additions of signed inputs. Normalizing by the whole and by $\|w\|^2$ gives a number between zero and one. This is the return test here when $w$ is the old table. No assertion about random sampling is needed. Counting only diagonal occurrences, pairing across batches, or summing before squaring changes the test.

Normalize the old nonzero table $F$ to length one. Absorb the total output normalization into $G_i$ so $\sum_i\|G_i\|^2=1$. Let $j(i)$ be the actual retained reply. Ignore zero terms. Its weight is the sum of squared lengths in the class. A single old table, these final batches, the sign means computed from the same batches, and the old-table probe on the **joint** input are the whole contract. A hidden classical label with a perfect copy in a second register does not implement that probe by testing agreement. In particular the XOR shadow experiment cannot violate an inequality about this squared form.

## 2. What sovereignty reconstructs

Write rows for system inputs and columns for reference inputs. Stack the final $G_i$ vertically in $G$. The equality of all reference probes is equivalent to
$$
                   G^T G= F^T F .
$$
Indeed the coordinate probes and every pair sum suffice by polarization. This is exactly the condition that the joint transition on this preparation can arise from a local norm-preserving linear map on the old column span. Define it by $Fr\mapsto Gr$. The displayed equation proves independence of the representing vector $r$ and preservation of all inner products. Conversely every such map gives the equation.

With enough extra blank output directions, extend by orthonormal completion. Projection to the output blocks gives matrices $K_i$ with $G_i=K_i F$ and $\sum_i K_i^T K_i=I$. For a full row rank old table the blocks are unique. On unused directions their values are additional choices. Over rational tables with a common scale, one can also pad and use successive rational reflections. Align corresponding independent columns in order by reflecting across the perpendicular bisector through zero of the current and required column. Their difference is orthogonal to the already matched columns and reflection uses only division by its squared length. Skip zero differences.

This proves the usual local instrument **representation** at this preparation from the reference comparisons alone. Group the $K_i$ by the retained outcome. No hypothesis about complete positivity was needed. A single device for several old preparations with matched output indices exists exactly if the same Gram identity holds on their horizontal concatenation, including all cross terms. Equalities on the individual diagonal blocks do not imply this. For two identical nonzero input columns, demanding images $e_1,e_2$ passes each length test and fails the cross test. Output coordinates, including signs relative to other preparations, are fixed in this example. If signs or an environment basis may be rechosen, test for *existence* of a compatible joint choice.

In finite real dimension the generic symmetric reference form on $n$ independent columns has $n(n+1)/2$ parameters. Fewer independent scalar linear tests leave a nonzero symmetric difference in their kernel. A small perturbation of a positive definite form in that direction preserves positivity. This lower bound counts the trace among the tests if it is separately supplied. Hence a single axial comparison can force the transverse **ceiling** even when it cannot certify the whole local realization. The existence of a matrix factorization does not authorize every required rotation or its execution by a particular word bank.

## 3. Free return and the exact equality remainder

For a bank of symmetric pairwise anticommuting involutions let $b$ be the old vector and $a_j$ the conditional vectors, with $E a=b$, $v=E\|a-b\|^2$. They lie in the unit ball by the square law, as in [ManyQuestions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1928fbca/obl-20261223/checks/ManyQuestions.lean). For each direction $n$ the two sign projections split amplitudes orthogonally. The squared overlap on one conditional pool is at most the squared affinity of these sign distributions, by Cauchy–Schwarz on the two slots and the Euclidean triangle inequality on the list. Put $u=\sqrt{1-\|b\|^2}$ and $w_j=\sqrt{1-\|a_j\|^2}$. Use $n$ along $w_j b-u a_j$. The parts of $(b,u)$ and $(a_j,w_j)$ transverse to this direction are then parallel with common orientation. Thus the squared affinity is exactly $(1+b\cdot a_j+u w_j)/2$. The [formal proof](lean/Return.lean) handles the zero direction and boundary cases. Averaging and applying the concavity of square root gives
$$
 f=\sum_i\langle F,G_i\rangle^2
 \le \frac{1+\|b\|^2+u\sqrt{1-\|b\|^2-v}}{2}.
$$
This needs no return of the reference at all. The bound is sharp even with such return. Take an old diagonal table with intensities $(1\pm\|b\|)/2$, child diagonal tables with intensities $(1\pm r)/2$ in both orders for $r=\sqrt{\|b\|^2+v}$, and nonnegative square roots. Choose probabilities $(1\pm\|b\|/r)/2$, with the identity at $r=0$. The two sign moments fix both averaged tables.

For a two-row table there is a direct equality law in the original signed products. Write $F=(r,s)$ in rows and $H_i=G_i/\|G_i\|=(h_i,k_i)$. Use weights $\|G_i\|^2$. Write $b=(\|r\|^2-\|s\|^2,2r\cdot s)$, with the analogous fine vectors $a_i'$ and their conditional means $a_j$. Define
$$
 L(F)=2r\wedge s,\qquad T_i=r\wedge h_i+s\wedge k_i.
$$
These are lists of signed two-column minors. The [meeting theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1928fbca/obl-20261223/checks/Meeting.lean) gives $\|L(F)\|^2=1-\|b\|^2$. Expand the minors using $(r\wedge s)\cdot(h\wedge k)=(r\cdot h)(s\cdot k)-(r\cdot k)(s\cdot h)$ to obtain
$$
 2\left(\langle F,H_i\rangle^2+\|T_i\|^2\right)
     =1+b\cdot a_i'+L(F)\cdot L(H_i).
$$
For $u>0$ and $l=\sqrt{1-\|b\|^2-v}>0$, expansion of a square and conditional variance now give the exact remainder
$$
 f_{\parallel}-f
 = E\|T_i\|^2
 +\frac{u}{4l}E\left[\|L(H_i)-(l/u)L(F)\|^2+
              \|a_i'-a_{j(i)}\|^2\right].
$$
Indeed $E\|L(H_i)\|^2=l^2-E\|a_i'-a_{j(i)}\|^2$. Thus equality requires zero relative skew, the same scaled oriented list of links, and no further change of means inside the recorded label. Each is necessary. If $l=0$, every finer link vanishes and the skew term alone is the gap. This includes $u=0$. With two columns the link is exactly the reading of the two quarter turns $J\otimes J$. Its sign matters.

## 4. Return on the actual December packet

With $X=(-1)^F$ the four-slide sign, $P$ conditional projection on the 294 names and $T$ multiplication by $X$, the [original defect](../history/README.md) is $D=PT(I-P)TP=L^*L$ with $L=(I-P)TP$. This $L$ acts on occurrence functions, separately from the list of minors above. Revealing a receipt $J$ changes the mean defect by $E(E[X\mid R,J]-E[X\mid R])^2$. On the supplied counts it moves the original folded area from $4\pi/147$ to $51\pi/7168$ at the $55/64$ site. The entire pointwise system and reference can still be restored.

There is a precise link if the reference remembers every phase. On an active name prepare the equal diagonal amplitude table on all 512 phases. Keeping phase and writing the site produces the two diagonal sublists. Each contains 256 equal entries. The joint return is $2(256/512)^2=1/2$, for every balanced site in the installed series, including the one independent of the four-slide sign. The mean innovation for that sign ranges from zero to one. Conversely on a sign-only reference with uniform auxiliary phases the optimal permutation overlap is $1-|m|/2$ and the free ceiling is $(1+\sqrt{1-m^2})/2$. Here $|m|$ is the posterior magnitude. The [nineteen pairings](native/Native.md) show why the chronological phase does not specify the sign-only preparation.

A larger reference can detect changes to distinctions that the signed defect ignores. The defect alone supplies an upper bound under the joint probe contract. It cannot identify the achieved return. Per-name results combine with the inactive flat contribution using the declared mass $4/147$ on the eight active names. A single coherent return test spanning different names would require relative amplitudes between names as well.
