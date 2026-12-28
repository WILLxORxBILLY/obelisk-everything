# Can continuations force the 512-to-one ratio?

[Reading copy](Weights.pdf) · [Previous result](../intrinsic/README.md) · [Formal checks](lean.log) · [Schedule checks](check.log) · [Native test](native/Bridge.obl)

**No.** The packet specifies a fair sign law within one history. Its counters give no exchange with another completed history. Even granting reversible moves on every raw completion of an enabled record, no stationary traffic can cross between the two fibre sizes. On the visible records one can build the missing swaps. Even there, the same ordered list of actors can yield two different weight ratios.

### Which weight is missing?

Fix the [three-block example](../intrinsic/packet/README.md) and one allocation convention. There are 286 indexed flat covers and one curved history. Each flat has one empty early word. The curved history has twelve fair internal signs. Three visible register parities leave nine binary choices. Let $a_f$ be the mass of a flat word and $b>0$ the mass of **one** curved sign word. For total curved mass $\theta$ the context weights are
$$
w_f=a_f,\qquad w_v=512b,\qquad b=\theta/4096,\qquad v\in\mathbb F_2^3.
$$
The question is whether $a_f/b=512$ for every $f$. Fairness already fixes all eight $w_v$ relative to each other. It leaves every $a_f$ and the scale $\theta$ undetermined.

### What would suffice?

For any finite selected transition matrix on the retained records, the answer is exact. The target is the unique positive stationary law compatible with sign fairness **if and only if** the columns sum to one and every flat is connected to some curved record in the undirected support. For example, state-independent selection among permutations guarantees the column sums. Neither uniform counting nor a crossing equation enters the derivation.

Two `change` gates can expose enough curved profiles for such a connection with a suitable comparison and actor menu. Four are necessary and sufficient for a single orbit of all 294 records under fixed linear words. A reversible implementation on the raw paths requires further resources. The following pages separate these requirements and give a counterexample even with the proposed connections.

## What can actually move?

[The packet specification](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L5-L15) describes one-shot firings and passive unit hits. The observer is given neither firing bits nor hit identities. The 294-record experiment already grants the stronger observer from the previous study who can retain the indexed cover and three early parity answers. All impossibilities below specify which of these readings they use.

**Completion is terminal.** With $q>0$ blocks, all feasible histories have $4q$ firings. No completed firing set properly contains another. A complete history cannot become a different complete history by appending firings. In fact the early packets and late packets are disjoint. Even one fired identity in a completable prefix determines the side. The [prediction model](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) conditions signs on history and allocation. Editing an existing sign, changing a placement or composing glides does not change which packets fired.

**An edit is possible as a relation.** For the baseline $B$ and flat covers $L_S,L_T$, the incidence equations give
$$
d_H(B,L_S)=8q,\qquad d_H(L_S,L_T)=2(q-|S\cap T|)\le 2q .
$$
At three blocks an exchange must toggle 24 firing bits in one feasible step. The integer kernel on the union of the two firing supports is precisely $\mathbb Z(B-L_S)$. The exchange is indivisible there. XOR by the difference works on precisely the two endpoints among feasible histories. With at least two flats, every Hamming isometry of the feasible set fixes the baseline. [Proof and replay](exchange/README.md) · [All 41,041 pairs](exchange/graph.log).

Even granting all such partial exchanges and equal transport at their two ends equates **history** masses. Then $a_f/b=4096$. The same move on the firing vector has no preferred one-eighth of the early history.

### The scope of admission

[D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) separates static comparison, execution and selection. [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) places permissions in the formulation. [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) defines a profile transformation. [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) requires admission even for an algebraically valid rewrite. [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) leaves the next act open. [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) identify states through future tests. None of these declares a passage between two completed packet histories.

As a direct non-identification proof, hold fixed every case, read, enabled word and successor. Give the curved history any mass $0<\theta<1$ and divide the remainder positively over the flats. Retain the conditional sign law. All deterministic future answers and their availability at every case stay the same. The [preservation test](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) has exactly the same colliding pairs, including for the entire future. Frequency queries or a prescribed start ensemble would add information. For example, a named $z$ sign flip toggles its parity on every curved record and fixes precisely the flats. Every symmetry commuting with that command preserves its fixed set. Thus even the symmetries of the visible sign action keep the populations separate. The [two-change gate](native/Bridge.obl) explicitly violates this commutation.

The [D7 selection requirement](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) calls for a specified selector and explicit seeds for random choices. We use transition matrices to test possible laws and a periodic actor list to test deterministic execution. These are conditional experiments.

## The obstruction for partial raw actions

