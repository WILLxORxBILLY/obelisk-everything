# The reduction in one system of equations

The following derivation is the common mathematical core I use to compare the six studies. It also explains why forcing every study into a single scalar cost would remove essential information.

## 1. Start before the choice of a record

Consider a finite family of possible cases $X$. A case can be a world, history, preparation, current menu, decorated junction, or a pair of such objects. No order or probability is required. A question $q$ determines what replies are acceptable. A supplier sees $e(x)$ and a receiver already has $s(x)$. Both are arbitrary information maps. Include the question in $s$ when it is known to the receiver. Put $A_x$ for the acceptable replies in the case. If choices in different contexts must agree, specify as the reply a single strategy for the entire family, tested in each case by restriction. Cases forbidden by the contract are removed from $X$.

Suppose an encoder sends a label $m(e(x))$. For every received pair $(s,l)$ there is a nonempty set of legal replies precisely when
$$
 \bigcap_{x:\ s(x)=s,\ m(e(x))=l} A_x\ne\varnothing .
$$
An empty fibre requires no reply. Necessity is the single value of the decoder. For sufficiency choose one member of each required intersection. This puts the side information on the correct side of the cut. If a context is hidden from the encoder, two occurrences with the same $e(x)$ cannot be assigned different labels.

**The exact obstruction.** Form a hypergraph on possible encoder views. For each fixed receiver view take every minimal collection of cases with empty common reply. Put a hyperedge on the set of encoder views appearing in that collection. A valid message is exactly a coloring in which no edge is monochromatic. A one-vertex edge is impossibility at any message size. If all edges are avoided, a bad received fibre would itself contain a minimal bad collection by finiteness. This is the converse. Thus the minimum number of symbols is the chromatic number with this convention. For unique answers, bad collections always contain a bad pair. The hypergraph reduces to the conflict graph, including possible loops. For allowed-answer sets $\{a,b\},\{b,c\},\{a,c\}$ each pair agrees on a possible answer and their triple does not. A pair graph would miss the entire obstruction.

For arbitrary literal questions $p$ on encoder views, a fixed selection works iff it intersects, for every hyperedge $H$, the set of questions nonconstant on $H$. For a query tree, restrict to the views that survive each reply. End at a node exactly when its surviving set contains no full hyperedge. With available set $V$ of views, the minimum worst-case depth is consequently
$$
 d(V)=1+\min_{p\ \mathrm{splits}\ V}\max_y d(V\cap p^{-1}(y)),
$$
with zero for a legal leaf and infinity for an unresolved node lacking a split. The recurrence assumes nondestructive repeatable queries. With destructive tests the post-test states and available operations must be included. This is why the acquisition result in P008 is an additional theorem.

## 2. Add the need to use the result again

Take one finite state set $X$, total actions $f_a$, and a required set of answers $A(x,c)$ under each receiver context $c$. We now require a deterministic state encoding $r$ of the current source state and update functions on its image. A partition of $X$ is a sufficient autonomous encoding exactly when

1. each block has a common answer for each context, and
2. for each command, the image of a block is contained in a block.

Only the second condition is new. It follows by applying one update to the shared label. Conversely use the destination block as the update and the first condition to choose its answers. The same test applies to binary composition by demanding a unique destination block for every rectangle of two input blocks. If all pairs can compose, this is equivalent to testing left and right substitutions separately.

This is an exact finite optimization problem. Use Boolean variables $E_{xy}$, with reflexivity, symmetry, transitivity and implications $E_{xy}\Rightarrow E_{f_ax,f_ay}$. For each forbidden hyperedge with vertices $x_0,\ldots,x_s$ impose $\bigvee_{i>0}\neg E_{x_0x_i}$. Add $k$ colors that coincide exactly on $E$ to test a size cap. This turns “force the merger” into a definite calculation. Start with the suggested equalities, close under the positive implications, and look for a collapsed edge. If none is collapsed, that very closure is a working equivalence when no size cap is imposed. A search over colorings is still needed to optimize the number of blocks.

