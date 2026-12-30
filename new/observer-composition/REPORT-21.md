# 21 · What can the original relations record?

[Realization](REPORT-19.md) · [Composition](REPORT-20.md) · [Fixed lifts](history/liftcounts/COUNTS.md) · [Panel theorem](history/acquire/ACQUIRE.md) · [Route.lean](history/proof/Route.lean) · [Native circuit](history/proof/Route.obl)

There are at least four different meanings of an exterior “made of the same relations”. They have different exact limits. We compare words already agreeing in duration and feasible old partial action. All positive implementations below specify which inputs and operations they add.

## 1 · Observing an effect, or lifting each name

Computing any extra signal from the old composite gives one constant signal on its fibre. Even if all two-sided feasibility tests are given, [18](REPORT-18.md) identifies just that partial action. No after-the-fact algorithm on these data distinguishes its spellings.

Suppose instead that each actor $a$ is replaced everywhere by a single profile $u_a$ with the old pair comparisons, and the only step adds it on a hit. No other exterior move occurs. Let $P$ be the vector of actor counts modulo two and $S$ the set of actors used. At a common surviving input the displacement is $JP$, where $J$ has columns $u_a$. A full retest sees also the span of the columns in $S$, because the domain is the common successful point plus its annihilator. There is such a point for actors of the full space by lifting any successful initial name.

Hence the greatest possible extra information is **$P$ at the endpoint, $(S,P)$ under complete retest**. Adjoin independent mutually orthogonal tags with dual probes to attain the two limits. If all linear fusion identities of the old space must survive under the lift, even these gains disappear. The old action already determines the displacement and actor span. The refined records compose by parity addition and union and survive reversal of the word. These statements concern feasible products. One can keep an absorbing failure for an impossible old product when that is the contract. If its enlarged success is itself observable, retain the actual enlarged partial action also on those products.

[Detailed proof and finite certificates](history/liftcounts/COUNTS.md) give the following sharper limits. In rank four **nine** independent isotropic tag coordinates suffice and are necessary to reproduce every distinction of full retest through eight, even when endpoint distinctions are required too. In a nondegenerate ambient extension this gives minimum rank 22. At all lengths the endpoint requirement still needs nine and the full retest needs eleven. These are dimensions of the constructed carrier, independent of what acquisition or observation costs.

| Singleton old effect at eight | Spellings | Endpoint classes | Retest classes | Largest retest class |
|---|---:|---:|---:|---:|
| Equal endpoints | 991,872 | 401 | 5,295 | 2,240 |
| Distinct silent | 1,075,200 | 402 | 5,488 | 1,218 |
| Hitting | 1,053,864 | 404 | 5,574 | 1,242 |

Even a complete multiset supplemented by the pattern of immediate repeats has collisions here. The [finite witnesses](history/liftcounts/data.json) include the two orientations of a triangle in larger words. Repetition of $ABC$ or $CBA$ independently $k$ times gives $2^k$ words with the same plane effect, length, and lifted effect for **every** such enlargement. Thus no fixed finite field alongside that information identifies unrestricted histories. Observation of a given coarser future, such as the forward repeat tests of [20 §4](REPORT-20.md), may remain bounded.

## 2 · The maximal record even with arbitrary partial involutions

Drop linearity, dimensional restrictions and all pairing requirements on the exterior. Assume that the **whole** transition for each actor is fixed and partially self-inverse, that is, successful $x\to y$ implies successful $y\to x$ under the same name. We can take a product with the original guarded target. Require old successful words to run from a common lawful blank over their start, without changing their old results. Unrestricted complete retest can include other, deliberately prepared, test inputs. Their failures can be seen. There is no interior read during a call sequence.

Define $r(w)$ by keeping a stack of letters, popping if the next actor equals the top and pushing otherwise. Let $D(w)$ be the set of stacks visited, including the empty stack. Regard stacks as vertices of a rooted tree, with an edge labelled $a$ for each push or corresponding pop.

**Theorem 21.1.** On a feasible old fibre the universal passive invariant of this whole class of extensions is $r(w)$. Its universal complete-retest invariant is $(D(w),r(w))$. Equality of the indicated invariant is exactly indistinguishability by every extension of the specified kind. Each maximum can be achieved by a single common construction.

**Proof.** On a successful computation erase any immediate doubled letter. It acts as the identity there. Iteration identifies the current state with the evaluation of the reduced prefix from the same start. In particular, every visited stack must itself evaluate successfully. Conversely, if all visited stacks evaluate successfully then follow the walk. A push succeeds by executability of the new reduced path. A pop succeeds by the inverse of its preceding tree edge. Induction gives the state of the new stack. Hence success is precisely availability of all paths in $D$, with output determined by $r$.