Consider any finite reusable record. Denote its nonempty raw fibres by $X_i$ with sizes $n_i$. An action can be partial. Its availability must descend to the record, and an enabled action must take all of $X_i$ into a single $X_j$. Otherwise a future query already distinguishes completions of $i$. This is the [continuation test](../history/README.md) applied to availability and to the next record.

**Theorem.** Let $w_{ij}\ge0$ be stationary traffic, so incoming and outgoing totals agree at each vertex. A periodic trace gives such traffic by counting its steps. A stationary process with memory gives it by taking one-step marginals. Either of the following hypotheses suffices, used consistently across the positive traffic.

* Every used move is injective on the whole source fibre. Reversible raw moves have this property.
* Every used move maps the source fibre onto the target fibre. This holds, for example, when each deterministic move transports the entire conditional uniform law to the new conditional uniform law.

Then every positive edge satisfies $n_i=n_j$. Under injectivity the differences in
$$
0=\sum_{ij}w_{ij}(n_j-n_i)
$$
are nonnegative on the support. Under surjectivity they are nonpositive. The equality follows by summing incoming and outgoing traffic. Every term vanishes. Rescaling the traffic by **any** positive function of $n_i$ preserves balance and routing probabilities. [Lean proof](fibres/Fibres.lean) · [Sharp bounds and exceptions](fibres/README.md).

In particular $1\ne512$ forbids recurrent traffic between the two populations in either regime. A one-way transient entrance can still exist. A raw swap that singles out one of 512 completions fails the successor test. A mixture of incomplete deterministic preparations can fill a fibre, using the selector itself as a source of variation.

### The missing nine bits

A deterministic visible transposition has to send 512 early completions to the one flat word in one direction. In reverse, full conditional support from that flat requires at least 512 input possibilities, exactly nine bits for a fixed-length binary seed. Six free $z$ signs and the three $c$ signs suffice once the destination parity is specified. The reverse direction may erase the rank if reversibility is dropped.

For a bijective lift, keep all early words and pad each participating flat with 512 states. Pair equal ranks. This is sharp. An independent scratch register with $m$ possible states everywhere leaves unequal sizes $m$ and $512m$. It can implement the gate on clean inputs only. With the flat-only padding, querying hidden parity after a swap forces a second reusable class on every flat. The [native construction](native/README.md) attains exactly 588 future classes for visible plus hidden queries. These extensions change the formulation.

## Which curved profiles can a linear word reach?

