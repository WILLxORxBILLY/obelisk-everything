# From a guarded event to three serial turns

Papers · Correspondences 20 · [Predecessor 7692b19b](../19/Control.md) · [Contact code](engine.py) · [Bit implementation](pages.py)

## 1. What is forced

**Theorem.** A single homogeneous oriented ring with one mutable grade per site in the original eight-axis bank admits a reversible simulation of arbitrary finite reversible circuits under a local sequential service contract. Each processor encounter takes exactly **three productive F18 writes**, each selected using single-bit comparisons. The charged alphabet has twenty grades including eight intermediate labels. Both the number of labels and the number of writes are sharp for the interface below. The inverse runs from every committed cut without a history tape. No simultaneous observation of two changing residents, global next-site selector, clock, guarded read-modify-write or externally issued instruction sequence is required.

There is a second implementation with **eight classical storage bits per site**, one-bit reads and writes only, safe across interrupted updates given the owner and reset contract below. Its visible grade trajectory is the same up to repetitions. Logical reversibility does not entail microscopic reversal of its overwritten scratch or of its retry trace.

### Formulation and failure of the direct move

Use ordered sites modulo $N\ge3$. A single head H carries one of four states x. Each passive D carries one of eight symbols b. On meeting its right neighbor execute the fixed permutation $f(x,b)=(y,c)$ and move one site right, leaving c at the old site. No slot is exchanged physically. All input pairs and arbitrary passive surroundings are admitted. Preserve the full future including reversal at every committed write. Only one of the two occupied slots may change per write. A clean move has a common ordered target pattern, no other mutable record of the data and disjoint stage alphabets. The receiver reads its own grade and comparisons at a named adjacent slot. The cost includes installation, attempting queries, storage, successful contacts and continued availability separately.

Write $x=r+2p$. These are the arriving tail bit and selector. The eight symbols encode exactly the three station types of [19](../19/Ring.md) that store information.

* For $b<4$ let $w=b+4r$. If p is zero set $v=w\oplus1$, else use images $(5,0,2,7,6,4,1,3)$ at index w. Output $y=2p+\lfloor v/4\rfloor,c=v\bmod4$.
* For $b=4+d$ with $d=0,1$, output $y=2p+d,c=4+r$.
* For $b=6+d$, output $y=2d+r,c=6+p$.

Each block is a permutation. A direct two-write implementation would first keep $(x,y)$ or $(c,b)$. The exchange on $b=4+d$ loses p in the second record for varying p at fixed r,b. The processor block loses b in the first record for some fixed x,y. For clarity the exact two collisions are the following. For $(c,b)$ use $(x,b)=(0,4),(2,4)$. For $(x,y)$ use $(0,0),(0,1)$ since both transformed high bits are zero. Thus neither order works. This is a continuation obstruction even with unrestricted functions of both slots. Order varying with the input, writable helpers or retaining old commands would be different interfaces.

### Minimum repair by the actual interaction graph

Make a bipartite multigraph with vertices x and c and one edge per row $(x,b)\mapsto(y,c)$. The degrees are 8 and 4. The proposed three cuts are

$$ (H_x,D_b)\to(H_x,I_i)\to(D_c,I_i)\to(D_c,H_y). $$

Exactly the proper edge colorings work at the information level. Equal colors at x erase b, equal colors at c erase y, while properness recovers the row from either incidence. This is the all-surroundings test, since any subsequent permitted operation on a recovered row has a determined answer. Eight colors are necessary at each x and sufficient abstractly by the bipartite edge-coloring theorem. One elementary proof adds dummy left vertices and edges to fill the deficits to degree eight on both sides. Hall's condition follows by counting edges out of any subset. Remove a perfect matching and repeat.

This is the classical three-factor permutation construction. Geometry adds a **list** of allowable colors to each edge. For a specified intermediate bank the exact additional conditions for these single turns are

$$B(D_b,I_i)=B(H_x,D_c)=B(I_i,H_y)=1.$$

Indeed a nontrivial F18 replacement $u\to v$ forces its sole actor to be $a=u+v$ and requires $B(u,v)=1$. Conversely these equations suffice. If $Q$ is the quadratic refinement and both ends have charge one then $Q(a)=1+1+1=1$ in the binary field. Polarization gives $Q(T_a z)=Q(z)$ for every z. The middle condition is independent of the color. An abstract matching alone cannot certify a physical profile. The list constraints, single-comparison readiness and inverse determine our synthesis problem.

### Witness on the pinned bank

The eight rows of the symmetric alternating form E, little endian, are 22,41,73,134,97,146,148,104. Use $Q(x)=\sum_i x_i+\sum_{i>j}G_{ij}x_ix_j$ over the binary field. The full charge-one bank has size 120. These are literal decimal masks.

