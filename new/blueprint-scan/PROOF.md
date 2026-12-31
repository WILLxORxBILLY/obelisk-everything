# 08A · Compiling a geometric scan with shared suffix functions

[Report](REPORT-08.md) · [Geometric reduction in 07B](../blueprint-exterior/FACTOR.md) · [Rust compiler](src/dag.rs) · [Lean scope](lean/README.md)

## 1. Contract and theorem

Use the chronological effective-profile experiment of [07A](../blueprint-exterior/INDEX.md). In a separated binary alternating space of even dimension $N$, successive bits are paired. On a hit $B(x,a)=1$ the target becomes $x+a$. Only nonzero actor profiles are letters. Every such profile is offered as an input, subject to the hit test. A word counts once if effective from some start. Its effect includes the failures on every other start. Multiplicity counts distinct ordered words, irrespective of any distribution. Phase and a common ambient coordinate convention must be available. Arbitrary restrictions on letters, additional hidden labels or partial observations may change the problem.

**Theorem.** For this experiment there is a polynomial-size family of straight-line Boolean push and pop circuits in $N$ and the number $H$ of calls, computing the same conditional ordinal order as Report 07B. Each circuit can serve every phase up to $H$. It needs no catalog of incoming intervals, no remembered actor and no receipt for undo. The supplementary ordinal attains the fibre minimum. At rank six and ten calls this is 44 bits. The implementation in this report instantiates $N=6,H=10$. The family claim concerns the construction with growing integer widths.

A live effect is held as the reduced equations $B(x,w_i)=l_i$ of the domain, with displacement $d$ in the span $W$ of the independent rows. A target starting in the domain ends at $x+d$. At the root the row set and displacement are empty and the domain is all nonzero starts. Occupancy is checked separately. An effect, even a complete map together with the time, does not provide its hidden ordinal.

## 2. Prepare the actual coordinates

[space.rs](src/space.rs) implements the following fixed loops on bits, using masked row operations. All choices depending on input are computed gates. A pair of positions may be tested even if one of its rows is padding.

1. Check reduced row form in ascending least-set pivot order, with zero padding last and no residual equation on zero. Check that the displacement belongs to the row space. For nonempty effects require both endpoint functionals $l$ and $l+B(d,-)$ to be nonzero.
2. Append the hit equation with row $a$ and right side $1+B(d,a)$. Reduce against the old pivots. A zero row with right side one refuses. If independent, clear its fresh pivot from the previous rows and insert in order. The displacement becomes $d+a$.
3. On the target, take the lexicographically first hit pair of rows. Move them stably to the front, clear both pairings from the remaining rows, and repeat. Transport the right sides by the same operations. In a paired block $(x,y)$ the new dual coordinate functions are $B(-,y)$ and $B(-,x)$. A remaining projected row keeps its former coefficient functional, because projection changed only coefficients along the removed rows. At the end, the paired part has dimension $m$ and the radical dimension $r-m$, with $r=\dim W$. Thus the circuit has the actual local coordinates of $l,d$ and the actor.
4. When the span increases the old space is a hyperplane. Reduce an input by the old pivots and read the fresh pivot. The resulting functional $\nu$ is zero on the old span and one on the new actor. Evaluate it on the new basis. For unchanged span $\nu=0$.
5. For undo, after recovering $a,\nu$ in the target basis, translate the actor to ambient coordinates and pull the functional back to the target reduced rows. If nonzero, drop the **last** row evaluating to one after adding it into every earlier row evaluating to one. This is a kernel basis. Earlier pivots survive because the added row has a later pivot, and all other surviving pivot columns stay reduced. Restore the shift by XOR with the recovered actor. No old coordinate chart is carried across the port.

For a valid target, each accessible $(a,\nu)$ has predecessor $(K,l|_K,d+a)$ with $K=\ker\nu$, including $K=W$ when $\nu=0$. Put $w=B(d+a,-)$. The tests for a nonempty predecessor are

