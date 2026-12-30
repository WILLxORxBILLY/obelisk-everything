# 17 · When a question can run

[Theorem atlas](ATLAS.md) · [Interactive experiments](realize/index.html) · [Main theorem in Lean](realize/spine/Lift.lean) · [Evidence](realize/evidence/spine.log)

**A single rule for loading the inputs must land in one part of the executor that stays correct under every permitted operation.** Each part can be tested without searching for a program. First remove incompatible combinations of codes. Then test whether the failures of the remaining codes can all approach the same pattern of authorized readings. This gives a necessary and sufficient condition, including infinite sets of presentations. It also explains why a question can have its own trace, and every pair of questions can have a common implementation, while the language as a whole cannot run on that device.

This report distinguishes a fixed implementation contract from a rule obliging a system to act. The first admits a theorem. The second cannot follow from comparison.

## 1 · Put the quantifiers back into O22.1

Read [F20](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md), [F21](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22, including the proposed converse](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md). With a specified law and view, a history defines a query on continuations. Given a fixed encoding $j$ of item probes as legal experiments and a specified output convention, a question $q$ is represented by a history precisely when it belongs to the image of

$$h\longmapsto (t\longmapsto \mathrm{view}(h\,j(t))).$$

This is a type check and an image test. The probe encodings must be fixed across alternatives. Allowing a different encoding to insert each desired answer makes the test meaningless. The indicated images do not decide whether another context can use the history safely.

* **Bare necessity fails at the smallest possible size.** Take two items with a hit. Keep the same table and all the same syntactic questions. One possible law admits only the empty trace. Even granting two named read requests without changing the state, a one-state law replying zero cannot give the row $01$. Another law can install either row and answer its two probes. Both are compatible with F1–F3. Even after installing the second law, a run need not request either installation. Permission, total correctness conditional on use, and compulsory occurrence are distinct.
* **Weak realizability with arbitrary supplied tables is easy.** For any question family, take states indexed by the required functions. An installation chooses its state and a test returns its entry. Finite tables give a finite realization. For an infinite family this is an abstract lookup law unless computable encodings and routines are supplied. This construction spends the very table whose availability is at issue.
* **Uniform realization on a prescribed interface is substantive.** Use the same loader, code operations and continuation responses on every admissible trial. A constructor must use its incoming codes. It cannot consult forgotten presentations or replace the entire calculation by an oracle for the answer. This is the question treated below.

## 2 · Exact contract

The following are variables of the theorem, not consequences of otherness.

1. $X$ is the set of generator presentations. The semantic carrier $Q$ has initial value $g(x)$, unary operations $a_Q$ and binary operations $b_Q$. These may simply build literal syntax trees and append continuation labels to histories. Taking that choice assumes no prior Markov quotient, ownership, order of occurrence, comparison product or method of identifying equivalent terms.
2. $E$ is the set of actual executable configurations. For each demanded symbol the device has a **fixed** corresponding operation $a_E$ or $b_E$. Include all persistent workspace in the code. Issuing a command is conditional on the stated interface. Where a code denotes a trace, require an admitted preparation of that trace and an admitted procedure for each operation on deployed codes. A mathematical function without implementation is only a proposed executor. No code is entitled to revisit an erased argument.
3. $G(q,e)$ tests current correctness. It may compare entire relations of joint transcripts, hit answers to a supplied menu, explicit availability and refusals or a partial specification. Include a demand for successful execution where an enabled action must run. Include each observable intermediate state as a test at its own term. No condition at a promised-away history is needed. Encode invalid calls by tagged outcomes with specified subsequent behavior, never by silently reporting successful zero. In the precise totalization of a hereditary promise, keep the original syntax and give no obligations to a tree outside the domain. A physical failure is sticky on required runs. Observable refusal instead requires its own answer. Restricting legal tuples or identifying variables requires retaining the corresponding data in the syntax. A shared input is the same assignment at every use.
4. $P(x,e)$ is the permission to install code $e$ at presentation $x$. It is a constraint, not an extra signal to the loader. The only information offered to the loader consists of named read-only bits $r_i(x)$. For now any finite set is jointly readable, and finite case distinctions and the offered leaf preparations can actually run. A loader is a single finite decision expression with a code at each leaf. This is exactly the finite Boolean expressive scope of [F17](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md) with constants, controlled products, finite output encoding and authorized installation. Equivalence of the Boolean values alone does not supply a controlled physical branch. §5 changes these hypotheses explicitly.