| Class | Values in order | B(71,t) | B(221,t) |
|---|---|---:|---:|
|H|71,139,177,160|0|0|
|D|252,68,187,128,199,229,162,3|1|0|
|I|64,81,218,140,203,22,157,224|1|1|

The entry below is the grade $I_i$, with columns b from 0 through 7.

|x|0|1|2|3|4|5|6|7|
|---|---|---|---|---|---|---|---|---|
|0|64|81|218|140|203|22|157|224|
|1|140|157|22|81|224|203|64|218|
|2|157|140|22|64|224|218|81|203|
|3|157|64|203|81|22|218|140|224|

These tables and the formula for f give a short independently checkable certificate. For each row test the three pairings above, uniqueness in each of the four pair columns and the stage probes. [Native generation](native.py) transports the entire chart to U by mapping the eight basis vectors to 1,2,4,8,19,35,76,140, checking all 65,536 pairings and 256 charges. The local paired records at every cut have 32 alternatives. Five packed bits suffice for that *pair conditional on stage*. They are not five bits for the whole ring.

### Asynchronous realization

The three oriented cuts are recognized by their type strings. Rightward the possible windows are HD, HI, DI. Leftward, in reverse execution, they are DH, DI, HI. All other sites are D. The following tests are run **by the potential writer**. A failed poll cannot change a grade.

| Own type | Forward condition | Reverse condition |
|---|---|---|
|D|left H by 71 cold|right I by 221 hot|
|H|right I by 221 hot|right D by 221 cold, then use left D as data|
|I|left D by 71 hot|left H by 71 cold|

The reverse H row warrants care. At a boundary the head has D on both sides. In HI the right I blocks that H. Every D sees a right I only in DI. At I the left neighbor is H or D. These statements and their forward counterparts prove that precisely one writer passes in each configuration, including on a three-site ring. The passing site uses its current tag together with the indicated neighbor to recover the corresponding actor. In the forward HD case the writer is D. In reverse DH it is H. The two middle cases read the surviving incidence of the color. No test refers to physical time or a hidden input label.

**Separation lemma.** Let each site have one sequential owner. It can sample itself by individual local comparisons, poll the one indicated foreign bit, perform further single comparisons only after passing, then issue one unguarded turn on itself. An owner cannot reuse an old grant. Start cleanly with fixed direction. Failed polls may overlap without limit. At the first passing sample the writer and all other committed grades must remain fixed until that writer commits. Otherwise consider the earliest intervening commit. Its positive sample either predates this passing sample, contradicting the induction hypothesis for the preceding grant, or selected the same unique owner, contrary to seriality. Across commits an unfinished negative poll cannot authorize anything and an unfinished local classification remains valid because its own owner has made no write. This proves the assertion by induction. A stale unsuccessful result may delay progress. It cannot write. Thus no atomic guard at a commit and no indivisible foreign snapshot is needed. This proof uses atomic one-bit reads and a single local grade write. The next section removes the latter.

Reversing a quiescent cut takes the inverse row, the very same displacement and its involutivity. Uniqueness on the valid orbit gives a permutation on $3N\cdot4\cdot8^{N-1}$ valid committed states. One can count them by cursor and starting pair at each of three stages, with the other $N-2$ symbols free. At a direction change discard or drain old outstanding authorizations before using the opposite rules. A reversal of exactly k steps needs a request for k or a boundary criterion. The circuit may instead contain its own inverse. Neither needs the old data history.

## 2. What is supplied

The stationary per-site service, original comparison law, ordered ports, initial head, initialized symbols, instruction storage, atomic bit observation, single-writer discipline, and continuing opportunities are supplied. Each activation begins with a fresh poll. A site that passes can pause arbitrarily before each subsequent step. Any infinite sequence of **completed productive writes** follows the same order. Progress under attempted polls needs service of the enabled owner through completion. Infinite retries at inactive sites or stopped worlds remain admissible without this. No scheduler chooses the next productive operation.

### Bit publication and interruption

[pages.py](pages.py) stores two three-bit index pages and the two readiness bits, in that order of significance specified in the code. Use a fourth control state C=01. It is a buffered H with its own publication status, not a fourth charge class. The page for D and C is shared, the opposite page serves H and I. Forward publications around each cell follow $D\to I\to C\to H\to D$, reversing the order for the inverse. Each adjacent change crosses pages and flips exactly one flag. The flag bit last published chooses the active page via the full two-bit type. A site can write its three inactive bits separately and publish by flipping that one flag. The decoded grade changes at I to C and merely copies at C to H. The reverse begins with H to C. At C only that site may continue.

