# Four crossings supply an internal comparison

[Study](README.md) · [Algorithm](width.py) · [Results](width.log) · [Lean](Width.lean) · [Kernel log](kernel-width.log)

This is a written all-length argument. The Lean file checks the local polarization, elimination rule, and a finite lower-bound witness. The algorithm takes the measurements as input. Code generating the measurements and code testing the answers are separate from the decoder.

## Inputs and cost

Use $n\ge2$ ordered strands and an unknown word of $L$ elementary positive or negative Artin crossings. A position is a **particular occurrence**, with a stable identifier. For each requested subset, retain precisely those occurrences, in their original order, replacing all others by straight strands. Make the usual trace closure on the same $n$ strands. Each test starts over. No tagged axis, handedness, calibrated comparison braid or signed measurement is supplied. Even the timeline can remain hidden from the observer. The device must keep the order internally.

Read $I(S)=|J(S)|^2$ at the fourth root and put $N=I(\varnothing)=2^{n-1}$. Only the three outcomes zero, full, and intermediate are needed on the queried sets. The target is $J$ of the entire word, including zero. For knots the nonzero values are $+1,-1$. For links I use the previous unlink convention. Access to pieces changes the old experiment of attaching suffixes to a sealed input.

## The theorem

For all $n$, subsets of size **two and four** suffice. Width four is necessary in general even if the observer knows the temporal order and every contiguous-window intensity. For three strands with temporal order given, two suffice and one fails. When order is hidden and only addressed subsets and the whole intensity are available, width four is necessary already on three strands.

