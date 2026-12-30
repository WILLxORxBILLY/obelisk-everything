# 05 · What an identified port determines, and what it costs to execute

## Theorem 3 · Composition in three steps

Use two continuing owners, with private contexts and local current states sufficient for the admitted future. A port is a direction of attachment. Only the attachments are identified. The interaction may have a finite set $P$ of admissible end values. No value is silently added to the external input, and no owner gains access to the other's private record. In the following finite model a value is a specified compatibility witness of the joint relation. A relation specifies neither an implementation of a selector nor a free receipt.

### I. Intrinsic relation

Write the local incidence relations for a specified call $a$ as $A_a(x,p,x')$ and $B_a(y,p,y')$. The intrinsic joint relation retaining the end value consists of precisely the tuples satisfying both at the **same** $p$. Hiding that value gives
$$
 J_a((x,y),(x',y'))\quad\Longleftrightarrow\quad
 \exists p\ [A_a(x,p,x')\land B_a(y,p,y')] .
$$
This is a join and projection. It depends only on current local incidences. A meet alone specifies neither which call fires nor whether such a transition is scheduled. With no witness there is no edge. A required refusal would be an additional specified result. With several witnesses, a unique projected destination exists exactly when all enabled witnesses have the same projected destination, on the actual reachable set. This statement concerns the graph. A stochastic law requires weights or an instrument. Existence of witnesses supplies neither.

For several identifications the simultaneous conjunction and final existential quantification commute in order, up to the specified variable identifications. Eliminating a private index is valid once no remaining factor uses it. Dropping a still-shared index can enlarge the relation. Two unary constraints requiring 0 and 1 at that end are a minimal counterexample. These are intrinsic statements even in a formulation without an execution clock.

### II. Compatible support and reversible transport

Take finite deterministic projected actions for this part. A local physical slot $i$ has profile $S_i$ of simultaneous obligations and a slot $j$ on the other side has $T_j$. For a given set $R$ of joint contexts the obligations on the product slot are
$$
 U_{ij}=(S_i\times T_j)\cap R .
$$
Here we assume product-supported obligations on each actual pair, with no restriction between the internal representatives beyond the stated joint context. More generally compute $U_{ij}$ from the actual incidence of representatives. Taking full rectangles in the presence of a preparation correlation can overstate the cost. Include empty slots when needed for permutation completion.

For each terminal name take all obligations at $U_{ij}$, including joint requests. Require **one** admissible answer per slot and name. For pure targets different required rays conflict. For trace balls on definite slots this is the simultaneous intersection test. For exact mixed preparations the test is sufficient, and necessary for distinct targets with disjoint support intersections by positivity. It need not be necessary for overlapping faithful outputs. A stopping rule that reads only a proper factor also requires consistency across its indistinguishable slots.

For each independent letter, put an allowed edge from $z=(i,j)$ to $w$ when the whole nonempty defined image $J_a U_z$ lies in $U_w$. Intersect with any actual target restrictions on the physical slots. Then the following is an equivalence for this assignment of simultaneous obligations.

* A closed permutation for each letter carries the assigned obligations, with common terminal answers.
* The answer tests pass, required starts are covered, and for every letter and every subset of its required source slots the union of allowed targets has at least the size of that subset.

A slot without any obligations on a letter imposes no condition on the permutation. The equivalence follows by Hall matching and completion. For repeated copies use the same test with integer margins. Replacing margins by real weights without a realization or rounding argument changes the problem. The criterion is local in letters because this model specifies no extra equations among their unitaries. If the action on bare slots is itself prescribed, the only allowed target is the prescribed one. In particular the test gives no licence to reroute an owner-specific update incompatible with the stated contact.

**Descent from two lattices.** Suppose the local reached support families, including any required flags, generate distributive subspace lattices on the two spaces. Choose the simultaneous bases of [Report 06 §05](../report-06/05-descent.md). Under the product hypothesis the joint supports $H_x\otimes K_y$ are coordinate subspaces in the tensor basis. Sums and intersections for the full joint contexts remain coordinate. Every admissible linear isometry on the joint space satisfying successor inclusions has matrix entries supported on allowed profile arrows, provided the arrows encode those inclusions alone. A nonzero determinant term supplies a permutation. Thus with compatible coordinate answers there is a classical realization of the same product dimension. For a literal physical implementation the isometry must be provided or tested as below. Conversely a matching gives an isometry of the abstract coordinate register. It need not implement the prescribed map on a nonorthogonal basis. This distinction separates representability of the answers from enactment of the operators.

