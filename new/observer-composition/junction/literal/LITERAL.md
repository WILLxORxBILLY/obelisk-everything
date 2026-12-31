# A 68-bit codec for literal line trees

[Source](literal.py) · [Counts and two complete traces](counts.json) · [Independent Lean](Literal.lean) · [Native port trials](Literal.obl) · [Replay](verify.sh)

## What changes at a join

Fix actual named ports $p_x$ for all 63 nonzero vectors of the six-dimensional adjacent-pair alternating space. Each port's comparison row represents the indicated vector. This is an installation premise. The [source for Blueprint 10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b6e05bef803df6703f9a78794d8507cc52d13de/new/blueprint-tree/src/codec.rs#L135-L189) in pointed mode couples physical starts across a join, accepts returns to the original start and can split the actual children. The [original line rule](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L654-L680) additionally rejects coincident outer endpoints. Here we impose that rule at **every internal node**, including nodes later hidden by a join. No generated comparison profile is cast to a port.

* Load receives an actual $x$ and an actor $a$. For $a\ne0$ require $B(x,a)=1$ and form $E_{x,x+a}$ using the named ports. Thus a leaf from $x$ to $z$ exists exactly when $B(x,z)=1$ and its actor is uniquely $x+z$. A zero actor is reserved for a separately typed empty start $x$, which cannot participate in joins. There are 63 such starts.
* Join two positive trees if the left end matches the right start, the outer ends differ and the combined length is at most ten. A composite needs no further endpoint hit test.
* Expose the root, leaf or pair kind. At a pair return both actual children in order, with no operand receipt. Recurse on either child. Read the installed start at empty and both endpoints at a leaf. The common decoder uses only the packet. Distinct trees count separately even when the unparenthesized word agrees. No history of how the evaluation itself was scheduled is demanded.

**Theorem.** On this diagram with unrestricted exact packet processing, the fewest persistent values are $288\,860\,735\,533\,098\,613\,311$, requiring **68 bits**. A cut carrying both operands separately has two packet ports. The theorem counts one object. Blueprint's unrestricted pointed tree count is $63(1+\sum_{n=1}^{10}32^n\mathrm{Cat}_{n-1})=348\,069\,662\,054\,218\,204\,191$, requiring 69 bits, since each step admits 32 actors for every start and every planar binary shape is then allowed. The one-bit saving here is caused by an operational restriction. It cannot be applied to that larger population.

**Necessity.** Any actual valid inputs can be built by the loads and legal joins above. If one stored code can denote two trees, its readout forces the same kind, the same terminal data at roots and leaves, and the same pair of child codes at a composite. Induct on the first tree. The two children agree recursively, so the whole trees agree. This also works with multiple codes per tree or nondeterministic splitting if every available output pair must faithfully decode the actual children. The direct construction below supplies a single canonical code. Equality of codes then coincides with all demanded contextual observations, including cross-history joins and actual recursive splits. For the deterministic instance [Literal.separation](Literal.lean) checks the induction without assuming total availability of all formal trees.

## Arithmetic of the allowed middle

For $x\ne z$ let $t=B(x,z)$. Let $C_n(t)$ count the allowed trees with these endpoints and $n$ leaves. Set the diagonal to zero at every positive depth. At one leaf $(C_1(0),C_1(1))=(0,1)$. For two nonempty children with $i$ and $n-i$ leaves write $u=B(x,y)$ and $v=B(y,z)$ at their common junction $y$. Distinct nonzero $x,z$ are linearly independent. Hence for each $(u,v)$ the two independent readings specify 16 vectors. Remove the three distinct forbidden values $0,x,z$ whenever they solve the equations. The surviving multiplicity is

$$
N_t(u,v)=16-[u=v=0]-[u=0,\ v=t]-[u=t,\ v=0].
$$

| Outer $t$ | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 0 | 13 | 16 | 16 | 16 |
| 1 | 15 | 15 | 15 | 16 |

All 16 choices in the last column give legal binary joins of leaves. Thus for known distinct outer ends a fully unrestricted two-leaf junction requires exactly four additional bits. The two actual choices in [the small junction fixture](../geometry/GEOMETRY.md) require just one on their restricted support.

