# What does an irreversible encounter cost?

[Interactive 3D models](Index.html) · [Exact verifier](check.py) · [Results](results.log) · [Machine tables](lifts.json) · [Counts to step 40](counts.json)

Three different demands give three answers. A final test can discard almost everything. A representation capable of continuing every experiment may have to keep everything. A machine that makes a visibly irreversible rule reversible internally must pay for the collisions. These demands are logically separate.

## The Transport Dichotomy Theorem

Let g send preparations X into records Y. For each allowed action f on X, ask for a deterministic action h on the reached records satisfying

$$h(g(x))=g(f(x)).$$

Such actions exist exactly when equal records stay equal under every f. Necessity follows by substitution. For sufficiency define h by the displayed equation using any representative. This says nothing about invertibility by itself. For example dropping an unused spectator bit works for every action on the other coordinates. More generally, given a final detector, the coarsest sufficient record identifies two preparations just when every allowed future word, including the empty one, gives the same detector result. Prepending one action preserves this equivalence. Any record that can update and read the detector must refine it. On a finite set a record separating every input is reversible onto its image. Only a self-map of the same finite set is then automatically a permutation. An infinite shift n ↦ n+1 on natural numbers illustrates the distinction.

Now take the nonzero states of the earlier binary comparison space with nondegenerate alternating pairing B. Keep all the turns $T_a(x)=x+B(x,a)a$ as available tests. We make **no invertibility assumption on g**. If every turn can continue on its records, g is constant or injective.

To prove this, suppose distinct x and y have equal records. Choose a pairing to zero with x and one with y, possible by independence. Applying its turn gives equal records for y and y+a by transitivity of equality. These two compare positively. Suppose now u and v are a merged positive pair. Every partner w of u also merges with u. If B(v,w)=1, the turn about v+w fixes u and sends v to w. If w is distinct from v and B(v,w)=0, the triple u,v,w is independent since w=u+v would pair positively with v. Choose a state pairing positively with all three and use two such turns. Finally any two distinct nonpartners have a common partner by solving two independent binary equations. Equality thus propagates to all states.

So preserving even one distinction **and** continuing every turn forces recovery of the entire original state from the reached record. The inverse is a mathematical decoder. Its implementation is a separate question. Each transported turn on the reached records is then conjugate to the original and reversible. Adding an irreversible action to the list does not make that action reversible. This proof takes the earlier family of turns as input, not as a consequence of bare distinguishability.

## The One Bit Witness Theorem