For unique total answers there is a simplification. Let $q$ collect all current answers and set
$$
 x\equiv y\quad\Longleftrightarrow\quad q(f_wx)=q(f_wy)\quad\text{for every permitted word }w.
$$
This is an equivalence and is preserved by every action, because prefixing it yields another word. It is sufficient by the empty word, and every sufficient congruence refines it by induction. Thus one greatest valid equivalence exists. This is the exact reason why future equality produces a canonical minimal state in this regime. With set-valued replies there may be several incomparable optimal partitions. In the three-set example any pair may merge alone, all may not. A finite machine carrying hidden history over the same visible source need not be a function of that source. Counting such implementations requires the additional degrees of freedom in the next step.

## 3. Preserve composition, erase distinctions, or spend dimensions

There are three different extensions of the same operational test.

**Identity under all interactions.** For a binary relation $B$, rows record all supplied probe replies. Replace each row by its values on the larger set of legal expression contexts. The induced equivalence is the largest congruence invisible in those contexts. If a source asks for equality of bearers before profile reduction, this equivalence cannot establish it without extensionality. If a finite dynamical source has a deterministic report, repeated refinement $Q_{t+1}(x)=(q(x),(Q_t(f_ax))_a)$ terminates in at most $|X|-|Q_0|$ strict refinements. This gives a finite witness for any failed equivalence.

**Reversibility.** A command merging $x,y$ can be harmless if they were already equivalent. For distinct classes it may force a growing reserve. With a horizon, take the partition for the remaining length. Under one command all predecessor dimensions going into a specified class add, since a unitary preserves the orthogonality previously forced by suffixes. Different commanded actions can reuse destinations, giving a maximum. Short runs still occupy their old slots, adding a further option that merely forgets the longest tests. The [attainment proof](studies/Reversible.md) constructs nested permutations. This changes the state count even when the future quotient never changes again.

**Probability.** If the report is a law, unequal rows need not be orthogonal. The rank of the word matrix is a linear minimum. A physical realization imposes positivity and one update per letter. The [stationary theorem](Carrier.md) reduces exact all-word agreement to a finite length once dimensions are fixed. For approximate agreements the original data-processing inequalities remain necessary. The finite-length exact-zero argument cannot be reused without bounding amplification of small errors.

## 4. How to tell which arguments actually overlap

For two unique-answer records $r,s$ on the same cases, write $r\succeq s$ if $s$ is a function of $r$. This is equivalent to $\ker r\subseteq\ker s$ when kernels mean equality relations. The joint record has equivalence $\ker r\cap\ker s$. A minimum supplementary alphabet for adding $s$ to $r$ has size
$$
 N(s\mid r)=\max_u|\{s(x):r(x)=u\}|.
$$
Lower bound by one fibre. Attain it by numbering distinct second answers within each first fibre. Reuse across fibres is allowed because the decoder sees the first answer. This proves the operational reduction criterion without a probability distribution.

For a family of unique-answer questions let $D(q)$ be the pairs it separates. Then $D(r,s)=D(r)\cup D(s)$. A question is redundant exactly when its separated pairs are already covered. The polarity between a set of retained questions and the pairs on which they all agree reverses inclusion. Applying this operation twice closes a family under all questions constant on its common fibres. This is one precise logical sense of orthogonality between a test and an unresolved difference.

In a linear setting, joint rank obeys another formula. For row spans $U,W$, the overlap is $\dim(U\cap W)$, giving $\dim(U+W)=\dim U+\dim W-\dim(U\cap W)$. A zero intersection makes the linear information additive. Orthogonality under a specified pairing instead demands the pairing vanish on $U\times W$. In an alternating space a nonzero isotropic line is orthogonal to itself. In a symplectic plane two independent basis lines can pair to one. Thus independence and this geometric notion of orthogonality fail in both directions. Statistical independence is yet another condition, requiring a law. With a uniform bit $X$, the pair $X,X$ is perfectly dependent even if encoded in different orthogonal physical registers.

The six sessions repeatedly move between these meanings. For each transfer the question is which objects, substitutions and readouts are held fixed. When a cost, symmetry or state count changes under that move, both models belong in the derivation.
