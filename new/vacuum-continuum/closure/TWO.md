# Two terminal disputes force the entire compiler

The [full challenge theorem](FORCE.md) has a much smaller sufficient experiment. Keep its raw comparisons, legal appends, factor action, singleton service and cost. The choice to execute the addressed turn or abstain can even be an **arbitrary Boolean function** of the current record at no charge. Only the actual next profile and tag must be free of paid products in the optimum. The controller has no access to the underlying order outside that record. A separately priced Boolean output for admission will strengthen the conclusion only on vacuous attempts. Initially allow arbitrary history dependence of the tag.

## The sharp number

For example use these two terminal binary questions, each under its stated promise. All names appear exactly once in each terminal list. Ellipses denote the identical chosen order of the remaining names in both alternatives.

| Decoder's promised pair | Required answer |
|---|---|
| $12\,34\ldots n$ versus $21\,34\ldots n$ | Which order was reached? |
| $34\,12\ldots n$ versus $43\,12\ldots n$ | Which order was reached? |

The decoder gets the row identifier. The updates do not. These are two ordinary F18 product comparisons by [Force](FORCE.md). They must be answered after **any** valid interleaving of appends and relocations yielding either candidate. The other full lists have no terminal requirement. There is no order query on a shorter list.

**Exact threshold.** Allow any nonempty family of these questions, each swapping its own first pair and retaining its own common suffix. Let $I$ be the intersection of the unordered first pairs.

* Even **one** question forces one retained bit beyond the subset, zero paid Boolean products per request at optimum, a path of effective membership changes with the XOR hit rule and positive transport of the bit on every hit after a free recoding. This does not yet force order memory at larger sizes.
* **Every** optimum remembers inversion parity up to a subset offset on **every** history if and only if $I$ is empty. Then even hidden exchanges on occupied pairs are impossible. The examples above suffice. So does a triangle of first pairs with no two disjoint. Conversely arbitrarily many questions can fail if one name is common.
* Two is the minimum number of fixed full-list transposition disputes that can force the complete result. The one-question lower bound below covers exchanges in any two positions. The price counts promise pairs. It says nothing about the cost of testing every history experimentally.

### Proof

One dispute already forces a supplementary bit since both alternatives have the identical full profile. The sorted-path construction with an inversion bit achieves the bound even under the stronger question in Force. In particular the worst product count can be zero, so consider any such minimum.

**Step 1. Both full tag values occur.** For a nontrivial pair command the membership change $h$ at coordinate $i$ is affine in $x,p$. On the full set membership never changes, at either value of $p$. Thus $h$ ignores the tag. Testing the empty set and outside singletons removes its constant and spectator terms. On $11$ it vanishes. Therefore $h$ is zero or $x_i\oplus x_j$. These active pairs make a connected graph by singleton service. This argument uses no assumptions on what the tag records at smaller sizes.

**Step 2. All two-element orders are separated, including histories.** After naming the first disputed pair $1,2$, at subset $\{1,2\}$ append the common suffix of the first challenge. Two histories of opposite orders must already have different tags. Both orders occur, so each has a unique tag. From any two-subset, transport its two entries by hits to $\{1,2\}$. Such a word exists since edge transpositions of a connected graph generate all permutations. Delete the steps swapping two equal occupancy bits in an address permutation, which does not change the evolving subsets. Every remaining step is a hit, independent of $p$. It moves a unique participant into a vacancy. Applying that same word to two opposite orders gives opposite orders at the destination. Consequently every two-subset has two definite opposite tags. In particular this works for the prefixes of any additional question.

**Step 3. Even one common suffix fixes the short records.** For each $j$ in a question's common suffix, the two histories along that suffix have identical membership at each length. If append $j$ had zero coefficient on $p$ in its affine update, the two histories would merge. Thus every append outside $I$ has coefficient one on its legal domain. A single suffix contains at least two names. For any singleton choose one of those names different from it. Hidden variation in the tag would persist after that append, contradicting Step 2. Two such appends exclude hidden variation at empty. Write $r_i$ for the unique singleton tags and $r_0$ for the empty tag.

**Step 4. A single dispute forces flat transport and a path.** On $00$ the list is unchanged. An outside pair exists since $n\ge4$. Both its tags occur and are canonical by Step 2. Thus $t=p'\oplus p$ is independent of $p$. The canonical empty and outside singletons kill all constant and spectator terms. For an active edge the two singleton moves give
$t=(r_i\oplus r_j)(x_i\oplus x_j)$.
For an inactive edge the singletons give $t=0$. Thus $b=p\oplus\bigoplus_i r_i x_i$ is preserved on every relocation. The two-particle star and cycle words in [Force](FORCE.md) consist entirely of hits, yet return an opposite order, contradicting Step 2. This forces a path. No assumption about admission on $11$ has entered.

