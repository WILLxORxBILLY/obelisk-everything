# From charge to closure

*Obelisk · A synthesis of the 18 December session*

[Read the illustrated edition](index.html) · [Proof of the new connection](Bridge.md) · [Every conversational message](Session.txt) · [Source and verification notes](Sources.md)

**The last experiment in this session contains the first experiment in miniature.** Three positions carry two distinct charges. The contacts left, right, right can turn the three positions into a triangle of mutually distinguishable charges. If that observation succeeds, the contact law is determined on active inputs. Run the same three contacts as one instruction and read their order backwards as a second instruction. Those two instructions generate the eight-element quaternion group. The central difference exchanges two configurations that look identical to every comparison made inside either configuration.

How can the boundary tell them apart? Close each output against its own input. Identity admits 27 consistent colorings. The central operation admits three. This comparison uses no distinguished color. It does require the ability to connect each ending back to the corresponding beginning.

That is the concrete link between the first question about knots and the last demand to resolve the encounter. The response law, the composition of several responses and the observation of their effect enter at different stages. The rest of this study separates them and proves exactly where they can be joined.

## 1. The starting point and the irreducible objects

Your earlier formulations include “1. positivity exists”, “two alternatives”, “there exist fields”, “it is just charge and otherness” and the correction “the dualities emerge”. The [source record](../axiom-backend/EVIDENCE.md) gives their order. The messages came from two continuations. They do not establish that all these formulations are equivalent or that each is a separate axiom. The separate formulation “the axiom is the algebra. y = binary x sign” also leaves a distinction between a type of value and a specified product on values.

For example, if positivity means nonemptiness and a test asks whether a chosen subset has a member, even a singleton admits two different answers. The two answers belong to the test. Two independently existing fields, a pair of dual operations and a law of dynamics do not follow from that observation. The [earlier construction](../axiom-backend/Alternatives.lean) keeps the test explicit.

Here is the smallest vocabulary used across this session. It is an accounting of what each proof needs, not a proposed replacement axiom.

| Object | What it supplies | What remains free |
|---|---|---|
| A carrier and a distinction | Two things can differ | Whether an event occurs |
| A comparison $J(x,y)$ | Which pairs a test distinguishes | How either member changes |
| A boundary | Which preparations, operations, identifications and readings are admitted | What survives the particular reading |
| An encounter $T$ or $F$ | One outgoing value or a pair of values | Which histories can be replayed or compared |
| A history and a continuation | Which earlier differences can still matter | Whether a common next step destroys a difference |
| An effect | A class of histories with the same observable future | Whether it can be substituted after any preparation |
| A retained occurrence | The ability to refer to the same past event in another trial | Whether the entire past is stored |
| A closure | A specified identification of ends, or a contraction of boundary data | Which equivalences the closure forgets |
| A relative sign | Two lifts of one projected effect, distinguishable in an allowed comparison | Any absolute choice of positive representative |

A field boundary in the original language, a fusion boundary in a topological theory, a cut in a braid diagram and the interface of a measurement are different mathematical objects. They share a question that can be asked precisely. **What may be connected to what, and which differences can that connection reveal?**

## 2. The common mathematical test

Take an admissible input $x$, a record $r(x)$ and a target $t(x)$. A decoder exists exactly when

$$r(x)=r(y)\quad\Longrightarrow\quad t(x)=t(y).$$