The independent choice of children gives

$$
C_n(t)=\sum_{i=1}^{n-1}\ \sum_{u,v=0}^1 N_t(u,v)\,C_i(u)\,C_{n-i}(v).
$$

This proves the dependence on $t$ by induction. For each start there are 30 distinct silent ends and 32 hitting ends. Thus $M_n=63(30 C_n(0)+32 C_n(1))$ and $M=63+\sum_n M_n$. In particular $C_{10}=(73\,966\,225\,148\,870\,656,\ 72\,596\,930\,410\,053\,632)$ and $M_{10}=286\,151\,577\,238\,033\,661\,952$ alone exceeds $2^{67}$. All depths together fit strictly under $2^{68}$. [Lean checks the two-cell recurrence](Literal.lean) and [Python independently multiplies all endpoint matrices](audit.py), deleting the diagonal after every convolution.

There is a small but sharp coding pitfall. Keeping two independent six-bit port names and a fixed-width local ordinal costs $6+6+57=69$ bits. Both depth-ten fibres already overflow 56 bits. The sums for one fixed outer pair through every depth are 74,666,645,798,952,208 and 73,284,114,569,979,633. A 57-bit local field suffices. The missing bit is recovered only by coding the fields jointly, or by changing the separate-field contract.

## Exact rank and inverse

The executable [codec](literal.py) numbers the empty starts $0,\ldots,62$ by $x-1$. For each positive length $n$, assign a block starting at $63+\sum_{j<n} M_j$. Within it order first by $x$, then $t$, then endpoint digit $d_z$, then local ordinal $r$. The offset is

$$
(x-1)(30C_n(0)+32C_n(1))+30tC_n(0)+d_z C_n(t)+r.
$$

The endpoint digit compresses one linear equation $B(x,z)=t$, omitting $0,x$. The middle digit compresses two linear equations on $y$, omitting $0,x,z$. For either digit use the lowest pivot of the first row, eliminate it from the second row if present, then use that row's lowest pivot. Delete the pivot coordinates and order the remaining bits as a little-endian number. Gaussian back substitution in reverse row order recovers exactly the original vector. Subtract the number of earlier feasible forbidden digits. To invert, pass these holes in ascending order, incrementing the live digit whenever it reaches or passes the next hole. Thus neither map searches the port list.

For a given $(x,z,n)$ enumerate blocks by increasing $(i,u,v)$, skipping zero products. Let $o$ be the total size of earlier blocks. Write $L=C_i(u)$ and $R=C_{n-i}(v)$. The local ordinal is

$$r=o+d_y LR+\ell R+r_{\rm right}.$$

Here $\ell$ and $r_{\rm right}$ are child ordinals at their specific endpoints. Join only needs the two headers and these ordinals. Split locates the interval of size $N_t(u,v)LR$, divides the offset by $LR$ to recover $d_y$, then divides the remainder by $R$ to recover both child ordinals. Repack with the known endpoints and lengths. [Lean](Literal.lean) checks both mixed-radix directions and both bounds. Every accepted code has a unique inverse. Exactly $6\,287\,169\,646\,254\,212\,545$ binary words are padding and are rejected.

Only two counts per positive length and at most $4(n-1)$ arithmetic branch sizes per outer type are needed for a single root operation. A full recursive read visits the actual tree. A circuit can scan the bounded list with masks, using precomputed constants and division by positive constants. Zero branches must be skipped or use safe dummy divisors. This is a compositional rank calculation, independent of the number of possible input packets.

## Same physical ambiguity, then adversarial continuation

| Start | Two-leaf word | Middle | Outer end | Literal code | After eight further 4s by left fold |
|---:|---|---:|---:|---:|---:|
| 10 | 1,4 | 11 | 15 | 11089 | 44022719825636581393 |
| 10 | 4,1 | 14 | 15 | 11090 | 44022719825636581394 |

Both root lines are $E_{10,15}$, with $B(10,15)=0$. On the length-ten examples every new endpoint alternates between 11 and 15, always distinct from 10. Eight anonymous splits recover the distinct two-leaf codes. Grouping the repeated 4s into separate pairs would produce collapsed children. The historical [Blueprint 09 commuting ten-letter cases](../peer/native/stimuli.json) have a different suffix. Both return exactly to 10, so no full parenthesization of either is admissible under literal noncollapse. The table uses a deliberately changed suffix for the successful control.

