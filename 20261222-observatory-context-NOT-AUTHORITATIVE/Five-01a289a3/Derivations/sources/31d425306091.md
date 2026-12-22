# Obelisk · What survives composition?

[Interactive witness and 349-turn index](Atlas.html) · [Full proof](Bridge.md) · [Evidence and replay](Audit.md) · [Turn ledger](turns.tsv)

**A distinction can be necessary to answer a question, impossible to retain reversibly, and unnecessary for the next interaction. All three can be true in the same system.** The six studies let us say exactly when, once we specify what may act and what must be answered.

The strongest synthesis is a pair of constructions going in opposite directions. Starting from one question, work backward to the least memory it demands. Starting from the interactions, work forward to the finest record a finite reversible machine can sustain. The question is feasible exactly when the second record contains the first. For the directed copy and XOR laws this gives an explicit classification across all mixtures, and a test that works for classical permutations and finite-dimensional unitaries alike.

[Reversibility](R.md) · [Distinction](D.md) · [Copy](C.md) · [Comparison](K.md) · [Participation](P.md) · [Fewest types](T.md)

## 1. The original question, with the order of inference restored

In the [original exchange](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) you wrote “positivity exists,” “two alternatives,” “there exist fields,” and later “the dualities emerge.” You asked whether positivity entails even “charge and otherness.” These were distinct turns. [Comparison K06](codex://threads/01a2677b-b45f-7851-b9ee-fe721d2c3d28) names the pairings “is<>isnt” and “neither<>both.” R03 and D36 recall the motivating picture of two fields meeting at a boundary.

There is a consequential difference between **naming two dualities** and **deriving their independent action**. Repeatedly applying a single double transposition gives only itself and the identity. It cannot flip one pair alone. T16's single ternary exchange axiom has real mathematical content with three distinct starting ports. Its consistency and nonreturn conditions already carry information. It admits degenerate smaller models. It cannot serve as a deduction of all six branches from the original words.

A more direct mathematical instance of emergence occurs in D36. Given an independent frame of participant vectors and its dual coordinate tests, update one target by adding the actor over the binary field. The reciprocal change required to keep the tests dual is

    v_b ← v_b + v_a        λ_a ← λ_a + λ_b.

Indeed the two cross terms in the updated λₐ(v_b) cancel, leaving zero. Other pairings retain their original values. A target changes its charge while the actor changes its identifying test. This derives a dual change from a specified exchange. Independence, the exchange law, and access to that test are separate inputs. D37 exhibits a missing internal test and rival continuations even with the enlarged description.

## 2. Two exact constructions

Fix a finite set X of possible preparations, deterministic named actions fₐ, every finite command word available, and a final question h. Include the empty word.

**The minimum demanded by the question.** Join x and y in the same class precisely when h gives the same answer after every common word. Call this relation F. It is the largest action-stable equivalence contained in equality of today's answer. Prefixing by an action proves stability. Any exact updating record must distinguish different classes, since the separating word would otherwise ask one record for two answers. Storing the class attains the bound. This is the older continuation result of K18–19, C12 and P58.

**The maximum compatible with reversible updates.** Start with equality. Repeatedly close under equivalence and the two implications

    x ≈ y   ⇒   fₐ(x) ≈ fₐ(y)
    fₐ(x) ≈ fₐ(y)   ⇒   x ≈ y.

Stop when no new pairs appear. Call the result E. There are finitely many pairs. The first implication makes the induced actions well defined. The second makes them injective, hence permutations. Every equivalence supporting permutation actions contains E by induction. Thus X/E is the finest such record. A one-step collision can propagate to pairs never directly erased by any command.

**The joint test.** A finite reversible machine can supply h after every word exactly when

    E ⊆ F      equivalently      h is constant on every E-class.

If h is constant on E, the permutation machine on X/E suffices. For necessity we must allow hidden states, since an implementation might remember more than any record of the current preparation. Suppose fₐ(x) and fₐ(y) belong to one F-class. After any positive number of repetitions of a followed by any fixed suffix, the required answers agree. Some positive power of a finite permutation is identity. In a finite-dimensional unitary machine a sequence of positive powers approaches identity, by taking differences of indices in a convergent subsequence of powers. Two opposite answers without the prefix would persist on opposite sides of probability one half for sufficiently close returns. That contradicts correctness on the repeated trials. Hence x and y already agree under every suffix. F satisfies both closure rules and contains E.

This necessity even permits strict success above one half on each individual quantum trial. For **exact** answers the minimum is |X/F| classical states or |X/F| complex dimensions whenever feasible. Every pair of different F-classes has a separating suffix. Its pulled-back effect puts the preparations in orthogonal supports. A basis permuted by the induced actions attains the bound. Reset, an open environment, restricted words or finite horizons change this problem.

## 3. A copy that changes status when one command becomes available

Use the completed nondegenerate alternating binary geometry on nonzero profiles, of even dimension at least four. Silent targets stay put. A positive action must move its target to an active result and preserve joint silence. D04 and D49 leave two outputs, the actor a or the XOR x+a. This is a fixed-actor write. D05's simultaneous swap and T46's discrete copier with scratch are legitimate different operations.

For each actual copy x ↦ a, join x to a. Carry those joins through every **ordinary** XOR turn from the menu, and take connected components. This computes E exactly. The missing step is that the partner x+a reaches a after at most two repetitions. Reversibility merges the whole triple. Every mixed action then agrees with its ordinary turn on the quotient. Conversely the ordinary turns permute the resulting components. [Proof and sharp converse](Bridge.md)

Here is the smallest displayed experiment. Represent the fifteen nonzero four-dimensional profiles by edges of six positions. An ordinary turn swaps its edge's two positions. Allow 12, 23, 34, 45. Ask whether the current edge avoids 6.

| Actual rule | Finest reversible record | Can the bit be read forever? |
|---|---:|---|
| All four ordinary turns | 15 classes | Yes, two stationary states suffice |
| Change only the write of actor 12 on target 23 to output 12 | 6 classes | Yes, the same bit survives |
| Instead overwrite target 16 with actor 12 | 1 class | No nonconstant bit survives |
| Restore the copy on 23 and add ordinary turn 56 | 1 class | No nonconstant bit survives |
| All five ordinary turns | 15 classes | Yes, every nonconstant bit requires 15 states or dimensions |

The fifth command exposes an old loss. Apply 34, 45, 56 in that order.

    12 → 12 → 12 → 12    avoids 6
    23 → 24 → 25 → 26    contains 6

In the mixed five-command model the ordinary forward predictor still has 15 classes. The reversible record has one. No amount of **fixed finite** hidden storage resolves that mismatch forever. Even just through H commands, this witness requires at least H−2 states or dimensions for H≥3. [Finite-horizon argument](Weave-proof.md)

The conditional selection is sharp. A connected ordinary turn graph rules out every copy if even one nonconstant answer must remain finitely reversible for arbitrary words. When disconnected, at least one copying policy and one nonconstant detector coexist. K19 had already found the d+1 threshold for pure-turn separation. The same threshold governs this stronger mixed-policy question. In dimension four the successful five-command menus are exactly the 1,296 labelled trees on six vertices. The six fastest menus from K19 are precisely the stars. [Enumeration](trees.json)

## 4. What the other branches add

**The cost of a record depends on which compositions count.** C08 and C13 compress the 26-relationship example to 25,856 states under one catalogue of future additions. Opening all 315 additions makes every subset distinguishable, requiring 26 bits instead of 15. P57 goes the opposite way. Hidden sampling leaves 43 distinguishable phase classes on its 48-phase orbit, of which only 12 survive as a record that must advance itself by one original step. P56 found alternate sequential routes to all 48 tested endpoints. P57 found 6,336 of 1,721,592 two-contact restrictions that distinguish mechanisms despite that agreement. The allowed intervention belongs in the statement of sameness.

**Quantum dimension can separate when the task changes.** C19's signed binary constraint systems require a single compatible operator assignment across contexts. Their reported exact dimensions are 64ᵏ unrestricted versus 128ᵏ for Pauli or central solutions, a factor 2ᵏ. The construction uses 1,201k variables and 1,290k + 1,764·binom(k,2) equations. Co-row commutation carries essential information. This is a separation between operator families. The equal dimensions in section 2 concern exact discrimination of preparations by a common suffix. Neither result implies a general quantum speedup. C21 gives 27 variables and 19 rows at dimensions 4 versus 8. C23 withdrew the general seven-row exclusion because commuting factors can have a nonscalar product. [Quantum synthesis](Weave-quantum.md)

**Retaining order does not determine permission.** R13 gives a sixteen-state semidirect rival that passes the elementary returns while identifying ABC with BB. Requiring triangle and immediate returns to differ selects the marked regular quaternion history Q₈ × C₂ under the minimum model's hypotheses. In R20's reusable class, six coordinate tables pass all three direct-versus-composed tests, and sixty pass exactly one. Any two suffice. Yet R32 shows ABCA and ACAB have the same quaternion endpoint and different available results. With both handoffs available, reversible recovery of the full menu would reveal the last command and permit repeated undoing, costing at least 2ⁿ⁻¹ states with the first command fixed. R46's reciprocal contact exposes extension versus redistribution in its four-site preparation. Even there an execution rule was supplied. R47 correctly stops the repeated search for permission inside another such rule.

**Participation can encode a global invariant without creating another participant.** K63 reports a Lean classification for 36 distinct nonzero profiles of rank six outside radius 27 of every hyperbolic singular locus. The minimum of 56 participating triples has four orbits. The unique elliptic core contains 27 points. The two triples on the nine additions have intersection size J, giving minimum Walsh coefficient −18−4J. A and C share a Walsh histogram and 3,568 two-step walks. Their three-step counts are 37,264 and 37,136. The full four-way decoder needs only that integer. The certified interval for the minimum without an intact elliptic core is 57–58. The live K64 search reports 58 with six candidate orbits, separated by two-step counts. Its global coverage was still under review at the snapshot. This rank-six classification supplies no reduction of C38's unrestricted eleven-site menu problem to its exceptional rank-six quadratic branch. The current interval there is 2³⁰ ≤ N(11) ≤ 3·2²⁹.

**Production is different from continued availability.** T91's complementary parents 4,32,15,43 produce 36 and 11 by the specified positive comparisons. Full replacement then gives 4 → 2 → 0. Exchange symmetry allows both sources live or both absent. Nonemptiness is the missing condition even after imposing equal availability. With outside reporters and a permitted serial order, the two reconstruction regimes cost six and twelve extra reporters. Three different perpetually regenerating families also give the same restricted pair {62,221} forever. One bit identifies membership in a specified family and two identify which family. P46 complements this example with an available revealing path at every state and a history that avoids it forever. [Foundations synthesis](Weave-foundations.md)

## 5. What can now be compacted

The recurring question in D50, P58, R47 and C38 was whether the last missing premise had already been attacked. In each case a result about one interface was being carried into another. D50's two copied encounters already share survivors (1,1). P58's fixed-interface quotient already existed. R47's vacancy mechanisms already separated permission from compulsory execution. C38's quadratic quotient already belonged to a restricted branch.

**The compact result is a criterion for when an erasure is incompatible with even one repeatable distinction.** Specify the available actions. Compute the pairs that reversibility must identify. Ask whether any required future answer separates one of those pairs. The example changes the answer by changing one available action while leaving the original copy untouched.

What remains independent is why a particular encounter must make those actions available, why it must support repeated use, and why any specified answer must persist. Static comparison permits projection. Symmetric production permits extinction. A closed cycle can avoid an available test. The original formulation does not yet exclude these witnesses. Treating reachability as inevitability would reinstall the assumption the studies were trying to remove.
