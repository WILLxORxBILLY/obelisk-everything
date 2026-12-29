# Four questions are necessary even with adaptive XOR

In the [seven-position example](native/SEVEN.md), take the 28 attained rows as inputs. Questions may be any XOR of the old answers with an optional constant, chosen using earlier replies. This counts access to values in the table. No control mechanism or permission to access such values in an actual run is inferred.

Every product of three old columns has even total on the 28 cases, allowing repetitions and the constant one. [FourQuestions.test](FourQuestions.lean) checks all $8^3$ ordered triples. The target bit has odd total, since seven intervals include the last seed.

[Budget.obstruction](Budget.lean) proves the general decision tree bound. With even moments through degree $k$, restrict the sum to either branch of the first question. Multiplying by the question or its complement leaves even moments through degree $k-1$. This holds for arbitrary XORs by linearity. Induct to a constant answer at each leaf. The total answer must be even. Early stopping is allowed.

Consequently no depth-three tree computes the target. [FourQuestions.at_least_four](FourQuestions.lean) proves this on exactly the intervals in the order of the native bank. [FourQuestions.four_suffice](FourQuestions.lean) checks the decoder on $D,E,F,G$. These proofs use the explicit path formula for the columns. The [separate dictionary check](native/SevenRows.lean) uses the actual exported terms. [The Python replay](native/seven.py) compares the two data sets.

The parity argument also excludes every polynomial of degree at most three in all old answers. The native formula has degree four.

## All connected finite starts

Here is a general hand proof. Suppose there is an [extra marking](ENVELOPE.md), meaning a bit on attained profiles that adds at every positive product but cannot be given by any old XOR query. Take **any** such marking. Allow the same affine linear questions as above on the current profile, either fixed in advance or asked adaptively. The decoder is arbitrary. Degree means the least algebraic degree of a binary polynomial in the old answers agreeing on this domain. It counts a different resource.

| Domain of attained profiles | Degree | Fewest fixed questions | Least worst-case adaptive questions |
|---|---:|---:|---:|
| All nonzero in rank $2h$ | 2 | $2h$ | $h+1$ |
| Pairs on $m\ge8$ sites, $m$ divisible by four | 4 | 4 | 4 |
| Pairs on $m\ge10$ sites, $m$ twice an odd number | 2 | 4 | 4 |