The contract is universal over **finite** ground expressions and finite observations of continuations, including arbitrarily long ones. It covers safety. Liveness demands such as eventual selection on an infinite run require an additional condition. Unbounded arity, hidden external choices and fresh samples are not implied. The proof extends to any collection of finite arities by replacing the two premises of a binary rule with the corresponding list.

## 3 · The realization theorem

Test a relation $R\subseteq Q\times E$ by three local conditions.

$$
\begin{aligned}
(q,e)\in R &\implies G(q,e),\\
(q,e)\in R &\implies (a_Q q,a_E e)\in R,\\
(q,e),(p,f)\in R &\implies (b_Q(q,p),b_E(e,f))\in R .
\end{aligned}
$$

Call such a relation stable. The last two lines apply to each supplied symbol. In a syntax model the terms encode which combinations are really admitted. Unary continuation alone permits taking the union of all stable relations. A binary constructor can combine assignments from different relations, so this union can fail.

For a stable $R$ let

$$A_x(R)=\{e:P(x,e)\ \land\ (g(x),e)\in R\},\qquad
B_e(R)=\{r(x): e\notin A_x(R)\}.$$

The overline below means closure in the cube of all possible reading patterns. A point lies in $\overline{B_e}$ if every finite inspection of that point agrees with some actual presentation on which $e$ fails. An unrealized point must be considered as well. No topology on physical space is assumed.

**Theorem 17.1.** For nonempty code set $E$, the following are equivalent.

1. One finite loader together with the fixed executor is correct on every demanded tree and continuation.
2. Some stable $R$ and some finite read set $J$ satisfy
   $$\forall \text{ attained }s,\quad\bigcap_{x:r_J(x)=s} A_x(R)\ne\varnothing.$$
3. Some stable $R$ satisfies
   $$\boxed{\displaystyle\bigcap_{e\in E}\overline{B_e(R)}=\varnothing.}$$

The quantifier over stable relations is **outside** the input quantifier. The tests refer to the supplied tables, the permitted installations and the primitive read columns. They never quantify over a proposed loader or its tree size. With finite tables one can enumerate stable subsets of currently correct pairs, retain just maximal ones and check intersections. Taking a larger stable relation can only help loading. No efficiency bound is implied.

**Proof.** Given a working loader, pair the semantic and physical evaluation of every ground tree. This relation respects observations. Append a command or combine the two trees witnessing any two pairs. The resulting pair is in the relation. The loader uses only finitely many names and picks one code per attained read cell, proving 2. Conversely choose one code in each of the finitely many cells and form the decision tree. Induction on terms proves correctness using precisely the three local conditions.

Under 2, each realized projected cell has a code with no bad presentation anywhere in that cell. Unattained cells exclude every bad presentation. This excludes a common point in 3. Conversely, each point of the cube then has a finite cylinder around it on which one code has no bad presentation. The binary cube is compact, so finitely many of these cylinders cover it. Read the union of their coordinate sets. Every resulting cell is contained in a covering cylinder and can use its code. This proves 2. For arbitrary read sets the written argument uses the ordinary compactness theorem for products of finite discrete spaces.