The mathematical model is derived in the [bracket calculation](../Proof.md). Let $B_j=e_j e_{j+1}$ in the real Clifford algebra with $e_i^2=1$. Each $B_j^2=-1$, neighboring axes anticommute, and distant ones commute. Each crossing contributes $-(1+\epsilon B_j)/\sqrt2$, with $\epsilon=\pm1$. Writing $\tau$ for the scalar coefficient,
$$
J(w)=(-\sqrt2)^{n-1}(-1)^L 2^{-L/2}\,
\tau\!\left(\prod_{r=1}^L(1+\epsilon_r B_{j_r})\right).
$$
The finite group background includes [Franko, Rowell and Wang, Theorem 4.2](https://arxiv.org/pdf/math/0503435#page=11). This measurement problem uses the specific real trace above.

### 1. The scalar terms are a binary vector space

An expansion term chooses a set of occurrences. Its blade label is the binary sum of the pairs $\{j,j+1\}$ it uses. Those adjacent pairs are linearly independent over $\mathbb F_2$, as can be seen by starting at coordinate 1 and working down the line. Hence the term contributes a scalar exactly when it uses an even number of occurrences of each axis. Denote this space of subsets by $V$.

On $V$ the coefficient is $(-1)^{q(x)}$. The exponent is quadratic with $q(0)=0$. Indeed the selected negative orientations give a linear term. Sorting axes gives a minus for each inversion of anticommuting axes. Each even multiplicity $m$ contributes $m/2$ further minuses in the exponent, congruent to $\binom m2$ modulo two. This proves quadraticity with no assumption of nonsingularity. It also explains why reversing the sign assigned to an entire axis has no effect on scalar terms.

### 2. The pair tests recover a basis and its values

For two positions the normalized intensity is $1/4$ for different axes, zero for the same axis and same direction, and 1 for the same axis and opposite directions. Thus the pair tests themselves partition occurrences into equal-axis classes. Choose any one occurrence per class temporarily. Pair it with every other member in its class. These pairs $d_1,\ldots,d_m$ are a basis of $V$ by inspection of the nonreference coordinates. An isolated axis contributes no variables. Here $m=L-\#\text{classes}$.

Read $q(d)=1$ for a zero pair and 0 for a full pair. No preferred member is needed in the answer. Changing any temporary choice is an invertible change of variables in the sum.

### 3. The four-position test recovers polarization

Let $h_{ij}=q(d_i+d_j)+q(d_i)+q(d_j)$ in $\mathbb F_2$. For two basis pairs from the same class, their sum is another pair. Read its value by step 2. Equivalently $h_{ij}=1$ because the pairs share one occurrence.

For two different classes, the four-position subset has exactly four scalar terms. Set $s=(-1)^{q(d_i)}$, $t=(-1)^{q(d_j)}$. Its normalized intensity is
$$
\frac{I(d_i\cup d_j)}N =
\frac{[1+s+t+st(-1)^{h_{ij}}]^2}{16}.
$$
If $h_{ij}=0$ the numerator is 0 or 16. If $h_{ij}=1$ it is 4. **An intermediate result is exactly the missing polar bit.** This calculation needs no chronological labels. In particular it can be implemented by a binary readout for each such test. [Surgery.recoverPolar](Width.lean) checks the truth table.

With order exposed, different classes have $h_{ij}=1$ precisely when the pairs alternate in time and their axes anticommute. For $n=3$ all distinct axes anticommute. This last shortcut uses the order. Taking it after erasing the timeline gives a wrong decoder. The unlabelled implementation queries the four-position value directly.

### 4. Evaluate the signed sum

Compute $q(z)=\sum q(d_i)z_i+\sum_{i<j}h_{ij}z_i z_j$ and
$$
G=\sum_{z\in\mathbb F_2^m}(-1)^{q(z)},\qquad
J(w)=(-1)^{n-1+L}2^{(n-1-L)/2}G .
$$
This also reconstructs zero. Reversing the entire time direction preserves the scalar and leaves this answer unchanged. For knots the permutation is an $n$-cycle, hence $L\equiv n-1\pmod2$. The prefactor then has positive sign. The split-link convention still matters for general links. A change of variables proves independence of all choices of basis and enumeration. The expression is symmetric in the incidence data, so a sum over every admissible choice divided by their number would give exactly the same answer.

There are at most $\binom L2+\binom m2$ requested subsets beyond the empty scale. These bounds concern sufficiency. We optimize width, without claiming an optimal number of queries. No exponential enumeration is needed. For a paired term $xy+xA+yB+C$ with $A,B$ affine in the rest, summing $x,y$ gives $2(-1)^{C+AB}$. Reduce squares by $z^2=z$. An isolated variable gives either 0 or a factor of 2. This is quadratic elimination, at most cubic work in a dense binary representation. In geometric terms the polar form supplies the pairings. A linear term on its radical can kill the sum. Otherwise the remaining sign is that of a nondegenerate quadratic sum.

**Reusable record.** If future signed continuations on named physical strands are required, retain the original projected endpoint as well. Given it, choose any suffix cancelling that endpoint. Apply the construction to the extended word, including the suffix occurrences in the same query access. The resulting lift is $+1$ or $-1$. Undo the known suffix upstairs to recover the signed state. Every choice of cancelling suffix gives the same state if its own lift is used in undoing it. This extension assumes the extra ability to name and append a suffix. A scalar-only answer in the anonymous experiment need not identify the physical axes.

## Lower bounds and controls

**Four strands.** Set $x=\sigma_1$ and let $y=\sigma_2$ or $\sigma_3$. Write $X=U_x^2,Y=U_y^2$. The word $xxyyxxyy$ lifts to $(XY)^2$, negative for adjacent and positive for disjoint. Both project to identity. Every two-letter-axis word of length at most three has only the empty and at most single-axis pairs as scalar terms. Thus even arbitrary selections with order and repetition at those widths agree. Every contiguous cyclic window agrees too. [Surgery.contiguous](Width.lean) checks eight starting positions and lengths 0 through 8. Longer intervals add only whole central circuits. Positions 1, 3, 5 and 7 read 2 versus 0. The same construction embeds at every larger $n$ with the common intensity scale adjusted.

**Three strands with known order.** Take $11221122$ and $112211\bar2\bar2$, with bars indicating inverses. They lift to $-1,+1$. All cyclic windows agree, even though the lifts differ. One position always has intensity 2. The pair of positions 3 and 7 gives 0 versus 4. [Exact window check](width.log). Even for knot closures, $122112$ and $12211\bar2$ have the same intensities on all ordinary contiguous intervals, and give $-1,+1$. The [finite search](paths.log) exhausts lengths through five for this latter question.

**Three strands with order hidden.** Take four positive occurrences of each of $x,y$. Give the same identifiers to each axis in both examples, and internally order them as $xxyyxxyy$ or $xxxxyyyy$. The lifts are opposite. The whole intensities agree. Every subset of at most three has the same intensity since such a test can only see how many occurrences have the same axis. A four-position subset alternating in the first and grouped in the second separates them.

**Erase even the connection between subset readings.** Consider $1121\bar2 2$ and $1121\bar2\bar2$. Their closures are knots with values $-1,+1$. The [enumeration of every subset](blind.log) gives the following *same* distribution in both cases.

| Number kept | Intensity 0 | 1 | 2 | 4 |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 1 |
| 1 | 0 | 0 | 6 | 0 |
| 2 | 4 | 9 | 0 | 2 |
| 3 | 12 | 0 | 8 | 0 |
| 4 | 5 | 10 | 0 | 0 |
| 5 | 4 | 0 | 2 | 0 |
| 6 | 0 | 1 | 0 | 0 |

A single identified pair, positions 5 and 6, instead gives 4 versus 0. For unrestricted independent anonymous draws at any chosen sizes, the conditional distributions coincide after each history. This establishes precisely which kind of forgetting the example defeats. It leaves open weaker ways of retaining partial incidence.