Two leaves suffice for the first disagreement with unrestricted pointed join. At start 10 the word $1,1$ hits twice and returns to 10. A single guarded step always moves. Three leaves suffice to make the placement of the noncollapse test matter. At start 10 the word $1,1,4$ ends at 14 but its left association fails inside. Its right association succeeds. For $1,4,1$ both associations are legal with matching endpoints and distinct codes 664945 and 664434. Only at three leaves can the shape vary.

## Reversible implementation boundary

[The tested reversible interface](literal.py) uses two 68-bit child slots $A,B$ and a separate 68-bit parent slot $P$. Define a total function $J$ by returning the join code on success and zero otherwise. Define $S$ by returning both split codes on success and two zero words otherwise. Zero is available here because no legal join result is an empty start and no legal child is empty. This sentinel is **not** a general load-failure marker.

1. XOR $J(A,B)$ into $P$.
2. XOR $S(P)$ into $(A,B)$.

Each stage is its own inverse. The reverse sequence reverses the entire program on arbitrary contents. With initially blank $P$ a successful join produces $(0,0,J(A,B))$, clearing both children because the split recovers precisely those inputs. A refused join leaves the original tuple in place. For splitting, install two blank child destinations and run the stages in reverse. An invalid parent remains alone. The positive tags distinguish success in these calls. [Literal.uncompute and Literal.legal](Literal.lean) prove reversal and the cancellation criterion. A readout retaining the operands as well would stop after the first stage. Distinct packet ports, blanks and address routes must actually be provided. If the two inputs alias, the read-only join test may reuse that value, but clearing two slots by writing twice to the same storage is unsound. In this specific noncollapse contract joining an object to itself always fails.

Load can likewise XOR its 68 output bits and one validity flag into independent destinations from the supplied 6-bit start and 6-bit actor. Its inverse on the legal load image retrieves those 12 bits from the start and leaf displacement, or zero displacement at the empty start. Explicit validity is needed since legal start 1 with zero actor yields address 0. If the caller issues both directions on an unlabelled port, direction requires a real source. For example, if required to label each internal tree both before and after joining its actual two children in a single common alphabet, the disjoint marked alternatives have cardinality $2(M-63-2016)>2^{68}$ and fit 69 bits. That count concerns one jointly encoded cut with an observable orientation. The two-stage implementation above uses fixed separate sites.

**Lowering recipe.** For any unrolled Boolean circuit with $a$ binary products, $b$ binary XORs, $c$ negations and $d$ output taps, reserve one clean rank-four rail per gate and any literal sources. Use [Report 26's turns](../../REPORT-26.md) for each update. Computing a product into zero uses 23 turns, an XOR uses two 14-turn controlled additions, a negation uses a controlled addition and a fixed flip. Repeated operands of a product reduce to one controlled addition. Compile output XORs to $d$ controlled additions and reverse the actual computation letters. This bounds the turn count by $2(23a+28b+15c)+14d$ for that circuit. The maximum recipient alphabet is four possible values at one step under these implementations. Each live binary rail is still carried by a rank-four slot. The two oracles above can reuse the same scratch bank after restoration. The direct implementation reserves 204 packet rail positions before scratch. Each instruction requires actual routing to its target and fixed or live actors. Program order, the command source, any flag readout and the 63 installed port correspondences remain physical resources. No emitted whole-codec gate count or F18 execution is claimed for this new variant.

Run `bash verify.sh` here with `B` set to the pinned historical interpreter. [Native controls](Literal.obl) check all installed rows, both ten-step compositions, guarded profile transitions and failed joins. Each of 14 judgments is reversed alone. [The separate arithmetic audit](audit.py) checks all 238,266 ordered triples of distinct ports in the charts, all 64,575 addresses through length two, 8,880 interval and digit boundary cases at representative ends, recursive inversion, rejection and the two reversible stages. The rank algorithm and the literal port tests are separate verified components.