$$
(l+w)(a)=1,\qquad
\nu=0\ \text{or}\ \nu(a)=\nu(d)=1,\qquad
l\ne\nu,\qquad l+w\ne\nu .
$$

The first test gives a hit, the second describes a span increase and membership of the old displacement, and the last two exclude a zero restricted functional. The empty predecessor is a special transition at $r=1$ with local $l=d=a=\nu=1$. Its weight vanishes at every phase except one. By 07B these choices are exhaustive and disjoint.

## 3. Eliminate label decisions while keeping geometry symbolic

Each coordinate pair is a block with four data bits and four decision bits. Feed data highest bit first within each two-bit field. The blocks themselves advance from the low coordinates upward.

| Part | Symbol order for coordinates $i,i+1$ |
|---|---|
| Data | $l_{i+1},l_i,d_{i+1},d_i$ |
| Paired decisions | $a_{i+1},a_i,\nu_{i+1},\nu_i$ |
| Radical decisions | $a_i,\nu_i,a_{i+1},\nu_{i+1}$ |

Absent coordinates are forced zeros. This gives precisely the local numeric order of 07B, with 12 decision bits at rank six. The padded positions contribute no additional multiplicity.

Use the thirteen comparison and parity flags from 07B, plus two flags for whether $l$ and its radical restriction have yet been nonzero. The latter are needed because geometry arrives as data. From the flags one can determine the reduced predecessor type. Its dimension drops by one precisely when $\nu\ne0$. If $\nu$ acts on the radical, the paired rank stays fixed and the radical becomes $R\cap K$. If $\nu$ is nonzero and vanishes on $R$, the paired rank drops by two and the radical gains the paired dual of $\nu$. The old displacement is nonradical exactly when $w\notin\{0,\nu\}$. The flag for $l(d+a)$ completes the classification. [07B §§1–3](../blueprint-exterior/FACTOR.md) proves why only the resulting type is needed for the number of earlier spellings. No such canonicalization is used to replace the live effect itself.

Form a layered deterministic recognizer, memoizing the state at each block. Each local table has at most $2^8$ entries independent of ambient dimension. Intern identical ordered successor pairs at the same level. A zero node means rejection. Both branches leading to the same nonzero node are still distinct decisions. Terminal nodes are predecessor **types**, including the root. To compute their integer weights for phase $t$, use counts at $t-1$. Compute each required type count by feeding representative geometry to the same recognizer and summing at the decision positions. Seed only the root with one at time zero. This is a finite induction on duration.

Let $M_p(q)$ be a function of the **unread geometry only**, returning a vector indexed by phase. At a terminal it is the vector just computed. Define it backwards by

$$
M_p(q)=
\begin{cases}
\operatorname{if}(x_p,M_{p+1}(q_1),M_{p+1}(q_0))&\text{data position},\\
M_{p+1}(q_0)+M_{p+1}(q_1)&\text{decision position}.
\end{cases}
$$

The sum is pointwise. The data bit is tested once on each relevant path. Summing over data would incorrectly count alternative effects as histories of the current effect. Conversely collapsing equal decision successors without doubling their weights would undercount histories. The compiler builds shared diagrams of these functions by pairing their ordered children for pointwise addition, caching every pair. It emits no list of predecessor intervals or cumulative offsets. Evaluating the diagrams in fixed data gives exactly the scalar suffix recursion by backward induction. The [Lean proof](lean/Scan.lean) verifies this commutation with substitution, including the case of shared successors.

## 4. The forward and inverse circuits

One live activation selects the initial $r,m$ node. At a data site follow the actual wire. At a decision site query the left child's message on the actual geometry and phase, obtaining $L$. On push take the known bit $b$ from the physical label and add $bL$ to the old ordinal. On pop let $b$ be the comparison $j\ge L$, then subtract $bL$. Advance the activation on that bit. After all decisions the selected terminal width is the size of the predecessor fibre.