**Countable proof without a topology library.** If a finite expression is impossible for $R$, at least one child after the first read is also impossible. Otherwise combine its two child expressions. Continue taking an impossible side for each read in order. The resulting bit stream has, at every prefix and for each code, a defeating presentation with that prefix. A missing defeat would give a constant leaf on that side. This is precisely the obstruction in 3. [Selector.lean](realize/spine/Selector.lean) proves the equivalence by this construction. [Lift.realization](realize/spine/Lift.lean) checks the composition theorem with arbitrary carriers, unary and binary symbols, goals, read columns and permissions. Classical existence in this proof is not a search algorithm.

### 3.1 · When the ordinary D4 test becomes exact

For a fixed $R$, a family $H$ of cases is forbidden when $\bigcap_{x\in H} A_x(R)=\varnothing$. A finite read set succeeds exactly when it splits every forbidden family, meaning at least one read varies within each such family. With $m$ codes it suffices to test families of size at most $m$. Take one defeating presentation for each code. This bound is sharp for a single relation with allowed sets $E\setminus\{i\}$ for $i=1,\ldots,m$. With a unique required label and unrestricted preparation, the conflicting families reduce to disagreeing pairs. That is the special role of D4.

With a fixed finite $Q,E$ and fixed assignments to input cells, generate pairs starting at the leaves and closing under every symbol. A wrong pair is a concrete rejected tree. If correct, the reached pairs themselves certify stability. Each strict round adds a pair, so depth $|Q||E|$ is enough to refute a given loader if it fails. Keep a predecessor for each pair to extract a test. This is a bound conditional on the specified finite semantics and physical table.


## 4 · Which semantic carrier should be implemented?

Suppose current observations have specified equality. This can be equality of answers to the whole admitted test menu. Begin from ground syntax, including all permitted commands and their stated guards. Identify two presentations when **every one-hole context** gives equal required observations. For open supports use the [Report 15 §3 pullbacks](REPORT-15.md) on the actually attained joint transcripts. Include the identity context. A difference in the resulting signature is witnessed by an actual context. Prefixing another context proves substitution into one argument, and substituting one at a time proves compatibility with each constructor. This uses a common observation contract at intermediate substitutions. If a promised-away input would break that property, retain full syntax and use the general theorem.

Write $Q$ for the quotient. It is generated by the ground terms and separated by contexts. These facts follow from construction. Its update law may summarize an arbitrarily history-dependent process. No original item had to be a Markov state. With only unary word extension this recovers F21 and F22. The essential extra test for an actual executor is the following.

**Theorem 17.2 · Division.** For exact observations and this quotient, Theorem 17.1 holds precisely when there is a subset $B\subseteq E$ closed under the actual operations, an observation-preserving surjection $\pi:B\to Q$ commuting with each operation, and a successful finite read test from §3 with

$$A_x=P(x,-)\cap B\cap\pi^{-1}(g(x)).$$

Here $P(x,-)$ denotes the set of permitted codes. In universal algebra the first two requirements say that $Q$ divides the executor. They refer to the actual operations, a much stronger requirement than covering the output labels. A homomorphic section in the opposite direction is unnecessary.

**Proof.** Take the reached relation of a solution. It covers $Q$ by generation. If $e$ is paired with $q$ and $q'$, insert that same code in a distinguishing context. At every sibling choose a code related to its semantic argument, possible by coverage. Induction up the context gives a common physical output, contradicting separation. Thus each deployed code has just one semantic value. Its graph, written in reverse, is the required stable relation. Conversely the inverse graph of the surjection is stable, so §3 applies. [Lift.single and Lift.division](realize/spine/Lift.lean) prove both statements. The proof needs no choice of an implementation for each context separately.

For instance the four-state cycle observed by parity maps onto the two-state toggle. No selection of one representative per parity commutes with the step, because two steps fix neither selected code. Yet starting at either correct code and performing steps is exact forever.

### 4.1 · Independent obstructions and a constructive finite case

With unrestricted installation, a **finite** executor exists in the class of free finite deterministic operation tables with finite signature and finitely encoded observations exactly when

