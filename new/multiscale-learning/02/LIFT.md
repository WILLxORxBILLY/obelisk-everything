# I · Learning all future joint answers on one live register

## Contract and result

Start with the binary alternating comparison and the F18 update of an ordered grade pair, y ← y + B(x,y)x. A preparation supplies n separate ordered triples with all eight incidence patterns independently attainable. Put c=B(x,y), h=B(x,z), t=B(y,z). A, B, D mean z→y, y→z, x→y respectively. These toggle c by ht, h by ct and t by ch respectively. This follows by bilinearity and self-silence. The eight E preparations in native.py witness attainability. We never need a real scalar product or a probability law for this part.

A command applies one letter synchronously to a named mask of triples. The mask family covers all sites. Each of the three letters is available on every mask. Only the joint bit p = Σ(1+t) is visible, including at time zero. All sums here are binary. A paid read is nondestructive. There are no internal hits, identity or timing side channels. The k distinct membership patterns are the **atoms**. A mask costs one public command and as many local attempts as it has sites. These are simultaneous logical operations. Independent preparation, command delivery and joint access are premises.

**Theorem.** The coarsest state predicting p on every future word is p together with three bits per atom

    L = Σ ht,     R = Σ ct,     Z = Σ ch.

With at least two sites in every atom, all 3k+1 bits are independent. They can be learned in **3k+1 joint reads, at most 10k commands**, on one live bank, returning every grade exactly. This holds even if no atom is separately addressable. The experiments simultaneously span every shorter horizon at its optimal rank. For independent disjoint block buttons the exact worst-case restoring prices are **8k** commands to return every triple's incidences, **10k** to return ordered grades, including adaptive strategies. The weaker promise to restore only the predictive quotient is outside these two lower bounds.

## Closure and attainment

Use simultaneous updates on selected atoms and XOR the indicated increments to the single global p.

| letter | L′ | R′ | Z′ | Δp |
|---|---|---|---|---|
| A | L | R+L | Z+L | 0 |
| B | L+R | R | Z+R | 0 |
| D | L+Z | R+Z | Z | Z |

For example c′t=ct+ht². Each update is linear and involutive on the lift. Merging sums the three coordinates across children. It commutes with common updates, reversed words and all public reads by induction. Inactive incidences may still move grades. In the earlier active-only contract L+R+Z equals the known block-size parity, which explains the previous two-bit price. In general this is the hidden active-count parity.

An explicit collision even with all three first moments is the single block [000,000,000] versus [100,010,110]. Both sums of c,h,t vanish. Only the second side flips p under D. One-site lifts L+2R+4Z+8(1+t) are {0,1,2,4+8,7,8}. Their pairwise sums exhaust all 16 codes. Pad with 001. In a singleton, L,R,Z have five choices and only 000 allows either local d=1+t. Thus with u singleton atoms the class count is

    2 · 5ᵘ · 8^(k−u) − [u=k] · 4ᵘ.

Minimality follows from the observations below. In particular arbitrary future splitting from l into k nonsingleton atoms requires exactly 3(k−l) repair bits. Child triples of sums except one per parent suffice. All fibres have that size in bits. Ignoring a split and applying a private D fails on two children with cancelling Z.

## Exact horizon spectrum

Let V_j be the binary span on atoms of incidence vectors of nonempty intersections of at most j masks, r_j its rank. Write fL for Σ f_i L_i, etc. At depth d the span of all reply functions has the following basis spaces, in direct sum with p.

| d | additional space | total dimension b(d) |
|---|---|---|
| 0 | zero | 1 |
| 1 | V₁ Z | 1+r₁ |
| 2 | V₁ Z, V₂ L, V₂ R | 1+r₁+2r₂ |
| ≥3 | V_d L, V_d R, V_d Z | 1+3r_d |

Indeed pull a linear reply back by a letter on mask M and XOR with the original. From p only D contributes, giving MZ. From f times one coordinate, any different letter gives fM times its own coordinate (A means L, B means R, D means Z). A repeated coordinate gives zero. Thus nonzero iterated differences are exactly paths ending chronologically in D with no equal neighboring letters. Each difference is a combination of actual subword replies. Expansion of each pullback as identity plus difference proves the converse. Reuse a mask to pad short intersections. Every prescribed first letter can reach D in any length ≥3.

The eventual intersection span has rank k. To isolate an atom multiply its required mask indicators and the complements of all others, then expand. At least one required mask occurs. This proves minimality even for singleton atoms, where the one-site lift set spans all four coordinates. For nonsingletons the number of depth-d classes is exactly 2^b(d). For all nonempty subsets of r buttons as addresses, k=2^r−1 and r_j is the sum of binomial coefficients of orders 1 through min(j,r), by triangular inclusion. For r≥3 the last required distinctions first appear at depth r. A witness sets L=1 on every atom against the zero state, leaving p,R,Z zero. Each lower intersection contains an even number of atoms.

A quantitative Dec21 version uses uniform **accounting over attained codes** with nonsingletons and the answer panel consisting of a basis of 3k+1 signed tests adapted to the filtration. Project P onto the depth-d record. For each later basis sign S, averaging over a fibre cancels it by translation. Multiplication by S is an isometry and P S P=0. Thus for the leak operator (I−P) S P the squared defect is identity on ran P. For an already visible test it is zero. The mean squared signed-answer loss on that panel is exactly 1−b(d)/(3k+1). Other panels, distributions and restricted preparations have their own prices.

## A linear-length experiment with exact grade return

Choose independent intersection columns greedily by degree then lexicographic order of sorted mask lists. The k chosen lists form a down-set on nonempty sublists. If a rejected sublist were expanded by the missing factors, its dependence on earlier columns would expand into earlier columns too. Repeated factors disappear, reducing degree. In a tie, adjoining common disjoint factors preserves lexicographic order. This proves the prefix pruning in trie.py.