For sharpness let the exterior walk on the full labelled stack tree from its root. Each transition is an involution. It returns $r$ as the final point, independently of the original target. For the full retest add disjoint test components consisting of all finite rooted subtrees, allowing a step only along an edge present. Each component still has partial involutions. From the root of the component $D(w)$, another word succeeds iff its visited set is contained there. If sets differ, test the component of the word missing a vertex of the other. Pair this test with a common successful old input. Include the full tree as the blank component so none of the original runs is lost. For finite alphabet through horizon $H$ use the full ball of radius $H$ and its rooted subtrees. This is a finite construction. At unrestricted horizons a growing stack with finite subtree descriptions can implement the tests given the respective preparation rights.

[Paths.exact_retest](history/proof/Paths.lean) proves the two directions over arbitrary carrier types by testing the two visited sets themselves. [Paths.trace](history/proof/Paths.lean) proves the common-success endpoint reduction. Lists in that file are newest first. The direct product with the old system and the assembly into a common test space are the written constructions above.

The product is explicit. Write $u\star v$ for reduction of concatenation of two stacks. Then

$$ (D,r)(wv)=\left(D(w)\cup\{r(w)\star s:s\in D(v)\},\
 r(w)\star r(v)\right). $$

Indeed stepping a letter twice is identity on any stack, so cancellation in a suffix commutes with evaluating from a prior stack. Reversal of a word replaces $r$ by its reverse and translates $D$ by that reversed stack on the left. These laws give contextual stability even under joint repeated substitutions. They give no right to physically split a result. The construction is the labelled tree description of partial involutions, here with explicit original-target and blank requirements.

**Sharp counterexamples.** $AAB$ and $BCC$ both reduce to $B$. All successful same-blank extensions agree at the endpoint. Their visited sets differ, so retest may distinguish them. $AABB$ and $BBAA$ both have empty final stack and visited set $\{\epsilon,A,B\}$. Their old action fixes the common hits, including $C$ on the plane. Even the most general retest in this class must agree. [Route.mixed and Route.loops](history/proof/Route.lean) formalize these obstructions allowing an absorbing failure.

Four is minimal for the latter universal blindness at equal length. Through three steps a reduced word of full length specifies the path. At two steps a return to the root gives its letter by the visited child. At three steps a final single letter $b$ leaves just $aab$ or $baa$. With $a\ne b$ the former visits a second root child $a$ and the latter a child $ba$ of $b$, identifying both the type and $a$. Otherwise the word is $bbb$. These cases exhaust the possibilities. [route.py](history/route.py) also checks the subtree tests by direct evaluation.

Thus unbounded writable space by itself does not solve acquisition. In particular a single guarded step and a single total turn are both self-inverse on successful inputs. An entire recording event that identifies all spellings must escape this obstruction somewhere, for example by an additional routing operation or an actual exterior input that differs between the calls.

## 3 · Exact access conditions when the target is visible

Grant a fixed panel of comparisons with the old target on the two sides of each actual effective step. For panel span $A$ the recovered actor readings are precisely the coset $a+A^\perp$ since

$$B(x,p)+B(x+a,p)=B(a,p).$$

The augmented forward record of length, full action and ordered actor cosets composes on arbitrary legal chunks by composition and concatenation, even when the chunks were recorded at different starts. Reversal reverses the tape and takes the partial inverse. The initial panel reading is needed to convert an actor tape into target readings. Recovering the separate old actions from their product is a distinct inverse obligation.

**Exact access theorem.** For a passive deterministic observer of this stream with a common initial condition, unlimited writable storage and no unannounced side input, full spelling is possible for all successful words iff $A^\perp=0$. This holds even granting the complete old action and duration at the end. For $0\ne d\in A^\perp$ choose $a$ hitting $d$. The words $a,d,a+d$ and $a+d,d,a$ give identical streams and action, and fix $d$. With separation the readings determine each letter. With a known current $x$ and a newly selectable panel, the exact single-step condition is $A^\perp\cap x^\perp=0$, saving one bit from the rank in finite dimension.

The [proof, Lean and finite audit](history/acquire/ACQUIRE.md) strengthen necessity to **every** rank-four singleton effect at length eight and every missed direction, 3,375 witnesses. They also give the sharp exponential growth of the largest remaining fibre of an entire panel tape at fixed complete effect. In rank four two independent silent probes leave growth factor $\sqrt8$ per call, while a hitting pair leaves $1+\sqrt3$. Panel rank alone fails to measure the loss. These are counting exponents. No sampling or acquisition law is inferred.

For a specified coarser future, separation of all actors can be unnecessary. If the entire available stream and base can be stored and substituted compositionally and no other operations are demanded, the exact condition is that equal such values agree in all requested contexts. It is enough to decode the desired quotient from the stored value. If the base arrives only after recording, it cannot be used for earlier decisions. With hidden inverses, restrictions on accessible wires or a budget, apply [19.2–3](REPORT-19.md) to the whole diagram.

## 4 · An explicit recorder from a fixed linear lift and one extra motion