* $Q$ is finite, and
* the generator map to $Q$ is determined by a finite jointly authorized read panel.

Necessity follows by division and finite use. For sufficiency implement $Q$ itself by lookup tables and load it by the finite panel. This gives the sharp minimum $|Q|$ of live codes in that class. No finite controller synthesis from undecidable presentations is asserted. If the executor is prescribed, add division by that executor. It can fail even when $|E|\ge |Q|$. With restrictions on initialization use the joint cell test. Loading correctly by borrowing persistent state outside $E$ changes the executor.

If each question is itself just one Boolean function on the same raw domain, its own finite expression needs one finite separating panel. A **single finite retained record** for all pulled questions needs one common finite panel, independently of the number of questions. On a fixed bank of all available reads, two presentations have different residuals iff some demanded context distinguishes them. Thus a panel suffices precisely when it separates every such pair. One can have all coordinate questions on infinite binary sequences separately as single reads while the joint record has infinitely many values. A later fixed decoder must also be supplied or synthesized. Infinite request names can conceal an oracle, which is why finite tabulation here has a finite signature.

**Consequence for recovering completion.** Apply [15 §4](REPORT-15.md) to a fixed finite positive syntax with all stated peers available, old rows readable and additional tests insensitive to derivations with identical masks. Within its scoped algebra of positive substitutions, $Q$ has exactly

$$\sum_A |A|\,2^{\dim W_A-\dim V_A} + m_{\rm silent}$$

values, where $A$ runs over active components of old meanings and $m_{\rm silent}$ counts tested silent classes, zero when absent. Rejections may need a separate tag when exposed. An implementation supporting that full interface needs at least this many distinguishable codes for valid old terms. The optimum comparison probes of 15 attain the quotient on the old terms. Their count does not ensure that any prescribed executor admits the required homomorphism. For additional context sorts apply the bound on the old sort, adding the obligations on the others.

### 4.2 · The smallest recursive failure with correct first comparisons

Consider the semantic two-item comparison and a specified return of its answer as the item labeled by that bit. This return convention is additional. Give the executor three codes $a,b,h$ with visible labels $0,0,1$. Physical comparison is the triangle on these codes. On a hit return $h$. On the diagonals $aa,bb,hh$ return $b,a,a$ respectively.

Either low choice together with $h$ answers **all** initial comparisons correctly, including self-comparison. Every semantic value has a reachable representative if the three preparations are offered. But for either low code $u$ the term

$$u\ \mathbin{\star}\ (u\ \mathbin{\star}\ u)$$

answers one instead of zero. The inner operation has introduced the other low code. Equality of the visible answers failed to be substitutable. With just two codes realizing two labels, correct comparison on all initially installed pairs is already a complete multiplication table, so this failure is minimal for this test. [Compatibility.initial and conflict](realize/spine/Compatibility.lean) verify the three-code case. Of the 1,458 symmetric three-code operation and loading choices under the same two-color observation, 138 first fail at depth two and 78 work forever. [Direct enumeration](realize/spine/audit.py).

## 5 · Finite expressions, terminating programs and missing limits

The order of the quantifiers in §3 is visible on a bare comparison table. Use distinct presentations $x_n$, authorized probes $p_i$ and another item $t$, indexed where appropriate by nonnegative integers. Specify hits only between $x_n$ and $t$ for odd $n$, and between $x_n$ and certain $p_i$ as below. Reflect these entries and silence everything else. This is F2. The demanded question is the actual row of $t$ on the $x_n$. Only the $p_i$ are readable at launch. No temporal order on the items is present.

| Authorized incidence | Every finite sample | Full infinite readout | One finite decision expression | A search stopping on every actual case |
|---|---|---|---|---|
| $p_i$ hits just $x_i$ | Yes | Determines parity | Impossible | Yes |
| $p_i$ hits the odd $x_n$ with $n\le i$ | Yes, even one read | Determines parity | Impossible | Impossible |

