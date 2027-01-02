# 182 · Exactly which demicube lifts explode under charged production?

[Ten-word bank 164](../../resolve26/charged/README.md) · [Crossing 175](../balanced/README.md) · [Information 176](../redraw/README.md) · [Original protocol §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/algorithm-20261223/ALGORITHM.md#41-the-protocol) · [Native productions](Lifts.obl) · [Minimum repair](Repair.obl) · [Reader](check.py) · [Lean](Difference.lean)

## 1. An exact preparation law invisible to every geometric test

Fix a ten-word bank and one parity of its sensitive readers. Choose one charged representative for each of the sixteen sign rows. On a hit allow the **actual** native production $x,y\mapsto x+y$ when $B(x,y)=1$, retaining the parents. Let closure mean everything obtainable by finitely many such productions from the representatives, with no new ports. No extra start grades enter a closure. The full parent bank is used to name and authenticate the profiles.

**Theorem.** The following table is exact for either parity. Every row of the table gives exactly the same D law on uniform sampling of the sixteen representatives with the supplied Clifford calibration and squared radius $5/2$. All geometric joint statistics from independent draws therefore agree, including the normalized crossing price $.94$.

| Charged closure | Choices out of 65,536 | Minimum initial grades for that closure | Further hits to materialize all |
|---:|---:|---:|---:|
| 28 | 20 | 7 | 21 |
| 31 | 32 | 7 | 24 |
| 36 | 12 | 6 | 30 |
| 63 | 65,472 | 7 | 56 |

Initial grades in this column may be selected anywhere in the intended closure, with profiles and comparison inherited from the parent. Starting with all sixteen given costs instead exactly the closure size minus sixteen successful hits. Selecting both copies on **even one** row forces 63 if all rows are present. This also covers a randomized full-row population with even one positive two-copy split, when the question concerns closure of its support. No finite number of random selections is guaranteed to expose the whole support.

Thus a law saturating the sharp geometric theorem on 222 rays can coexist with different minimum charged preparations. The smaller production supports are governed by a **six-dimensional binary code**. One flipped copy in any of them forces 63. Exactly ten paid binary linear readings of the sixteen hidden choices decide whether the smaller closure survives. All sixteen are needed with individual copy readings alone.

## 2. Derivation from otherness and charge

Use the representatives $X=(1,2,10,17,112)$, common singular difference $d=6$ and sum $s=104$ from 164. Let $U=\langle X,d\rangle$ of rank six with radical $\langle d,s\rangle$. A sensitive a has $B(a,d)=1$ and parity $p=B(a,s)$. Put $w=s+(1+p)d$. Then $q(w)=1$ and $B(a,w)=1$. The full affine space of profiles with these two readings is $a+U$ since $U=\langle d,s\rangle^\perp$. Choose a four-dimensional complement E of the radical in U orthogonal to a, adjusting by d if necessary. Write $\omega=B|_E$ and $Q=q|_E$. The form $\omega$ is nondegenerate.

Every charged lift is now
$$
 x(t,b)=a+t+Q(t)d+bw,\qquad t\in E,\quad b\in\mathbf F_2.
$$
Indeed the d coefficient is forced by charge, since the charge and pairing contributions of w cancel. The signs distinguish t precisely because their kernel within U is the radical. The two copies differ by w and compare to one. Furthermore
$$
 B(x(t,b),x(u,c))=Q(t+u)+b+c .
$$
Thus a section is a Boolean function f on E specifying b. In the **abstract result** below E may have any positive even dimension n with the same form and extension. Only $n=4$ is identified with these native grades.

The charged nonsensitive profiles of U are
$$
 y(h,k)=h+kd+(1+Q(h))w .
$$
Of these, $y(0,1)=d+w$ is radical in $\langle U,a\rangle$ and cannot arise from a hit, whose output compares to both parents. The other $2(2^n-1)+1$ are all reached when every sensitive copy is available. For $h\ne0$ choose t with $Q(h)+\omega(t,h)=k$ and take the two copy bits at $t,t+h$ to sum to $1+Q(h)$. For $h=0$ hit two copies to get w. Conversely a single double copy gives w which flips every sensitive grade. Hence saturation has size $2^{n+2}-1$.

### The return that forces a second copy

Let $\Delta_h f(t)=f(t)+f(t+h)$. A hit at $t,t+h$ occurs just when this equals $1+Q(h)$. The resulting $y(h,Q(h)+\omega(t,h))$ hits any $x(u,f(u))$ with $\omega(u,h)=\omega(t,h)$ and proposes a lift at $u+h$ with bit $f(u)+1+Q(h)$. Unless saturation occurs, the derivative must therefore be **constant on each of the two hyperplanes** for every nonzero h. A half with no hit already has constant derivative $Q(h)$.

Consequently the normalized derivative $\Delta_h f(t)+\Delta_h f(0)$ is either zero or $\omega(t,h)$. It is symmetric in t,h and linear in t, hence bilinear. Its choice must be the same on all nonzero h. For independent h and k the forms $\omega(\cdot,h)$ and $\omega(\cdot,k)$ are independent, so additivity at $h+k$ forces their two choices to coincide. We get precisely
$$
 f(t)=\ell(t)+c\quad\text{or}\quad f(t)=Q(t)+\ell(t)+c
$$
for a linear form $\ell$ and a bit c. Every other section forces a collision in **two production steps** and then saturates.

### Converse, sizes and multiplicities

For affine f both k values occur exactly on shifts with $Q(h)+\ell(h)=1$. For $Q+$affine f just one occurs per nonzero h, namely $k=1+\ell(h)$. Each of these listed products returns only to the original section, as the derivative calculation shows. Two nonsensitive products hit just when $\omega(h,j)=1$. Adding their formulas gives another listed product at $h+j$ in both cases. This proves closure without assuming a scheduler.

The second case has $2^{n+1}-1$ profiles. In the first case the size is $2^n+2\,\mathrm{wt}(Q+\ell)$ where wt counts ones. The character sum of $Q+\ell$ has square $2^n$ by translating one argument in the square and cancelling all nonzero shifts by nondegeneracy. In four dimensions the weights therefore equal six or ten. Summing over all sixteen linear forms gives $15\cdot8=120$, hence ten forms of weight six and six of weight ten. Doubling for c gives the table. This is the classical quadratic Walsh calculation. The production dichotomy and cost are the additional conclusions.

## 3. Minimal preparations and one-step instability

The span of a section has rank equal to the dimension of the function span of $1,t_1,\ldots,t_4,Q,f$, by reading its coordinates. This gives six in the two special cases, seven otherwise. For size 28 the generated span is a nondegenerate binary six-space (the radical directions remaining in U within the span are just d, paired with a sensitive grade). Its 28 charges are all the charges of that span. As in 164 these are the edges of $K_8$, with hit addition closing triangles. To reach the entire graph requires a connected starting graph, hence seven edges. In size 31 the comparison among the sixteen is $\omega(t,u)+\ell(t+u)$, with exactly one isolated member $t_0$ where $\ell=\omega(t_0,\cdot)$. It stays isolated from the entire closure and cannot be produced. The other fifteen still span rank six because no nonzero polynomial function of degree at most two on four bits can be supported at a singleton (its unique multilinear indicator has degree four). Thus seven are required. The ranks already suffice for the lower bounds at 36 and 63.

For upper bounds, [Lifts.obl](Lifts.obl) produces one of each using the seed lists in [check.py](check.py), validating every intermediate native profile. The examples transfer. For 28 and 36 the nonsingular six-spaces have the respective plus and minus types determined by their charge counts, and the closed sets consist of all their charged points. This uses the classical two-type classification of binary nonsingular quadratic spaces. For 31 translating the isolated member to zero identifies all sixteen by the alternating comparison above, and a linear identification also follows since their coordinate function span is exactly the affine functions plus Q in this parametrization. Symplectic coordinate changes modify Q only by a linear form. For 63 the displayed coordinates of §2 identify the saturated sets for either parity, using a change of refinement by a linear form if needed.

For clarity, an isometry in this last case fixes the named d, w and a in the abstract models and sends $t\mapsto t+(Q(t)+Q'(t))(d+w)$ after identifying the alternating spaces. The correction is by the charged radical, so it adjusts q and preserves B, including comparison with a. Thus it preserves the full closed set.

The ten-word pair bank itself closes to 30 ($y(h,k)$ for $h\ne0$). Indeed it contains the five basis classes and their pair sums, with both d offsets. Add any one sensitive reader. Each shift has both products so at least one hits, supplying all sixteen labels. No exceptional section can retain all 30 nonsensitive grades, by the two converse lists or by a return with one of the missing products. Thus the result is exactly 63. Adding one reader from the other parity gives the other 63 too, and closure is the full 120. The two 63 sets have just the 30 in common, and [direct products](check.py) verify growth from one fixed representative of each. This proves the same for any two opposite choices.

## 4. Actual minimum repair

The case set in §4.1 is now the 65,536 lifts. The supplied sign table does not distinguish them. The target is whether the charged closure stays below 63. The successful choices form the code $\mathrm{RM}(1,4)+\langle Q\rangle$ in the coordinates above. Changing the reference lift per row gives a known translation. Minimum distance is six by §2 and the affine weights. For the original numeric order of the two copies the translation happens to be zero by the complete check. No code is imposed on the source.

Even adaptive binary linear tests need ten in the worst case. Follow a successful input. Its transcript fiber has dimension at least sixteen minus the number asked, and must be contained in the dimension-six success set. Conversely ten independent parity checks suffice. **Four-way is the lowest useful parity order** for this full test. The dual contains no nonzero word below weight four since it annihilates the affine functions. The weight-four checks are exactly affine two-planes on which the two directions pair to zero, by the second difference of Q. There are 60 and their rank is ten, verified directly in [check.log](check.log). This order statement concerns checks constant on every good section. With individual raw bits only, every coordinate must be inspected on a good input by the single-flip obstruction.

[Repair.obl](Repair.obl) computes the checks by otherness, proves coverage and individually refutes all ten deletions. The script independently verifies the reduction of all cases to 1,024 syndromes, keeps the full successful fiber to test loss of identity and reverses all twelve judgments. Syndrome membership is different from identifying a successful section, which has six more bits. In the stated binary reading model ten is a reading count. Evaluation by three binary otherness operations per check uses at most thirty XORs before sharing. Direct raw access to copy bits is an extra observation compared with geometric sign readout. For example either copy is distinguished by comparing to a fixed grade pairing to one with w, given the sign row and the calibrated copy convention. The check does not establish that the same bearer is present again.

The distance histogram in [the replay](check.log) gives exact worst-case repair distance **six**. Testing 64 templates per section by popcount is enough to find it. Full discovery checks both parities, the 120 possible first pairs and the possible returns, with early stopping only on a proved saturation witness. It is exponential in the number of hidden choices, while membership given the checks is linear in the check description size. A general n-variable section has $2^n$ positions, so testing the criterion on an explicit truth table need only evaluate two candidate affine fits on those positions, in $O(n2^n)$ bit operations. Uniform row sampling on D uses four fair bits in a direct realization. Hidden randomization adds the conditional copy entropy, up to one bit on average. It is a separate preparation choice.

## 5. Scope

The proof concerns closure under the actual retained hit rule. It neither schedules occurrences nor forces uniform sampling. Affine code, quadratic type, Walsh sums and the Clebsch graph in 181 are ordinary mathematics used to analyze native comparisons. A periodic or continuously driven physical source, reversible access and biological or cosmological interpretations are outside these statements. [Lean](Difference.lean) checks local identities and counts. The classification is a written proof backed by exhaustive native-derived comparisons, not a full Lean formalization.
