# One directed cycle, indefinitely repeated reversible programs

[Control theorem](Control.md) · [Compiler](compiler.py) · [Ring](ring.py) · [Physical profiles](embedding.json)

## The clock is a relation

Use $R\equiv3\bmod6$ sites, coloured by index modulo three, with only the predecessor visible. This is a **new prepared code** in the same bank as Correspondences 18. Each tag has a stage, a phase $\phi$, two memory bits $d$ and a field $z$. The stages W,I,R,J,K,L have respectively 4,1,1,2,2,4 possible field values starting at zero. There are 112 tags per colour. W holds a previous outgoing message. L holds the freshly received two-bit message $q=r+2p$. The phase is independent of the program bit $p$.

Use the clique convention of [Control](Control.md). Between consecutive colours prescribe the following pairing of predecessor $y$ with target $x$. Reflect to get a symmetric matrix. Three colours make this unambiguous.

| Target | Pairing | Forward arrow and guard |
|---|---|---|
|W|$\phi_y\oplus\phi_x$ if y waits, otherwise 1|I on zero|
|I|1|R locally|
|R|low bit of $z_y$|J with field b on value b|
|J with b|$1-b$|K with b locally|
|K with b|high bit of $z_y$|L with $b+2c$ on value c|
|L with q|1 minus high bit of q|W with phase flipped and $(d',q')=f(d,q)$ locally|

Unmentioned memory and phase persist, omitted fields are zero. The local arrow is always oriented by its destination as in Control. Reverse tests at I,J,L fail identically. Every non-W tag has exactly one productive arm for every predecessor. W has one exactly on an equal-phase waiting edge. Each station has 136 arms.

Start all waiting with phases $i\bmod2$. The closing edge alone is equal. Its target leaves W and the next site cannot wake until that target returns to W. No other comparison can create another equal edge. Six acts later the phase has flipped and the unique equality moves to the successor. This proves by induction the entire order and stability of both sampled bits. Every maximal productive trajectory is infinite, with exactly $6R$ events per lap. There is no phase index in the arm chooser. An odd number of equalities is necessary on an odd binary cycle since changes come in pairs. An even cycle cannot have exactly one under this test. Preparing a single equality breaks symmetry. Putting every site at the same phase admits R initial moves. On a transitive configuration no equivariant selector can name a unique site because it would have to be fixed by all rotations.

## A bit can write its own successor

Use these permutations of the sixteen memory/message combinations.

* H forms $x=d+4r$. For $p=0$ let $y=A(x)=x\oplus1$, otherwise $y=C(x)$ where the images in order are $(5,0,2,7,6,4,1,3)$. Emit $(y\bmod4,\lfloor y/4\rfloor+2p)$.
* D swaps the low bit of d with r. P swaps it with p. Preserve everything else.
* A relay changes $p$ to $p\oplus(d\bmod2)r$ and preserves the other bits.

For H followed by two relays, set the first relay low bit to $e$, the second to zero. Decode at the closing edge $z=x+8p$. The exact next result is $y+8(p\oplus e\lfloor y/4\rfloor)$. For $e=1$, starting at 5 gives

$$5,\ 12,\ 6,\ 15,\ 11,\ 7,\ 14,\ 9,\ 8,\ 5.$$

The successive selectors are **010110111**, from the returned data. No nine-bit program is loaded. With $e=0$ the orbit is $5,4,5$. Since the nine distinct seams reverse phase after one period, the exact prepared tuple returns after 324 productive contacts. A return must reach the same stage and cursor, hence a whole number of laps. This example proves data-dependent feedback. Universality requires the next argument.

## Programmability

Take H, then $m-1$ D sites, $L-1$ P sites, and the minimum number of zero relays to reach the required length. The tail length m is odd. Store the two processor bits in H, the tail in the D low bits followed by the incoming r, and the program in the P low bits followed by the incoming p. Store both lists in reverse encounter order. Unused high bits are zero. During a lap H transforms the head and arriving tail bit. Successive D swaps shift the modified bit into the list and eject the next bit. P does the same for the unchanged selector. Thus at each lap both lists rotate by one, with exactly the intended data update. This follows by induction on the prefix of swaps. No external program counter or stop order is required. Reading after a program period is an observation convention.

Write 0 for A and 1 for C, applied left to right on $(a,b,r)$ with a low. The following exact identities follow by substituting all eight values, also checked in Lean.

| Effect | Word |
|---|---|
|flip a|0|
|swap a,b|011010111110101011|
|swap a,r|101111111101|
|add a into b|010101011101111101110101|
|add ab into r|11111|

For the last identity C is a five-cycle and the transposition of 3 and 7, fixing 2. The two generators reach all 40,320 permutations by exhaustive directed breadth-first search, maximum shortest length 31. The compiler needs only the displayed words.