A useful special case has local **visible-end** permutations $F_{a,p},G_{a,p}$ on slots, with exactly one enabled $p$ at each required source. If the profile obligations survive, the update is reversible on the closed product register iff the images of the enabled source sets for different $p$ are disjoint. Within each fixed $p$ it is already injective. Equivalently the output pair and $a$ recover the used end. With several simultaneous requirements on one slot, first check pointwise agreement of their prescribed images. Recoverability of the witness itself is unnecessary when several witnesses describe the same source and image.

This composition can be iterated retaining actual boundary profiles. Compiling each piece after prematurely suppressing the end can lose a useful compatibility constraint. Taking an arbitrary optimum of each subproblem and requiring their product need not minimize the joined problem.

### III. Actual unitary actions and the missing carrier

On matched input subspaces $V_i$ suppose the prescribed local operators give specified isometries $F_i:V_i\to H$ into a common finite output space, with equal ambient input and output dimensions. A single unitary realizes them exactly iff for all $v\in V_i,w\in V_j$,
$$
 \langle F_i v,F_j w\rangle=\langle v,w\rangle .
$$
The test includes intersections. Summing the identities preserves the squared norm of every formal sum. Thus the assembled map respects every linear dependence, is an isometry on the sum, and extends unitarily. For tensor maps it suffices to test products of the two local inner products on spanning tensors. Local preservation for equal port values says nothing by itself about different values. If only rays are prescribed, choice of phases is part of feasibility.

There is an exact price when the specified incoming and outgoing obligations are pure unit rays $v_i,w_i$, including all matched cases of one call. Allow a blank carrier that must stay in the closed device, with the specified pure output on the named factors. Write $G,H$ for the input and output Grams. Then
$$
 \boxed{\dim E_{\min}=\min\{\operatorname{rank} K:
 K\succeq0,\ K_{ii}=1,\ G=H\circ K\}.}
$$
An empty feasible set means impossibility even with arbitrary blank memory. The symbol $\circ$ denotes entrywise multiplication. A joint pure output with pure named marginal factors as $w_i\otimes e_i$. Taking inner products proves necessity and Gram factorization plus the preceding isometry argument proves sufficiency, absorbing arbitrary phases into $e_i$. For orthogonal input labels with prescribed classical output points the price is the largest incoming fibre: inside a fibre all carrier vectors must be orthogonal, and the same orthonormal list works anew in each fibre. For orthogonal inputs going to **nonorthogonal** distinct output rays, two carrier dimensions can already be necessary even though the visible map is one-to-one. Nonorthogonal inputs going to orthogonal outputs cannot be repaired by blank space. If an outside register already labels the input orthogonally, it has changed $G$.

For repeated pure-state specifications with one start, index rows by actual legal prefixes $h$ and let $w_h$ be the required current pure state on the named factors at every prefix. The same reasoning gives the exact persistent carrier minimum by minimizing $\operatorname{rank}K$ over correlation matrices for which $M=H\circ K$ obeys
$$
 M_{ha,ka}=M_{h,k}
 \quad\text{whenever both continuations are legal}.
$$
One fixed isometry per letter follows on the corresponding span. A prescribed initial carrier ray can be reached by one common basis change. Optional stops without prescribed internal pure factors require a shared channel formulation instead. In particular this formula may not be imposed as a new internal requirement on the bank problem. In general the least single-call fibre is not a reusable bound.

## A one-port interaction with no local statistical history

Give the two expressions binary current ends $x,y$. Only these public attachments participate. The private contexts can be singletons. One identified direction admits four witness values $(u,v)$. The first incidence allows $u=x$, the second $v=y$. For a public bit $a$ apply, on that witness, the two local permutations
$$
 x'=x\oplus u\oplus v\oplus a\oplus1,\qquad y'=y\oplus1 .
$$
Equivalently the matched relation is $x'=y\oplus a\oplus1$, $y'=y\oplus1$. A two-bit value here is an explicit feature of the contact table. A single binary comparison is not assumed to supply it. No private state is inspected. Under uniform common initial bit $x=y$, each marginal remains uniform under **every fixed word** and the joint parity equals just the latest command. There is no previous command in the intrinsic joint state. Two owners remain two.

A physical inverse with $a$ and the matched witness is immediate. With $a$ and the new pair, one additional bit $x$ suffices and is necessary, since the old $y$ follows but the old $x$ does not. If only the terminal joint parity is required after each update, the sharp closed cost through $T$ is **exactly $2^T$ points or dimensions**. Distinct final words with different last bits have orthogonal supports. A common last bit can be stripped by unitary inversion, recursively proving orthogonality for any two different words of length $T$. A circular $T$-cell tape rotates the oldest unused zero to the write position and XORs the input there. The latest bit is in a fixed cell, with no clock. The uniform pair law at a terminal stop can also be sampled from its parity.