For a valid node of weight $C$ the two legal subtrees have weights $L,C-L$. The indices $0,\ldots,L-1$ go left, and $L,\ldots,C-1$ go right with residual $j-L$. Empty subtrees have no indices. This proves both inverses by induction, including repeated successors, left weight zero and exact equality at a boundary. The input ordinal to push must be less than the terminal width. The input ordinal to pop must be less than the root total for the supplied effect. Zero weights reject an impossible phase. Inputs outside 1–10 select no phase, hence also reject. Forward updates must additionally satisfy the actual hit and well-formedness guards.

The terminal residual is exactly the previous ordinal. Reversing through the kernel construction recovers the old equations and actor, and induction through time gives the entire ordered word. Numeric width for the *circuit* is chosen to hold counts as well as ordinals. When a maximum is a power of two, a comparison may require a further scratch bit. A valid push adds nonnegative offsets with final sum below the target count, so no valid intermediate addition wraps. On pop, subtraction uses complement plus carry one, and the truncated difference is selected only when the carry certifies no underflow. On a refused row only the validity bit is used.

[route.rs](src/route.rs) performs each binary split of the active indicator $z$ into $zb$ and $z+zb$ in the binary field. XOR merges mutually exclusive destinations. Either one path survives or the wave becomes zero. Phase selection masks the integer bit columns. A sum of *counts* in the backwards computation is ordinary integer addition. The XOR projection of mutually exclusive wires in the forward computation does not replace that sum with parity. The networks name all products and XORs as native readings.

**Minimum.** Any exact decoder for the actual order given an effect and phase must inject the corresponding fibre of $c$ words into at least $c$ live codes. The construction fills all $c$ slots and has a causal inverse. The maximum over the tested horizon is $16,862,860,541,952$, strictly between $2^{43}$ and $2^{44}$. The fixed supplementary bus therefore has the optimal 44 bits. The 48 raw equation and displacement wires are a separate interface.

## 5. Packing the geometry without an effect dictionary

A second, independent scan concerns the effect only. The active rows have distinct least pivots. With $n$ columns remaining and $k$ earlier pivots, let $F(n,k)$ count possible completions, including one right-side bit and one displacement coefficient per pivot. At a nonpivot column the first $k$ rows are free and all later rows must be zero. At a pivot column the next row becomes active, earlier entries in that column are zero and two new bits are free. The displacement coefficient on that row is exactly the ambient shift at the pivot column. Hence

$$F(0,k)=1,\qquad F(n,k)=2^k F(n-1,k)+4 F(n-1,k+1).$$

For nonpivots write the $k$ free bits below the recursively packed suffix. For pivots write the two bits below that suffix and add $2^k F(n-1,k)$. These ranges are disjoint and cover precisely the structural codes by induction. Decoding compares against the same threshold, subtracts if needed and shifts off the payload. The load circuit rebuilds the displacement from the decoded coefficients and rows. Row validity, endpoint and time checks remove structurally expressible but inadmissible records. A valid key is restored bit for bit by storage.

$F(6,0)=335,213$. This fits in 19 bits. Of these structurally valid forms, 289,486 pass the shape checks including the root. The [expanded layer census](../blueprint-exterior/evidence/scaling.csv) exhibits 283,752 occupied effects at phase ten. That exceeds $2^{18}$, proving 19 bits necessary for a separately decodable fixed effect field. Thus **63 is sharp for two fixed separate fields**. It is not a joint information lower bound. Report 07's joint minimum at known time ten is 56 bits. This emitter does not synthesize a 56-bit joint order.

In the packed replay the stored state is the pair (effect key, ordinal). The phase is external. Loading and storing use the real [Load](native/Load.obl) and [Store](native/Store.obl) gates. Only the 44 ordinal wires bypass the effect codec. Its work registers are charged as internal circuit wires, and 48 effect wires exist during the computation. Neither the key nor the shift is a free interpretation of a hidden word.

## 6. Why the construction remains polynomial

