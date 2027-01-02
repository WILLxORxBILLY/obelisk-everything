# Blueprint 36 · Can the interaction require its own test?

**No unconditional obligation follows.** Even uninterrupted execution, one real recipient per request, every direction recurring and a signed receipt at every operation can leave a shared event indistinguishable from a substitute. An exact structural result survives. A history forces the names in each connected part of a particular graph to refer to the same resident. The graph is built from the very turns that were executed.

There are two further results. For the original eight, making recurrence depend on the current grade costs **15 contexts** if consecutive repeats are allowed and only **three** if they are excluded. These are the sharp minima for the specified recurrence law. A separate two-turn construction writes evidence of the previous visit into an actual returning operand, making arbitrary static sharing recoverable with a fixed program when individual routing is supplied.

## 1. Premises and the algorithm

Following [Algorithm §§2.2–2.4 and 4.1](inputs/algorithm-ALGORITHM.md), fix the problem before asking what is forced.

| Field | Meaning here |
|---|---|
| Admitted cases | One common mutable resident versus separate copies with the same launch value, or a partition of names into fixed resident blocks. The two hypotheses receive the same requests. |
| Record | The requested names and the actual signed actor, old target, positive bit and new target of each request. Unaddressed roles are absent. The hit-only contract later drops the value fields. |
| Target | Which placements remain compatible with the record, and whether every allowed continuation must ever expose a split. |
| Actions | F18 in grade space. The stronger signed test uses the declared ordered lift. The counterexample supplies actual actions voluntarily. No rule mandates them. |
| Cost | Products, addressed turns including silent attempts, reads, history retention, reverse actions, external activation and wiring are separate. |

In [Blueprint 35](../blueprint-contact35/REPORT-35.md) a perfect mirror could repeat writes on inaccessible copies. **Here the two worlds execute exactly the same number of calls, at exactly the same addresses, with no hidden repair writes.** The operator can even see every touched old value. The signed form is stronger evidence than ordinary grades. Removing that evidence preserves the collision.

The [pinned specifications](../blueprint-transfer/pins/spec/F18.md) give $T_u(v)=v+B(u,v)u$. The binary form comes from parity of intersections of even case columns. Self-silence makes the turn an involution. The charge identity $q(u+v)=q(u)+q(v)+B(u,v)$ ensures that a positive pair of charged grades closes on the three charged grades $u,v,u+v$. Distinct members hit and a turn by one exchanges the other two. E uses $p_0=1,p_1=2$. U uses $14,13$. On either bank one paid positive `produce(p0,p1)` supplies grade 3. This installation and the ten-case reconstruction checked by [Blueprint 35](../blueprint-contact35/compiler.py) are inputs.

[compiler.py](compiler.py) invokes the original interpreter on the two banks and recovers the turn table from native comparison columns. Swift Core compiles and evaluates the binary composition on all nine pairs. The decoded table drives the product of the shared and split executions, with the first mismatching reply sent to an absorbing state. Core closes the observed failure bit under all six actions, then the compiler executes the resulting action programs. Searches retain raw states where full return is required. Identifying equal future verdicts alone would not certify restoration.

| Output being matched | Reachable agreeing pairs | Agreeing edges | Minimum complete monitor states including failure |
|---|---:|---:|---:|
| Grades | 10 | 28 | 6 |
| Signed values | 44 | 104 | 12 |

The native [E](native/DeliveryE.obl) and [U](native/DeliveryU.obl) programs explicitly thread current operands, compare actor, old and new profiles, evaluate the hits, and undo both branches. The emitted Boolean discrepancy uses `other` and `change` on two coordinates per grade. The positive and failed `covers`, `force` and `derive` judgments are checked again with each judgment individually inverted. Rust adds independent sign-sensitive execution. Observations certify a claim on the supplied support. They do not supply the actual physical occurrence.

## 2. A moving countermodel

There are three requested names $A,L,R$. Name $A$ is a separate mobile actor. In the common installation $L$ and $R$ refer to one current resident $S$. In the split installation each refers to its own current resident. No switching of this binding is allowed. The two launches are $A=a$, $L=R=x$, where $a,x$ form a charged hot pair. In a command such as `AL`, the left letter acts on the right letter. Each request touches only its stated operands. Equal handles for one resident constitute a self-comparison and are silent.

Repeat this word.

~~~text
AL LA AL LA AL LA   AR RA AR RA AR RA   LR RL
~~~

Each block of six restores both of its operands, even with signs. For the proof write $u$ and $v$ for the signed actors and $w=uv$ for their ordered product. They square to $-1$ and anticommute on this hot plane. Thus $wu=v$ and $vw=u$. Starting with $(A,L)=(u,v)$, the actual aligned pair evolves as follows.

