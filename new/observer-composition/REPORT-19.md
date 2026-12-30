# 19 · What can an exterior actually retain?

[Main proof in Lean](history/proof/Exterior.lean) · [Blind extensions](history/proof/Blind.lean) · [Acquisition](history/acquire/ACQUIRE.md) · [Record sizes](history/fibre/CODE.md) · [Pinned sources](history/pins.tsv)

**A recorder exists precisely when the equalities that its actual access and operations force can coexist with the distinctions its future requires.** In the freely programmable classical model this becomes a closure calculation on occurrences, before choosing any representation. A supplied executor imposes one further simultaneous implementation test. An inverse is a new source of forced equalities. It can make the observable quotient impossible to use as the whole physical record.

## 1 · Three tests that already disagree on the plane

Use [F1–F3](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) only for the initial comparison. In this example separately grant the full separated binary profile space, alternating nondegenerate pairing $B$, all nonzero actors and [the guarded action](REPORT-18.md). A successful $a$ moves $x$ to $x+a$ exactly when $B(x,a)=1$. Failure persists. Write words chronologically. The full effect $g_w$ records the domain and all outputs. The base record also contains the length $n$. No calendar, incidence frequency or law selecting a particular word is implied.

In the plane let $B(A,B)=1$ and $C=A+B$. The first two columns below give distinct spells of a common action.

| Words | Complete effect | Extra question |
|---|---|---|
| $AAB,\ BCC$ | Only $C$ succeeds, going to $A$ | The first call differs. Both have one immediate repeat. Prepending $A$ changes the repeat parities to zero and one. |
| $ABC,\ CBA$ | Only $B$ succeeds, returning to $B$ | The respective paths are $B,C,A,B$ and $B,A,C,B$. Both use exactly the same actors, each once. |

One and two calls have distinct effects within their respective lengths on the plane. A repeated pair tests its own hit set and restores it. For distinct $a,b$, only $b$ succeeds on $ab$, giving $a$. In rank four a distinct commuting pair can already be exchanged at length two. [Origin 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) gives the general mixed-triple ambiguity. [18.1](REPORT-18.md) shows why every two-sided feasibility test still agrees. Every function of $(n,g_w)$ also agrees, including any additional test synthesised from that pair. No amount of storage added **after** this loss can restore the spelling.

Now change the experiment. Embed the three **names** into a larger comparison space preserving their pairings. Keep $A,B$ and replace $C$ by $C+T$ where $T,U$ are a second orthogonal hit pair. Both spellings in the first row still agree from $C$. But from $C+U$ the first succeeds and the second fails. We have retested the whole lifted word at a new input. This requires the lift before taking the product. Preserving all fusion equations would have forbidden this lift.

The second row withstands **every** such uniform replacement, even with unlimited new profiles. For any lifted triangle $a,b,c$ of pairwise hits, the successive conditions simplify in either order to

$$ B(x,a)=1,\qquad B(x,b)=0,\qquad B(x,c)=1. $$

Both add $a+b+c$. No dependence $c=a+b$ was used. [Blind.triangle and Blind.stable](history/proof/Blind.lean) prove the identity and its stability inside every word. A fixed enlargement of this kind cannot record histories. [Native controls](history/proof/Exterior.obl) exercise the two different experiments. A comparison of the intermediate target with $U$ distinguishes the second pair in the lift. On the original plane the intermediate targets already differ.

## 2 · The semantic quotient and the exterior it would require

Let $H$ be the concrete histories admitted by a specified law, including preparations, any prior shared choices, branch data and incidence constraints needed to determine legal future uses. The law may depend on the entire past. The contract lists the base readings $b$, the additional questions $q$, the permitted unary and binary constructions, and how any released data may be used. For a common test domain include observable refusals and intermediate answers. Define

