# Two terminal disputes force the entire compiler

The [full challenge theorem](FORCE.md) has a much smaller sufficient experiment. Keep its raw comparisons, legal appends, factor action, singleton service and cost. Require **the admission bit too** in the free outputs of each relocation command, as in a refusal-aware interface. This removes a loophole involving silent exchanges on longer lists. Do not require the tag to be a function of the current list. Allow arbitrary history dependence through the current record.

## The sharp number

Ask just the following two binary questions, each under its stated promise. All names appear exactly once in each terminal list. Ellipses denote the identical chosen order of the remaining names in both alternatives.

| Decoder's promised pair | Required answer |
|---|---|
| $12\,34\ldots n$ versus $21\,34\ldots n$ | Which order was reached? |
| $34\,12\ldots n$ versus $43\,12\ldots n$ | Which order was reached? |

The decoder gets the row identifier. The updates do not. These are two ordinary F18 product comparisons by [Force](FORCE.md). They must be answered after **any** valid interleaving of appends and relocations yielding either candidate. The other full lists have no terminal requirement. There is no order query on a shorter list.

**Theorem.** The optimum is one retained bit beyond the subset and zero paid Boolean products per request. Every optimum preserves the order parity on **every** list. Its effective commands have guard exactly $x_i\oplus x_j$, act on a path, and transport the tag positively after an affine recoding. This holds for any two such disputes swapping the first pair, with disjoint first pairs. Two is minimal among fixed full-list binary disputes differing by one transposition if the goal is to force this conclusion for every optimal recorder. The count refers to promise pairs, not the number of wires or whole experimental runs.

### Proof

One dispute already forces a supplementary bit since both alternatives have the identical full profile. The sorted-path construction with an inversion bit achieves the bound even under the stronger question in Force. In particular the worst product count can be zero, so consider any such minimum.

**Step 1. Both full tag values occur.** For a nontrivial pair command the membership change $h$ at coordinate $i$ is affine in $x,p$. On the full set membership never changes, at either value of $p$. Thus $h$ ignores the tag. Testing the empty set and outside singletons removes its constant and spectator terms. On $11$ it vanishes. Therefore $h$ is zero or $x_i\oplus x_j$. These active pairs make a connected graph by singleton service. This argument uses no assumptions on what the tag records at smaller sizes.

**Step 2. All two-element orders are separated, including histories.** At subset $\{1,2\}$ append the common suffix of the first challenge. Two histories of opposite orders must already have different tags. Both orders occur, so each has a unique tag. From any two-subset, transport its two entries by hits to $\{1,2\}$. Such a word exists since edge transpositions of a connected graph generate all permutations. Delete the steps swapping two equal occupancy bits in an address permutation, which does not change the evolving subsets. Every remaining step is a hit, independent of $p$. It moves a unique participant into a vacancy. Applying that same word to two opposite orders gives opposite orders at the destination. Consequently every two-subset has two definite opposite tags. In particular the tag distinguishes the two prefixes of the second question too.

**Step 3. No append can erase a difference.** For each $j$ choose a question in which $j$ is in the common suffix. The two histories along that suffix have identical membership at each length. If append $j$ had zero coefficient on $p$ in its affine update, the two histories would merge. Thus **every** legal append has coefficient one. Any hidden tag variation on a singleton or the empty set would persist to a two-subset, which Step 2 forbids. The canonical singleton values $r_i$ and the empty value $r_0$ are forced.

**Step 4. Relocations have a flat update and cannot secretly reorder.** On $00$, the current list is unchanged. An outside pair exists since $n\ge4$. Both its tags occur and are canonical by Step 2. Thus $t=p'\oplus p$ is independent of $p$. The canonical empty and outside singletons kill all constant and spectator terms. For an active edge the two singleton moves give
$t=(r_i\oplus r_j)(x_i\oplus x_j)$.
For an inactive edge the singletons give $t=0$. On the isolated two-subset $\{i,j\}$ this tag cannot change. Executing a swap there would reverse a distinguished pair, so the admission bit must vanish for both tags. Affinity removes its tag coefficient. Its value on **every** $10$ and $01$ is the presence of the edge by Step 1, killing the spectator coefficients and equating the two remaining slopes. Its value at $11$ for the isolated pair kills any remaining ambiguity. The guard is exactly $h$. This is where we use a priced refusal output. The effects on $00$ alone would otherwise leave room to journal a vacuous attempt. After adding $\bigoplus r_i x_i$ to the tag, all moves preserve it. The two-particle star and cycle words in Force contradict Step 2 on any nonpath connected graph.

**Step 5. Rigidity even on the unqueried orders.** Call the flat tag $b$. On an unrelocated append history write the affine append rule
$$
b'=b+a_j+\sum_{i\in S} c_{ij}
$$
with binary sums. All singletons now have tag zero, so $a_j=r_0$ for every $j$. Step 2 gives $c_{ij}+c_{ji}=1$. Thus even unobserved full permutations on pure append histories carry inversion parity up to a subset-dependent constant.

For histories with interleaved moves a final check is necessary. At two particles the tag, preserved on the connected path, has a common value $u$ on every list in increasing **path** order. Indeed sorted pairs can be slid to any sorted pair without overtaking. Starting from a singleton, appending $j$ to $i$ in this order gives $c_{ij}=u+r_0$ for **all** $i<j$ in path order. For $i>j$ the coefficient is the complement. Hence the rule for every append is the inversion update plus a constant depending only on the previous size. Hit movements preserve relative path order. Induction proves, for any history of size $k$,
$$
b=\operatorname{inv}_{\rm path}(w)+ (k+1)r_0+\binom{k}{2}(u+r_0)\pmod2 .
$$
This proves the conclusion after composition. Neither covariance of a hidden label nor a common phase was prescribed.

### Why one dispute can fail, whichever transposition is chosen

Fix any two full candidate lists differing by one transposition. Use a path and the ordinary hit guard. Choose the smallest address in path order to be the first entry $a$ of the first list. If the other list starts with $b\ne a$, put $b$ second in path order. Put the other names in the order of the first list with $a,b$ deleted. If the first names agree, keep the whole first list in path order.

Use the ordinary inversion update except on **append of the smallest path address**. There discard the incoming bit and return $|S|\bmod2$. This is affine and gives the ordinary inversion increment for that address, with the previous tag forgotten. Start with zero and keep the bit unchanged on relocations.

To see why this passes on every history reaching a candidate, the relative order of the live entries never changes on the path. At append number $k$ its rank among the entries so far must therefore equal the rank of the $k$th entry in the corresponding prefix of the final list. Appending at the smallest address is possible only for a new prefix minimum. For the first candidate the only such entry is the first. If the second starts with the same name the same holds. Otherwise it starts with the second smallest $b$ and the only possible later new minimum is $a$. All entries preceding that $a$ in the second list are already in increasing path order by construction. The forgotten tag was zero. Thus the recorder always agrees with inversion parity on both candidates. They have opposite parity, so the challenge passes.

Yet appending the smallest name after either order of two larger ones collapses a genuine distinction. A common continuation can extend this collision to a full list. The controller is width-one and zero-product optimal for that one question. This proves the lower bound against **any choice of a single fixed full-list transposition dispute**. Requiring a non-erasing tag as an extra condition would alter this lower bound.
