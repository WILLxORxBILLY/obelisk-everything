# What must leak while loading nine labels?

Consider the [optimal spread address](Carry.md) at the opening. The unknown grade x is any of the 135 nonzero singular grades. Use deterministic adaptive questions $B(a,x)$, with a any charged grade. The reader must output the exact label. The complete transcript includes every actor and answer, so the binary answer path determines it. The cost here concerns leakage to a party seeing that path. Another party receiving only the final label sees a different record.

**At least 30 grades are identified exactly by their transcripts.** This is attainable. At a worst-case budget of seven reads the minimum is 36. Six reads cannot suffice. There must be at least 80 distinct transcripts in either feasible budget. The minimum number of individual reads summed over the 135 inputs is 836. The controls count questions and assume the charged bank and routing are available.

For a separately declared equal count of these inputs, the **largest possible remaining entropy** given the full transcript is
$$
               \frac{112+7\log_2 7}{135}\quad\text{bits}.
$$
Thus the minimum transcript entropy is about 6.102 bits, although the final label alone has entropy $\log_2 9$. A seven-read tree attains both maximum remaining entropy and minimum total reads. Every entropy maximizer identifies **at least 48 grades** uniquely. Optimizing average ambiguity and minimizing complete disclosures lead to different experiments even before transport.

## Exact decision argument

Use [the exhaustive recurrence](opening.py) on the nonempty set X of grades consistent with a prefix and the remaining depth d. Stop if X has one label. Splitting such a leaf cannot improve any objective. Otherwise try every charged actor with both sons nonempty. Constant branches are dispensable. Each informative actor is independent of the earlier actors since their linear readings are already fixed. Hence eight levels cover unrestricted trees. At depth zero a mixed leaf is infeasible.

At a pure leaf of size n record singleton count $[n=1]$, product $n^n$, total reads zero, leaf count one and depth zero. At a split add singleton and leaf counts, multiply products, add total reads plus $|X|$ and take one plus maximum depth. Product maximization exactly maximizes remaining entropy by taking the base-two logarithm and dividing by 135. Optimize each objective first in a separate traversal of the same finite recursion. For the entropy objective break ties by fewest singletons, then fewest total reads. For additive objectives and positive products these tie rules compose by independent child replacement. For depth only its primary optimum is needed.

Every nine-label safe partition of this domain is a spread. [Transport enumeration](carry.py) puts them in one orbit. Words stabilizing the opening spread permute the labels and preserve all costs. The replay constructs the stabilizer from the eight actual turns by the same orbit representatives as the group-order check. It is transitive on the 120 first readers. Mask 1 therefore suffices at the root. Its hit and miss branches necessarily expose at least 14 and 16 singletons respectively. Subgroups fixing the earlier readers give two second-reader representatives and at most ten third-reader representatives. Deeper splits are tested directly, merging only identical unordered splits.

[Exact witnesses](opening.json) include every actor, hit, miss and terminal fibre. The 30-disclosure tree has 30 singleton leaves, 47 pairs, one triple and two quadruples. The seven-read 36-disclosure tree has 38 pairs, one triple and five quadruples beside the singletons. The entropy witness has 48 singletons, 24 pairs, eight quadruples and one seven-element leaf. Its 81 leaves produce the stated information product. The [replay](opening.log) evaluates every input and rejects the three controls exchanging the first hit and miss branches. The 80-leaf bound also excludes six reads by elementary counting. No distribution of experienced grades or free erasure of the opening transcript follows.
