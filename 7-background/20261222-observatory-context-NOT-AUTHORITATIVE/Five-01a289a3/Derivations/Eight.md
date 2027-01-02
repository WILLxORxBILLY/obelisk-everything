# How eight comparisons recover a distribution over nearly a trillion origins

This chapter derives a common experiment from O061–O063, X003 and X039, B014–B016, P029–P041 and J004–J005. In a completed population the old generators have become invisible. Suppose the interaction can still consult a surviving preparation made **before** completion. How many comparisons on that same preparation can expose an arbitrary statistical distinction between possible origins? What must the preparation physically contain?

There are three different answers. A single suitably chosen test separates any *two specified* seeds. Eight tests in one run are necessary and sufficient for the family of possible experiments to separate *all probability laws* on the seeds. Even with noisy individual answers, the entire family through eight rounds requires at least 786,036,917,376 classical preparation states or a complex quantum dimension of at least 886,588 under the census and the exact operational contract below. A single eight-answer transcript certainly cannot identify an arbitrary seed.

## 1. Use all the origins

O062 enlarges the two-shape calculation in the [third edition](../Pass3/Origins.md). In the same 136-charge population, the filed census supplies 2,701 distinct generating shapes of minimum size eight. The group calculation there and in the earlier chapter gives order $g=394{,}813{,}440$. If a generating shape has automorphism order $a$, its orbit contains $g/a$ named sets. Indeed the seed is a basis. Any seed isomorphism extends linearly, preserving its pairings and all eight quadratic values, hence preserving the entire quadratic function. Conversely restriction gives an automorphism of the induced seed. Fixing all eight elements fixes the whole space.

The two rigid shapes in the earlier chapter contribute $2g$. Summing over all filed shapes instead gives
$$
 M=\sum_{i=1}^{2701}\frac{g}{a_i}=786{,}036{,}917{,}376 .
$$
The named seed therefore costs 40 exact bits. Its isomorphism class costs 12. The [fresh calculation](distinguish.py) reclosed every filed representative, matched all 2,701 matrices to the corresponding charges, checked the orbit products and added them. Completeness and nonduplication of the census use the earlier classification. The collision below uses only 384 explicit seeds, so its proof is independent of exhaustiveness.

## 2. Derive the measurements from composition

Let $\mathcal S$ be any collection of $k$-subsets of an $n$-set. Define $x_i(S)=[i\in S]$. Keep the same unknown seed throughout a run. Permit each named question after each transcript and prescribe, for $0<b<a<1$,
$$
 \Pr(+\mid S,i,\text{earlier transcript})=b+(a-b)x_i(S).
$$
No fresh hidden copy of the seed can be taken for free. The prescription is about conditional answers. Correct one-question marginals alone would not imply it.

For a fixed command and reply sequence of length at most $t$, multiply the conditional factors. Each factor is affine in one $x_i$. Idempotence $x_i^2=x_i$ reduces the product to a linear combination of square-free monomials $x_I=\prod_{i\in I}x_i$ of degree at most $t$. An adaptive transcript fixes its questions once its answers are specified. Policy probabilities independent of the seed multiply the same functions by known coefficients. Summing transcripts adds no span.

Conversely on a list of distinct questions form
$$
 \prod_{i\in I}\frac{Y_i-b}{a-b},\qquad Y_i=[\text{reply is positive}].
$$
Successive conditional expectation gives exactly $x_I$. Thus the real linear span of observable transcript probabilities is **equal** to the filtered algebra
$$
 V_t=\operatorname{span}\{x_I:|I|\le t\}.
$$
For fixed cardinality $k$ the lower orders are already included in order $t\le k$, since
$$
 \sum_{\substack{J\supseteq I\\|J|=t}}x_J
 =\binom{k-|I|}{t-|I|}x_I.
$$
This is the same incidence calculation that underlies matching marginals in COPY. The new feature is an exact identification of the span with *all adaptive experiments* under a repeated conditional contract.

At order $k$, $x_I(S)$ is the indicator of the individual seed $I$. The entire distribution is identifiable from the collection of transcript laws. At order seven in the current example the dimension is at most $\binom{136}7=145{,}944{,}307{,}080<M$. Any nonzero null vector of the lower-order readings has total mass zero. Separating its positive and negative parts and normalizing gives two indistinguishable probability laws. The next section gives actual laws without solving that enormous system.

At order one the dimension is exactly 136. Two seeds differing by one positive exchange give an incidence difference $e_u-e_v$. In the fixed coordinates exchanging 2 for 3 beside 1 gives one such edge. The checker transports it by the quadratic transvections to all 9,792 ordered positive pairs. Their differences span the sum-zero hyperplane because the graph is connected. One seed has coordinate sum eight, so the full row rank is 136.

## 3. Two explicit laws and the separating event

Use decimal masks as in O062. The following two columns of triples have identical pair counts. Each triple generates the same six charges $\{1,2,3,4,5,7\}$.

| Positive | Negative |
|---|---|
| 1, 2, 4 | 1, 2, 7 |
| 1, 3, 7 | 1, 3, 5 |
| 1, 5, 7 | 1, 4, 7 |
| 2, 3, 5 | 2, 3, 4 |
| 2, 4, 7 | 2, 4, 5 |
| 3, 4, 5 | 3, 5, 7 |

Adjoin one element from each of
$$
 (8,9),\quad(16,17),\quad(32,34),\quad(64,66),\quad(128,130).
$$
Multiply the column sign by $-1$ each time the second entry is chosen. There are $12\cdot 32=384$ different seeds, 192 of each sign. Each pair differs by charge 1 or 2 already generated by the triple. That charge pairs positively with each alternative, so the missing mate can be generated. Every seed therefore closes to the original 136.