A finite inspection misses arbitrarily late odd numbers. In the first row it also misses arbitrarily late even numbers. The all-zero stream defeats every finite expression, but is unattained in the first row. Search until the unique hit and return its index parity. In the second row the all-zero stream is attained at $x_0$. Any procedure that stops there can be contradicted on an odd input it has not detected. This holds even for noncomputable choices of what to ask next if the answer history is the only input. [Formal finite failure](realize/spine/Selector.lean) · [Formal stopping separation](realize/spine/Online.lean).

**Theorem 17.3.** For countably many repeatable, jointly readable bits and fixed $R$, permit an unbounded prefix decision table that must stop on every actual input. Replace condition 3 by

$$r(X)\cap\bigcap_e\overline{B_e(R)}=\varnothing.$$

At each actual point some finite prefix then has one code valid throughout it. Use a common choice on that prefix and stop at the first such certificate. Conversely a stopping path fixes finitely many observed bits and chooses a code correct on the whole cylinder. Reading the intervening coordinates makes this a prefix test. [Launch.online](realize/spine/Online.lean) proves the precise equivalence for partial tables. If $r(X)$ is closed, no distinction between the finite and the unbounded table remains, since all bad closures lie inside it.

**Effectiveness.** With effectively named probes and codes, actual finite program text with unbounded computation and total termination on $X$ requires exactly a computably enumerable cover of the attained streams by valid labeled cylinders for one stable relation. Enumerate finite halting transcripts of a working deterministic oracle program, retaining the requested answers. Conversely dovetail an enumeration and compare each listed finite pattern to the actual input until a match appears. Each listed code must be permitted and correct for all actual inputs matching the pattern. No decision procedure for validity is assumed. This is a written equivalence for the oracle model. Replacing parity in the singleton example by a noncomputable set of indices gives the table condition without an effective program, since the stream for any given index is computable. Supplying that target as an accessible primitive changes the example.

**When joint access fails.** For a general read protocol the finite decision condition has an exact replacement. Nodes carry a cell of still possible presentations and the protocol state. A node can finish if one code is permitted and related throughout its cell. Otherwise it can succeed if one legal read leads only to successful children. Take the **least** family generated by these rules. Membership of the root is equivalent to a finite plan by induction in both directions for binary reads. Its complement has no common code at each node and an obstructed child under every legal question. Stating that all raw bits together identify the presentation would miss this test. For instance, one may inspect either of two independent bits, once. Their equality cannot be returned exactly. For destructive tests the node must retain the full relation of original presentation to reachable current configuration and permission. The same induction applies to a specified finite-branching information protocol. Granting the old input again after destruction invalidates the argument.


## 6 · How many apparent successes can conceal a failed implementation?

The bound $m$ for forbidden sets in §3.1 applies to **one fixed relation**. Allowing a binary operation changes the answer sharply even at depth one. The following family uses only simple comparison tables and a specified operation returning the bit as a code.

### Theorem 17.4 · A sharp exponential obstruction

With $3d+2$ physical codes, $d\ge1$, there is a family of $3^d$ loading requirements such that **every proper subfamily** is realizable by one program correct at all depths. All of them together are impossible. They all ask to install the same visible zero. The input names are readable in full. Even a fixed high input is always available.

* Semantic values are low and high, with the two-item comparison and its answer returned as a value. Thus the answer table is fixed by that comparison.
* The physical codes are $L,H$ and $d$ triples of slots $(i,0),(i,1),(i,2)$. The code $H$ hits all others. Within each triple distinct slots hit. There are no other hits. This is reciprocal and self-silent. The visible bit is obtained by comparison with $L$. Every physical comparison returns $H$ on a hit and $L$ otherwise. This specified return operation is the only constructor.
* For each ternary string $s$ of length $d$, the corresponding generator must load a slot $(i,b)$ with $b\ne s_i$. The baseline high generator must load $H$. These are explicit installation permissions. Silent sharing between decisions or a uniform choice of slot is never stipulated.