For dimension 2m a single final detector can recover the entire [order comparison](../order-geometry/README.md#the-order-geometry-theorem) of the turns, with a freely chosen preparation for each pair and separate trials for both orders. The smallest possible number of states reading 1 is m.

Choose m independent mutually perpendicular basis directions, one from each coordinate pair. Read 1 precisely on those marked states. Perpendicular actors commute. For positive actors a,b the space splits into their plane and its perpendicular complement. Both orders fix the complementary coordinate. Within the plane the two turns swap different pairs of the three nonzero vectors. Their products in opposite orders are opposite three-cycles. Thus on every translate of this triple one can compare any two of its members as outputs from the same preparation.

Some marked direction must have a nonzero component in the plane. Otherwise the plane would lie in the perpendicular of the marked span, which equals that span and has no positive pairs. The corresponding translated triple contains that mark. It cannot contain three marks since the differences of three such marks would be perpendicular while two sides of the triple compare positively. Hence some trial gives different bits. Conversely with fewer than m marks the perpendicular of their span has dimension greater than m and therefore contains a positive pair. Both orders for this pair fix every mark and permute the unmarked states. The detector misses the edge. This proves optimality.

At dimension four the two marks are 1 and 4. The 60 positive pairs and 45 commuting pairs are correctly classified. For example start at 1. Turns 1 then 2 end at 3, reading 0. Turns 2 then 1 end at 2, also reading 0. Instead start at 2. Turns 1 then 2 end at 1, reading 1, and the opposite order ends at 3, reading 0. Choice of preparation matters. The final bit cannot replace the preparation for arbitrary future turns by the preceding theorem. [3D order tests](probe.svg)

## The Reversible Capacity Theorem

Now abandon the binary model. Let X be any finite visible alphabet of n states and A any nonempty finite menu of deterministic maps. A machine has one clean preparation for each visible state, a fixed visible readout, and one fixed permutation per command. Every word of length at most T from every clean preparation must give the correct visible result at each step. No reset, changing command implementations, or external step index is supplied. Commands are selected externally and their order is known for inversion. Distinct command histories need not end in distinct states. Hidden states may be distributed unevenly among visible labels.

The exact minimum total number of machine states is $N_T=\sum_y c_T(y)$, where

$$c_0(y)=1,\qquad c_{t+1}(y)=\max\left(1,\max_{f\in A}\sum_{x:f(x)=y} c_t(x)\right).$$

**Lower bound.** Group internal states reachable in at most t commands by their readout. One more command must take its entire group of predecessors to distinct states reading y. Different commands can reuse destinations. The initial clean state is also required. Induction gives the bound.

**Construction.** The counts are nondecreasing by monotonicity. Allocate the final slots per label and order them globally by first required horizon. The first slot of each label is clean. For each command separately send slots needed by T−1, in that order, into the first unused slot of their prescribed output label. The recurrence ensures that every prefix required by t maps within the prefix for t+1. The partial injection extends to a permutation by arbitrarily pairing unused sources with unused destinations. At T=0 use identity permutations. This attains the bound and establishes consistency across all horizons up to the chosen T with a single machine. A uniform ancillary register instead needs exactly $\max_y c_T(y)$ values, padding unused slots as needed.

This extends the earlier [one-step export count](../recovery-export/README.md#the-conditional-export-theorem). If all one needs is the initial label after a known word, a static backup together with the visible state uses at most n² states forever, with potentially irreversible internal updates. If only the visible rule matters, n states suffice. Neither task requires the permutations above.

## The Repeated Erasure Theorem

For a single command f let r be the number of labels outside its image. Every nonempty fiber contributes its entire predecessor count and each empty fiber costs one. Summing gives

$$N_T=n+rT.$$

No fixed finite internally reversible machine reproduces a noninjective visible command forever from every clean start. This holds for any menu containing it, by repeating that command alone. Conversely a menu of permutations works on X itself forever. For any fixed horizon the larger machine can be allocated in advance. Growth is a lower bound on capacity as the promised horizon rises, not evidence that a physical space dynamically expands. The number of binary coordinates needed for N states is the ceiling of log base two of N.

## The Return Distance Theorem

Add one erasure a → b fixing all other labels to any menu of permutations. Draw a directed edge from x to p(x) for each permutation p. Let d(y) be the shortest path from b to y, with infinity when unreachable. Put D=d(a). Set $L_s=1$ for all nonpositive s, including negative infinity. Then

$$L_{t+1}=L_t+L_{t-D},\qquad c_t(y)=L_{t-d(y)}.$$

The convention for D infinite adds one each step. For the proof b has the largest count at each step. Its erasure demand is its own count plus a's, dominating any single permutation predecessor. At every other label the permutation demands transmit the largest predecessor count with one step of delay. The erasure fixes these labels except a, where it gives no predecessor. A shortest path attains the bound, and no predecessor of a reachable noninitial label can have distance smaller than its distance minus one. Unreachable states stay at one. This proves the simultaneous formulas by induction. For finite D the count at least doubles every D+1 steps and at most doubles each step.

The return is to a **visible label**. It does not undo the erasure on the hidden state. The recurrence measures how soon another population can feed a collision.

## The Three Step Geometry Theorem

Allow all binary turns in dimension d ≥ 4. A return from b to a takes one turn precisely for a positive pair, using direction a+b. Otherwise two suffice through a common partner. Exactly $2^{d-1}$ labels have distance one and $2^{d-1}-2$ have distance two. The destination counts start at 1, 2, 3 and diverge at the next step. One-turn return gives 5, two-turn return gives 4. Thus

$$N_3=4+3\cdot2^{d-1}+2(2^{d-1}-2)+B(a,b)=5\cdot2^{d-1}+B(a,b).$$

The first two horizons have identical total costs for both cases. The third recovers a comparison from one extra **state**, which need not cost an extra bit. This is a way of reading an existing geometry through optimal capacity. It assumes the turn menu and ability to compare minimal machine sizes.

| Steps | Only 2 → 1 | All turns and 2 → 1 | All turns and 4 → 1 |
|---:|---:|---:|---:|
| 0 | 15 | 15 | 15 |
| 1 | 16 | 16 | 16 |
| 2 | 17 | 25 | 25 |
| 3 | 18 | 41 | 40 |
| 6 | 21 | 173 | 121 |
| 10 | 25 | 1,186 | 556 |
| 40 | 55 | 2,206,560,354 | 53,078,649 |

At step 40 these counts take 6, 32 and 26 bits respectively in unrestricted fixed-width encodings. [No return](alone.svg) · [One turn](near.svg) · [Two turns](far.svg)

## Verification

Run `python3 check.py` and compare with [results.log](results.log). The offline viewer uses view.in. The checker tests 3,413 single maps through five labels, brute-forces the two-label single-command minima through four steps, closes every possible pair identification for 3 and 15 labels, and checks all 210 directed four-dimensional erasures through 12 steps. It builds [explicit permutations](lifts.json) through six steps and checks every reachable transition for the three displayed machines. File indices are zero-based, so visible index 0 denotes label 1. The clean machine slots are the first 15. Larger horizons use exact integer counts without materializing large machines.

Run `node browser.cjs` with Playwright and Chrome to exercise all 81 slider settings at each of two viewport widths and export SVG and 16,000 × 12,160 PNG figures. The visual layout is illustrative. The dots in the three capacity views count actual required slots. The arguments are written proofs with finite checks. No formal verification, priority or physical inference is claimed.