There are two size questions. A generic weighted deterministic scan with polynomially many states always admits a polynomial **array** circuit by tabulating its two children per state and slot. A reduced diagram of an arbitrary symbolic table need not be small. Here the geometric symmetry gives a separate bound on the **actual reduction by pointwise addition**.

Let $S$ bound the number of recognizer states per bit position before sharing. There are $O(N^2)$ span and paired-rank choices, 15 Boolean flags and at most a constant-size partially read block, so $S=O(2^{15}2^8 N^2)$ is conservative. For fixed rank and shape, padding does not depend on the history. The terminal signatures number $O(N^2)$. The time recurrence evaluated on each representative costs $O(HN^2 NS)$ integer additions and switches with bit width $O(1+NH)$, since there are fewer than $2^{Nt}$ chronological words of positive length $t$. Internal partial counts can also be bounded crudely by $2^{2N}$ potential labels times the predecessor bound. This changes no polynomial estimate. Use growing counters for the family statement.

**Suffix symmetry lemma.** Fix a message with some recognizer prefix already processed. Sum over all remaining decision bits as prescribed, keeping unread data symbolic. At a cut between complete unread data blocks, restrict any whole earlier blocks of that unread data. For a fixed number of such blocks, the number of different residual functions is bounded by an absolute constant, independent of their dimension and of $H$.

**Proof.** Within the earlier restricted region use an arbitrary symplectic change on its paired coordinates and an arbitrary invertible linear change on its radical coordinates, acting as identity elsewhere. Transport all freely summed actor vectors and predecessor functionals there by the corresponding vector and covector actions. This is a bijection of summands. It preserves all the scan flags at the end of that region. In particular equality or nonzeroness of vectors and covectors is invariant. The alternating dual transforms naturally in the paired subspace. The XOR flags are evaluations of covectors on transported vectors, and the accumulated OR flags are mismatches over the whole transported region. These facts hold for every fixed earlier flag state and every later input. The terminal type and its entire phase vector therefore agree.

In the paired part the two data items, after identifying the covector with its alternating dual, form two vectors. Their orbit is determined by zeros, equality, and the pairing in the independent case, by extension of paired bases. In the radical part a vector and covector are classified by their zeros and evaluation, by basis extension in the kernel. There are constantly many combinations. The decomposition does not mix the two parts. A partial first or last block, including a partially fixed decision, involves at most eight additional bits each and can be held fixed. Padded bits must be zero. This proves the lemma.

At each level equal suffix functions have identical interned ordered children by induction, with integer phase vectors interned at the leaves. The lemma bounds the distinct restrictions of **one** message at each later level by a constant. Thus the union for $O(NS)$ messages has at most $O(N^2 S)$ geometry nodes. A memoized pointwise addition visits at most the product of the two operand sizes. All partial sums formed by [dag.rs](src/dag.rs) are restrictions of the corresponding decision message. There is no enumeration of complete label strings or prior effects in this argument. Interpreting each message call by a staged one-hot scan of the shared geometry nodes, followed by a polynomial phase and bit readout, and repeating for $2N$ decisions still costs polynomially many gates. Bounded row elimination and the $O(N^2)$ structural packing table also admit ordinary polynomial-size Boolean circuits. The estimate is a sufficient bound. It is deliberately loose.

### Measured instantiation

The generator uses **1,197** memoized block contexts, **14,993** nonzero recognizer nodes, 40 terminal types including the root, **29,160** nonzero geometry nodes, and 2,097 distinct nonzero ten-phase count vectors. It caches 45,888 pointwise additions. All 761,247 tested combinations of level, state (including rejection) and unread data agree with the scalar recurrence across the ten phase entries. These are exhaustive local checks on the emitted recurrence. The full rank-six tests and actual gates are detailed in [the report](REPORT-08.md). The code instantiates a fixed six-dimensional layout with 64-bit build arithmetic, 44-bit native routing and ten times. Changing those bounds requires widening the generator. No claim extends to arbitrary controller restrictions, general minimum circuit synthesis or implementation by a fixed sequence of physical turns.
