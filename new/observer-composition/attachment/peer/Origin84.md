# 84 · The route itself tests the condition

[82 · Permission graph](REPORT-82.md) · [83 · Fixed controls](REPORT-83.md) · [Experiment](contact.html) · [Ledger](CONTACT.md)

[81](REPORT-81.md) required a shared Boolean product for a **single decision before any write**. The hidden premise was the interface. Permit reversible intermediate changes on the same residents. One can implement the complete guarded answer, including signed rejection, without a common reader. There is an exact cost to doing so. First consider the all-size result.

## Transport is a conjunction

Use the same inputs as in 83. Grant only bidirectional contacts on the simple path

$$A,\ R_1,\ R_2,\ \ldots,\ R_n,\ T.$$

The controls and T are mutually silent. Each control's initial comparison with A is its input bit $r_i$, the target's is h. Only neighbors are offered to one another. The desired final signed bank is unchanged except that T must become $TA$ precisely when $h\prod_i r_i=1$. Neither a precomputed bit nor a direct contact from the original A position to T is available for $n>0$.

**Handoff.** Write $Y\to X$ for the ordinary positive right multiplication of X by Y on a hit, stationary on a miss. A superscript minus uses the inverse of the actor at that particular cut. Given adjacent residents X,Y, first offer $Y\to X$, then $X^-\to Y$. If they compare silently, both remain. If they hit, the same pair still hits for the second operation and

$$(X,Y)\ \longmapsto\ (XY,\ Y(XY)^{-1})=(XY,X^{-1}).$$

This is a signed identity in any group with the stated contact law. The right position actually holds the inverse of the earlier left operand. Nothing has been assigned to an unoccupied address.

**Path theorem.** Apply that handoff down the path up to the last control. Offer the last control into T in the forward orientation for even n and the inverse orientation for odd n. Undo all handoffs in reverse order, reversing each signed command. The cost is **$4n+1$ attempted contacts**, with exactly one incident to T. Count inverse orientation as one authorized call in this statement.

If the first i tests hit, the i-th position holds A or its inverse according to parity. Inversion preserves comparisons. The next handoff succeeds precisely on the next input bit. At the first miss the right position holds the unaltered cold control. Since all remaining original leaves are mutually silent, no further handoff acts, and the last control is silent to T. On complete passage the orientation at the last contact restores A for the right product, so the last hit is decided by h alone. The backward commands never need T and restore every other operand exactly. This proves the claim also for $n=0$. [Lean induction](contact/Contact.lean) proves the handoff, propagation, failure, orientation and delivery for arbitrary lists, and inverse cancellation per call. No assumption that an enabled encounter occurs without a request is present.

**Sharp lower bound.** Consider the all-positive inputs in a realization with independent initial grades. Such a realization exists using the ambient construction in 83. Assume nearest-neighbor elementary writes on this path and exactly one contact incident to T. The one contact must deliver the original grade A from position n. Before that cut any successful program must therefore put A at distance n from its original place. Trace the linear expression for this delivered grade backward through the *actual* hits. Its coefficient mask starts at the singleton n and ends at the singleton 0. A hit may toggle the coefficient at one position only if a neighboring coefficient is lit. To reach 0 all n positions from $n-1$ down to 0 must have been lit. All n positions except 0 must finish dark. At least $2n$ hits are required. Run the same argument backward from the prescribed restored auxiliary bank to the same cut. The single target contact leaves its actor unchanged. This gives a further $2n$ hits. Add one for delivery. Dependences, shortcuts, extra destinations and changed terminal contracts may invalidate the bound.

A missing physical path edge disconnects the only possible transfer of this independent A contribution. A missing comparison bit instead leaves a real, silent participant that remains isolated from every possible hit. The two kinds of failure have identical target values here, but different premises. On the specified chain, a target hit is **equivalent** to a full successful passage conditional on actual execution of this word. Replacing the word by an arbitrary endpoint-compatible process removes that inference.

## What a second destination contact buys

For $n\ge1$ do the first $n-1$ handoffs and defer their inverses. Let the last two control positions hold a current X and R, with X equal to A up to inversion on success. Send the orientation corresponding to $A^{-1}$ into R. Use the changed R in the inverse direction on T. Undo the change to R. Finally use restored R forward on T. Reverse the earlier handoffs. Cost $4n$.

If any control fails, the last R is unchanged and silent to T. If h is zero it stays silent even after the temporary addition. On complete success the successive signed values of T are $T,\ T(RA^{-1})^{-1}=TAR^{-1},\ TA$. Both target contacts are positive. This is a uniform upper bound for the relaxed interface. No lower bound of $4n$ is claimed. The earlier [75](REPORT-75.md) gives a four-hit detour for a particular triangle. Here the first failed comparison itself blocks delivery along an arbitrarily long specified route, without having to choose another actor or evaluate a conjunction outside the route.

For a twelve-control AND, fixed controls need at least **8,191 calls** by 83. The restored-control path takes **49**, or **48** with two target contacts. The permissions differ. The separation also holds in the same complete permission graph when the fixed experiment may only change T and the second experiment may temporarily change the controls. The linear construction needs no additional residents. In a forward-only exponent-four menu, substitute three calls for each inverse. This keeps linear growth. The comparison against exponential cost is in contact count on a family of input rosters, not time for free access to a state table.

## Return to the exact packed product

Consider the installed factors of [81](REPORT-81.md). Write $a,L,R$ for the supplied offered actor and the two factors. Require $B(L,R)=0$ at entry. Write $l=B(a,L), r=B(a,R)$. At the next public cut require

