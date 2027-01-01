# The comparison that centre cancellation loses

## C.1 From 05:47 to two actual legs

The recovered Fork reconstruction, 05:47 (G00640 through G00636, see [sources](Replay.md)), asks what survives averaging peripheral distinctions. In its two-coordinate chart the central condition is cancellation of the two weighted directions. Expanding the chart in its three independent coordinates gives the claim directly. A linear population question is universally readable exactly when its coefficient row belongs to the span of the constant and the two coordinate rows. Necessity follows by taking a strictly positive population and perturbing it by a small positive or negative multiple of any vector killed by those three rows. The converse is linear combination. With rank three the invisible dimension is $n-3$. This argument uses finite addition alone. The subsequent special reversible wiring in the reconstruction supplies no gate controller.

Apply this test to the **distinct** routes. Encode a half running from AC to BD by $i=u+2v$, first A or C according to $u$, then B or D according to $v$, then their unused partners. In order the four paths are ABCD, CBAD, ADCB, CDAB. The return uses the reverse of path $j$. Each half is individually recovered from its middle target (cuts 2,6). Set $\chi=(1,-1,-1,1)$. A route and its exact reverse give grouped squares. Each change of a choice bit is a single transposition, so the predicted sign is
$$
 \sigma_{ij}=\chi_i\chi_j .
$$
On the simultaneous banks the unchanged slot 4, grade 16, measures both parities up to the same calibrated offset. The signed comparison uses their product, requiring the first result to survive until the second. Neither result survives in the restored target. The two published words are cells $(0,1)$ and $(0,0)$.

Read the two parities as $a,b=\pm1$. For comparison with the historical unit rim use coordinates $(a,b)/\sqrt2$. The normalization only translates charts. With marginal means $\alpha,\beta$ and sign bias $\gamma$, the fractions on the four parity cells and all feasible couplings are
$$
 p_{ab}=(1+a\alpha+b\beta+ab\gamma)/4,\quad
 -1+|\alpha+\beta|\le\gamma\le1-|\alpha-\beta|.
$$
Expand four sums and impose nonnegativity. All four cells are legal. Thus exactly the missing fourth row $ab$ reads the sign. Even a perfectly centred average allows either deterministic sign, or any intermediate bias. Matching opposite diagonals and opposite off-diagonals proves the smallest separation for fixed two margins. Any nonzero zero-margin change needs two rows, two columns and at least four entries. One phase per cell of a diagonal suffices for each alternative. No probability has been constructed.

## C.2 Even complete half histories have this blind spot

Suppose the observer retains separate histograms of the entire first four successful calls and the entire reversed last four. No pairing IDs remain. On the 44, form the bipartite graph of possible joins. Each edge is one word because reversal is unique. Left and right half-words can join exactly for complementary stocks totalling two per actor. Indeed this gives identical meeting grades, reverse hits are legal, and E refuses there. Testing the four steps by the edge rule gives the following components, also certified by [the census](audit.py).

* All distinct gives one complete four by four.
* Two doubled labels give four isolated edges, one doubled label from AC and one from BD in each half.
* One doubled label, two singles and a missing label give four three-by-one and four one-by-three stars. To see the multiplicities, a doubled AC label must be removed and re-added, and a doubled BD label added and removed. If doubled and missing are both AC, or both BD, toggling the other two singles in the same class is impossible since the meeting subset must have size two. Across classes, for doubled A and missing B the rule gives ADCA, CDAA and AACD. The reverse stock gives CBBD. Swapping within the two starting classes gives the other cases.

There are 24 vertices on each side. Marginal rank is $48-13=35$. Flipping the sign of one side gives the oriented incidence matrix. Each connected component has just the constant left-kernel direction. Hence **all nine lost directions** belong to the 16. Subtract the forced tree counts first. On the four by four the rank is seven. The nine rectangles based at a fixed row and column give a basis since the other nine entries determine the rest by subtraction. These are ranks of real population sums. On a support face use the attained subgraph, whose dimension of ambiguity is edges minus vertices plus components at relative interior.

## C.3 Exact conditional body and minimum additions

Write $r_i,s_j$ for the two margins in that block, normalized or in counts, and $b_i$ for its row signed masses. The precise conditions are
$$
 |b_i|\le r_i,\qquad \sum_i\chi_i b_i=\sum_j\chi_j s_j.
$$
For counts require also $b_i\equiv r_i\pmod2$. Indeed $(r_i+\chi_i b_i)/2$ units from row $i$ must go to positive-parity columns. The equation gives the right total. Distribute greedily to those columns up to their capacities and do the same with the complement. This realizes every case, integrally if requested. It also gives the answer for **each** value of a half record, with signed totals $(r_i\pm b_i)/2$ and $m_i=b_i/r_i$ where occupied.

Beyond the two histograms and over unrestricted real exposures, exactly one further linear total suffices for overall bias. Exactly three are needed and suffice for all conditional means on one side, five for both sides, and nine for the whole joint law. To see the joint count, split each four-coordinate space into constants and a three-dimensional sum-zero space. Remaining differences are three by three coefficients. Right contraction with $\chi$ gives a three-vector, left contraction another, sharing just the corner coefficient. Full ranks on 44 are therefore 35, 36, 38, 40 and 44. These local lower bounds even hold at positive membership of every word. Zero cells can reduce the price. They count fixed linear measurements sufficient on a continuum, not bits, digits of arbitrary precision codes for a bounded census, or a per-route query count.

Even **one scalar** $U=1-\sum_i b_i^2/r_i$ or $C=\sum_i r_i g(b_i/r_i)$ for normalized rows needs the three linear additions in general. Any surviving line that changes the signed vector has strict curvature for either quantity at an interior point. Along that line the scalar cannot be constant. Conversely the three reconstruct it. This gives a minimal statistic for the historical defect and entropy under a specified observation. After the pairing is physically lost the missing totals cannot be obtained from the separate histograms.

## C.4 Two balanced margins

Take $r_i=s_i=1/4$. The conditional means have zero checkerboard coefficient. When the sign also balances they take precisely the form $(a,b,-b,-a)$, with $|a|,|b|\le1$. Thus
$$
 d=0,\quad U=r^2=1-(a^2+b^2)/2,\quad C=[g(a)+g(b)]/2 .
$$
The folded radius now uses the letter $r$ without a subscript. Both halves keep identical occupation, even at every corresponding cut. Nevertheless the full range from $a=b=0$ to $a=b=1$ is possible. These are also fixed valuation costs under the target occupation price. Real limiting exposures are approached by concatenating increasingly long rational approximations with vanishing fractional block size, for example rounded stages of length proportional to the stage index. This proves feasibility given free concatenation, never compulsory issue of these words. [Pooled visits](price/Price.md) forget which half was first and have a different conditional vector.