Keep the firing vector and three visible parities $x,y,z$, extended by zero on the flats. This is a specific linear encoding of the [previous record](../intrinsic/README.md#attaining-the-bound-with-the-packet-signs). Allow $k$ extra binary `change` outputs in the bank, including shared intermediate products. XOR reads are free. The actions being tested are **fixed words** whose induced maps are affine in this common bank and permute the legal records. Intermediate vectors may leave the legal set. Here the bank is an explicit vector encoding, with a pairing supplied separately. Fixed-actor F18 words are linear by [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). An actor recomputed conditionally on the state or a partial-domain guard need not give such a word.

**Pullback.** Every flat has a linear singleton read. At counter $E_0$ its unique indexed copy of $012$ or $015$ fires only on that cover. If a word takes curved $s$ to flat $f$, pull the singleton of $f$ back along the word. Injectivity makes it the singleton of $s$. On the curved cube the firing vector is constant. Without products the reads are affine and cannot isolate a point. With one product every read has degree at most two. Its XOR over all eight inputs is zero, whereas a singleton has XOR one. This obstruction is independent of the chosen alternating form.

**Sharp capacity.** Suppose $m$ curved vertices are individually isolatable, possibly by different reads. For any subset of $j<8$ of these, choose a remaining vertex $u$. In the $(3+k)$-bit bank on the cube, translate each of the $8-j$ remaining vectors by every sum of the $j$ differences $r(s)-r(u)$. The singleton reads recover which differences were added. Subtract them to recover the starting vector. This is an injection, so
$$
2^j(8-j)\le 2^{3+k}.
$$
Taking $j=3,5,7$ gives the upper bounds below. [Isolation.lean](Isolation.lean) proves the pullback, arbitrary-size packing, finite bounds and one-product obstruction.

| Retained products | Largest number reaching flats | Added product at this step | Isolated curved set |
|---|---|---|---|
| 0 | 0 | none | empty |
| 1 | 0 | $xy$ | empty |
| 2 | 2 | $(xy)z$ | $x=y=1$ |
| 3 | 4 | $xz$ | $x=1$ |
| 4 | 8 | $yz$ | whole cube |

For example $xyz$ and $xy+xyz$ isolate the two ends of the line. On $x=1$, the reads $x,xy,xz,xyz$ give all four singletons supported there. The last gate completes the multilinear basis. These products reorganize existing information. No new case label was added.

## When the bounds are attained by turns

**Exact obstruction space.** Let $A$ be the four-dimensional affine truth tables on the three-bit cube, $W$ the span of all retained reads restricted to that cube and $4+r=\dim W$. Use binary dot product on truth tables. Two affine functions have a product of even support, so $A=A^\perp$ by dimension. Consequently $W^\perp\subseteq A$. This is the [algorithm's cancellation test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6564a50240eb9437d4a262ed75ab60954ba00070/algorithm-20261223/ALGORITHM.md#L841) on this packet.

The singleton of $s$ lies in $W$ iff all members of $W^\perp$ vanish at $s$. If the constant one is in that space there are no such points. Otherwise its $4-r$ independent affine equations have independent linear parts, since a dependency would give a nonzero constant. Their common zero set has dimension $r-1$. The first rank-increasing product is quadratic at most and has even support. Thus a bank built by `change` with any isolated points has $r\ge2$. Its complete set of isolatable points is an affine line, plane or the full cube. The [enumeration](check.log) covers all 67 spaces containing $A$, including those requiring a non-gate input at that rank.

**Construction.** Any singleton obtained on the cube extends to the full bank by clearing flat values with their indexed indicators. The constant one is available by XOR of all indicators at $E_0$. Thus the isolated curved vectors and all flat vectors are independent modulo the span of the other vectors. Take them as part of a basis with a complementary basis spanning the spectators. Compare every two distinct chosen vectors positively. Couple this block silently to the spectators. On the latter choose a nondegenerate alternating form, extending the ambient space by one unused direction if their dimension is odd. The chosen block has even size for each construction in the table. Its off-diagonal-ones matrix is nonsingular since a kernel vector must be constant and a nonzero constant does not vanish.

This provides a possible [F2 comparison](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md). On two chosen vectors $r_i,r_j$ the actor $r_i+r_j$ pairs to one at just those two retained items, so the F18 turn exchanges them and fixes the rest. Hence the bounds are attained given the comparison and actors. Under unique distinct-pair sums a total single turn can swap only positive neighbors agreeing on every third comparison. Connectivity by such turns forces complete comparison. [Exact criterion](twins/README.md).

For $d$ retained parity bits with the same flat indicators and early bit, a first isolated vertex costs $d-1$ products for $d\ge1$. A singleton has degree $d$. In any XOR/product circuit with $k$ products the degree is at most $k+1$. Replace the first product by a fresh variable, induct, then substitute it back into a multilinear polynomial. Degree rises by at most one. A chain of products attains the bound. Isolating **every** vertex costs $2^d-d-1$ by dimension, attained by adjoining all nonlinear monomials. These are costs for linear accessibility of singletons. The F18 realization above uses the specific packet dimensions.

## Exactly when a selected process fixes the ratio

Let $K_{ij}$ be a row-stochastic matrix on the retained records, possibly obtained by conditioning the observed stationary traffic on its starting record. Its positive entries describe the moves actually used. If the evolution has memory, this matrix describes one-step statistics only. Scale all weights by the common positive curved class mass. Fair signs now give $w_v=1$ for each curved profile. We ask when the stationary equation $wK=w$ both admits $w\equiv1$ and forces it among positive weights with these eight specified entries.

**Theorem.** The necessary and sufficient conditions are

1. $\sum_i K_{ij}=1$ at every $j$.
2. Every flat lies in an undirected component of the positive entries containing at least one curved profile.

*Proof.* Matrix entries are conditional on the record, so this test applies even to a selector using memory when its one-step matrix is held fixed. The first condition is exactly feasibility of the proposed constant vector. For any stationary $w$ under this condition,
$$
\sum_{ij}K_{ij}(w_i-w_j)^2
=\sum_i w_i^2+\sum_j w_j^2-2\sum_j w_j\sum_i K_{ij}w_i=0.
$$
Thus $w$ is constant along every positive edge. Conversely any vector constant on components is stationary. A component missing all eight specified entries can be rescaled, for instance by two. Normalizing the resulting weights preserves the conditional sign law. This proves necessity and sufficiency. [Lean proof including the converse](Balance.lean).

### Two gates for the weights, four for one orbit

Suppose the weight must be invariant under **each** admitted permutation. Equivalently test an average over the finite distinct moves with any state-independent strictly positive coefficients. Its columns sum to one. The theorem gives common invariance, since each move joins only points of equal weight. No requirement that all actors be equally frequent is needed.

With two products the construction on the preceding page permits a star joining every flat to one isolated curved point. Its other seven curved points need no edge. Conditional sign fairness already fixes their masses relative to the center. The star forces $a_f=512b$ for every $f$. Fewer than two products cannot do this in the fixed linear bank. If all visible parity translations must also act by linear words on that same bank, one bridge puts the full cube in the flat orbit. Now four products are necessary and sufficient. In the full comparison, transpositions generate the translations.

Without a common invariant law, permission to perform those exact same moves leaves the weights open. Even under stationarity, row-wise selection among permutations need not give the column condition. For the single flat and single profile control, forward and reverse rates $p,s>0$ give $a_f/b=512s/p$. Neither the return identity nor a shared edge fixes the two holding times.

## One ordered actor sequence, two different ratios

Grant the strongest proposed menu of flat-to-curved swaps. There are $286\cdot8=2288$ actors. Each $a=(f,v)$ transposes just $f,v$ and leaves every other record fixed. A tick counts a command even when the record stays fixed (an idle or silent step). A period counts the record immediately before each command.

**Theorem.** There is a single finite periodic list of these actors and two different initial records returning after that list. Both runs use every actor at every record. For each actor the two runs have identical successful counts in each direction, hence also identical total silent counts. Run X visits all records equally often. Run Y visits all histories equally often. With fair signs the raw ratios are **512 and 4,096**.

### Proof by paired trajectories

The vertices are ordered pairs $(i,j)$ of different records. One actor sends them to $(ai,aj)$. This graph is connected. The bipartite swaps generate all permutations, since along a connected graph one can conjugate edge swaps to obtain any transposition. Thus they act transitively on the ordered pairs.

Fix a rational $0<\tau\le1$. For each actor give every outgoing pair edge initial multiplicity $\tau/293$. Holding $i$ fixed leaves 293 choices of $j$. Add the remaining $1-\tau$ for this $i$ as follows.

* If $i$ is an endpoint, give it all to $j$ equal to the opposite endpoint.
* If $i$ is idle, share it equally over the idle flats $j\ne i$.

Each added edge is either a loop or has the same addition on its reverse. All multiplicities are positive and incoming and outgoing totals agree. Clear denominators and take an Euler circuit, which traverses every edge with its specified multiplicity. Its labels give the common ordered list. The two coordinate projections are actual runs of **that very list**. Repeating the circuit is a deterministic schedule with a phase counter.

Before clearing denominators, each actor has mass one at every first-coordinate position. In the second coordinate each endpoint also has mass one. Thus the successful exchange counts agree separately in each direction. Each of the seven idle curved positions in the second coordinate has only the base mass $\tau$. The total mass per actor is 294. Consequently
$$
\theta_X=8/294,\qquad \theta_Y=(1+7\tau)/294 .
$$
Take $\tau=1/287$. Then $\theta_Y=1/287$. Relabeling within either population leaves the construction unchanged after summing over actors, so each flat in Y also has mass $1/287$. The full sequence of actor labels alone cannot distinguish the two ratios. Reading the initial record or the ordered outcomes can distinguish them. The [small replay](check.log) uses three flats, two curved profiles and $\tau=1/4$. It lists the six actors in lexicographic order, encoded as digits 0 through 5.

## How much freedom remains in a trace?

### A sharp interval

Keep X uniform at every actor, equality of directed hit counts per actor, and full support of record–actor pairs in both runs. In Y each actor still has one unit at each endpoint after scaling its total to 294. There must also be positive mass at idle records of both kinds. Hence
$$
\frac1{294}<\theta_Y<\frac{293}{294}.
$$
Every rational value in this interval occurs for some common periodic list. In the idle row of the construction, send fraction $p$ of the extra mass to idle curved $j\ne i$ and the rest to idle flats $j\ne i$. This changes only loops. For $0<\tau<1$ the result is
$$
\theta_Y=\frac{1+7\tau+292(1-\tau)p}{294}.
$$
The endpoints for fixed $\tau$ tend to the asserted limits as $\tau$ decreases to zero. A sufficiently small positive rational $\tau$ gives a rational $0<p<1$ for any interior rational target. For a **fixed** list and fixed initial record the run is deterministic. The interval ranges over lists.

**Lifting the two runs.** The ratios above can be read by conditional disintegration. They can also be attained by deterministic cycles on the *extended* flat-padded space. Give each coordinate a nine-bit rank. Replace each swap by ten lifts that XOR either zero or one of the nine unit vectors into the rank when moving. Use equal shares of the edge multiplicity for each lift at every rank pair. They remain reversible and balanced. Zero shifts connect every visible ordered pair with fixed ranks. Put just one coordinate at an incident endpoint, perform a shifted swap and undo it by the zero-shift swap. This toggles one bit of that rank alone. The extended graph is connected, so the Euler argument applies. Each rank occurs equally at a given visible position and erasing the flat ranks gives the claimed raw laws. This tests sign fairness in the time marginal, without assuming independent new signs at every tick.

### Which clock is being counted?

If only active cross swaps count, the two sides alternate. Any closed run of positive length spends half its active ticks on each side. That clock gives neither proposed ratio. If the deterministic chooser sees just the current visible state, eventual motion is a cycle. A nontrivial cycle alternates and visits at most eight distinct flats. No single such run covers all records.

For a deterministic controller allowed to update extra memory on silent ticks, the exact minimum to realize equal visible frequencies on **one eventual cycle** is 36 memory values. If each record occurs $L$ times, the cycle needs at least $L$ memory values and at least 286 exits from curved positions to reach the different flats. Hence $8L\ge286$. Conversely interleave 36 rounds of the eight curved records with 288 flat visits cycling through the 286 names. Pad the flat visits by silent commands to 36 ticks per flat. The visit number at each record implements the cycle. [Checks](check.log) verify this controller and the 512-visit variant. This measures selector memory on the quotient, separately from the nine bits needed for a raw transfer.

## Consequence for entropy and verification

Use the [same pivotal answer](../intrinsic/README.md#attaining-the-bound-with-the-packet-signs) as before and observe only the 294 records at a time sampled uniformly in a period. With the sign law at those records, each curved comparison is balanced and every flat comparison is forced. Thus the conditional entropy in bits and $U=E\,\mathrm{Var}((-1)^Y\mid R)$ are both $\theta$. For equal flat weights within each run the two marginals give

| Run | Flat word / curved word | $H(Y\mid R)=U$ | $d$ | $r^2=d^2+U$ |
|---|---|---|---|---|
| X | 512 | $4/147$ | $6/7$ | $16/21$ |
| Y | 4,096 | $1/287$ | $36/41$ | $9113/11767$ |

These coordinates are consequences of the two preparations. The proof never imposes a geometric equation. Conditioning on a phase, hidden rank or longer record changes the observer. For a proposed implementation the decisive evidence would be a cross-history operation, its raw lift and a selection mechanism satisfying the column and component tests under the intended clock.

### Evidence boundaries

This study continues [aa8f676](https://github.com/WILLxORxBILLY/obelisk-everything/tree/aa8f67677f1f5e58f3af3b28aaeaa95fb2228e13/new/entropy-geometric-frontier-20261228/intrinsic) on [the original base](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). The [packet boundary](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/boundaries.md#L31-L35) distinguishes determining a history from choosing and updating it. The later [framework step 90](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b51db4a5f82bd8ab2ab40a865ebfc3ea4022272d/framework-20261223/CHAIN.md#L333-L343) distinguishes items and event counts. [Step 97](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b51db4a5f82bd8ab2ab40a865ebfc3ea4022272d/framework-20261223/CHAIN.md#L437-L447) concerns permission under a specified view of meanings. The [N2 audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d069440effef9e851bd8f715b5cf6761f18f7fb/deep-pass-20261222/open-questions/NOTHING-SUPPLIED.md#L1-L16) records withdrawal of a stronger schedule claim. The controls here explicitly supply permission and a selector when required.

* **Lean.** [Replay](replay.sh) · [Log](lean.log) · [Exchange](exchange/lean.log) · [Fibres](fibres/lean.log) · [Turns](twins/lean.log). Five new files, 33 printed dependency reports, only subsets of `propext`, `Quot.sound` and `Classical.choice`. The exact affine-space classification, constructions, controller bound and Euler argument are written proofs.
* **Finite checks.** [Code](check.py) · [Log](check.log). All 86,142 ordered pair vertices were reached. Multiplicities were checked exactly for a representative actor and transported by relabeling to every actor. The large periods are certified by the circulation argument. A five-record control explicitly replays a 480-tick list from both starts.
* **Native.** [Replay](native/README.md#verification) with the v8 stand-in accepted 21 judgments and rejected 21 isolated reversals. Raw certification returned 2 for missing `StandardComplexity`. A copy removing only that unused import checked all 21 proofs. No execution rule or physical implementation is inferred.

Set `MATHLIB` and `WORKDIR` as in the [toolchain instructions](../Verification.md#reproduce). Run `bash replay.sh` here and in `exchange`, `fibres` and `twins`. Run `python3 -I check.py`, `python3 -I exchange/graph.py` and the native replay. Render with `python3 -B render.py`.
