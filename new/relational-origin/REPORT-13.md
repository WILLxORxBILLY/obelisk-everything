# 13 · Can relations outside the target carry an occurrence?

[09 · Equal effects](REPORT-09.md) · [12 · Record cost](REPORT-12.md) · [Lean](exterior/Links.lean) · [Native](exterior/Links.obl) · [Replays](CHECKS.md)

**Yes, for exact recovery of an enacted sequence, with a precise change of law upstairs.** There is a reversible braid on an integer table of relations. Its binary projection is the given turn. Only links to the struck expression change. Those links determine the starting expression and every actor in order. No duration is supplied. The number of links is fixed at each finite rank. Their precision must grow.

**No, if a second forward call by the same actor must undo the entire first call.** In that case the best possible final record of the given run is exactly the path with adjacent returns cancelled. A second obstruction applies even without that involution if each bare name must specify the whole lifted transformation under F19. Both obstructions occur in the three-point plane. Neither the positive construction nor the obstruction makes anything fire.

## 1 · The precise experiment

Use the full separated binary comparison space $V$ of [05](REPORT-05.md), finite dimension $N\ge2$. Actors range over $A=V\setminus\{0\}$. A turn is $T_a x=x+B(a,x)a$. An effective word $w$ is chronological. Every letter must hit the current target. Its evidence is its duration and **complete partial action** on all inputs, including failures, as in [09](REPORT-09.md). [Observer 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/REPORT-18.md) proves that this already includes all surrounding feasibility tests. Any exterior computed from that evidence alone is constant on the fibre.

We allow one evolving target and one fixed supply of actions, exactly as in 09. The proposed extension adds a persistent numerical relation from every available actor to that target and back. It acts on arbitrary decorated expressions, so it can also implement crossings, including a changed expression acting later. The recovery theorem concerns words of the **original fixed actors**. That qualification matters. It is the experiment whose fibre sizes were specified. We assume no transcription of the letters, no preparation depending on a future word and no extra observation or update between hits. We ask whether a fixed loader and law have distinguishable outputs. Reading those links in a physical system would require actual access to them.

## 2 · Why two seemingly natural requirements fail

Take the plane with $B(1,2)=1$ and $3=1+2$. From 3 the two paths are

| Calls | Targets visited | Successful inputs and outputs |
|---|---|---|
| 112 | 3, 2, 3, 1 | 3 maps to 1 only |
| 233 | 3, 1, 2, 1 | 3 maps to 1 only |

In any dimension these are the slide $aab\sim bcc$ with $c=T_ba$ in 09. There are two independent proofs of loss.

1. If a second forward use is the full inverse, the pairs $aa$ and $cc$ each disappear. This holds even with infinitely many exterior states and state-dependent transport along the edges. It suffices that traversing an edge in the opposite direction gives the inverse on the entire carried state.
2. Suppose each bare name supplies one fixed lift $U_a$, and the crossing identity holds with those very names, $U_bU_a=U_{T_ba}U_b$. Then $U_bU_a^2=U_{T_ba}^2U_b$ by two substitutions. Even a nontrivial square fails to repair this collision. This calculation uses the identity for total lifted maps, possibly through a silent intermediate rewrite. It does not assume a rewrite is itself a permitted effective history.

In the plane all one- and two-call words have unique effects at their lengths. The example is minimal there. At rank four even length two obstructs a lift which requires silent actors to commute. For example 14 and 41, with 1 and 4 distinct silent actors, work from 10 and have identical complete effects. Exact recovery requires distinguishing their order. In particular a braid in which a silent actor fixes the other decorated actor forces that commuting square by the crossing identity.

These are different requirements from invertibility of an oriented crossing. We now construct both variants explicitly.

## 3 · Two laws on a table of relations

Use a slot for every original actor and one for the current target. Slot names follow their strands through a swap. Write $H(i,j)$ for a signed integer relation, directed from $i$ to $j$. The initial target with profile $x$ has the same row and column as the original slot $x$. This is a uniform loading rule. The initial table uses only equality and comparison.

| Relation at loading | Strict reflection | Directed crossing |
|---|---:|---:|
| Equal profiles | $-2$ | $0$ |
| Different, silent | $2$ | $2$ |
| Positive comparison | $3$ | $3$ |

Let $a$ act on target slot $t$. For $i\ne t$, using **old values throughout**, set