For literal current factors and both possible initial points, the same argument with distinct seed values distinguished by $y'$ gives $2^{T+1}$ orthogonal end states. In a product with the two exposed bits the maximum terminal fibre needs $2^{T-1}$ hidden points. This lower bound is attained for $T\ge1$. In coordinates $(x\oplus y,y)$ plus $T-1$ blanks, make the first coordinate the head of the circular tape and flip the second on every step. The current pair and resulting joint relation are exact at every step. Nothing in the relation itself says that an additional owner or history has appeared.

Even a **single binary end value** can force the same loss. On $x=y=p$ use $x'=x\oplus p\oplus a,\ y'=y\oplus p\oplus a$. Both endpoints now equal $a$. Each local map for fixed $a,p$ is a permutation. After hiding $p$ the diagonal has a two-to-one reset. In contrast flipping both matched equal bits by $a$ alone is bijective, with the same incidence and same potential for contact. Thus neither incidence nor the number of owners fixes the execution price.

## Source and contract checks

The [sovereignty passage](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/obl-20261223/OBL.md#L432) and [original attachment description](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L1910) distinguish attachment, admissible action and enactment. [Observer 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d08ea25/new/observer-composition/REPORT-06.md) gives positive recovery for a fixed rank-one division and a parity law for marked binary comparison rows. A mark determining a comparison profile is a separate question from recovering a used witness after an action. Neither test implies the other without a specified bridge.

[Hidden return 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dcd19937/new/hidden-return/06/REPORT-06.md) permits two individually fair released bits, undo of the first probe, and waits before and after. For the given rational guarded class the decision changes from decidable when the post-undo menu repeats from delay one to recursively enumerable complete when repetition need start only at delay two. Joint cylinders on the same seed are essential there. A terminal sampler cannot stand in for an earlier release. Even two reads of the same deterministic bit with true undo and no advance must agree despite both marginals being fair.

[Blueprint 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/03294f53/new/blueprint-one/REPORT-05.md) requires every copy of every sharp label and saves one external binary digit with the known undo letter. That changes the target multiplicity in the matching test. Its NP-hard fixed additive live-bit allowances and selectively guarded certificate concern the resulting integer allocations. The example above prices accumulation when no external digit is available. See [observation 50](../pins/50.tsv). These cross-reads do not introduce observer tapes or extra port generators into the closed theorem.
## Addendum · Test the price on the same display

[Observation 51](../pins/51.tsv) advanced all four relevant branches during verification. Here is one way to apply their distinctions directly. Keep **all four** possible current pairs in the parity example, and allow a parity question now or after any further letters. Each run has only one terminal test.

* With only parity visible, both future letters induce constant maps on the two parities. Every old parity gives the same next response for a given letter. A fresh terminal question about current parity distinguishes the two classes. The predictive record is exactly one bit. A single externally retained old parity inverts this quotient. The two physical ends themselves require the old left bit, equivalently the old parity given the surviving right bit.
* Replace the contact by the single autonomous permutation $(x,y)\mapsto(1-x,1-y)$ on the same product. Exactly the same comparison classes survive and the joint readout has exactly the same missing direction in binary row space. Now neither the quotient nor the literal two ends require an extra digit. Even the sign of the **growth rate** cannot be inferred from that lost direction. If the letters of the first experiment are reused, the two-class quotient still forces $2^T$ orthogonal states from one fixed initial pair, by the stripping argument. An input promise restricting the initial pair alone leaves this lower bound intact.

[Blueprint 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8/new/blueprint-port/REPORT-06.md) sharpens integer reconstruction on distinguishable modes with affine surjective residual maps. Its reset of just the right end makes the next comparison read the old left bit. In the constant-parity contact here, the next comparison instead reads the command. Both bare operations have two-to-one fibres. The predictive quotients differ. The projected constant map is not surjective onto the whole two-class target, so applying a uniform incoming-load formula to that target would also fail.

[Hidden return 07 §9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5499dd56/new/hidden-return/07/REPORT-07.md) tests equality of projected transition and output rows on fibres. Parity in the first example passes that test on the common domain. The inverse can still fail. The same report's five-name recurrent example passes every finite horizon without a single finite perpetual implementation. That experiment supplies two actual reads, a physical undo and a common waiting process. It cannot be tested by matching terminal requests separately.

[Observer 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0581c8d1/new/observer-composition/REPORT-12.md) imposes closure by available genuine joint questions. The disagreement and simultaneous-hit cases have different operand recoveries. [Entropy on shared ends](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c55bdb8/new/entropy-geometric-frontier-20261228/gluing/Port.md) identifies losses under explicit binary incidence assumptions. In our parity display a comparison plus either *old* operand recovers the other exactly, and the comparison alone drops the simultaneous flip. Nothing grants either operand to the next inverse. The witness alphabet of the contact table in this chapter is specified locally. We do not identify arbitrary projective directions with binary incidence rows.
