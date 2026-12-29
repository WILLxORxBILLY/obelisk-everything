# One protected crossing costs unbounded extra memory

[Previous crossing theorem](../capacity/Crossing.md) · [Lean](Phases.lean) · [Checks](Phases.py)

**Protecting all future distinctions through even one crossing is impossible with a fixed number of extra record values per original observable state.** If a stored fragment must instead be applicable to arbitrary incoming phases, its least sufficient record makes *every* crossing safe. We can price the difference exactly.

These statements concern the same combined execution law as before. This is a conditional model using F19 on references and the pending majority rule on a retained population. We change only what must be recorded. Nothing requires the extra storage as a primitive.

## What a minimum record would have to remember

There are three phases. X advances the phase modulo three. P appends the current product, c,b,a at phases 0,1,2 respectively. A always appends c. The three commands keep all original items available. The earlier proof identifies the original F22 state with the phase and the three counts of appended products. The phase and counts are recoverable from the entire future, without adding them to the immediate majority display.

Let r be any finer state determining this original state. It can also retain aspects of the trace. Test preservation of **its own** future distinctions by prefixing X at a particular history h. Thus if r(h X u)=r(h X v), we must have r(h u)=r(h v). This test quantifies over counterfactual continuations. It does not require taking the crossing over and over.

Pick any H. After X, align to phase 0 by zero, one or two more crossings. Compare the H+1 words consisting of this same alignment and then k copies of A and H−k copies of P, for k from 0 to H.

* With the prefixed X, all these words end in phase 0 adding exactly H copies of c.
* Without it, they end in phase 2, adding k copies of c and H−k copies of a. Their original states are all distinct.

Preservation therefore requires at least H+1 values of r over one and the same original endpoint. H is arbitrary. This proves the claim even for a single proposed crossing at an arbitrary history. [Phases.no_bounded](Phases.lean) formalizes it without requiring that r be reusable. A fixed number of spare bits cannot suffice. In the five-command version one can avoid even the alignment. Replace A in this argument by the fixed command for whichever product follows X. The competing words then use only appends.

Consequently for any uniformly bounded refinement, **if** an infinite sequence of preserving actions exists, it consists only of appends. All are irreversible even in the original state. An arbitrary refinement might forbid appends too. In the original model all appends pass.

## The exact record and the role of an internal consumer

If an operation must be reusable on any incoming phase and population, store the terminal phase and the added product counts **for each of the three possible starting phases**. The incoming counts simply add to these increments. This record is the entire transformation and updates by composition. It is minimal for this usage since the three zero-count starting phases are themselves reachable. A test on each gives back exactly the stored information.

Every prefix preserves this record's distinctions. To see why, a prefix shifts the starting phases by a permutation, and adds the same margin offsets to both competing continuations from each starting phase. Cancel those offsets and undo the permutation of the three test inputs. Thus if two transformations agree after the prefix, they already agreed before. No inverse action on the population is needed. X can now cycle indefinitely while preserving all of this capacity.

The original projected majority experiment has **not** changed. The same original pair of words still merges at that level. A requirement to use a stored operation at different inputs distinguishes their records. The earlier conclusion that preservation forces irreversible progress depended on which record the expression must actually use.

There is also a minimality result **without** postulating such a consumer. Assume correct reuse, preservation at every step and only finitely many records on the histories consisting solely of crossings. Two of those records must coincide. By cancelling their common prefix some positive power X^d has the same record as the empty word. Reuse gives r(X^d u)=r(u) for every u. If r(u)=r(v), prepend X^d to both, then cancel d−1 times. It follows that r(Xu)=r(Xv). Iteration gives agreement at all three starting phases. Hence r must determine the whole transformation. The contextual record itself meets these hypotheses. [Phases.minimum](Phases.lean) verifies this implication.

## Exact cost over each endpoint

Write n=(n₀,n₁,n₂) in product order c,b,a for the counts added by the word when started in phase 0. Fix its ending phase too. Let p be the subcounts contributed by P. Write R for cyclically shifting the three coordinates by one position. The additions from the two other starting phases are

    n − p + R p     and     n − p + R² p.

All allocations allowed below really occur. Make the desired fixed additions, visit each phase to make the requested P additions, and cross to the specified final phase. These counts ignore crossings. They measure the number of append operations.

* **Three commands.** Only c has a fixed command, so p₁=n₁ and p₂=n₂. Exactly n₀+1 distinct transformations lie over this original endpoint.
* **Five commands.** Each pᵢ may range from 0 to nᵢ. Two allocations give the same transformation iff their difference is a constant triple. Indeed knowing even one of the other phases tests exactly whether R or R² fixes the difference. Each class has one representative whose smallest entry is zero. The exact cost is

      (n₀+1)(n₁+1)(n₂+1) − n₀ n₁ n₂
      = 1 + H + n₀n₁ + n₁n₂ + n₂n₀,

  where H is the total number of appends. Its maximum is 1 + H + floor(H²/3), attained by balanced counts since balancing decreases the sum of their squares.

These counts are also necessary over extensions of **one** protected crossing. Define n relative to the phase just after it, in absolute product labels. Without that crossing, the P contributions rotate by one place backwards. Agreement on the after endpoint and this one other phase suffices to determine the full transformation by the constant-triple criterion. Thus every different transformation over the same after endpoint has a distinct before result. The stated costs are attained by the contextual record, since composition with the fixed history does not merge transformations. For example with 12 appends the largest number of extra values needed at a single endpoint is 13 for three commands and 61 for five.

## Verification

[Phases.lean](Phases.lean) imports the reduced three-command proof. It checks recovery of the whole operation from three phase results, reuse, preservation for all commands, minimality under the finite pure-crossing hypothesis and the one-crossing impossibility. The exact counting formulas and five-command extension are written proofs. [Phases.py](Phases.py) computes actual reachable tables through ten commands, checking that two phases determine the third. Independently it checks all 455 triples with at most twelve appends under each menu. [Replay](replay.log).