| l,r | Signed output for the three positions |
|---|---|
| 00 or 11 | $a,L,R$ |
| 10 | $a,La,R$ |
| 01 | $a,L,Ra$ |

A single eight-call word works for all four rows. In the following notation `AL+` means the current A offered forward to L, and `RL-` means the current R offered inversely to L. For this table A names the offered actor irrespective of its letter in the original gate.

~~~text
AR+   RL+   AL+   RL−   LR−   AL−   LR+   AL+
~~~

This keeps A fixed throughout. No operation reads the two trigger comparisons together. Their conjunction appears **as an actual comparison** immediately after the first call, because $B(L,R')=lr$. The next attempted contact is between those very occupants. This step takes seriously the distinction between establishing a relationship and holding a bit that describes it.

Here are the exact hit strings in program order.

| Input | Hits | Verification |
|---|---|---|
| 00 | 00000000 | Everything is silent. |
| 10 | 00100101 | The signed factors appended to L are $a,a^{-1},a$. |
| 01 | 10000000 | Only R changes. |
| 11 | 11011111 | The temporary changes unwind as below. |

For 11, R first becomes $Ra$ and L becomes $LRa$. The third call misses because $B(a,LRa)=0$. The fourth restores L. The fifth makes R equal to $RaL^{-1}$. The sixth makes L equal to $La^{-1}$. These two still hit. The seventh restores R because $(RaL^{-1})(La^{-1})=R$. The eighth restores L. Each hit follows by alternation and bilinearity. The cancellation uses exact inverses and associativity alone. This case is a **rejected logical offer with seven physical model hits**. It is not a refusal with zero temporary writes. Confidentiality from intermediate observers, uninterrupted availability, and survival of a crash are separate requirements.

![The eleven case opens its own temporary comparison](evidence/ct-gate.svg)

### Permissions and optimal lengths

For three roles only, allow a fixed word independent of the row. A contact is a single actor offered to a different current role with the stipulated orientation. Exclude arbitrary affine writes, a pre-read flag, external memory and a fourth role. Each permitted script must return every operand, including signs, as specified at the public cut.

| Interface | Grades | General signed ± | General signed forward | Installed forward |
|---|---:|---:|---:|---:|
| A held throughout | 8 | 8 | 12 | 10 |
| Only A–L and A–R, bidirectional | 8 | 8 | 12 | 12 |
| All six directions | 8 | 8 | 12 | 10 |

For the two-spoke alternative use `AL− RA+ AL+ RA− LA− AR+ LA+ AL+`. It temporarily alters the offered actor. If A is held and there is no L–R contact, each receiving slot evolves independently of the other and cannot distinguish a single hit from a double hit. In fact **each of the four directed grants** $a\to L,a\to R,L\to R,R\to L$ is indispensable when A stays fixed. Removing either direction between factors makes the slot with no incoming contact from its partner depend only on itself and A. On the independent domain, two rows differing only at the other slot require incompatible answers. All four grants suffice by the displayed word. When A can change, the two spokes suffice. Only one undirected contact cannot reach all three roles.

**Exact finite proof of lengths.** [synth.py](contact/synth.py) enumerates the orbit of the three nonzero comparison rows in lockstep. For each row represent a product by its three-bit support, constant sign and affine coefficients of the three generator square signs. Multiplication adds the supports and sign forms, the repeated-letter squares and a constant for each positive inversion in putting A first. On a hit, multiplying by the inverse additionally contributes the actor's square sign. A zero row never moves. Thus this tuple is a complete transition state for the signed word on the formal domain. Collapse signs for the grade test. For the gate, all three grades are independent on every actual offer. A squares to +1. On 10 the unused R cannot act, both L squares occur. On 01 the unused L cannot act, both R squares occur. On 11 the two squares are opposite and both assignments occur. [Census](evidence/ct-gate.txt). The search substitutes precisely these restrictions, with a separate check for an involutive A and otherwise arbitrary squares.

Start from the three original triples and search forward. From the desired triples search backward using the inverse of each **allowed forward edge**, including for the forward-only test. At each alternating breadth increase, check for intersections. Disjoint balls of respective radii u,v exclude every word of length at most $u+v$. First intersection supplies an attaining word. The [complete output](evidence/ct-synth.txt) records the witnesses and deletion tests. The gate lower bound is for a common word over the specified set, not arbitrary row-dependent choices.

[gate.py](contact/gate.py) separately checks the four words on all 240 offers per bank in the 60-state service, including the 44 gate histories, and all 256 initial sign assignments by bit slicing. Reversing each word undoes it. Deleting a single attempted contact changes the full signed endpoint iff it was a hit. A miss can be omitted invisibly. [ContactE](contact/ContactE.obl) and [ContactU](contact/ContactU.obl) construct from eight original ports and test all four programs at five cuts with all four possible offered actors each. The ordinary `turn` terms generate the grade updates. The separately unrolled signed `enact` audit checks its assumed positive subword against the actual comparisons. It does not implement an unobserved physical selector.

## What survives of the original obstruction?

A hit can establish a working distinction, and that very distinction can condition the next contact. The act of using a condition need not be delegated to a reader. The stronger single-write demand in 81 still requires an effective-offer promise or a guard before writing. The additional resource here is temporary change under a fixed sequence of permitted attempts.

The same static system also admits an empty trace. An indefinitely continued trace can keep offering a different pair followed by its inverse when available. Neither the algebraic establishment of a positive relationship nor the existence of a correct finite protocol selects the first command, guarantees continued operation, authenticates a missed attempt or creates permission. Those limits persist even with all the constructions above.
