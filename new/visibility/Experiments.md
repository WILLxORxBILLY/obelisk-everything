# Exactly how much can one execution recover?

[Study and notation](README.md) · [Adaptive construction](experiment.py) · [Run the checks](check_experiment.py) · [Results](evidence/experiment.json)

The following is a mathematical proof for the fixed menu of total calls in the study. [Copies.lean](Copies.lean) and [Dead.lean](Dead.lean) check the abstract branching bounds. The reductions from actions to those trees, the attainable programs for arbitrary dictionaries and the link to the three ranks are proved in writing here.

## What is counted

There are r ≥ 1 externally supplied starts in the same unknown state x. Each call acts on one such target, leaves the others alone and uses an actor in the fixed menu. Observe the designated probes initially and after each call. A finite deterministic experiment may base its next choice of target, action or stopping point on all the probe answers so far. It may retain the whole transcript. There is no reset operation. There is no comparison between separate targets. Experiments index possible existing continuations.

The score is the number of distinct transcripts as x ranges over the specified set of inputs. Since all choices are determined by previous observations, adding them to the transcript does not increase the score. To identify the entire F22 state, the score must equal the number of F22 classes. Equivalent targets always give the same transcript, by induction on the procedure. For r = 1 this is an ordinary continuing target.

Use c, b, b+k for the ranks of C ⊆ L ⊆ M. Put ℓ = b−c and d = ℓ+k. The graph construction is in the [reduction](README.md#three-ranks-replace-the-search-through-futures). The following statements concern the full profile space. With a restricted domain, even independent tests need not have all their outcomes.

## 1. A single test that returns the target on success

For a word W of turns, let W⁻¹ be its reverse. The following word uses a supplied production by g.

    W   F_g   F_g   W⁻¹

It returns the original x when ρ_g(Wx) = 1 and returns zero otherwise. The reason is F_g²(y) = ρ_g(y)y. All these pullback rows together with C span M, by stability under precomposition with the offered turns. Hence any independent rows already known can be extended to a basis of M using just these tests, provided their span contains C.

To read the answer, it suffices to have a word S which on the current candidates uses only hits for its production calls and ends with a specified probe equal to one. Follow the test by S, read that probe and reverse S. Every successful production can undo itself on its positive branch, since its own reading stays positive. The turns reverse unconditionally. This restores x on success. Failure still gives zero. A reversible observation witnessing a nonzero C value is one such S. Section 4 constructs S even when C is silent but some L reading is positive.

## 2. Why every informative split costs one dimension

First fix a nonzero C signature. There are 2^d remaining assignments to independent M coordinates, each a different F22 class. Give the experimenter extra information for an upper bound. Reveal whether every production hit or missed. Ordinary probes remain part of the record.

Consider the original candidates remaining at any node of this enlarged experiment.

* On each still surviving target, all earlier productions hit. On that branch each behaved as a turn. Thus its current state is a fixed linear turn word applied to the initial x. Each erased target is zero.
* Current C values on each target are common to all candidates there. Turns preserve C agreement. On a hit, production adds a known actor to every candidate, translating these values by the same amount. Thus neither a turn nor a probe can split the remaining candidates.
* Every new production on a survivor tests a linear pullback of its actor on the original x. It belongs to M, hence on the remaining coordinates this test is affine. Each prior answer imposed an affine equation. Any nonconstant new test halves the remaining affine space. Its miss child has one fewer surviving target. Its hit child retains the target.

In particular, an unmarked coordinate cannot help a controller. All inputs with identical M readings have identical even enlarged transcripts. Suppress decisions with a single possible answer. If such a decision consumes a target, allowing that unused budget at a later node can only enlarge the bound. The same argument works if copies are interleaved.

With j independent bits left and r surviving targets, the maximum number of leaves is bounded by P(j,r), where

    P(0,r) = P(j,0) = 1
    P(j+1,r+1) = P(j,r+1) + P(j,r).

Pascal's identity gives P(j,r) = Σ binomial(j,i) over 0 ≤ i ≤ min(j,r). In particular P(j,1) = j+1 and P(j,r) = 2^j exactly when r ≥ j. In [Copies.lean](Copies.lean), closed and inject check closure and equal halves using triple sums and a translation. Outcomes describes the compressed tree, bound proves the upper bound and sharp proves the exact saturation threshold.

For nonzero C, scan a reversible basis and choose a witnessing S, undoing every scan. Use section 1 for d independent complementary tests. After each hit the same target is restored. After a miss use another supplied target if one remains. Stop when there are no targets or no coordinates left. Every remaining bit is independent, so every split in the recurrence is realized. Only ordinary probe answers are needed. This attains P(d,r).

## 3. A fixed live L signature

Suppose the full L signature u is already specified and nonzero, even if C is zero. The same upper argument now starts with k remaining dimensions. Choose a shortest positive-edge path from a probe to any vertex with positive initial reading. All interior readings are zero since the path is shortest. A shortcut edge between nonconsecutive vertices would contradict minimality. Apply actors from the positive end toward the probe, excluding the probe. Each acts on a hit and makes the next vertex positive. The empty path works if a probe is already on. This gives the success witness S of section 1 for the entire specified fibre.

Complete the L basis by k production pullbacks and use their tests. The exact score is P(k,r). For r = 1 a fixed concatenation of all the tests works even after a miss, because zero is absorbing. This yields k+1 records among 2^k mutually distinguishable inputs.

[OneCopy.obl](OneCopy.obl) has four alternatives b, b+c, b+d, b+c+d. The a probe starts at one. F_c, T_d, F_c gives the four tapes 1000, 1000, 1110, 1111. The first two cannot be separated after their common erasure. Two independent starts suffice because the final readings of F_c and of T_d followed by F_c give j and j⊕k′, with j = ρ_c(x), k′ = ρ_d(x). The [checked instance](Instances.lean) links this to the generated values.

## 4. Whole carrier, including the initially silent branch

Scan C reversibly on the first target. There are 2^c−1 nonzero C signatures, each contributing P(d,r). The C-zero branch has d free dimensions. Within it, the k-dimensional subspace K where all L readings vanish occupies **one** F22 class. A bound that simply multiplies P(d,r) by 2^c may count that class many times.

### Upper bound on the zero branch

Again grant every production response. Every leaf meeting K gives the same ordinary all-zero transcript after removal of the extra reports. Thus count one such record and otherwise count only leaves disjoint from K. For a node where the current affine candidates have dimension s+t and their nonempty intersection with K has dimension s, there are at most

    P(s+t,r) − P(s, max(0,r−t))

leaves disjoint from K.

Prove this by induction on the split tree. A stopped node meeting K contributes zero. A genuine split has three cases.

1. All remaining K candidates miss. The hit side has at most P(s+t−1,r) leaves. The miss side has exceptional dimension s, codimension t−1 and budget r−1. By induction the subtraction there is P(s,max(0,r−t)). The two unrestricted terms add by Pascal.
2. All remaining K candidates hit. The same calculation subtracts P(s,max(0,r−t+1)) from the hit side, which is at least as much.
3. Both sides meet K. Then each intersection has dimension s−1 and codimension t. The two subtractions add to P(s,r−t) when r>t. If r≤t their sum is two, which is stronger than the required subtraction of one.

This is the formal recurrence in [Dead.lean](Dead.lean), Ordinary and residual. In the initial zero branch set s = k and t = ℓ. Restore one record for K.

### Actual probes achieve that bound

All C readings are known zero. Order the L vertices by increasing graph distance from H. Starting with C, add each row that is linearly independent of its predecessors. There are ℓ such additions. Test them in this order until a one appears or the budget runs out.

For the current row take a shortest path from H to its vertex. Every shorter row is known zero, including skipped dependent ones. Run the path toward the probe as in section 3. If the current bit is one, the path has no chords and every call hits. The last probe gives one. Reverse the path to restore the target. If the bit is zero, every vertex on the path was initially silent. Turns then do nothing and the first production returns zero. There is at least one production on the chosen path because a turn-only path would have placed the row in C. The final probe gives zero. So each trial implements the first case of the induction, with K on the miss side.

On the first hit, that very path is now a success witness S on the surviving candidates, since all earlier rows are fixed to zero and the successful row is fixed to one. Use the remaining independent production pullbacks from section 1, saturating the hit branch. After ℓ successive misses all remaining candidates are in K, so stop. Running out of targets earlier also gives a single remaining record. This realizes the recurrence in [Dead.lean](Dead.lean), attained. Since the measured decision answers are part of the actual transcript, counting them gives a lower bound even if intermediate probes are also retained.

Summing over C signatures gives the global maximum

    S(r) = 2^c P(d,r) − P(k, max(0,r−ℓ)) + 1,     r ≥ 1.

The construction is implemented as a controller in [experiment.py](experiment.py). Its input at each observation is the actual vector of probe bits. The simulated target is outside the controller. The construction can process the starts one after another.

## 5. Necessary selection and unavoidable losses

If b > 0, some original probe row is nonzero. Indeed, an all-zero probe row has no positive edge. Hence c ≥ 1. Pick a fixed nonzero C signature. Complete identification on that fibre must separate 2^d candidates. Every enlarged path to an identified candidate must impose d independent conditions, since fewer leave an affine set of size at least two. Only a production that splits the remaining candidates can contribute a condition. Take the miss branch at each genuine split. Both halves exist, so these decisions select a consistent initial assignment. At least d distinct targets are erased on that input. Each such target was nonzero before its loss because all prior hits and turns on it were invertible.

The construction uses at most d tests that can erase a nonzero target. On the C-zero branch the successful discovery tests used part of the same dimension budget. All other calls either reverse safely on their hit branch or act on zero. Hence the minimum worst-case number erased is d. Complete identification needs exactly max(1,d) supplied starts counting the original. When d = 0 the starting target can always be restored. When b = 0 the state is already known and there is no test obligation.

An experiment that must succeed has a constraint on its choices. On remaining candidates it must eventually select a production whose transported reading is independent of the answers already imposed, unless ordinary reversible readings already settle the task. The proof allows any number of preliminary reversible moves and does not select a unique actor, time or goal.

## 6. Numerical checks

| Example | c | b | k | F22 classes | Attainable global scores for successive starts |
|---|---:|---:|---:|---:|---|
| Production by b,c only in SameState | 1 | 3 | 0 | 8 | 6, 8 |
| Same menu plus the two turns | 3 | 3 | 0 | 8 | 8 |
| Three independent planes, all turns, production by c,e | 2 | 2 | 4 | 49 | 16, 34, 46, 49 |
| Chain and two additional planes | 1 | 4 | 4 | 241 | 16, 58, 128, 194, 230, 240, 241 |

For the 49-state example, fixing a specified nonzero first plane gives 16 classes and scores 5, 11, 15, 16. The [interactive example](index.html) shows both sets of numbers. The [test log](evidence/experiment.json) records counts for the controller, including checks that every equivalent pair stays together and that the worst-case number of nonzero targets erased at full identification equals d.