A monomial missing one pair cancels on swapping that pair. A monomial selecting both sides of a pair vanishes identically. Any surviving term of order at most seven uses five pair positions and at most two triple positions, which cancel by the table. Thus the two uniform sign laws agree on **every adaptive experiment of length at most seven**. The computation checks every subset of each seed, including all 1,440 distinct seven-subsets in their combined support.

Ask for the eight powers of two and observe eight positives. Only the degree-eight term can differ. The seed of those eight powers occurs once on the positive side and never on the negative side. At $a=3/4,b=1/4$ the difference is
$$
 \frac{(a-b)^8}{192}=\frac{1}{49{,}152}.
$$
The result separates exact identifiability from practical statistical power. The calculation establishes a nonzero event gap without claiming a particular sample complexity is optimal.

## 4. Why 384 is the smallest possible combined support

**General statement.** Take distinct bases of rank $k$ in a simple binary vector configuration, so different points are different nonzero vectors. If two different probability laws on those bases agree on every membership monomial through degree $k-1$, their difference has at least $3\cdot 2^{k-1}$ nonzero coordinates. For the present rank-eight problem the example attains this bound. Here is a proof that also covers arbitrary real weights.

Restrict the incidence matrix to the nonzero support of the difference. Its entries are integers. A nonzero real kernel gives a nonzero rational kernel by elimination, hence a primitive integer vector after clearing denominators and removing common factors. Its odd coordinates give a nonempty set $D$ of incidence vectors. Every polynomial over the binary field of degree below $k$ sums to zero over $D$, by reduction of the integer constraints modulo two.

We need a small counting lemma. A nonempty set with that vanishing property has at least $2^k$ points. For $k=0$ this just means nonempty. For $k>0$ even cardinality gives two different points. Split with an affine binary functional distinguishing them. Each nonempty part has the property through degree below $k-1$, since its indicator costs one linear factor. Induct.

Restrict to the affine span of $D$. Affine coordinates there can be extended to ambient affine functions. If $D$ fills its span, the size is a power of two at least $2^k$. Otherwise take an affine flat of greatest dimension missing $D$, of codimension $l$ within that span. Necessarily $l\ge2$, since a missing hyperplane would confine $D$ to the other hyperplane. Every other parallel translate meets $D$, since otherwise its union with the empty flat would be a larger empty affine flat over the binary field. Its union with the empty flat is an affine flat of codimension $l-1$. Its indicator costs $l-1$ linear factors. Hence each such translate contains at least $2^{k-l+1}$ points of $D$ if the exponent is nonnegative, and at least one otherwise, which is stronger than the same fractional bound. In either case
$$
 |D|\ge (2^l-1)2^{k-l+1}\ge 3\cdot2^{k-1}.
$$
Thus any smaller support would contain a full affine $k$-flat of incidence vectors of bases.

**Such a flat is impossible.** Parametrize it by $u\in\mathbb F_2^k$. Every incidence coordinate is affine in $u$. The weight is constantly $k$. For each nonzero linear part the counts of the two possible constant terms must agree, by expanding the constant weight in the independent sign characters $(-1)^{\lambda(u)}$. The linear parts span the dual space because the parametrization is injective. At least $k$ complementary pairs are required and the weight allows exactly $k$. There are no constant ones. After changing coordinates the flat selects one from each of $k$ disjoint pairs in every possible way.

Use the first choices as a vector basis and write the second choices as columns of a binary matrix $L$. Every principal minor must be one, since replacing any subset gives a basis. In particular the diagonal is one. Draw an arrow $i\to j$ for each off-diagonal nonzero in column $i$, row $j$. A shortest directed cycle has no extra arrows between its vertices, since such an arrow makes a shorter cycle. Its principal block is identity plus a cyclic permutation, singular on the ones vector. Consequently the graph is acyclic. Some column has no outgoing arrow and equals the corresponding first vector. This contradicts the distinctness of the two choices. The smaller support is excluded.

This last step uses the native binary dependence of the charges. For unrestricted subsets the ordinary parity construction on $k$ pairs has combined support $2^k$. The binary-basis restriction raises this minimum by a factor of at least $3/2$. The present origin family achieves exactly that factor.

## 5. Pass the result through one physical cut

Suppose all seed dependence crosses a single initial system. Commands, auxiliary initializations and the apparatus are then common. Each fixed transcript pulls back to one effect on the initial preparation. In the classical model each probability is a pairing of a vector of state probabilities with a bounded response vector. With $d$ classical states the rank is at most $d$. Quantum mechanically the real space of Hermitian matrices on a $d$-level system has dimension $d^2$, giving rank at most $d^2$. No independence of the intermediate instruments is assumed beyond the required conditional law.

At eight questions the rank is exactly $M$. Thus
$$
 d_{\rm classical}\ge786{,}036{,}917{,}376,\qquad
 d_{\rm quantum}\ge\lceil\sqrt{M}\rceil=886{,}588.
$$
A classical stored seed and one common diagonal pair of square-root response matrices per command attains the classical dimension with arbitrary repetition. It has infinite pairwise preparation ratio. If finite contrast is required, hold $N\ge8$ fixed and use the randomized-label construction of the [earlier synthesis](../Pass3/Foundations.md) with this larger $M$. It spends additional register space. The quantum bound above is necessary, with no matching construction asserted. A noiseless demand strengthens it to $M$ by orthogonality. A fresh external copy correlated with the seed, word-dependent initial encoding, or simply matching unconditioned one-shot marginals invalidates the stated experiment.

[All 384 seeds](data/trade.json) · [Independent finite checks](distinguish.log) · [Native repair and profile check](receipts/eight.json) · [Program](distinguish.py). The native calculation distinguishes a supplied eighth statistic and compiles 384 exact profiles. The minimum-support theorem and the transcript-rank argument are the written proofs here.