$$H'(i,t)=H(i,t)+H(i,a)H(a,t),$$

$$H'(t,i)=H(t,i)+\epsilon H(t,a)H(a,i).$$

In the strict law $\epsilon=1$, with diagonal $-2$. In the directed law $\epsilon=-1$, with diagonal zero. Keep the diagonal and all other entries. The crossing also interchanges the positions of the two strands as in F19. If the effective-call interface reports a miss, leave no successful successor. On the total algebra the formula is defined even for a silent pair. An even link between different profiles is an extra distinction available to the extension. Requiring silence to mean absolute inaction in the total lifted algebra would restore the preceding obstruction.

**Projection.** Modulo two, the two directions coincide and the diagonal vanishes. A link to the target becomes $B(i,t)+B(i,a)B(a,t)=B(i,T_a t)$. All original comparisons and evolutions are recovered, including when the current target already has decorations. Both lifts are equivariant under every relabeling preserving $B$. Even the initial values require no numbering of the actors.

**How can a link table be a braid?** Here is an auxiliary realization proving the identities for any size. Take a free integer module with one basis element per profile and bilinear pairing $K$ given by the chosen initial table. Write $H(i,j)=q_i^T K p_j$, initially $p_i=q_i=e_i$ with the same vectors used for equal profiles. In the strict law $q_i=p_i$. To act on any expression $v$ use

$$p_v\mapsto p_v+p_a H(a,v),\qquad q_v\mapsto q_v+\epsilon q_a H(v,a).$$

This realizes exactly the table update. Applying the same transformation to both $u,v$ adds
$(1+\epsilon+\epsilon H(a,a))H(u,a)H(a,v)$ to $H(u,v)$, which vanishes in either case. Thus the diagonal stays fixed, all simultaneous comparisons are preserved, and the action $U_a$ is an isometry of these relations. The auxiliary vectors are unnecessary for executing the table law.

In the strict case the link to $a$ changes sign and another forward turn undoes the first. In the directed case both pivot links stay fixed. Reverse each added term to get the inverse. Equivalently transpose the table, cross forward with the same role assignment, and transpose back. To invert the braid, first undo the slot exchange. No extra bit is written per step. There is a choice of which inverse operation is called forward.

Preservation and linearity give $U_aU_b=U_{U_a b}U_a$ on the **decorated** expressions. Indeed replacing $p_b,q_b$ by their images and $H(b,v)$ by $H(U_ab,U_av)$ reproduces the two expanded sides. This is exactly self-distributivity, hence $(a,v)\mapsto(U_av,a)$ obeys the Yang–Baxter equation and is invertible. The transformed actor $U_a b$ and the initially loaded actor of profile $T_a b$ can have different links. Equating them would erase the record by section 2. This distinction answers how braid equality can coexist with trace recovery. We do not distinguish presentations of the very same lifted braid. We distinguish fixed-actor histories which agree only after projection.

## 4 · Exact recovery from incoming relations

Let $K$ be the fixed actor block and $h_i=H(i,t)$ the incoming links. At a directed hit of $a$,

$$h'_a=h_a,\qquad h'_i=h_i+K(i,a)h_a\quad(i\ne a).$$

Initially the column is nonnegative and has one zero at $x$. A hit requires an odd pivot, hence a positive one. Since every off-diagonal $K(i,a)\ge2$, the new column is positive and its **unique minimum is at the last actor**. Subtract $K(-,a)h'_a$ to recover the previous column. Continue until a zero identifies the starting profile. This is a proof by induction on reachable columns. It supplies a single inverse independent of the history, the duration and even the final binary target. The predicate that a column is reachable matters when decoding arbitrary offered data. One may reject invalid minima, parity, negative entries or invalid starting columns and verify by replay. The sum of the entries decreases strictly at every valid inverse step.

[Lean recovery](exterior/Links.lean) proves injectivity on positive-pivot trajectories from any loaded column and checks the local inverse identities. The table proof supplies positivity for effective hits. It is enough to retain the incoming relations for recovery. The opposite relations implement a genuine crossing on decorated expressions. No absolute observer or distinguished auxiliary direction is read. The set of original available actions provides the indices. Without names the recovered output transforms by the same relabeling.