**Step 5. Determine the order code on pure appends.** Now suppose $I$ is empty. All appends preserve a difference by Step 3. On an unrelocated append history write the affine append rule
$$
b'=b+a_j+\sum_{i\in S} c_{ij}
$$
with binary sums. All singletons now have tag zero, so $a_j=r_0$ for every $j$. Step 2 gives $c_{ij}+c_{ji}=1$. Thus even unobserved full permutations on pure append histories carry inversion parity up to a subset-dependent constant.

We can identify that offset exactly. At two particles the tag, preserved on the connected path, has a common value $u$ on every list in increasing **path** order. Indeed sorted pairs can be slid to any sorted pair without overtaking. Starting from a singleton, appending $j$ to $i$ in this order gives $c_{ij}=u+r_0$ for **all** $i<j$ in path order. For $i>j$ the coefficient is the complement. Hence the rule for every append is the inversion update plus a constant depending only on the previous size. Hit movements preserve relative path order. Induction proves, for every history of size $k$ using only appends and hits,
$$
b=\operatorname{inv}_{\rm path}(w)+ (k+1)r_0+\binom{k}{2}(u+r_0)\pmod2 .
$$

**Step 6. Force the behavior on unpriced attempts.** Suppose a command executes on $11$ at some subset $S$ of size $k$ and tag $p$. Consider the two length-$k$ prefixes of the first dispute. Their path-rank permutations have opposite parity. Transfer each permutation to $S$ using the increasing bijection from the prefix subset to $S$. By Step 5 exactly one transferred list has raw tag opposite to $p$ on pure appends. Call that list $v$.

Purely append the preimage of $v$ under the addressed transposition. This has tag $p$, so the command executes and gives $v$ with tag still $p$ by Step 4. The actual and pure-append histories of $v$ now have opposite bits. Slide $S$ by hits onto the prefix subset. This is possible without changing ranks and with both bits preserved in flat coordinates. Append the question's remaining suffix. Every append preserves differences. A single terminal candidate now has both tags, leaving no possible tag for its rival. Contradiction. This rules out **every** occupied exchange, even on an inactive address pair.

On $00$ either choice acts identically. For example declaring every such attempt admitted changes no recorded output. If admission itself must be an affine output, it is uniquely the membership change $h$. Indeed at the isolated $11$ pair both tags give zero, removing the tag coefficient. At $10$ and $01$ all spectators are allowed with the same answer, killing their coefficients. The affine function of the two remaining bits is fixed by those three values. Thus a refusal-aware interface also attains zero paid products. Step 5 now holds on every history.

**Necessity of empty intersection.** If a name belongs to every first pair, put it first in path order and reset on its append as below. In either candidate it appears in position one or two. A smallest-address append forces a new prefix minimum, and after that name appears in the final order there can be no further minimum. Any reset therefore sees at most one existing participant and forgets a zero bit. All these questions pass while an unqueried exchange collapses.

### Why one dispute can fail, whichever transposition is chosen

Fix any two full candidate lists differing by one transposition. Use a path and the ordinary hit guard. Choose the smallest address in path order to be the first entry $a$ of the first list. If the other list starts with $b\ne a$, put $b$ second in path order. Put the other names in the order of the first list with $a,b$ deleted. If the first names agree, keep the whole first list in path order.

Use the ordinary inversion update except on **append of the smallest path address**. There discard the incoming bit and return $|S|\bmod2$. This is affine and gives the ordinary inversion increment for that address, with the previous tag forgotten. Start with zero and keep the bit unchanged on relocations.

To see why this passes on every history reaching a candidate, the relative order of the live entries never changes on the path. At append number $k$ its rank among the entries so far must therefore equal the rank of the $k$th entry in the corresponding prefix of the final list. Appending at the smallest address is possible only for a new prefix minimum. For the first candidate the only such entry is the first. If the second starts with the same name the same holds. Otherwise it starts with the second smallest $b$ and the only possible later new minimum is $a$. All entries preceding that $a$ in the second list are already in increasing path order by construction. The forgotten tag was zero. Thus the recorder always agrees with inversion parity on both candidates. They have opposite parity, so the challenge passes.

Yet appending the smallest name after either order of two larger ones collapses a genuine distinction. A common continuation can extend this collision to a full list. The controller is width-one and zero-product optimal for that one question. This proves the lower bound against **any choice of a single fixed full-list transposition dispute**. Requiring a non-erasing tag as an extra condition would alter this lower bound.