This is the [Obelisk recovery criterion](../../obelisk-v7/core/Obelisk/Recovery.lean#L7). Necessity follows by feeding both inputs to the same decoder. For sufficiency, on each attained record return the target of any representative. A collision proves that a record fails. An exact repair needs a lower bound for every allowed remedy and a construction attaining it.

For histories, specify the reading $d$ and all legal suffixes. With stable instructions $A,B$ and a common initial preparation, define

$$F_u(t)=d(ut),\qquad u\sim v\ \Longleftrightarrow\ F_u=F_v.$$

The empty suffix is included. The future itself is the smallest lossless record for that question. This construction already assumes that writing the same letter twice has a reproducible meaning. It does not yet grant an inverse, a clock, an enduring particle or a particular state space.

Three distinct meanings of “same” were required.

1. **Same next instruction.** The experimenter can present the same operation on different trials.
2. **Same effect.** A common future always permits a common suffix. It permits replacement under a prior preparation precisely if $u\sim v$ implies $pu\sim pv$ for every $p$. That extra implication gives the product $[u][v]=[uv]$. If it fails, the larger record $p\mapsto F_{pu}$ specifies the action in every context.
3. **Same occurrence.** A previously used crossing can be selected again in another experiment. Equality of effects need not preserve this ability. In the quaternion model $AAAA$ and $AABB$ agree as effects. Keeping positions 1 and 3 gives $AA$ and $AB$. For length $m\ge1$, arbitrary addressed subsets and subsequent continuations require exactly $m-1$ further bits in the worst case even with the endpoint known. [Proof of the storage bound](../higher-frontier-dec18/foundation/Composition.md).

**Persistence** says common continuation by a letter never merges distinct futures. **Order dependence** requires some $d(pABt)\ne d(pBAt)$. In the absence of such a witness, adjacent swaps sort every word without changing the answer, and a commuting machine storing just the two counts suffices. The particular quaternion law asks for more than order dependence.

## 3. What an encounter determines

Grant the actual four-charge comparison used in the session. The neutral charge is silent. The three active charges compare positively exactly when different. Pick $a,b$ with positive comparison. Denote the remaining active charge by $c$. Its description is unique. Whether a permitted operation can prepare it is a different question.

### One current charge

Suppose $T(x,q)$ is a deterministic local update for an active incoming charge $q$, with no hidden state, equivariant under all six active renamings. At $(0,q)$ and $(q,q)$ there are two choices each, 0 or $q$. At a distinct active pair there are four. These give 16 complete rules.

Write $ab$ for starting at $a$ and presenting $b$, and so on. Compare only the terminal charges of the indicated words. Define

$$U=J(ab,ba),\qquad V=J(ab,aba),\qquad W=J(ababa,babab).$$

For the last two columns below, start at $c$ and let $A,B$ present $a,b$. The common double $D$ and return $R$ are defined in the next section.

| $UV$ | Output on $a,b$ | Input variation that can change the output on positive pairs | $D$ | $R$ |
|---|---|---|---|---|
| 00 | Neutral | Neither | $1-W$ | 0 |
| 10 | $a$ | First only | 1 | 1 |
| 11 | $b$ | Second only | 0 | 0 |
| 01 | $c$ | Both | $W$ | 1 |

“Survival” in this table means sensitivity to changing one argument while remaining on positive pairs. It need not preserve the identity of an incoming object. In the two-bit representation $T(a,b)=(U\oplus V)a+Vb$. Requiring both inputs to matter on these pairs would already select $c$. That is why it cannot be used to prove that $c$ must appear.

Even requiring every step to change the current value leaves erase, copy and third. Only 13 of the 16 complete rules can be separated from active starts, since in three pairs the rules differ only at an unreachable neutral input. One positive comparison, $J(aaba,aba)=1$, certifies the entire addition rule. Two bits determine the positive response. Three comparisons are optimal for deciding $D,R$ together from $a,b$ even with arbitrary trial lengths. Granting a preparation of $c$ reduces that last cost to two. [Response proof](../higher-frontier-dec18/encounter/README.md) · [All-length lower bound](../higher-frontier-dec18/encounter/Three.md).

In this model alone, $R=U\oplus V$ and $R=1-L$, where $L$ detects a double. Thus no one of the 16 rules supplies a detectable double together with a return from this preparation. The restriction to **one** current charge is crucial.

### Two outgoing charges

If neither participant has a role, exchanging the two places and exchanging $a,b$ must produce the same result. The only outputs are $(0,0),(a,b),(b,a),(c,c)$. Requiring a positive pair leaves keep and swap. Either preserves the unordered pair. A single common active output would have to be $c$, but whether any such output must be emitted was never supplied. Bare inequality on four anonymous names does not even identify one outsider.

With ordered places there are 1,024 possible rules. Let $\ell$ act at places 12 and $r$ at 23. If $(a,a,b)$ reaches three mutually positive charges after $\ell rr$, exactly 16 remain. They agree on **every active input**. All 16 satisfy

$$F(x,x)=(x,x),\qquad F(x,y)=(\text{remaining active charge},x)\quad(x\ne y).$$

The unknown cases involving zero are immaterial along these active trajectories. Their resolution and the extension to larger nondegenerate binary alternating comparison spaces require extra trials. The [two-output study](../higher-frontier-dec18/encounter/Pair.md) exhibits those trials and proves the braid relation. No positive outcome was supplied by the original words.

## 4. What must be added to obtain a sign

For arbitrary history readings, define the following three conditions. They refer to observable futures, so an immediate reading can be blind while a later one distinguishes.

| Condition | Exact statement | Meaning |
|---|---|---|
| $D$ | $pAA\sim pBB\sim pABAB$ for all $p$ | Each individual move and their composition have the same double |
| $R$ | $wAA\sim\epsilon$ for some $w$ | At least one history ending in the double restores the starting future |
| $L$ | $AA\not\sim\epsilon$ | The common double can matter |

**The theorem of the third turn** is that $D,R,L$ together hold exactly when future equality is equality of quaternion products with the two instructions sent to $i,j$. [Formal statement](../higher-frontier-dec18/foundation/Probe.lean#L390) · [Readable proof](../higher-frontier-dec18/foundation/README.md).

To see the mechanism, write $z=AA$. By $D$ it equals $BB$ and $ABAB$ in every context. It therefore commutes with both letters. The relations imply $zABA=zB$ and $zBAB=zA$. Return lets every context be reached with an inserted $z$, giving $ABA=B$ and $BAB=A$ without assuming cancellation. Then $z^2$ acts as identity on nonempty words. Return also identifies this identity with idle. Now $BA=zAB$ and $z^2=1$. The eight candidates are $1,A,B,AB$ and their translates by $z$. Identifying any distinct pair in this regular action would hide $z$, because every nontrivial subgroup of $Q_8$ contains $z$. Detectability keeps all eight apart.

A direct countermodel explains why the wiring matters. Two visible bits and a shared bit $s$ admit

$$ A(x,y,s)=(x+1,y,s+x),\qquad B_k(x,y,s)=(x,y+1,s+y+kx). $$

Both cases are reversible. Both individual squares flip $s$. For $k=0$ the moves commute and $ABAB$ restores the full state. For $k=1$ it flips the shared bit. Of 65,536 candidate update pairs with these visible motions, 16 meet the individual repeat requirement, split eight and eight. The [port construction](../higher-frontier-dec18/reference/Geometry.md) supplies the arithmetic for either circuit from three distinct ports and their generated fourth. It leaves the actual coupling free. With a chosen full binary-times-sign product, odd cross parity gives the same distinction. Merely sharing a register does not.

### The correction made in the fourth turn

The third answer ended by counting two outstanding obligations. It silently granted $L$ from static otherness. The next answer correctly withdrew that inference. In more general machines all four truth combinations of $D,R$ are possible even while $L$ is true, including with just two possible output values. Two output values do not imply two internal states. [Independence witnesses](../higher-frontier-dec18/otherness/README.md).

Under $D$ alone there is an exact universal 17-class system. Nine classes are transient and eight form a recurring quaternion part. Individual sensors can merge classes. A binary sensor attains at most 16 observable futures. A ternary one can attain 17. After any five moves, four further A moves restore the then-current future. Four prior moves are insufficient in general. No positive path in the universal system returns to its initial row.

Under that promise, $R$, some nonempty return, $AAAA\sim\epsilon$, and persistence everywhere are equivalent. Substituting one of these as an independent premise would assume the missing result. Exactly 256 of 131,072 binary assignments on the universal system restore the origin. Nine binary equality comparisons are necessary and sufficient to decide return under $D$. With $D,R$ already known, four comparisons decide $L$ for arbitrary sensors. In unrestricted machines finite initial agreement cannot certify the universal laws. [Universal table and proof](../higher-frontier-dec18/otherness/Return.md) · [Shortest guaranteed order witness](../higher-frontier-dec18/foundation/Short.md).

## 5. The connection the last answer left open

The last answer checked single neighboring contacts and their squares. Neither pair obeys $D$. That left a different question. **What if an instruction is the very experiment that revealed the contact law?**

On the successful active rule, label the three active colors temporarily by $\mathbb F_3$. The silent charge is outside this coordinate system. The update is $(x,y)\mapsto(2x-y,x)$, the inverse-generator convention of the Fox coloring action. [Goh, Jeong, Oh and Yoo, `2](https://arxiv.org/pdf/2608.29046#page=3). This use of three colors is a coordinate description of the selected contact. It assumes no new charge.

On a triple, $k=x-y+z$ is conserved. The two differences $x-y,y-z$ form a vector over $\mathbb F_3$. Each value of $k$ has eight nonzero difference vectors. Pair comparisons within a triple see the four lines through them. The two opposite vectors on a line are invisible to those comparisons under every continuation.

Take $P=\ell rr$, $Q=rr\ell$, $T=(\ell r)^3$. In the action on the differences,

$$P^2=Q^2=(PQ)^2=T=-I,\qquad QP=-PQ.$$

This follows by multiplying two explicit matrices. All eight effects occur. Starting from $aab$, idle and the central operation give $aab$ and $ccb$. Both look like “the first two agree, the last differs”. A pointwise comparison to the input tells them apart.

Let $C(w)$ count all active triples whose outputs close against their inputs. The three constant triples always close. All 27 close for identity. Among the eight effects no other one fixes a nonconstant triple. It follows that $C(PQPQ)=3$ and $C(QPPQ)=27$. Four applications of $P$ return the start. The earlier abstract theorem now has an explicit realization in the final encounter model, with the same sharp order witness.

Three occupied positions are minimal under the selected law without auxiliary storage. On just two places the contact has order three. Its reflection is its inverse. Even allowing separate swaps gives at most six effects. All-equal inputs stay fixed, but the initial pattern $aab$ uses only two active colors and reaches the third internally.

The same short words also generate a quaternion subgroup in the signed Ising representation from the first turn. The agreement has an exact scope. [Matrices, proof and independent diagram verification](Bridge.md).

## 6. How far a boundary can recover the Jones sign

The Ising value in this session uses the writhe-corrected all-sector trace, normalized so the unknot is 1. Write $\mathcal J$ for that Jones value and $I=|\mathcal J|^2$. The sign of a sealed unitary and its negative is lost in the ordinary quantum channel, since $(-U)\rho(-U)^\dagger=U\rho U^\dagger$. Coherent control uses additional structure. [Araújo et al.](https://arxiv.org/abs/1309.7976) [Vanrietvelde and Chiribella](https://arxiv.org/abs/2106.12463).

The encounter gives an alternative observation. There is a family of **24 paired effects** in which two unsigned fixed-point counts determine the signed Jones value. Use the composite alphabet $X=\ell r^3,\ Y=\ell^3r$, with any concatenation. The full twist is $T=(\ell r)^3$. For a word known to be in this family,

$$d=\log_3 C(w)-\log_3 C(wT),\qquad \mathcal J(w)=(-1)^d d.$$

The two counts distinguish five cases. Two queries are optimal for the scalar. The [proof](Bridge.md) shows why this family is maximal for the specified pairing of the pure operations $A=\ell^2r^4$ and $B=\ell^4r^2$. The shorter $P,Q$ realize a different pairing. Replacing each raw letter with $X$ or $Y$ preserves its color action and generally changes the braid's Jones value.

That limitation can be made exact. The color action has 24 elements. The signed Ising action has 48. The unrestricted joint image has all $24\cdot48=1,152$ pairs. A letter has orders three and eight respectively, so powers nine and sixteen isolate the two actions. Knowing one in general imposes no restriction on the other.

Here are two knots exhibiting the failure in ten positive crossings. Both words have seven left and three right contacts. They have identical color actions and opposite signed Ising operators.

| Word | Colorings | Signed Jones | Intensity on just positions 1 and 2 |
|---|---:|---:|---:|
| `LLLLLRRRLL` | 9 | −1 | 0 |
| `LRLLLLLLRR` | 9 | +1 | 1 |

All future color counts and all future Jones intensities agree. The last column recovers the distinction by reopening the history. That is precisely the resource isolated in the second turn.

### What reopening a boundary buys

For a general $n$-strand braid the session proved that keeping selected **occurrences** and reclosing them in their original order gives an unsigned decoder of width four. Pair queries identify equal crossing axes and differences in handedness. Four-position queries give the missing cross terms in a binary quadratic form. The signed trace is obtained from its quadratic sum. The observer can lack the timeline provided the device preserves order and common occurrence identifiers. Width four bounds crossings retained together per test, not the number of tests. Three strands with the order given need width two. [All-length proof](../higher-frontier-dec18/reference/Four.md).

For example, on four strands let $x=\sigma_1$, with $y=\sigma_2$ or $\sigma_3$. Both $xxyyxxyy$ loops have intensity eight. Their lifts are opposite. Every cyclic contiguous window and every choice of at most three positions agrees. Positions 1,3,5,7 give intensities 2 and 0. Even the full histogram by subset size can fail. Two six-crossing knots agree after pooling all 64 subset readings yet have Jones values $-1,+1$.

A separate geometric route uses a cyclic product of overlaps of successive rays. Individual phases cancel. A four-ray square in the specified realization has cyclic product $-1/4$. Orthogonality data alone require the span hypothesis in the rigidity argument. An extra dimension can reverse a cyclic sign, and tensor squaring preserves zeros while erasing signs. [Geometric reconstruction and countermodels](../higher-frontier-dec18/reference/Geometry.md).

## 7. The geometry changes with the experiment

For the earlier all-sector Ising closure, unrestricted continuation gives $2^{n-1}n!$ intensity profiles and $2^n n!$ signed profiles. If the strand permutation is known, $n-1$ two-component link readings recover the intensity profile. Each realizes a cut parity. Knots alone have constant intensity one. Exactly $n$ signed knot answers recover the signed profile within the knot menu. One signed knot reading repairs the missing bit if the full intensity record is already known. [Rank and optimality proof](../higher-frontier-dec18/Proof.md).

For unknown endpoints on three strands, the observation costs separate sharply.

| Admissible data and target | Future states | Linear response rank | Fixed queries | Adaptive queries |
|---|---:|---:|---:|---:|
| All Ising intensities | 24 | 10 | 4 | 4 |
| Signed Ising trace | 48 | 4 | 4 | 3 |
| Three-color fixed counts for all color operators | 24 | 18 | 6 | 5 |
| Eight pure paired effects with only pure paired suffix counts | 8 | 8 | 7 | 7 |
| Same eight with the 16 knot suffix counts | 8 | 5 raw, 4 centered | 3 | 3 |

The last three rows are new finite calculations. [Decision trees and exact costs](queries.log). Two different sets of 24 effects occur in this table. The measurement, the allowed suffixes and the target determine the cost.

For equal question weights and equal symmetric reliability, the binary Fisher coordinates are proportional to the signed response vectors. In general the metric is $\sum_t\lambda_t\,dm_t^2/(1-m_t^2)$ in the conditional means. On three pure strands the earlier intensity menus give a point for knots or a tetrahedron for all two-component cuts. The eight signed states give a cube with three independent knot tests and a four-dimensional cross-polytope with all four.

The new comparison closes this circle. On the eight pure paired effects, append $X,AX,BX,ABX$. Three fixed colorings mean $+1$ and nine mean $-1$. The same cube and cross-polytope follow using only color counts. With the eight pure return tests instead, each effect has exactly one returning suffix. Centering those eight indicator vectors gives a **regular seven-dimensional simplex**. One set of eight effects supports three geometries. The measurement design fixes the distances. No claim about spacetime dimension or a unique physical Hilbert space follows. [Original Fisher derivation](../higher-frontier-dec18/Geometry.md) · [New response table](Bridge.md).

## 8. Fusion boundaries, Wilson loops and higher geometry

### The two-site C76 boundary

The 18-subgroup, 119-decoration census per twist showed why object counts alone can miss a distinction. The four quaternion graphs change the simple count from 12 to 11 and a surviving endomorphism group from dihedral to quaternion. The three abelian order-eight cases change the invertible law. Eleven smaller cases retain the tested diagonal tables. Higher coherence remains a separate question. [Census](../c76-fusion-2cat/README.md).

All 160 commuting double-slant classes were blind in the gauging study. Full reduced charged Hopf data separate the twists. A Borromean trace gives 8 and 8 under one matching of ordinary character coordinates, but 8 and −8 under spin matching. Squaring either magnitude loses that sign. A closed projector on a selected exchange line gives 1 versus 0. [Crossing results](../higher-frontier-dec18/replay/gauge/braids.json) · [Boundary projector](../c76-fusion-2cat/obelisk-gauging-reduction/closed-boundary/README.md).

There is an internal comparison if module composition phases are available. For two sites $p,q$, form $R_p(g,h)=B_q(g,h)/B_p(g,h)$. For any eligible order-four stabilizer $a$ and site exchange $b$ in the specified odd sector,

$$R_p(b,a)R_p(a,ba)=R_p(ab,a)R_p(a,b)=(-1)^t.$$

The common product phase cancels in each ratio. The remaining changes of basis cancel around the loop. The module equation equates the two cuts. Four raw entries suffice in the specified oracle. The previous study checked 4,608 eligible choices across 216 cases. This twist bit belongs to the C76 model. It has not been identified with the Jones sign. [Two-site proof](../higher-frontier-dec18/reference/TwoSites.md).

What can be prepared matters here too. A known responsive sector costs one object reading. An unknown sector with matched stabilizers costs two. Six distinct anonymous handles cost four in the worst case. One arbitrary repeated object can defeat recovery forever. For independent uniformly resampled simple lines the projector succeeds with probabilities $3/4$ and $1/4$. The minimax sample sizes are nine for 5% error and nineteen for 1%. At total variation uncertainty $1/4$, both hypotheses permit fair coins. [Sampling theorem](../higher-frontier-dec18/Hidden.md).

### SymTFT and gluing

The two-toric-code example yields 35 binary planes, 15 isotropic for the polar pairing, six bosonic and respectively zero, two and six fixed by the order-four symmetry, its square and its fourth power. On a connected graph of these transported labels, feasibility needs one independent cycle parity per $|E|-|V|+1$ cycles in the linear-query model. An odd holonomy forbids every assignment. With only even sums, a sum of two permits two assignments, and all zero sums permit six. Corner coherence requires more data. [Graph calculation](../higher-frontier-dec18/Geometry.md) [Gorantla and Hsin](https://arxiv.org/abs/2612.23322).

This is also the role of the closed square in the binary register model. Local changes of slot names alter edge descriptions. The change after a circuit survives the renaming. On an $m$-cube there are $m2^{m-1}-2^m+1$ independent edge bits after fixing names along a spanning tree. Constant square readings under translation are exactly what lets an endpoint identify an action in that model. The braid choice further requires a prescribed nearest-neighbor pattern. [Extension to multiple directions](../higher-frontier-dec18/foundation/Composition.md).

### What the external frontier contributes

A Wilson loop asks for a closed transport observable. A knot closure asks which partial history survives in a trace. A fusion boundary must also specify the operations used when pieces meet. In four-dimensional theories the cut can itself carry lines, surfaces and their junction data. The rigorous common question is whether two decompositions give the same contraction after permitted changes of basis. The two-site calculation establishes one example. It cannot supply all higher coherence laws.

The session's primary literature sets limits on that transfer. Reisch constructs a twice-extended four-dimensional theory, and Guicardi, Guo and Ji treat generic-weight recoupling for link complements. Neither setup follows from this finite three-color model. [Reisch](https://arxiv.org/abs/2612.28058) [Guicardi, Guo and Ji](https://arxiv.org/abs/2612.21266). Hadad studies thermal Wilson-loop dynamics and Jiang and Yan study transport in quantum geometry. Those questions require evolution, state and response assumptions absent from the static Fisher design. [Hadad](https://arxiv.org/abs/2612.25118) [Jiang and Yan](https://arxiv.org/abs/2612.25307).

## 9. What remains irreducible

**An existing distinction does not select its own response.** Even complete static data permit rival dynamics. A consistent repeated response makes operational questions possible. A successful triangle trial selects one active contact law. The same trial and its reversed schedule generate a specific noncommuting action. A closure that compares beginnings to endings detects its central difference. A specified relation between two representations lets that difference answer a signed knot question. Removing the relation restores an explicit collision.

The central sign in this construction requires no separately supplied sign register. It is already carried by the configuration of three active sites. Its visibility depends on which identifications survive at the boundary. That is the precise sense in which a boundary can provide its own reference here.

The original language still leaves open whether a contact occurs, whether this triangle is produced, whether its comparisons can be repeated, and whether the boundary can actually close corresponding sites. No step in the argument assumes the common double or a return to prove their inevitability. It derives them in the stated model and exhibits exactly where a more general claim fails.

[Full proof and counterexample](Bridge.md) · [Session provenance, source register and scope](Sources.md) · [Complete reading copy](Session.txt)