| Step | Command | New pair $(A,L)$ | Can the untouched R still differ from the common resident? |
|---:|---|---|---|
| 0 | Start | $(u,v)$ | No |
| 1 | AL | $(u,w)$ | Yes |
| 2 | LA | $(v,w)$ | Yes |
| 3 | AL | $(v,u)$ | Yes |
| 4 | LA | $(w,u)$ | Yes |
| 5 | AL | $(w,v)$ | No |
| 6 | LA | $(u,v)$ | No |

The split $R$ remains $v$. No command in the block reads it. The second block exchanges the roles. The two final mutual contacts are genuine silent attempts on equal grades. The cycle covers all six directed name pairs with twelve effective turns, no identical adjacent commands even at the seam, and eight intermediate cuts where a private grade differs. Both original signed states return. Repetition gives bounded gaps for every requested direction. Taking only the two positive six-blocks gives an entirely effective infinite example if the two direct checks are not required.

The control `AL LR` exposes a difference at operation two. An observer who can **choose** that intervention has an excellent test. The longer cycle is evidence against **necessity** of that choice. The experiment does not hide the signature of the second address. It never uses that address at a separating time.

### Sharp closed-cycle price

For $m\ge2$ mobile names, compare one resident to $m$ independent copies and include one common mobile hub. Require all directed pairs of different names, no consecutive identical commands, matching full touched replies and return to the initial state. For grade and signed return respectively the minimum lengths are
$$m(m-1)+5m+(m\bmod 2),\qquad m(m-1)+5m+(m\bmod 4).$$

Indeed when all are aligned, a hub-to-name move opens an interval during which touching any other name would expose the split. Without immediate repeats the two active names must alternate directions. Their first return of the addressed resident occurs at step five, as the table shows. That block maps $u\mapsto uv$ on the hub, which is the inverse of a single isolated resident-to-hub move $u\mapsto vu$. This latter move has order four on signed hot states, two on grades. Any matching closed word therefore decomposes into $b\ge m$ five-blocks, $c$ additional resident-to-hub turns at aligned cuts, and at least $m(m-1)$ cross-name calls at aligned cuts. Closure requires $c-b$ divisible by the relevant order. Increasing $b$ costs five and can save at most three. Take one block per name, the indicated remainder of extra hub turns using different adjacent names, and all cross-name calls in any order. Cyclic adjacency is satisfied. This proves the bounds. With two names the minima are 12 and 14. The twelve-step grade witness leaves the hub sign reversed.

There is also a sharp bounded-gap distinction. Once a hub-to-mobile departure actually occurs, requiring **every mobile name to occur in every five consecutive commands** forces exposure under the no-repeat rule. The first five calls of any matching departure would omit every other mobile name. With two names, six does not suffice. The following signed word repeats with every name present in every six-command window.

~~~text
AL LA AL LA AL  RA LR  AR RA AR RA AR  LA RL
~~~

The first departure is an essential premise. An idle run, or repeated contacts that never depart, is another counterexample if permitted.

## 3. The graph forced by actual history

For an arbitrary fixed placement let a block mean one physical resident. Every block starts at the same full reference $x$. Use the all-shared run to obtain a sequence of required old values and resulting new values. A step touches one designated mobile name, optionally with other readers when it leaves the shared value unchanged. A hub is allowed because its own trajectory is determined by the touched values and requests. The comparison includes each touched value. Hidden extra mutations and rerouting are excluded.

Create a vertex for each name. After a step leaving a value unequal to $x$, join its designated name to **every** mobile name touched by the next step. No edge is required across a return to $x$.

**Exact placement theorem.** An installation yields the same full transcript iff it places both ends of every edge on one resident. Thus it may arbitrarily merge connected components but cannot split any one. With $c$ components, exactly the Bell number $B_c$ of unlabelled partitions are compatible. A single shared resident is forced under the fixed-placement promise exactly when the graph is connected.

Proof by induction. At home every block still carries $x$. Away from home there is exactly one active block containing the shared current value. All others contain $x$. Every reader during that interval must address that block, including the reader performing the return. These are precisely the graph's equalities. Conversely the same equalities maintain the invariant, making all touched values and deterministic replies agree. [Excursion.lean](lean/Excursion.lean) proves the equivalence and the single-block invariant on arbitrary finite traces. A finite prefix may end while the active block is still away. No subsequent read can be presumed.

Components can be accumulated by union-find with one previous name or an empty cursor, the reference and current value, and $O(m)$ index words. For $l$ total endpoint incidences the usual near-linear bound is $O((l+m)\alpha(m))$ operations plus value comparisons. For an infinite execution with finitely many names, connectivity of the union has a finite witnessing prefix. This gives the exact criterion even if no bound on the first separating time is known.

A practical consequence is that after $c$ components remain, $c-1$ independent binary connecting assertions suffice and are necessary in a pairwise equality interface to force common placement. The silent branch of any adaptive pair test must connect the components. These assertions must be acquired through real encounters or equivalent evidence. Reading a connected graph into an implementation for free would assume the conclusion.