To use a word at tail position j, replace each letter by m selectors, all zero except that letter at j. Each block applies $A^j$ before the letter and $A^{m-1-j}$ after, acting trivially on the other tail bits. The powers agree as m is odd. Intermediate conjugations cancel. Surround the entire word by one all-zero block at each end if j is odd. This restores the intended action and the tail alignment, using at most $26m$ laps per addressed word. A whole program has length a multiple of m. The program pointer returns after L laps, not necessarily after an individual block.

For n wires use the smallest odd $m\ge n-2$ with $n\ge3$, adding a zero if needed. Place up to three requested wires using up to three transpositions, each realized by at most three swaps through a. Apply the gate, then undo placement. This uses at most 19 addressed words and $494m$ selectors per gate. For g positive gates $L\le494mg$, $R=m+L-1+s$ with $0\le s\le5$ padding, hence $6RL$ productive acts per execution. For the empty program use $2m$ zeros. The fixed-size local catalogue makes preparation linear in R after compilation with a constant per-site mask width. The compiler can track placements of only the requested indices and their three destinations. The reference implementation also allocates an n-entry list per gate. Arbitrary Boolean circuits embed by computing AND into clean bits, copying by controlled NOT, complementing by NOT, then copying outputs and reversing garbage. No assertion about generating every odd permutation without ancillas is needed.

This is one finite programmed circuit iterated forever, **not** infinite storage. The program content and its initial registration are supplied. A five-bit compiled test takes 666 laps on 669 sites, or 2,673,324 productive contacts. The three-bit Toffoli takes five laps on nine sites, or 270 contacts, restoring the complete prepared tuple after two executions. These are different costs from 18's 34 issued turns.

## A reversible orbit can contain a locally irreversible act

At a waiting boundary the equal edge identifies the cursor. Take all memories and the incoming message at that cursor. Invert the last station's $f$ on its current memory and output, thereby reconstructing the preceding message. Continue backwards exactly R stations. This uniquely fills all W fields including the initial incoming message. Call the resulting states canonical. The construction requires no infinite prehistory. Advancing one station slides this window by one because the new output and memory invert to the old input and memory. The waiting-boundary map is bijective, with inverse using the site immediately before the cursor and flipping its phase back. At intermediate stages the active site retains its previous memory and phase, the predecessor retains the input, and the stage identifies the elapsed offset. The canonical source and hence the preceding intermediate state are recoverable. The productive successor is therefore a permutation on the canonical orbit union. Arbitrary malformed initial fields can coalesce.

Yet W → I discards the outgoing field. At wake time the successor is still W and has consumed exactly that old output on its last visit. Its inverse $f^{-1}$ applied to its stored memory and outgoing field recovers the missing two bits. This works at the wrap as well by the canonical reconstruction. A **downstream** read suffices. Such a read is outside the strict predecessor-only permission.

Two bits are necessary in the worst case for an injective local extension on the incident pair. For HDDPPP followed by three relays, encode H in bits 0,1, the physical tail list in bits 2–4 and the physical program list in bits 5–8. At site zero inputs 200,204,232,236 have the same predecessor, phase and target memory and all four different old messages. [All nine cuts](audit.txt) have four-way witnesses. Every pair output coincides, so any extra distinguishable record must have at least four values. Retaining the old message suffices for this act. This is a local bound, not a fresh two-bit global debt at every contact. Under a separately supplied isometry with the same pure local output on four orthogonal inputs the residual states must be orthogonal by inner-product preservation. Discarding such a distinguishing record suppresses local interference. Nothing here derives a Hilbert space, independent sign, or hardware uncomputation.

## Actual bank

[embed.py](embed.py) reconstructs the pinned [535-coordinate data](words.json), using the 263 pairs with indices $2i,\min(2i+3,526)$ for $0\le i<263$ from 18. Their comb has leaf-spine identity and adjacent spine couplings, hence is nonsingular by testing leaves and then spines. The exported masks are verified against the **original** ambient form, not just the design matrix. Orthogonal elimination as in Control gives rank 336, the least comparison dimension possible for this particular 336-tag matrix. No minimality claim for other codes follows.

On raw actor coefficients use the refinement $Q(x)=\sum_i x_i+\sum_{i>j}H_{ij}x_ix_j$ modulo two with H the raw pairing. It polarizes to H. In a spare orthogonal pair at least one of $u,v,u+v$ has charge one. Add that same profile to every charge-zero tag. This preserves all pairings, independent comparison rows (project onto the original summand), and makes every tag unit charge. Since arrow endpoints pair to one, their sum has charge one too. $Q(T_a x)=Q(x)$ for unit-charge a by polarization. [Audit](audit.py) checks 150,528 tag-pair, station-type and colour configurations using the complete matrix, including reverse orientations. The 1,632 installed arm variants use 618 distinct **compound** displacement profiles. This construction assumes synthesis and reuse of installed profiles. It does not inherit 18's restriction to individual original actors.