**Proof.** All installed low slots must be pairwise silent. Two distinct slots of a single triple would already produce high on a comparison of two low inputs. Conversely any compatible selection is correct under every tree, since its union with $L,H$ is closed and has exactly the required visible comparison. A compatible selection uses at most one symbol per index. Extend it arbitrarily to a string $w$ of choices, one for each triple. The requirement indexed by $w$ can use none of those choices. Conversely, if $w$ is absent, at each other string $s$ choose any coordinate where $w_i\ne s_i$ and install $(i,w_i)$. All these choices are compatible. Full read access and finiteness let one compile the choices as a single table.

[Compatibility.iff_missing](realize/spine/Compatibility.lean) proves this combinatorial equivalence for general index and symbol types, as well as the F2 conditions and the pair test. The claim about forming a finite lookup assumes finite alphabets and index set. With two triples there are eight codes, nine requirements and four allowed slots per requirement. [Direct search](realize/spine/audit.py) checks all 512 families, both by enumerating selections and by testing every closed part containing the return codes. [Native control](realize/spine/Compatibility.obl) checks an actual compatible subset and the failure of substitution outside it.

### Exact bound for the whole conflict-graph class

Keep the same two return codes and an arbitrary simple graph $G$ of conflicts on $n$ other low slots. Give each loading request an arbitrary list of permitted slots, independently addressable. A simultaneous implementation exists precisely when **one maximal independent set intersects every list**. A failed instance therefore has a failed subfamily of size at most the number $M(G)$ of maximal independent sets. For each such set retain a request missing it.

This bound is sharp for each graph with an edge. For every maximal independent set $I$ take the list of all vertices outside $I$. Every other maximal independent set intersects that list because distinct maximal independent sets are incomparable. Deleting any list repairs the instance. If the graph is empty and all lists must be nonempty, every instance works.

For completeness, the classical Moon–Moser bound $M(G)\le 3^{n/3}$ has a short proof. Choose a vertex of minimum degree $k$. A maximal independent set meets its closed neighborhood. For each chosen member $u$ of that neighborhood, deletion of the closed neighborhood of $u$ leaves a maximal independent set in the remaining graph after dropping $u$. Induction gives at most $(k+1)3^{(n-k-1)/3}\le 3^{n/3}$ possibilities, since $j\le3^{j/3}$ for positive integral $j$. Disjoint triangles attain equality. The new application here is the exact minimum size of a failed family of **implementations** under the stated comparison and return semantics. The graph bound itself is classical. The [independent census](realize/spine/data.json) covers all simple graphs on one through six slots.

This separation uses explicit, unequal installation lists. With unrestricted installation and distinct, freely readable demands the section can always choose one code for each semantic label once an appropriate division exists. The exponential example cannot be used as a lower bound in that different contract.

## 7 · What can be combined and what still has to be supplied?

