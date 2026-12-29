# How many old comparisons can one act settle?

**Sharp bound.** With n ≥ 4 original items, one further comparison can take exactly n(n−1)/2 − 2 original unordered pair answers from individually undetermined to individually forced. No more are possible in the setting below. Every performed comparison in the attaining history can be positive. None of the pairs whose answers become forced has to have been directly compared, even in the final act.

This is about forced facts. The last answer supplies just **one** independent bit. There is no additional firing rule.

## Setting

Start from an arbitrary unknown [F2](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) table on n named items with one positive pair already witnessed by a direct comparison. Count that contact as the first act. The table is symmetric, diagonal zero, with no other promises. Names distinguish occurrences even if their profiles coincide.

A direct call compares two existing items and retains its bit. A positive call appends their XOR as a new item and keeps the inputs. Silent calls need add nothing. Also allowing a silent copy of the target would not change the bound. Use the bilinear [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) comparison throughout. Only these actual products and the original items can be operands. The unrestricted mathematical availability of an XOR expression alone does not put it in this list. This is a conditional test of the witnessed, adding interpretation, with no extra observations. In particular we do not give the process a free label telling it whether a product has an old meaning.

For each named history compare all initial tables giving that same sequence of replies to those calls. Choices may depend on the preceding answers, not on hidden table bits. A question is forced if its answer is the same in all compatible worlds, as in [F16](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md). The claim is about possible histories. It supplies no reason to take a step.

## Four items by hand

Let the initial names be a,b,c,x. Every call in the following list returned 1. The first two give u=a+b and v=b+c. The third gives l=u+x. Use two letters for an original comparison.

| Actual operands | Answer in original bits |
|---|---|
| a,b | ab |
| b,c | bc |
| u,x | ax + bx |
| v,x | bx + cx |
| l,c | ac + 1 + cx |
| u,c | ac + 1 |

All additions of bits are XOR. After the first five calls there are exactly two possibilities.

| ac | ax | bx | cx | What the last call would return |
|---|---|---|---|---|
| 0 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 1 | 0 |

Every one of these four original answers is still free. One positive comparison between u and c settles all four, **including the positive answer bx**. No call ever compared b directly with x. A record that lets us recover bx is not evidence that this pair was directly tested.

[Last.obl](Last.obl) starts with all 16 tables satisfying ab=bc=1. It checks the four free and four forced verdicts, the final question, and the linear recovery test. The last two judgments on the unrestricted formulas check an algebraic transformation. Only the positive prefix is used to claim that the operand l exists. [Establish.py](Establish.py) rebuilds the input cases and checks the actual formation of the operands separately.

## Construction at all sizes

Write m=n(n−1)/2. Use a,b,c and extra items xᵢ. The actual table connects b to everyone and all extra items to each other. Every other off-diagonal answer is zero. No distinct-profile promise is made.

1. Compare a,b and b,c as above. Keep u=a+b and v=b+c.
2. For every i compare u and v separately with xᵢ. Keep lᵢ=u+xᵢ and rᵢ=v+xᵢ.
3. Compare each lᵢ with c. For i<j compare lᵢ with rⱼ.
4. Finally compare u with c.

In this world **all** answers are 1. Put t=ac. Through step 3 the two comparisons in step 2 give axᵢ=cxᵢ and bxᵢ=1+axᵢ. The answer to lᵢ,c gives cxᵢ=t. For i<j the answer to lᵢ,rⱼ is

    B(u,v) + B(u,xⱼ) + B(xᵢ,v) + B(xᵢ,xⱼ) = t + 1 + 1 + B(xᵢ,xⱼ).

Thus B(xᵢ,xⱼ)=1+t. Both choices of t realize this whole prefix. Every original comparison other than ab and bc reverses between these worlds. The final call gives 1+t and selects the stated one. There are exactly m calls including the first witness. Every call after that witness contributes an independent constraint. Indeed there are m−1 remaining unknown bits, the system is linear, and the final answer table is unique.

## Why m−1 is impossible once n ≥ 4

Let ab be the witnessed 1. A fixed transcript gives affine binary equations on the original entries. Expand each item recursively into its formal anchor sum. Even adaptive calls impose linear constraints along this fixed path. The already witnessed positive bit ensures there is no remaining nonzero-table exclusion. If one last bit settles all m−1 other entries, the prior solutions must be exactly two tables. One new linear equation with a unique solution can cut the dimension only from one to zero. Since every other answer was free, those tables differ on every edge except ab.

Group a,b together and put each other original item in its own group. The difference table is 1 between different groups and 0 within a group. Now track, for each item in the common history, its group label or a zero symbol.

* Originals start with their group. Two distinct nonzero labels cannot have been compared. Doing so would already have distinguished the two worlds.
* In a product, two equal labels cancel. Zero plus a label gives that label. Thus each realized item still carries just zero or one group.
* For **any** symmetric silent-diagonal switches between groups, the change in a performed answer is the switch between the operands' labels, or zero if either label is zero. This follows by bilinearity and the same cancellation. Hence all such switches leave the entire prefix unchanged.

There are n−1 groups. Already at n=4 their pairwise switches give three independent invisible bits, contradicting the one remaining bit. This proves the bound. [Switch.lean](Switch.lean) checks the central implication for arbitrary original and group types. `Clean` requires all internal product comparisons to have the same answer under the all-groups switch. The common witnessed history ensures this by construction. The dimension argument and the attaining family are written proofs.

At three items, comparing a+b with x and then a with x can settle both ax and bx on that final call. At two items the witness has already settled the table. Admitting arbitrary unperformed fusions as operands invalidates the group induction. For instance at four items with only ab fixed, the four equations ax+bx, ac+bc, ax+ac and ax+cx connect all five unknown bits. The latter two can use the freely supplied sums x+c and a+c. A final bit can then settle all five.

## Independent exact search

For two candidate tables D,E start with the original items. Repeatedly add the sum of each pair that compares positively in both. Use formal supports, so this closure is finite. All calls with equal answers on the resulting set can coexist in a common prefix by performing the positive formations first and retaining all inputs. Conversely no common prefix can produce another support. Consequently the two tables can be the exact last two possibilities iff the span of the agreeing measurement equations has rank m−1. The disagreement count is then attainable by asking any pair on which the tables differ. This also gives an upper bound for the search over histories, since any final acquisition that resolves some free entries distinguishes two prior tables differing on at least those entries. For a search for a smaller target that last observation alone would not justify requiring rank m−1. Here the only possible improvements over the exhibited maxima settle every remaining bit, so the two-table search suffices.

The [search](Establish.py) ranges over every pair with the initial ab witness through n=5. It checks the attaining construction by direct formation and rank through selected sizes up to 40. It uses neither probabilities nor an assumed autonomous selection law.