The following construction records without directly reading the actor into a second, independent history input. It needs a real coupling, blank degrees of freedom and a reproducible routing step. Work in a finite symplectic profile space $V$. Write $h(a)$ for a linear vector of $m$ comparison readings. Adjoin mutually orthogonal hyperbolic pairs $(e_{ij},f_{ij})$ for slots $i$ and channels $j$. All are orthogonal to $V$. Write $E_i d=\sum_j d_j e_{ij}$.

* Install the original target and an exterior zero. Replace every actor $a$ by $\hat a=a+E_0h(a)$. This preserves all pair comparisons **and all linear fusion identities**.
* On success apply the usual guarded step by $\hat a$, then a fixed shift $R$ moving each pair to the next slot and fixing $V$. Use $H$ slots cyclically for at most $H$ calls, or integer-indexed slots with finite support for unrestricted growth. A rejected call contributes no digit under this success-only contract.
* Read the digits by comparing against the $f$ partners. At step $n$ the live target is the original one and the exterior is
  $$s(w)=\sum_{i=1}^n R^{\,n-i+1} E_0 h(a_i).$$

**Proof.** The exterior lies entirely in the isotropic $e$ space, so every guard reads its old value. A success adds exactly the new digit before the fixed permutation. Induction gives the formula. The exponents $1,\ldots,n$ occupy distinct slots through the horizon. The newest digit is in slot $1\bmod H$. Undo the shift, read the digit at slot zero, then apply the same lifted actor. With an injective panel the digit determines that actor. Otherwise supply the actual actor for undo. This restores the entire previous live state, since the old guard still hits. Keeping a separate duration or old effect requires its own update. With full digits these can be recomputed from a delimited word. With a finite ring supply the length or a valid occupancy convention. A nonzero digit for each actor makes the initial consecutive occupancy informative through the cap. A growing implementation must make space available.

The general linear routing model has a precise failure test. Suppose $R$ is a fixed invertible linear update on the exterior preserving the writable isotropic space. The same formula holds. At each $n$ form the map from ordered actor tuples to $s(w)$. **Its kernel must avoid every difference of two equal-base attainable tuples that a future must distinguish.** This condition is necessary and sufficient for static decoding. It is also sufficient for forward chunk use with a separately available base and the programmable operations below. It only tests actual differences. Requiring independence on every formal tuple is sufficient and can be stronger. At $R=I$ this collapses to parity and a linear lift gives no new information over the old action. A shift realizes the whole panel tape, so the preceding section gives a matching necessity statement in this class for full spelling.

For actual stored chunks,

$$s(uv)=R^{|v|}s(u)+s(v).$$

With lengths and effects available and a permitted controlled rotation and addition, this computes the joined code on **every** legal pair, including identical inputs. For the shift and injective digits, a known cut gives the inverse by separating and reindexing the two ranges and recomputing both old effects. [Route.join and Route.recover](history/proof/Route.lean) check the abstract stack laws. If a live target from each separately performed experiment must be restored as well, retain the starts or require compatible input-output boundaries from a common run. The word record alone cannot reconstruct two unrelated starts. Anonymous binary splitting still has the [Report 20](REPORT-20.md) cost.

### Is the routing itself available?

For a finite ring the shift can be compiled from **total** F18 turns on the enlarged space. For distinct slots, put $p=e_j,q=f_i$ for one channel, suppressing its channel number. The three turns at $p,q,p+q$ commute and give

$$x\longmapsto x+B(x,p)q+B(x,q)p.$$

This adds bit $i$ into $j$ on the $e$ coordinates and bit $j$ into $i$ on the dual coordinates. Use the two directions in the order forward, backward, forward to exchange the two pairs. A cyclic shift therefore needs at most $9m(H-1)$ total turns per effective call by this construction. A turn can do nothing on a miss. Requiring every routing instruction itself to be an effective hit is a different model. The [native three-slot circuit](history/proof/Route.obl) uses actual `turn` and `produce` operations to separate the two triangle paths on one channel and undo their last event. All fourteen judgments are reversed individually. [The independent audit](history/route.py) checks every two-slot state, the full linear maps on basis vectors, the guarded updates, chunk products and undo.

The bilateral shift differs from identity on an infinite-dimensional image. A fixed finite product of transvections differs from identity by a map into the finite span of its actors, so cannot implement that shift. A growing recorder can instead allocate one fresh pair per channel per new position and rotate a **finite** occupied block into the next blank, using the known current extent. This agrees with the shift on the initialized support and reverses with the same extent. This protocol requires allocation and control of the extent. There is no derivation of either from a static comparison. No claim of constant cost follows.

## 5 · What the reversal destroys

An enacted effective edge implies a comparison hit and every hit can be such an edge in the full model. This says exactly what moves are possible. A lifted hit that occurs without the routing pulse and one that occurs with it have the same target motion. They can leave different records. Nevertheless an exact undo of **all** retained degrees of freedom destroys even the routed evidence of that excursion. A compulsory and permanent historical record therefore conflicts with a demand for exact restoration of the whole universe. A non-restored observer, a released receipt, or a weaker undo law changes that premise. Neither otherness nor occurrence alone chooses among them.