**Storage.** There are $2(2^N-1)$ variable integers for one target. The maximum absolute value is at most $3\cdot4^l$ after $l$ calls, since each link adds at most three times a pivot. Thus the space is $O_N(l)$ bits. This is the optimal order of growth at fixed rank by 09. It need not attain the optimal constant. This is an unbounded relational resource and an explicit extra law, not a derivation of unlimited precision from binary comparison. There is no shift register or counter coordinate. The update never receives the call number. The length can of course be deduced by successful inversion, as it can from any completely recovered word.

## 5 · The strict case is universal for the final record of a run

Cancel adjacent equal letters until no such pair remains, writing $\rho(w)$ for the result. Reading a word while cancelling against the top of a stack gives this normal form. Inserting or deleting $aa$ leaves the stack result unchanged, so the form is unique. Deletion preserves effectiveness from a successful start and preserves its endpoint. It can enlarge the domain of other starts. We compare words within a given effect fibre, not partial maps across arbitrary cancellations.

For the final state of a successful run, every strict transport on the same target graph identifies equal reduced paths from the same start. This includes edge-dependent transports with inverse backtracking. The strict table attains this upper limit. Initially the sole negative incoming link is at $x$, of magnitude two, and all other entries are at least two. The first effective call is different from $x$. Inductively suppose the last negative entry is $-m$ at $b$, and all others are at least $m>0$. For a different next actor $a$, set $p=h_a\ge m$. The new entry at $a$ is $-p$. At $b$ it is at least $-m+2p\ge p$, and all remaining entries are at least $p$. On a reduced path the pivot is odd. Thus the final negative entry identifies the last letter, while the even initial negative entry identifies the start. The same reflection peels the letter. This proves exact recovery of the reduced path.

Consequently the strict table identifies precisely the histories that **every** strict transport must identify. In groupoid terms all such transports factor uniquely through the path groupoid of the undirected hit graph with immediate reversals cancelled. The proof is direct. Assign the prescribed maps to edges, compose along paths and use inverse cancellation for well-definedness. The table separates all reduced paths from a given loaded point. There is no further universal identification, including from the decorated braid law.

The smallest closed mixed example is instructive. In the plane 123 and 321 both take 2 back to 2. Their strict columns are $(117,92,-33)$ and $(-33,92,117)$. The slide 112 and 233 on 3 instead gives $(12,-3,7)$ both ways. Directed columns for that slide are $(66,21,81)$ and $(66,57,9)$. [All triples](evidence/links.txt) at rank four yield 5,670 unordered pairs of different words agreeing on the full effect. The strict table separates 5,460 pairs and necessarily merges 210. The directed table separates every pair.

**A stronger testing contract changes the bound.** [Observer 21 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2bf975c2b3b3534a59792abb9d30bcc3e48af14/new/observer-composition/REPORT-21.md) independently identifies the same final-state invariant and proves a stronger one when one may also retest the entire lifted word on arbitrary separate inputs with extra partial guards. That experiment retains the set of visited reduced prefixes as well as the final reduced path. The three-letter slide can then be separated by success versus failure on a different prepared input. Section 2 bounds the record of the original successful run. The old full-effect comparison remains unchanged in both experiments.

Even unlimited retesting of arbitrary partial involutions fails at four. Compare 1122 with 2211 in the plane. Both succeed only on 3 and restore it. The square of a partial involution is the partial identity on its domain, and partial identities commute. Therefore **all** such retested products agree. Four is minimal for this stronger class by the visited-prefix criterion. Through length three a fully reduced path names the word. A length-two return names its actor by the unique visited neighbor. A length-three word ending at depth one with final letter of the reduced word equal to $b$ either visits just that neighbor (bbb), visits a second neighbor $a$ of the root (aab), or visits a depth-two child $bc$ (bcc). The visited vertices distinguish all cases. These retests are counterfactual experiments and supply no extra record in the original run.

## 6 · A weakest local condition for exact recovery

For clarity fix a deterministic extension with one loader per starting target, all effective paths enabled and complete persistent state $s$ including the binary target. Identical states must admit identical continuations and updates. Require recovery for a known start $x$, a word length and a full partial effect. This even grants the decoder the start.

**Exact criterion.** For each start $x$ and each positive length, the sets of reachable states entered by distinct last actors at that length must be disjoint. For each single actor the update must also be injective on the enabled states reachable from $x$ at the preceding length. The latter is automatic for a reversible extension. Length indexes a proof obligation, never a signal supplied to the dynamics.