For each chosen list S of length n take three chronological words with first letter a in {A,B,D}.

* n=1. Use AD, BD, D on the only mask.
* n=2. Use AD, BD on the two masks and DAD on the first, second, second.
* n≥3. Use the cyclic stream A,B,D,A,… starting at a for n−2 positions. Append A unless the last letter was A, in which case append B. Finish with D. Use the list in order.

The all-differences term contributes exactly the desired coordinate on S. Other terms involve proper sublists, except for the extra DAD on pairs, where deleting an occurrence can also give a repeated D (zero) or a singleton. This yields a triangular basis with p. At depth two the pair tests AD and BD already provide the two new coordinates. At depth three the pair Z and all triple coordinates complete the claimed increment. At greater depths add exactly the three new coordinates per chosen list. Thus the same tree works for every horizon. Depth measures the reduced path from the initial state, excluding completed excursions.

Walk the prefix tree depth first, undoing every edge with that same physical command. Take p once at the root and once on first arrival at each test node. Every prefix uses a chosen mask list after collapsing repeats. A singleton accounts for at most A,B,D,AD,BD. For a longer list the pure cyclic prefixes give three words. A penultimate alteration adds at most one (B followed by A). Terminal suffixes on lists of length ≥3 replace the three cyclic final triples ABD, BDA, DAB by ABD, BAD, DAD, adding at most two. A pair adds AD and the repeated-mask DAD beyond cyclic prefixes and the alteration. Hence every nonsingleton list accounts for ≤6 nodes if extendable and ≤4 if terminal (three full words, plus DA on a terminal pair).

At least half the nonsingleton lists are terminal. Group by the first two entries. The remaining tails form a finite down-set including the empty tail. In any such set at least half the tails have no larger-index extension. Induct on the ground set, splitting on presence of the least index and removing it. Terminal status is preserved within both subfamilies except possibly for the empty tail in the absent family. That exception requires the absent family to contain only the empty tail, hence the entire family has size at most two, which works directly. Thus there are at most 5k edges and at most 10k commands. The k=1 case already saturates this uniform coefficient for grade restoration.

## Why adaptive restoration costs 8 or 10 per independent block

Assume at least two sites per block and disjoint commands. Follow the transcript on which every read is zero. The path is fixed even for an adaptive controller. If its reply rows lack full rank then a distinct attainable code in the nullspace follows the same path. Therefore it takes at least 3k+1 replies there. For each block consider two identical copies of **any** starting pattern with 001 padding everywhere else. The padding has permanently fixed incidences and d=0. These banks all follow the zero path. Its word in each block must therefore restore every local pattern, and every actual grade triple if so promised.

On the four active patterns label 111,011,101,110 as 0,A,B,D. Each letter exchanges 0 with its namesake. A returned permutation has even length. The initial labels successively occupying slot D must visit all four. Indeed each change of p is the difference of two such slot indicators, hence visiting v labels contributes rank at most v−1. Inactive patterns contribute zero changes. By full rank every block needs three. The slot changes only on D. A closed walk visiting four labels requires at least four changes. Consecutive D letters cancel as permutations but can still give a useful read. To count correctly, group runs of D cyclically. Each run visits just two labels and leaves either its entry or its other endpoint. With j runs at most j+1 distinct labels occur. If j=3 and four labels occur, every run must expose a new endpoint, so no run may leave for an earlier label. Closure then forces **all three** runs to have even length, costing at least 6 D plus 3 separators. Thus at length ≤8 we need four runs and four separators, exactly alternating.

Up to rotating the word to start at a separator, checking the 16 choices gives only ADBDADBD and BDADBDAD (Lift.alternating). Rotation preserves closure and the visit count because a closed permutation merely relabels the start. Both work for incidences. The four distinct rotations all fail on independent grades with incidence 001. Here D is silent and A,B are the two elementary additions on y,z. Two repetitions of AB or BA have order three. In E the first cycle takes (1,8,128) to (1,128,136). Odd lengths cannot restore all incidences. This proves the grade lower bound of ten.

For the incidence cycle read after the first three D letters. Their incremental changes have coefficient masks 5,3,2 on (L,R,Z) with low bit first. For the grade cycle DADBDDBDAD they are 4,1,3. Both lists have rank three. The second cycle is a word followed by its reverse, so every ordered grade returns. For successive blocks reuse the original p as the baseline. Independent enumeration finds four qualifying incidence words of length eight and thirty grade words of length ten. See spectrum.json and native.json.

## Resource boundary

A deterministic state-space implementation needs 3k+1 binary cells on the full domain, 2h local XORs for a mask of h atoms and another h XORs into p on D. The maps are their own inverses. A binary predictive transducer needs exactly the class count above and can use the same factored update. A threshold circuit implements each XOR by two threshold tests on the sum (≥1 and ≥2) and a third threshold on their difference, at most three layers per XOR stage. With a balanced parity tree the extra D depth is at most three times ceil(log₂(h+1)). The command decoder and addressing are common services. Raw ingress costs three two-input ANDs and a complement per site plus reductions, or use the joint experiment with no individual comparisons exposed. A direct joint-bit evaluation from n native triples needs n t comparisons, n complements and n−1 XORs, reducible to one fixed parity offset and n−1 XORs. A complete acquisition costs that per tap plus Σ |mask| over traversed commands. The tree, masks and linear decoder are static apparatus. A dense response inverse costs at most b(b−1) XORs and b² stored bits for b=3k+1, plus the b held replies. It can be precomputed by elimination. None of these models is given the unknown initial code for free.