This list is exhaustive under the stated hypothesis. In the case $H<R_0$, the [exceptional geometry](GEOMETRY.md#the-one-missing-bit-in-a-fibre) gives the middle row. Otherwise $H=R_0<R$ and every nonzero profile admits a charged lift. Either every nonzero profile occurs or the [missing triple theorem](GEOMETRY.md#complete-classification-of-missing-compatible-profiles) gives a pair geometry. For an odd number of sites the even-subset form has no radical, and for a multiple of four the full set has charge zero. In both cases charge descends to profiles. Hence the latter geometry here has $m\equiv2\bmod 4$, $m\ge10$. The six-site presentation gives the first row at rank four. Rank two has no extra marking, since all three nonzero points make one triangle.

No affine formula with constant one can be an additive marking on a positive triangle. Thus every extra marking has degree at least two. When charge changes on the radical, [the dual calculation](ENVELOPE.md#where-the-extra-bit-comes-from) gives every extra marking as $1+Q(x)$ for a quadratic refinement of the profile pairing, absorbing any additional linear term into $Q$. This proves both degree-two entries.

### Full domain

Fixed linear tests with a common nonzero blind direction $u$ cannot compute the answer. The difference at $x,x+u$ is $B(x,u)+Q(u)$, one at exactly half the points. Since $h\ge2$, a differing pair remains away from zero. Thus full rank is necessary and sufficient.

In symplectic coordinates $(a,b)$ the answer has the form $1+a\cdot b+\lambda(a)+\mu(b)$. Read $a$ in $h$ questions, then read $a\cdot b+\mu(b)$ with one question chosen from the previous answers.

For the lower bound suppose depth $h$ sufficed. Each nonempty leaf in the **whole** space is an affine flat of dimension at least $h$. A leaf avoiding zero has constant $Q$, so its direction is totally isotropic by polarization. It must have dimension exactly $h$. All such constant flats have the same value of $Q$. Indeed for any maximal isotropic direction $L$, the restriction of $Q$ to each coset of $L$ is affine, with exactly one constant coset. This follows because $x\mapsto B(x,-)|_L$ has kernel $L$ and maps onto $L^*$. In the sum of $(-1)^{Q(x)}$ over all $x$, only that coset contributes. The sum is therefore $\pm2^h$ and its sign fixes the constant value for every $L$.

At least $(2^{2h}-2^h)/2-1$ nonzero points have the opposite value. They all must lie in the one leaf containing zero. That leaf has dimension at most $h$ as well. Otherwise it contains an affine $h$-flat avoiding zero with the opposite constant value, already excluded. It thus holds at most $2^h-1$ nonzero points, too few for $h\ge2$.

### Pair domains

A marking on pairs has the form $b_i+b_j$. Indeed fix a site and use its incident edges as the $b_j$, setting its own bit to zero. Triangles determine every remaining edge. An old linear query gives just the cuts by **even** subsets of sites, by intersection with an even subset. Hence an extra marking colours an **odd** number of sites one. Complementing all colours changes no answer.

**Four fixed tests suffice.** Use the smaller colour class as the zero code. The larger has odd size at least five. Give four of its sites the four different unit vectors in four bits, and every remaining site of that class the word $1111$. Each column has even weight, so is an old linear question. On the unknown pair the answers are the XOR of the two site codes. Cross-colour pairs give weight one or four. Same-colour pairs give zero, two or three. This is also a degree-at-most-four decoder.

**When $4\mid m$, even degree three fails.** Fix site zero and write $y_j$ for the difference of membership at sites $0,j$. These linear questions span the old ones. On a pair excluding zero the $y$ vector has its two indicated ones. On a pair containing zero it has all ones except at the other site. Every square-free monomial of degree zero through three has even total over the pairs. The four counts in degree order are
$$\binom m2,\qquad 2(m-2),\qquad 1+(m-3),\qquad m-4.$$
The extra marking is one on an odd number of pairs, the product of the two odd class sizes. This excludes any degree-three polynomial and, by [the tree lemma](Budget.lean), any three adaptive linear questions.

**Three adaptive questions fail for every even $m\ge8$.** Follow the zero branch of the first cut, then consider the next cut on that branch. Constants can be absorbed by exchanging branches. The two site bits divide the sites into four groups, all of whose sizes have the same parity because both cuts are even. Early termination can be padded by dummy zero questions.

* If all sizes are even, take two zero answers. All within-group pairs remain possible. Each nonempty group has at least two sites. Unless there are four groups of two at $m=8$, some group has at least three sites. The final single cut and its decoder would have to agree with the target or its complement on all remaining pairs, including constant decoders by allowing the zero cut. Complement is impossible on a triangle, where three cut answers sum to zero. Agreement would make the difference between the final even site colouring and the odd target colouring constant on each group. That difference has even weight, a contradiction. The $m=8$ exception is already excluded by the degree proof.
* If all sizes are odd, take answers zero then one. All pairs within each first-cut side crossing the second cut remain possible. Both resulting complete bipartite graphs are connected and each has an even number of sites. A decoder complement can be absorbed by XORing the second cut into the last question. Agreement would again make the colouring difference constant on even components, impossible.

The second argument explains the last row of the table. A quadratic function can need four adaptive probes even when restricted to a set of pairs.

## Independent checks

[Cost script](cost.py) · [output](logs/cost.txt). Run `python3 -IB cost.py | diff -u logs/cost.txt -`. It solves for polynomial degree by binary elimination on the attained cases, checks four fixed columns for all odd cut sizes up to complement through 18 sites, and computes adaptive depth by an exhaustive recursive search through 10 sites. On full nonzero spaces it checks two refinements in ranks four through ten and searches adaptive depth through rank six. Dashes mark omitted searches. The general cost table is a paper theorem. The first eight-site path lower bound above has a Lean proof.
