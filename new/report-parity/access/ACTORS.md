# Reading a specified marking one actor at a time

Let the unknown input be a pair of sites among $m$ sites, with $m$ even and $m\ge6$. A specified extra marking divides the sites into two odd colour classes. Write $a\le b$ for their sizes. The required bit is one exactly when the unknown pair crosses between colours. A question compares the input with **one attainable actor**, also a pair. It returns one exactly at a single shared endpoint.

| Sites | Minimum fixed questions | Minimum worst-case adaptive questions |
|---|---:|---:|
| $m=6$ | 4 | 3 |
| $m\ge8$ | $\max(4,(a+3)/2)$ | $\max(4,(a+3)/2)$ |

For instance a split of $1+13$ costs four questions, and $7+7$ costs five. The first size at which restricting each question to a single actor raises the cost is fourteen. The exact worst cost over choices of marking at $m\ge8$ is $\max(4,\lfloor (m+2)/4\rfloor+1)$, by taking the largest odd $a\le m/2$.

## Scope of the count

The [pair representation](../before/GEOMETRY.md#complete-classification-of-missing-compatible-profiles) uses intersection parity for comparison. Starting edges connect all sites, so every pair is attainable by joining along paths. The [marking argument](../before/QUESTIONS.md#pair-domains) gives the two odd classes. Indeed additive labels on triangles are cuts, and old linear questions give the cuts by even sets. For $m=6$ the pairs also present the full nonzero rank-four domain. At four sites complementary pairs already have the same comparison row and opposite values of an odd cut, so such a cut gives no marking on profiles.

The cost counts yes/no answers. Any attainable actor may be prepared. A fixed strategy chooses its questions in advance, while an adaptive strategy may use earlier replies. Decoding, naming sites and preparing known actors carry no cost here. The colouring is supplied. There is no inference that the table selects it, that a run must admit this access or that known actors have been supplied as starting positions. Restricting questions to the initial list alone would be a different cost.

Allowing the input to be turned by known actors between comparisons changes nothing. A turn by a pair exchanges its two sites. On each branch the accumulated permutation $g$ is known. Comparing $gx$ to $p$ gives exactly the comparison of $x$ to $g^{-1}p$, another pair. Thus the lower bound permits such turns and reuse. It does not count an arbitrary XOR of several comparison results as one question. The [earlier four-question result](../before/QUESTIONS.md) allows that stronger question.

## A fixed list attaining the bound

Take a block of five sites, including as many of the smaller colour class as possible. Ask four pairs forming a spanning tree in the block. Pair all remaining sites of the smaller class among themselves and ask each resulting pair. This takes $4+\max(0,(a-5)/2)$ questions.

The four tree answers determine membership of the five sites up to simultaneous complementation. Exactly one possibility has at most two members. Hence membership within the block is determined. Outside, the additional answers give the parity of the number of selected smaller-class sites by XOR. Combine this with the block parity. The resulting bit is the specified marking.

## Three adaptive questions cannot suffice at eight or more sites

Here is a short specialization of the [linear question argument](../before/QUESTIONS.md#pair-domains). Consider the first two pairs asked along the branch starting with zero. Early stopping can be padded with repeated questions.

* If the pairs coincide or are disjoint, take two zero answers. Classify sites by their two membership bits in the asked pairs. Every nonempty class has even size, and the untouched class has at least four sites. Every within-class pair remains possible. A final single test and decoder would have to agree with the target on all those pairs, up to a possible complement. Constant outputs can be represented here by allowing the empty test. A complemented cut is impossible on the untouched triangle, since cut bits XOR to zero on a triangle. Agreement means the two site colourings differ by a constant within each class. This forces their weights to have the same parity, impossible for the odd target and even test.
* If the pairs meet once, take zero then one. All four membership classes have odd size. On each side of the first cut, possible inputs form a connected complete bipartite graph across the second cut, with even total size. A final decoder complement can be absorbed by adding the second cut, which is one on every surviving input. The resulting even cut would agree with the target on both components. Again their site colourings would differ by a constant on each even component, impossible.

## The growing lower bound

Suppose $a=2k-1\ge5$ and a tree succeeded in at most $k$ questions. Follow the zero replies. After $k$ questions at least $b-1\ge4$ sites are untouched. Any two untouched sites remain a possible input. Hence at a valid leaf all untouched sites have the same colour. Reaching that leaf requires touching an entire class, so exactly $k$ questions were used. The covered class must have size $a$, since the two sizes are odd and $2k=a+1$. In a tie call the covered class the smaller one.

If $2k$ different sites were touched, the questions would be disjoint pairs covering one site of the other colour. The resulting mixed pair itself gives all zeros, just like a pair of untouched sites. Thus the questions touch exactly $2k-1$ sites, all in the smaller class. Precisely one site occurs twice. The questions form a path of two edges and disjoint pairs elsewhere.

Name the path edges $uv,vw$ in the order asked. Keep the zero replies until $vw$, then answer **one**. Suppose $L$ questions remain in the budget. On the original zero branch the $L$ later disjoint pairs would have covered the remaining $2L$ sites of the smaller class. Call their set $U$. The new branch still admits

* the $2L+1$ same-colour inputs $uv$ and $wx$ for $x\in U$,
* the $b$ cross-colour inputs $wy$ for all sites $y$ of the other class.

Continue replying as if the input were the singleton $w$. This is a method of keeping genuine pairs possible. On each question, a candidate $wz$ is eliminated exactly when the question contains $z$. The extra candidate $uv$ can be eliminated only by a question meeting $\{u,v,w\}$. Such a question spends at least one endpoint outside $U$. Thus each reply eliminates at most two same-colour candidates and at most two cross-colour candidates. Since $b\ge 2k-1>2L$, even after $L$ questions both outputs remain possible. This proves the lower bound $k+1=(a+3)/2$.

## Six sites

For a fixed list of at most three questions there is a nonzero common kernel vector in the four-dimensional even-subset space modulo complementation. Represent it by a pair $ij$. If the pair crosses colours, $ih$ and $jh$ have identical replies and different target bits for any third site $h$. Otherwise partition the four remaining sites into two pairs. Their difference is the complement of $ij$, also in the kernel, and their target bits differ because the whole colouring has odd weight. Four fixed questions therefore are necessary.

Adaptively, divide the six sites into three pairs and ask the first two. If both replies are zero, the unknown input is one of the three pairs. Their marking bits have odd total. Either all are one or there are exactly two zero pairs. In the latter case ask a pair selecting one site from each zero pair and invert the answer. In every other branch the input crosses between two known blocks. Match the colouring on those four sites and choose membership of the other two to give an even cut. On six sites any even cut is constant zero or agrees with a pair test by complementation. This gives a third question. Two questions fail by taking zero on the first. The surviving pairs are all pairs within groups of sizes two and four, so the final question fails by the even-class argument above.

## Verification

Run `python3 -IB actors.py | diff -u logs/actors.txt -` in this directory. The [script](actors.py) checks every odd split up to interchange and every input pair for the fixed construction through 30 sites. Through 14 sites it also solves both minimization problems independently. For fixed lists it covers every pair of cases requiring different outputs, branching on all tests separating an uncovered conflict. For adaptive trees it tries every nonconstant first question recursively on both surviving sets with the remaining depth. A dash in the [log](logs/actors.txt) means that minimization was skipped. The unrestricted-size statements above are hand proofs.