$$h\equiv_C h'\quad\Longleftrightarrow\quad
       (b,q)(C[h])=(b,q)(C[h'])\quad\text{for every admitted surrounding experiment }C.$$

Here $\equiv_C$ denotes agreement over the whole family. Include the empty experiment. The variable is a value supplied to the context. If used twice it receives the same assignment both times. Fix all other inputs as specified in the experiment. When histories interact through common variables, evaluate the joint feasible transcripts after matching all common occurrences of each variable. Use [15 §3](REPORT-15.md) to pull questions back through the actual relation. For example, an existential test of output set $T$ through a peer $K$ asks whether the current joint support hits $\{p:\exists j,\ K(p,j)\land j\in T\}$. Never replace that support by independently chosen marginals. For a required distribution use the whole joint law instead of support.

**Proposition 19.1.** On a common domain closed under context substitution, this is the greatest equivalence respecting the required observations and all constructors. With unrestricted current decoding, an exterior record $e$ is adequate for these observations exactly when

$$\ker(b,e)\ \subseteq\ \equiv_C.$$

It displays *exactly* the requested distinctions when equality holds. If $Q=H/{\equiv_C}$, a separately readable exterior field with free access to $b$ requires exactly

$$M=\sup_z \#\{[h]\in Q:b(h)=z\}$$

symbols in the static model. This counts a field, not the entire device.

**Proof.** Prefix a context with any construction. Equality of its results follows from the larger test. With several inputs, substitute one at a time whenever all intermediate substitutions are in the contract. Conversely a compatible equivalence propagates through any such term. The kernel test follows by factoring the contextual signature through the joint record. Distinct classes over the same base require distinct labels. Number the classes separately over each base to attain the bound. This last step presumes free choice of coding and decoding. A decoder denied the base needs its own test.

If two promises need agree only when **both** are applicable, pair compatibility can fail transitivity. A case requiring zero, an untested case and a case requiring one give the smallest example. There is no canonical quotient by such compatibility. Keep the actual tests as partial rows in the next theorem. Likewise, when a proposed substitution would sever a private correlation, retain a joint occurrence as the input. Contextual equality of individual marginals cannot license that substitution.

## 3 · The realization theorem on actual occurrences

An occurrence here is a node of an admitted preparation or composition experiment, before quotienting. It is not an assumption that its experiment takes place. Unfold all finite legal uses, including allowed combinations of results of earlier tests. Distinguish occurrences in different derivations of the same semantic history. A later command can create a new occurrence of an earlier semantic value. Identify tokens that must literally be the same physical value. Shared references are included as part of the joint state whenever they affect reuse.

Use the following diagram.

* $P$ contains the occurrence nodes. Every live node is generated from authorized preparations by a finite derivation. Include all required intermediate nodes. Describing mutually constrained values by equations alone would allow a cyclic assignment without any way to reach it.
* A root $s(x)$ can use only its granted read columns $r_i(x)$, with permission set $A(x)$ for installations. Assume a finite decision tree over countably many jointly readable bits and executable leaf preparations. A fixed blank has just one possibility. Include any legitimately shared input in the actual initial record. An actor arriving later may enter only through its authorized interface. Two different unannounced actors have the same update key.
* Each row $(k,p_1,p_2;p_3)$ requires a single operation at accessible key $k$ to take the current codes of $p_1,p_2$ to the code of $p_3$. Duplicate the input of a unary command. Use a public constant or a prepared blank for a null input. Include exactly the attainable tuples. For free inputs take *all* cross-history pairs. For shared inputs require an actual common assignment. Tie any two occurrences required to carry an identical code. Ordered readout of two slots does not grant an isolated site access to both. When sites are separate, draw a row for each local key using just its wires, with simultaneous choices made on pre-contact data.
* A demanded inverse restoring a pair adds two rows from the result to the original operands keyed by **only** the available undo information and projection number. Both must work simultaneously. A promised known operand may enter as a wire. A public cut, or one stored by a charged operation, is available only when specified. A wrong command needing rejection gets a separate obligation. If the inverse must merely reach a valid representative, use fresh predecessor occurrences with their own permitted futures. Requiring identity of the old code instead adds a tie. Any equation on the whole apparatus, including unreachable points, is an extra hardware constraint.
* Required outputs $y(p)$ can be the whole menu of total current answers. For a partial challenge make a separate decoder row on each demanded case into a result node with the prescribed answer. Unobserved sorts can have a constant output. The base must be observable if its value is counted as known. An exterior display exact in the sense of §2 can be required as one such output. Hidden codes may distinguish more. If even the hidden code must identify equal meanings, add the corresponding ties.

This is a deterministic classical interface. Hidden external choices must be included in lawful inputs and held fixed across uses. A desired mixed output law does not grant a sampler. For a finite causal stochastic contract the deterministic rows describe whole strategies before a supplied lottery is tested on stacked joint response laws as in [Integration 08 §§01 and 10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce65596c/new/integration/report-08/10-commitment.md). We make no reduction of quantum channels to deterministic hidden values.

**Theorem 19.2 · One implementation.** Fix a nonempty physical code set $E$ and an admissible family of joint operation and readout tables $(F,O)$. For a single authorized implementation to serve every required experiment, it is necessary and sufficient to find one such pair of tables and a single relation $R\subseteq P\times E$ satisfying

1. Every occurrence has a code, unique on that occurrence after all supplied choices are fixed. Tied nodes receive the same code. $R(p,e)$ implies $O(e)=y(p)$.
2. For every row, $R(p_1,e),R(p_2,f)$ imply $R(p_3,F_k(e,f))$.
3. For some finite read panel $J$, each attained cell of $r_J$ admits a common code in
   $$\bigcap_{x\text{ in cell}}\{e\in A(x):R(s(x),e)\}.$$

A relation pushed down from occurrences to semantic values may be many-to-many on a partial contract. No canonical choice of code per meaning is required. In particular the physical code at a node is *derived* from its incoming codes. The node index is never an extra argument to the executable operation.

**Proof.** Run a lawful implementation on the unfolded experiments, using the same choices on repeated keys. Its reached pairs witness the three conditions. Conversely select one permitted code per attained cell, compile the finite read tree, then use the given hardware. Induction in generation order forces the assigned code at every node. The same induction applies to undo rows and common-wire substitutions. Equalities around cycles imposed on reached codes are checked by the same rows. This proves safety for all finite experiments even if their lengths are unbounded. A controller that must eventually perform an action has a further liveness requirement.

[Exterior.joint](history/proof/Exterior.lean) checks the equivalence using [Report 17's selector](realize/spine/Selector.lean). Its obstruction form asks whether a single binary read stream can be approached by failures of every proposed initial code. Unattained limits count for finite formulas. For an arbitrary finite-access protocol replace the initializer by the actual strategy tree of [17 §5](REPORT-17.md). The formal table proof assumes the diagram represents all admitted uses. Proving coverage for a proposed physical system remains an application obligation.

## 4 · Remove the executor from the test

There is an input-only criterion in the freely programmable table class. Assume the whole current codes on a row really are accessible to that operation. There are no further hardware equations, prescribed nontrivial installation lists or forbidden tables. At each designated output sort use a nonempty answer set.

For a finite initial read panel $J$, start with the mandatory ties and all pairs of roots agreeing on $J$. Take equivalence closure. Whenever two rows have equal accessible keys and equivalent inputs in each position, identify their targets. Repeat to a fixed point. Call the resulting equivalence $L_J$. Include inverse rows in the same calculation. This construction uses neither the requested answers nor candidate hardware to infer equalities.

**Theorem 19.3 · Exact structural test.** A realization by unrestricted tables on some carrier exists iff

$$\boxed{\quad\exists J\text{ finite},\quad L_J\subseteq\ker y.\quad}$$

When the diagram is finite this is constructive. At a fixed budget $m$ for an exterior field with readable and usable base $b$, replace the condition by existence of **one** equivalence $P_0$ closed under the same rules such that

$$L_J\ \subseteq\ P_0\ \subseteq\ \ker(b,y),\qquad
\max_z\#\{\text{classes of }P_0\text{ above }z\}\le m.$$

Here the base is part of $y$ or separately required at every relevant node. Use typed budgets if outputs and operand slots are different resources. A closed equivalence passes the two-row implication for every pair of rows, including after any mergers. A coarsening of a closed equivalence need not be closed.

**Proof.** Intersections of closed equivalences are closed. A successful code assignment has such a kernel because a deterministic operation cannot return two values on the same key. Conversely give each equivalence class its own name. Identifying two input keys never prescribes different result classes, so define the operations by the rows and extend freely elsewhere. The same argument defines the output function and leaf table. The quotient by $L_J$ works in the unbounded case. With a width limit number the selected classes separately within their base fibres and use the same construction. This proves both assertions. The construction uses only initialized rows, no unoccupied witness on a cycle. For an infinite diagram the result is for abstract tables. It asserts neither computability nor a finite description of them.

[Exterior.least, necessary, capacity and saturation](history/proof/Exterior.lean) formalize closure, synthesis from a code kernel and the unrestricted theorem. The cardinality reformulation is the written relabeling argument. On a finite diagram any forced conflict has a finite derivation by mergers. On an infinite diagram with finitary rows each conflict still has a finite derivation for a fixed panel, by taking the union over finite stages. With partial tests it is important to record them as rows. Treating missing answers as a new required refusal changes $\ker y$.

**What “exactly” costs.** If the joint physical record itself must have exactly the contextual distinctions, its prescribed kernel must be closed, respect ties and be loadable. For forward total composition with full access, the contextual quotient passes the closure test by §2. Inverse and restricted access can invalidate it. If only the exposed record must be exact, require the quotient as a decoder. The hidden kernel can then be strictly finer. This explains how an eight-call recorder can display a seven-bit contextual answer while requiring 21 bits or more internally.

### An effective growing recorder

In the unrestricted online model with finite accessible inputs per call, a fixed blank, no external memory and computably expandable storage, an equivalent condition is a **computable naming of generated nodes by finite strings** with the kernel conditions of §4 and a computable initializer. Assume the legal row instances and required output instances are recursively enumerable with computable keys and assignments of the strings. Demand termination on attained keys only. For sufficiency enumerate the corresponding rows until one matches the actual key and input strings. Closure makes its output unique. This works on each promised use. For necessity generate the names by running the common routines on each finite derivation. Include legality decisions separately if rejection must terminate too. This is a uniform algorithmic condition, stronger than set-theoretic separation. In a finite diagram ordinary tables suffice.

In particular, with a unique blank and an effective alphabet of jointly logged event readings, every deterministic passive recorder factors through the **ordered stream available to it**. If two histories have the same stream, synchronous induction gives identical internal states, even if both have unbounded writable memory. Conversely when an appendable stream is authorized and all required answers are computable functions on that stream, it is sufficient for sequential readout. For chunk composition one must additionally compute the new stream class from every legal pair of deployed codes. An observation made starting in a private state need not have a context-independent chunk meaning. Apply the closure test before assuming concatenability.

## 5 · Where occurrence enters

[F20](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) supplies the mathematical sequence of enacted interactions. Equating the sequence with its own available physical record already assumes the desired acquisition. [F21](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) takes the selected view on supplied continuations. [F22](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) forms the right quotient. Arbitrary use as a factor requires all argument positions. Physical undo adds the reverse rows above. None supplies an actual selector of a path.

There is a noncircular local identity **conditional on a particular call**. In the full profile model $T_a x\ne x$ iff $B(x,a)=1$ for nonzero $a$. Given trusted consecutive states $x,y$ of exactly one effective step, $B(x,y)=1$ and the unique actor is $x+y$. Conversely a hit $B(x,y)=1$ supplies that possible step. The adjacency graph of possible effective motions is the original comparison graph. The premise of an observed single step cannot be recovered by this identity.

Keep the same table and same menu, and choose either an idle run or two effective calls $aa$ at a hit. The end state of the target is identical. The occurrence of a call differs. Even granting the length and complete action, the triangle above hides which first call occurred. Giving $a$ paired slots with time-indexed incidences, a write event or a stream of intermediate observations can repair this. Each supplies data beyond the static relation. If the *whole* physical system including the exterior must be restored exactly, an action followed by its actual undo leaves no available bit distinguishing that excursion from inaction. A persistent observer of that excursion must lie outside the restored part. This is an impossibility for arbitrary memory size.

[Repeat and inverse proofs](history/fibre/CODE.md) · [Fixed-lift capacity](history/liftcounts/COUNTS.md) · [Physical acquisition](history/acquire/ACQUIRE.md) · [Verification](history/evidence/replay.log)