Sufficiency follows by peeling the last actor and its predecessor. For necessity, either violation produces two distinct equal-length paths from $x$ reaching the same state. Their partial effects might differ. Append the **same** suffix to both, consisting of a basis of actors hitting the common endpoint, each used twice. Such a basis exists since a nonzero functional's one-set spans. Each path now has full actor span and the same initial point and endpoint. By 09 both have the same full partial effect, defined only at $x$. Determinism preserves the collision. This proves necessity even under the exact fibre test. For recovery from the state alone, impose the same conditions across all layers and starts, with distinct initial states outside the image of positive steps. The directed law meets these stronger conditions.

A bounded-depth version only requires separating pairs that can be brought to identical evidence within the remaining budget. The preceding suffix proof uses unrestricted horizons. For fixed $x$ there are $d^l$ effective words, $d=2^{N-1}$. Thus an unrestricted solution needs at least $d^l$ distinct total states at layer $l$, or at least $d^l/(2^N-1)$ exterior states if the final profile is free. No amount of finite extra space suffices.

## 7 · Three inequivalent questions

* **Recover the particular ordered hits.** The directed extension does this. The strict ceiling is section 5. An ordinary comparison-only view sees neither enlarged table.
* **Witness that at least one effective hit occurred.** A changed endpoint suffices in the original model. A full partial map distinct from the identity also excludes the empty history. A nonempty effective word restricts the initial domain already on its first letter. For a single run observed only at its endpoints, a return need not leave evidence. The directed loader's zero test detects every nonempty positive history. Any reversible bounded extension on the repeatedly enabled edge fails such a universal initial-versus-return test. Iterating that same edge twice acts injectively on the finite states over the start, hence eventually returns to the loaded state. A nonreversible one-bit latch would suffice if permitted.
* **Prove a hit must happen.** None of these constructions does so. Keep exactly the same structure, loader, permitted paths and conditional update functions. One expansion designates the empty trace, another an effective one-call trace. F20 allows the empty trace. Both satisfy all algebraic and recovery conditions. To exclude the first expansion requires an existence or progress premise, or external evidence incompatible with it. The table supplies a representation of enactment conditional on use. It cannot select its own use.

[14 · Exact counts of the remaining classes and precision thresholds](REPORT-14.md)

## 8 · What the extension adds to a binary comparison space

The [independent Observer 19 fixed-lift test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0fef28452827f12dc849af74c2c1e0427d696822/new/observer-composition/history/liftcounts/COUNTS.md) makes a stricter reading of the original primitives explicit. Suppose each original actor has a fixed representative in a possibly larger alternating binary space preserving actor comparisons. Only ordinary transvections may act there. On any successful input, displacement is the sum of the representative vectors with their occurrence parities. If all inputs may be retested, the domain is that input plus the orthogonal complement of the span of the used representatives. Indeed each hit adds its own representative and is a linear test with value fixed at the successful input. The domain direction is the common kernel. Thus the used set and parity already suffice to predict the effect once the original product is given. The lifted input representing a successful original start succeeds by comparison preservation.

In particular 123 and 321 on the plane cannot be separated even by retesting such a fixed enlargement. The strict reflection in section 5 separates them because its links carry higher distinctions than the pairing with the bare actors. The two assertions apply to different classes of transformations. A uniform encoding of bare names by extra ordinary binary profiles will not implement the proposed law on its own.

There are three explicit resources in the positive theorem. The target has persistent links indexed by available actions. The link operations distinguish even nonzero values from zero and use directed arithmetic. The final service can discriminate link values, for example by their residue bits. Reading only their binary parities, even under arbitrary continuations of the old interface, collapses to the original effect. The decoder uses all incoming links symmetrically. It needs no selected reference actor. If identical-row representatives must be merged even after they acquire different links, recovery is lost.

[Strict.lean](exterior/Strict.lean) checks the cancellation factorization for involutive letter actions and injectivity on reduced odd-pivot paths in the strict table. [LiveLinks.obl](exterior/LiveLinks.obl) executes a bounded directed circuit on all effective plane triples, including decoding from final links. Both laws and the finite precision tests can be inspected in the [offline explorer](outside.html).

![Two chronological paths with one binary action and different directed relations](evidence/plate-1.png)