**Joint semantics.** [Fork 06 at c6695e0b](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6695e0b/new/fork-beal/after/glue/FUTURES.md#L29) and [15](REPORT-15.md) determine which distinctions the quotient must respect. If two puts share a private bit across a script, keep their entire tape until the specified tests have been pulled back. Use the actual joint feasible relation when not all private completions combine. The abstract theorem can take those observations as values. It does not construct a joint law from compatible marginal tests.

**Formation.** For a finite bank and a fixed binary encoding of executable codes, the exact least shared nonlinear cost of a loader is the minimum over stable $R$ and legal common choices on read cells of the [16 §1C](REPORT-16.md) formation cost of the chosen code columns. Equivalently append paid products until an affine vector of the enlarged readings takes a value in $A_x(R)$ for every $x$. One direction reads off a successful circuit, the other uses its outputs to initialize the fixed executor and invokes 17.1. This assumes the bit encoder and the placement of the chosen code are authorized. The cost excludes the operations of the executor. Allowing an arbitrary free nonlinear decoder would instead price only a sufficient panel. With only `other` the cost-zero test is the list version of D4 in 16. With the full Boolean basis it is the finite cell test. With total production words the corresponding test is the affine survivor criterion of 16 §2.1. These tests genuinely differ.

**Execution.** [Integration 07 §II–III](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1c4deb1e/new/integration/report-07/05-junction.md) tests whether a simultaneous assignment admits reversible transport by matching or isometry under that report's hypotheses. [Blueprint 06B §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8/new/blueprint-port/COMPILER.md) prices known-letter undo using actual incoming codes and a separately retained digit. For one deterministic letter on a fixed set of slots, make each allowed target respect **all** the obligations paired with its source. With independent letters and no extra equations, a perfect matching on required sources, completed on unused slots, implements that letter by a permutation. Conversely any such physical permutation supplies the matching. This is exactly where to use their test after choosing a common stable assignment. The inverse cannot read an old presentation merely because it once existed. With a prescribed update only that update is tested. The terminal question “what did this label mean?” and the command “restore its exact predecessor” are different obligations.

**Occurrence.** [Entropy 22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05c42853/new/entropy-geometric-frontier-20261228/gluing/README.md#L1) separates determination of the fourth return from a process producing the corresponding statistic. [Relational Origin 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b3c3831d/new/relational-origin/REPORT-06.md) separates admissible change from what occurred using an empty trace and a double turn. Our distinction persists even with a fully implemented, total evaluator. Two selections can agree on every counterfactual reply and differ on which event actually happens. No frequency, selector, duration or causal arrow follows from 17.1.

### The undecidability boundary

[Hidden Return 08 A1–A8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af3a4ee9/new/hidden-return/08/REDUCTION.md) gives a recursively enumerable complete finite-device existence problem under a fixed public menu and full recurrence. Rational pair probabilities, one preparation, a wait permutation, two actual reads with physical undo and shared hidden points are part of that contract. [Proposition 08.6 and Corollary 08.5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af3a4ee9/new/hidden-return/08/REPORT-08.md) show every finite horizon in the reduction passes and no computable successful size cutoff exists. This is a used written result of that branch. The [cross-replay](realize/evidence/peers.log) checks component lemmas and native cases, not the full undecidability proof.

For a **supplied** budget $N$ on that specific family, enumerate the discrete tables on at most $N$ points. A given wait permutation has order $p$. Check first offsets modulo $p$, and for each demanded delay class test its prescribed delays, using all residues when every delay is demanded. The pair constraints are linear in the initial weights. If every horizon has an exact realization with at most $N$ points, one table recurs along arbitrarily large horizons. A finite complete set of residue checks on that table then supplies a single solution. This says nothing about how to choose $N$. The arithmetic quantifiers are

$$\exists N\ \forall h\ \exists \text{ admissible realization on at most }N\text{ points through }h.$$

Moving $N$ inside the horizon quantifier loses the implication. Terminal answers fitted separately by changing the initial draw lose even the stipulated experiment. A hidden joint probability law is not a collection of freely loaded independent presentations. Applying the deterministic relation theorem pointwise to those marginal requests would give an incorrect answer.

**Conclusion.** For arbitrary comparisons, ask first whether there is a represented row [14](REPORT-14.md). For proposed contextual reuse test the actual pullbacks [15](REPORT-15.md). For a chosen expression class impose its formation restrictions [16](REPORT-16.md). For a fixed executor, one stable relation and the read test are necessary and sufficient, with division in the separated case. This is a conditional resolution of O22.1 and a counterexample to compulsory self-enactment. No implication from successful finite experiments to a bounded exact physical apparatus is available in general.

[Formal scope and replay](CHECKS.md) · [Interactive counterexamples](realize/index.html) · [Dependency atlas](ATLAS.md)
