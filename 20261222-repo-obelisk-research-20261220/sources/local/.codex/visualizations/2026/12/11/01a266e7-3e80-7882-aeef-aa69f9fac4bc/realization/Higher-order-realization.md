# How much of a perfect combination must survive?

**Causal Boundary Rigidity · Research note · 11 December 2026**

A family of $m$ perfect matchings can have a unique common center while a second family has none, even though deleting **any one** corresponding matching makes them identical up to simultaneous relabeling. On this family a single global connected-component test decides existence. This gives a sharp separation between order of comparison and computational time.

The unrestricted polynomial-time decision question remains equivalent to P versus NP. The proofs below derive the interface between these claims. These are written arguments with finite checks. No claim of priority or machine formalization is made.

## 1. The operational question

A perfect matching on $2h$ occurrences is a fixed-point-free involution. A flip replaces two of its pairs by either alternative pairing of the same four occurrences. For a list of named matchings $P_1,\ldots,P_m$, ask whether some unrestricted perfect matching $X$ satisfies $d(X,P_i)\le r$ for every $i$, where $d$ counts the fewest flips.

For two matchings $P,Q$ let $c(P,Q)$ count alternating components, including doubled pairs. Then

$$d(P,Q)=h-c(P,Q).$$

A flip increases the component count by at most one. In a component longer than a doubled pair, introduce a missing target pair by flipping the two pairs incident with it. This splits off a doubled pair and increases the count by one. Repeat. This standard distance formula is discussed in [On the flip graphs on perfect matchings of complete graphs and signed reversal graphs](https://bpb-us-w2.wpmucdn.com/sites.udel.edu/dist/d/5653/files/2020/06/FlipGraphPerfectMatchings.pdf).

**Interval lemma.** A block consists of four occurrences. Use bit 0 for $(01)(23)$ and bit 1 for $(02)(13)$ within the block. Write $M(x)$ for the matching on disjoint blocks specified by a binary string $x$. Its distances to other such matchings equal Hamming distance. Suppose anchors $M(a),M(b)$ disagree in $2r$ blocks. Every common radius-$r$ center agrees with their fixed blocks and chooses a bit in every differing block, changing exactly $r$ bits relative to $a$.

Indeed, equality in the triangle inequality puts the center on a shortest path. Every flip on this path must split a component relative to the second anchor. No two components can merge, no doubled pair can be disturbed, and a four-occurrence component admits exactly one splitting flip. This argument excludes all cross-block candidates even when the other input matchings use cross-block pairs.

## 2. A sharp failure of all proper comparisons

The type of a named subfamily is its entire isomorphism class under one simultaneous permutation of its occurrences, preserving each matching name. The list of these types for every proper subset retains even the information about which named subset each type describes. It forgets the identifications of individual occurrences *between* the separately classified subsets.

**Theorem 1.** For each $m\ge3$ there are two lists of $m$ matchings on $8m+16$ occurrences at common radius $m+1$ with the same type on every proper subset. One has exactly one center and the other none. Every proper subfamily of the infeasible list has a center. On all instances in the construction, counting certain connected components decides feasibility in time linear in the explicit input.

### Construction

Write $n=m-1$. Arrange $2n+6$ blocks into $n$ sites with blocks labeled 0 and 1 at each site, followed by three bonus and three unused blocks. Each block still holds four occurrences. Distinguish the **block label** at a site from the **bit value** specifying the internal matching.

Choose signs $s_0,\ldots,s_n$ in $\{0,1\}$. Set $r=n+2$. There are two anchors and $n-1$ further matchings.

* The left anchor $A$ has all bits zero except bit one at block $s_0$ of site 1.
* The right anchor $B$ has all bits one except bit zero at block $1-s_n$ of site $n$.
* Matching $W_i$, for $1\le i<n$, joins site $i$ to site $i+1$. For each label $j$, pair the four occurrences of block $j$ at $i$ with the corresponding occurrences of block $j\oplus s_i$ at $i+1$. On all remaining blocks use bit zero except for the three bonus blocks, where the bit is one.

### Exact count of witnesses

The anchors disagree in $2n+4=2r$ blocks. By the interval lemma a candidate is a binary matching with $r+1=n+3$ ones, including the fixed left one and excluding the fixed right zero.

Let $b$ count its bonus ones. Let $c_i$ count the two block connections at link $i$ for which both incident bits are one. Then

$$d(X,W_i)=r+8-2(b+c_i).$$

To verify this, start with the all-zero matching, at distance $r+1$ from the candidate. The three bonus substitutions change distance by $3-2b$. Connecting two four-occurrence blocks across a link costs two flips if their internal bits agree and three if they disagree. Indeed, their union with the cross pairing has respectively two alternating components or one. Relative to the zero background the increase is two except on a pair of ones, when it is zero. The two connections thus add $4-2c_i$.

Consequently every link requires $b+c_i\ge4$. On the last link $c_{n-1}\le1$ because one terminal block is fixed to zero. Hence $b=3$ and $c_i\ge1$ everywhere. Every site contains a one. Exactly $n$ ones remain after the bonuses, so each site contains exactly one and the unused blocks contain none.

Write $x_i$ for the label of the unique one at site $i$. The remaining conditions are

$$x_1=s_0,\qquad x_{i+1}=x_i\oplus s_i,\qquad x_n=s_n.$$

They determine a unique center for even total parity and give a contradiction for odd total parity. Conversely, these choices realize the distance inequalities exactly whenever the parity is even.

### Why every deletion forgets the answer

Swap the two entire blocks at each site $i$ for which $t_i=1$, preserving the four internal indices. This changes the signs by

$$s_0\mapsto s_0\oplus t_1,\qquad
s_i\mapsto s_i\oplus t_i\oplus t_{i+1},\qquad
s_n\mapsto s_n\oplus t_n.$$

All signs together retain their parity. Delete any one matching and the other signs can all be set to zero. If an anchor is deleted, propagate the swaps from the surviving anchor. If a link is deleted, propagate from each end up to the gap. These permutations preserve every surviving name. Further deletions preserve the same isomorphism.

Compare any odd instance with the all-zero instance. The center of the latter transports to a center of each corresponding proper subfamily of the former. In particular, metric balls in this varying family have no uniform finite Helly bound.

### Why one global comparison suffices on these instances

Form the union of all named matchings. Mark the occurrences in pairs shared by $A$ and $B$. These are precisely the two pinned four-occurrence blocks. The link matchings connect the sites in two strands. Each strand is connected internally because the two distinct internal matchings on any free block connect all four indices, which propagate by the link bijections. In the exceptional case of a strand with only the two pinned blocks, those blocks use opposite internal matchings and together connect the four indices.

The marked blocks lie in different components exactly when the propagated left one reaches the right block *other than* the pinned zero. Thus the number of components containing marks is two for feasibility and one for infeasibility. This uses only the named input matchings. No site labels or signs need be supplied to the algorithm.

**Consequence.** Every representation factoring solely through the separate types of proper subfamilies fails, even with unlimited size and decoding time. A computation retaining shared occurrence identities across its steps escapes this bound. The number of arguments required by an invariant gives no corresponding lower bound on the time to evaluate it.

## 3. A complete polynomial-time invariant exists

With the matching names fixed, regard each occurrence as having one neighbor of every color $i$, namely $P_i(x)$. For each connected component, try each occurrence as root. Number the occurrences in breadth-first discovery order, scanning colors in increasing order. Record the ordered table of neighbor numbers. Choose the lexicographically smallest rooted table, retaining component size, and sort the resulting component records. Append the radius.

Isomorphic inputs give identical codes because a color-preserving isomorphism sends each rooted search to the corresponding rooted search. Conversely a common table exhibits an explicit color-preserving bijection for that component. Matching equal tables gives an isomorphism of the whole input.

For $D$ occurrences this takes polynomial time, with $O(mD^2)$ neighbor visits and polynomial comparison overhead. The code occupies $O(mD\log D)$ bits plus the radius. It preserves global feasibility and every invariant of named matchings under simultaneous occurrence relabeling. Any desired occurrence map can also be retained. It does not canonicalize permutations of the matching names, which are unnecessary for the decision problem.

Thus a polynomial-time representation can retain everything needed for eventual decision. Requiring polynomial-time *evaluation* of the answer changes the question.

## 4. How much must a reusable boundary remember?

A deterministic summary of a prefix is future-sufficient if, given that summary and any additional list of matchings on the same named occurrences at the same radius, a decoder can decide feasibility of the concatenation. This decoder may take unlimited time.

**Theorem 2.** For $t\ge2$, on $D=16t-16$ occurrences a future-sufficient summary requires at least $\binom{2t}{t}$ bits in the worst case. It suffices for the decoder to support continuations of length $t$ in the lower-bound construction.

**Proof.** Use $4t-4=2r$ blocks, $r=2t-2$, and constant zero and one anchors. By the interval lemma all candidates are bit strings of weight $r$. Reserve $2t$ active blocks, $t-2$ fixed ones and $t-2$ fixed zeros. Force a bit to one by adding a center equal to the zero anchor with that bit changed. It lies within radius exactly when that bit is one. To force zero use the one anchor with that bit changed.

Candidates now correspond to $t$-subsets $T$ of the active positions. For each $t$-subset $S$, define a matching with ones at the fixed ones and the active complement of $S$. Its distance from candidate $T$ is

$$2t-2+2-2|T\setminus S|.$$

This exceeds $r$ exactly for $T=S$. Thus one new constraint can exclude any single candidate without affecting the others.

Every subset of the $\binom{2t}{t}$ candidates can remain after a suitable prefix. Prefix lengths can be equalized by repeating an anchor in place of each unused exclusion. Two distinct surviving sets differ on some candidate $T$. Append the $t$ singleton tests forcing the positions in $T$ to one. They leave exactly that candidate if it survives. The two prefixes therefore require distinct summaries. There are $2^{\binom{2t}{t}}$ distinguishable prefix states, giving the bound. $\square$

This is an exponential memory lower bound in the number of occurrences. The prefixes themselves may have exponential length in that parameter. It is **not** a superpolynomial bound in the full input length. For shorter prefixes with exactly $q$ exclusions the same argument gives at least $\log_2\binom{\binom{2t}{t}}{q}$ bits. This is the precise dependence on how much history was allowed.

## 5. A computational lower bound with an explicit restriction

Use $N$ even blocks with constant anchors and radius $N/2$. An input bit $y_{ij}=1$ grants permission to omit a constraint. If it is zero, include the matching with ones only at positions $i,j$. A candidate of weight $N/2$ passes that test exactly when at least one of those two positions is one. Its zero positions therefore form a clique in the graph of permissions. Conversely every clique of size $N/2$ supplies a center.

To encode CLIQUE on $v$ vertices with requested size $k\le v/2$, add $v-2k$ new mutually adjacent vertices adjacent to every original vertex. The new graph has $N=2(v-k)$ vertices. Its maximum clique size is the old size plus $v-2k$. It has a half-size clique exactly when the original graph has a $k$-clique. For $k>v/2$, add $2k-v$ isolated vertices instead, with trivial small cases handled directly.

Every permission input in the reduction is a constant or an original edge bit. It follows that **monotone AND/OR circuits on the permission bits** deciding common realization require superpolynomial size. Indeed for the parameter range of [Alon and Boppana, Theorem 3.9, printed p. 12](https://web.math.princeton.edu/~nalon/PDFS/Publications/The%20monotone%20circuit%20complexity%20of%20Boolean%20functions.pdf#page=12), they require $\exp(\Omega((v/\log v)^{1/3}))$ gates. Substituting the constants and input wires would otherwise give smaller monotone circuits for CLIQUE. This is a transfer of an existing lower bound. It makes no claim about general circuits, arbitrary preprocessing or algorithms using negation.

## 6. The exact remaining question

The same reduction from [CLIQUE, a classical NP-complete problem](https://pages.cs.wisc.edu/~shuchi/courses/787-F09/scribe-notes/lec8.pdf) gives NP-hardness for explicitly listed matchings, since all constrained pairs can simply be listed. Membership in NP follows by supplying the candidate involution and counting its alternating components with each input. Equivalently use Vertex Cover on the complementary graph.

For explicit input $I$, a uniform polynomial-time encoder $E$ and uniform polynomial-time evaluator $F$ with $F(E(I))$ equal to the answer would compose to a polynomial-time algorithm for this NP-complete problem. Conversely, if P equals NP, take $E$ to be the complete code above and solve the decoded instance in polynomial time. Hence their joint existence is equivalent to [P versus NP](https://www.claymath.org/millennium/p-vs-np/).

The distinction is visible in Theorem 1 itself. The missing comparison has the highest possible order, but one traversal reads it. A proof ruling out all polynomial-time evaluators must address algorithms that keep common identities, combine information nonmonotonically and run for time polynomial in the entire history. None of the lower bounds above does that.

## Verification

Run `python3 check.py` using standard Python 3 with assertions enabled. The script constructs actual involutions, checks every one-deletion relabeling against the all-zero instance, exhausts all candidates allowed by the interval lemma for the indicated sizes, and compares witness counts with marked-component counts. It also verifies the individual exclusion probes for $2\le t\le5$. The interval lemma and asymptotic statements rely on the written proofs. See checks.txt for the replay output.