D in forward mode observes its left neighbor's 71 bit cold **then** its 221 bit cold. The first reading puts the neighbor in C or H. Until the observer moves, the only possible further change there is C to H. Hence the second accepted read proves H is already stable. In reverse test the right 221 bit hot then 71 hot. These see C or I and then stable I. H and I use the earlier one-bit tests, because there is no H or I competing during a C cut. At C in reverse read the left passive symbol. A pending poll in another site that failed early cannot authorize a write. After any passing test, the same separation lemma applies. Page bits of a committed neighbor are read individually and remain stable. This proves safety for arbitrary interleavings. Primary truth is the stored code. The two published readiness bits are **cached comparison results**, requiring a faithful encoding and publication contract.

A reset may interrupt any instruction, discarding its unsent work. Before publication, inactive bits are irrelevant. After publication the new phase fixes the next owner. At C restart the continuation at the same site. No rescue cursor is needed. The argument requires delivered single bits to be stable, pending old writes to be canceled, and recovery of the committed page. Reversing the logical trajectory does not reconstruct invisible inactive junk. For the stated two-page method each page shares an eight-way alphabet and needs three bits. Two flags accommodate four phases. This is not an unrestricted storage lower bound.

**Failed bridge.** Publishing I=11 to H=00 via D=10 instead of C=01 can leave all sites D. In a design with only the visible D payload available and H index 0 temporarily written as D index 0, make every surrounding symbol D index 0. Since f is onto, the prior DI is possible for every head destination. All N possible positions now have the same constant visible ring. Restoring the location requires N alternatives in the worst case under this forgetful interface. An authenticated marker or retained history changes the contract.

## 3. Minimum repair and computation

The proper coloring is optimal in the disjoint, three-cut protocol. Two stage probes are necessary for fixed separate classification of three types and achieved. At most three further comparisons after readiness suffice to identify the required actor for a known own tag. [engine.py](engine.py) computes the exact minimum worst depth by partitioning the attainable neighbor set by each odd comparison, stopping as soon as all remaining displacements coincide. Every decision tree either stops there or has one of the tested roots, proving the recurrence. A tie uses the sum of depths among the chosen minimax subtrees. For forward H there are six possible displacements at each own grade. Two further bits cannot suffice. The per-commit upper bound of four foreign bits including readiness is consequently sharp **with that mandatory first test**. An unpriced fused decision aperture is a different model. Five own bits suffice by type followed by up to three type-specific payload probes, attaining the information minimum for identifying twenty tags.

Load the 19 compiler's arriving pair as H. Store its processor symbol, reversed remaining data tail and reversed remaining program as D symbols. Each encounter leaves the updated passive symbol behind the head. After $N-1$ encounters the passive order relative to the head has returned. The swap actions on the two lists implement exactly the lap of 19. Its compiler uses a smallest odd tail length $m\ge n-2$ for n logical wires, with one letter per lap. For a nonempty g-gate circuit its addressed words have length at most $494mg$ in total. Pad a lone selector by two zeros to avoid a two-site ring. An empty circuit uses $2m$ zeros. The displayed gate strings in [19](../19/Ring.md) can also be regenerated by the included breadth-first search of 40,320 permutations. NOT, controlled NOT and Toffoli with clean scratch suffice for Boolean circuits by computing, copying and uncomputing. There is no claim of unbounded space on a finite ring.

For program length L, $N=m+L$, exactly $3L(N-1)$ grade writes and $4L(N-1)$ page publications execute one program. The physical head shifts by $-L\bmod N$. The program is restored **relative to that head**. A fixed output address needs routing, locating the head or compensating an offset. Full reverse restores the original ordered grades at the original addresses. Each site stores eight raw grade bits or the eight encoded page bits in the alternative machine, plus its controller. Counts exclude prepared constants, ownership, failed attempts and capture. Every failed grade poll can charge up to five own probes plus the foreign test. Every successful grade step uses up to nine probes and one issued turn. On the page protocol one encounter uses twelve staging writes plus four flag flips. Stable direction, active site service and access to the correct neighboring slots are real premises.

## 4. Remaining implication

Bare stationary independent F18 attempts cannot force the order. After any positive step an immediate repeat restores the previous state. Even the new table fails if two owners retain the same grant. Both execute valid positive turns and the second undoes the first. Conversely one-use fresh authorization per writer suffices with the stated primitive reads and local publication. This is a sharp distinction against **unrestricted duplicate delivery**, not a universal minimum across all possible physical laws. The irreducible question is whether a specified substrate supplies a single committed successor on that actual resident with continuing service. Equal-grade substitution before any read preserves every comparison and every future numerical result, refuting recovery of historical bearer identity by such a transcript alone.
